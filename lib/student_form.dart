import 'package:flutter/material.dart';
import 'api_service.dart';
import 'student.dart';
import 'theme.dart';
import 'widgets.dart';

/// Bottom-sheet form for adding / editing a student.
/// Extracted from student_page to keep each file focused.
class StudentFormSheet extends StatefulWidget {
  final Student? student; // null → add mode

  const StudentFormSheet({super.key, this.student});

  @override
  State<StudentFormSheet> createState() => _StudentFormSheetState();
}

class _StudentFormSheetState extends State<StudentFormSheet> {
  late final TextEditingController _id;
  late final TextEditingController _name;
  bool _saving = false;

  bool get _isEdit => widget.student != null;

  @override
  void initState() {
    super.initState();
    _id   = TextEditingController(text: widget.student?.id   ?? '');
    _name = TextEditingController(text: widget.student?.name ?? '');
  }

  @override
  void dispose() {
    _id.dispose();
    _name.dispose();
    super.dispose();
  }

  void _snack(String msg) =>
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));

  Future<void> _save() async {
    final id   = _id.text.trim();
    final name = _name.text.trim();
    if (id.isEmpty || name.isEmpty) return _snack('All fields required');

    setState(() => _saving = true);
    final student = Student(id: id, name: name);
    final success = _isEdit
        ? await ApiService.editStudent(student)
        : await ApiService.addStudent(student);
    setState(() => _saving = false);

    if (success) {
      Navigator.pop(context, true); // signal refresh
    } else {
      _snack(_isEdit ? 'Update failed' : 'Could not add student — ID may already exist');
    }
  }

  @override
  Widget build(BuildContext context) {
    final bottom = MediaQuery.of(context).viewInsets.bottom;

    return Container(
      decoration: const BoxDecoration(
        color: kSurface,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
        border: Border(top: BorderSide(color: kBorder)),
      ),
      padding: EdgeInsets.fromLTRB(24, 12, 24, 24 + bottom),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Handle
          Center(
            child: Container(
              width: 40, height: 4,
              decoration: BoxDecoration(
                color: kBorder,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),
          const SizedBox(height: 20),

          ScreenHeader(
            title: _isEdit ? 'Edit Student' : 'New Student',
            subtitle: _isEdit ? 'ID · ${widget.student!.id}' : 'Add to the roster',
          ),
          const SizedBox(height: 28),

          if (!_isEdit) ...[
            const SectionLabel('Student ID'),
            TextField(
              controller: _id,
              decoration: const InputDecoration(hintText: 'e.g. 2024-0001'),
              textInputAction: TextInputAction.next,
            ),
            const SizedBox(height: 16),
          ],

          const SectionLabel('Full Name'),
          TextField(
            controller: _name,
            decoration: const InputDecoration(hintText: 'e.g. Maria Santos'),
            textInputAction: TextInputAction.done,
            onSubmitted: (_) => _save(),
          ),
          const SizedBox(height: 28),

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
                flex: 2,
                child: AccentButton(
                  label: _isEdit ? 'Update' : 'Add Student',
                  onPressed: _save,
                  isLoading: _saving,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
