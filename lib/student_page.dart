import 'package:flutter/material.dart';
import 'api_service.dart';
import 'student.dart';
import 'student_form.dart';
import 'auth_page.dart';
import 'theme.dart';
import 'widgets.dart';

class StudentPage extends StatefulWidget {
  const StudentPage({super.key});

  @override
  State<StudentPage> createState() => _StudentPageState();
}

class _StudentPageState extends State<StudentPage> {
  List<Student> _all      = [];
  List<Student> _filtered = [];
  bool _loading = true;
  final _search = TextEditingController();

  @override
  void initState() {
    super.initState();
    _load();
    _search.addListener(() => _filter(_search.text));
  }

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  Future<void> _load() async {
    setState(() => _loading = true);
    _all      = await ApiService.getStudents();
    _filtered = List.of(_all);
    setState(() => _loading = false);
  }

  void _filter(String q) {
    setState(() {
      _filtered = q.isEmpty
          ? List.of(_all)
          : _all.where((s) =>
              s.id.toLowerCase().contains(q.toLowerCase()) ||
              s.name.toLowerCase().contains(q.toLowerCase())).toList();
    });
  }

  void _snack(String msg) =>
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));

  Future<void> _openForm({Student? student}) async {
    final refreshed = await showModalBottomSheet<bool>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => StudentFormSheet(student: student),
    );
    if (refreshed == true) _load();
  }

  Future<void> _confirmDelete(Student s) async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (_) => Dialog(
        backgroundColor: kSurface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: const BorderSide(color: kBorder),
        ),
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Remove student?',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: kTextPrimary,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                '${s.name} (${s.id}) will be permanently removed.',
                style: const TextStyle(fontSize: 13, color: kTextMuted),
              ),
              const SizedBox(height: 24),
              Row(
                children: [
                  Expanded(
                    child: TextButton(
                      onPressed: () => Navigator.pop(context, false),
                      child: const Text('CANCEL'),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: AccentButton(
                      label: 'Remove',
                      color: kRed,
                      onPressed: () => Navigator.pop(context, true),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );

    if (ok == true) {
      final success = await ApiService.deleteStudent(s.id);
      if (success) _load(); else _snack('Delete failed');
    }
  }

  void _logout() => Navigator.pushAndRemoveUntil(
        context,
        PageRouteBuilder(
          pageBuilder: (_, __, ___) => const AuthPage(),
          transitionsBuilder: (_, anim, __, child) =>
              FadeTransition(opacity: anim, child: child),
          transitionDuration: const Duration(milliseconds: 400),
        ),
        (r) => false,
      );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Glow accent top-right
          Positioned(
            top: -120, right: -80,
            child: Container(
              width: 280, height: 280,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [kAccent.withOpacity(0.12), Colors.transparent],
                ),
              ),
            ),
          ),

          SafeArea(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // ── Top bar ──────────────────────────────────────────
                Padding(
                  padding: const EdgeInsets.fromLTRB(24, 20, 16, 0),
                  child: Row(
                    children: [
                      Expanded(
                        child: ScreenHeader(
                          title: 'Roster',
                          subtitle: 'STUDENT RECORDS',
                          badge: _loading ? null : GlowBadge('${_all.length}'),
                        ),
                      ),
                      IconButton(
                        icon: const Icon(Icons.logout_rounded),
                        tooltip: 'Sign out',
                        onPressed: _logout,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),

                // ── Search ───────────────────────────────────────────
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: TextField(
                    controller: _search,
                    decoration: InputDecoration(
                      hintText: 'Search name or ID…',
                      prefixIcon: const Icon(Icons.search_rounded, size: 18, color: kTextMuted),
                      suffixIcon: _search.text.isNotEmpty
                          ? IconButton(
                              icon: const Icon(Icons.close, size: 16, color: kTextMuted),
                              onPressed: () { _search.clear(); _filter(''); },
                            )
                          : null,
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                const Divider(),

                // ── List ─────────────────────────────────────────────
                Expanded(
                  child: _loading
                      ? const Center(
                          child: CircularProgressIndicator(
                            strokeWidth: 1.5,
                            color: kAccent,
                          ),
                        )
                      : _filtered.isEmpty
                          ? Center(
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  const Icon(Icons.person_search_rounded,
                                      size: 40, color: kTextMuted),
                                  const SizedBox(height: 12),
                                  Text(
                                    _search.text.isEmpty
                                        ? 'No students yet.\nTap + to add one.'
                                        : 'No results for "${_search.text}"',
                                    textAlign: TextAlign.center,
                                    style: const TextStyle(
                                      color: kTextMuted,
                                      fontSize: 13,
                                      height: 1.6,
                                    ),
                                  ),
                                ],
                              ),
                            )
                          : RefreshIndicator(
                              color: kAccent,
                              backgroundColor: kSurface,
                              onRefresh: _load,
                              child: ListView.separated(
                                padding: const EdgeInsets.fromLTRB(24, 8, 24, 120),
                                itemCount: _filtered.length,
                                separatorBuilder: (_, __) => const SizedBox(height: 10),
                                itemBuilder: (_, i) => _StudentTile(
                                  student: _filtered[i],
                                  onEdit:   () => _openForm(student: _filtered[i]),
                                  onDelete: () => _confirmDelete(_filtered[i]),
                                ),
                              ),
                            ),
                ),
              ],
            ),
          ),
        ],
      ),

      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _openForm(),
        icon: const Icon(Icons.add_rounded, size: 20),
        label: const Text(
          'ADD',
          style: TextStyle(letterSpacing: 1.5, fontSize: 12, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}

// ─── Student Tile ─────────────────────────────────────────────────────────
class _StudentTile extends StatelessWidget {
  final Student student;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  const _StudentTile({
    required this.student,
    required this.onEdit,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return GlassCard(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      child: Row(
        children: [
          // Avatar
          Container(
            width: 40, height: 40,
            decoration: BoxDecoration(
              color: kAccentGlow,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: kAccent.withOpacity(0.3)),
            ),
            alignment: Alignment.center,
            child: Text(
              student.name.isNotEmpty ? student.name[0].toUpperCase() : '?',
              style: const TextStyle(
                color: kAccent,
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
          ),
          const SizedBox(width: 14),

          // Info
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  student.name,
                  style: const TextStyle(
                    fontSize: 14,
                    color: kTextPrimary,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  'ID · ${student.id}',
                  style: const TextStyle(fontSize: 11, color: kTextMuted, letterSpacing: 0.5),
                ),
              ],
            ),
          ),

          // Actions
          IconButton(
            icon: const Icon(Icons.edit_outlined, size: 18, color: kTextMuted),
            onPressed: onEdit,
            tooltip: 'Edit',
          ),
          IconButton(
            icon: const Icon(Icons.delete_outline_rounded, size: 18, color: kRed),
            onPressed: onDelete,
            tooltip: 'Delete',
          ),
        ],
      ),
    );
  }
}
