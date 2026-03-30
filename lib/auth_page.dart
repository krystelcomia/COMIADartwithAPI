import 'package:flutter/material.dart';
import 'api_service.dart';
import 'theme.dart';
import 'widgets.dart';
import 'student_page.dart';

/// Single screen with Sign In / Register tabs.
/// Replaces the previous login_page.dart + register_page.dart (two files → one).
class AuthPage extends StatefulWidget {
  const AuthPage({super.key});

  @override
  State<AuthPage> createState() => _AuthPageState();
}

class _AuthPageState extends State<AuthPage> with SingleTickerProviderStateMixin {
  late TabController _tab;
  bool _isLoading = false;
  bool _obscure = true;

  // Login
  final _loginUser = TextEditingController();
  final _loginPass = TextEditingController();

  // Register
  final _regFirst = TextEditingController();
  final _regLast  = TextEditingController();
  final _regUser  = TextEditingController();
  final _regPass  = TextEditingController();

  @override
  void initState() {
    super.initState();
    _tab = TabController(length: 2, vsync: this);
    _tab.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    _tab.dispose();
    _loginUser.dispose(); _loginPass.dispose();
    _regFirst.dispose();  _regLast.dispose();
    _regUser.dispose();   _regPass.dispose();
    super.dispose();
  }

  void _snack(String msg) =>
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));

  void _goToStudents() => Navigator.pushReplacement(
        context,
        PageRouteBuilder(
          pageBuilder: (_, __, ___) => const StudentPage(),
          transitionsBuilder: (_, anim, __, child) =>
              FadeTransition(opacity: anim, child: child),
          transitionDuration: const Duration(milliseconds: 400),
        ),
      );

  Future<void> _login() async {
    final u = _loginUser.text.trim(), p = _loginPass.text.trim();
    if (u.isEmpty || p.isEmpty) return _snack('Fill in all fields');
    setState(() => _isLoading = true);
    try {
      final res = await ApiService.login(u, p);
      if (res['success'] == true) {
        _snack('Welcome back, ${res['user']['firstname']} ✦');
        _goToStudents();
      } else {
        _snack(res['message'] ?? 'Login failed');
      }
    } catch (e) {
      _snack('Error: $e');
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  Future<void> _register() async {
    final f = _regFirst.text.trim(), l = _regLast.text.trim();
    final u = _regUser.text.trim(),  p = _regPass.text.trim();
    if (f.isEmpty || l.isEmpty || u.isEmpty || p.isEmpty) return _snack('Fill in all fields');
    setState(() => _isLoading = true);
    try {
      final res = await ApiService.register(f, l, u, p);
      if (res['success'] == true) {
        _snack(res['message']);
        final login = await ApiService.login(u, p);
        if (login['success'] == true) _goToStudents();
      } else {
        _snack(res['message'] ?? 'Registration failed');
      }
    } catch (e) {
      _snack('Error: $e');
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Background glow blobs
          Positioned(
            top: -80, left: -60,
            child: _glowBlob(260, kAccent.withOpacity(0.18)),
          ),
          Positioned(
            bottom: -100, right: -80,
            child: _glowBlob(300, kAccent.withOpacity(0.10)),
          ),

          SafeArea(
            child: Center(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 28),
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 420),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 32),

                      // Brand
                      Row(
                        children: [
                          Container(
                            width: 8, height: 8,
                            decoration: const BoxDecoration(
                              color: kAccent,
                              shape: BoxShape.circle,
                            ),
                          ),
                          const SizedBox(width: 10),
                          const Text(
                            'STUDENT MGR',
                            style: TextStyle(
                              fontSize: 11,
                              color: kAccent,
                              letterSpacing: 3,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 28),

                      const Text(
                        'Your records,\norganised.',
                        style: TextStyle(
                          fontSize: 34,
                          fontWeight: FontWeight.bold,
                          height: 1.15,
                          letterSpacing: -0.5,
                          color: kTextPrimary,
                        ),
                      ),
                      const SizedBox(height: 36),

                      // Tab switcher
                      GlassCard(
                        padding: const EdgeInsets.all(4),
                        radius: 14,
                        child: Row(
                          children: [
                            _tabBtn(0, 'SIGN IN'),
                            _tabBtn(1, 'REGISTER'),
                          ],
                        ),
                      ),
                      const SizedBox(height: 20),

                      // Form
                      AnimatedSwitcher(
                        duration: const Duration(milliseconds: 250),
                        child: _tab.index == 0
                            ? _loginForm(key: const ValueKey('login'))
                            : _registerForm(key: const ValueKey('reg')),
                      ),
                      const SizedBox(height: 40),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _tabBtn(int idx, String label) {
    final active = _tab.index == idx;
    return Expanded(
      child: GestureDetector(
        onTap: () => _tab.animateTo(idx),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(
            color: active ? kAccent : Colors.transparent,
            borderRadius: BorderRadius.circular(10),
          ),
          alignment: Alignment.center,
          child: Text(
            label,
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.bold,
              letterSpacing: 1.5,
              color: active ? kTextPrimary : kTextMuted,
            ),
          ),
        ),
      ),
    );
  }

  Widget _loginForm({Key? key}) {
    return Column(
      key: key,
      children: [
        const SectionLabel('Username'),
        TextField(
          controller: _loginUser,
          decoration: const InputDecoration(hintText: 'your_username'),
          textInputAction: TextInputAction.next,
        ),
        const SizedBox(height: 16),
        const SectionLabel('Password'),
        TextField(
          controller: _loginPass,
          obscureText: _obscure,
          decoration: InputDecoration(
            hintText: '••••••••',
            suffixIcon: _eyeToggle(),
          ),
          onSubmitted: (_) => _login(),
        ),
        const SizedBox(height: 24),
        AccentButton(label: 'Sign in', onPressed: _login, isLoading: _isLoading),
      ],
    );
  }

  Widget _registerForm({Key? key}) {
    return Column(
      key: key,
      children: [
        Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SectionLabel('First name'),
                  TextField(
                    controller: _regFirst,
                    decoration: const InputDecoration(hintText: 'Juan'),
                    textInputAction: TextInputAction.next,
                  ),
                ],
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SectionLabel('Last name'),
                  TextField(
                    controller: _regLast,
                    decoration: const InputDecoration(hintText: 'dela Cruz'),
                    textInputAction: TextInputAction.next,
                  ),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        const SectionLabel('Username'),
        TextField(
          controller: _regUser,
          decoration: const InputDecoration(hintText: 'choose a username'),
          textInputAction: TextInputAction.next,
        ),
        const SizedBox(height: 16),
        const SectionLabel('Password'),
        TextField(
          controller: _regPass,
          obscureText: _obscure,
          decoration: InputDecoration(
            hintText: '••••••••',
            suffixIcon: _eyeToggle(),
          ),
          onSubmitted: (_) => _register(),
        ),
        const SizedBox(height: 24),
        AccentButton(label: 'Create account', onPressed: _register, isLoading: _isLoading),
      ],
    );
  }

  Widget _eyeToggle() => IconButton(
        icon: Icon(
          _obscure ? Icons.visibility_off_outlined : Icons.visibility_outlined,
          size: 18,
          color: kTextMuted,
        ),
        onPressed: () => setState(() => _obscure = !_obscure),
      );

  Widget _glowBlob(double size, Color color) => Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: RadialGradient(colors: [color, Colors.transparent]),
        ),
      );
}
