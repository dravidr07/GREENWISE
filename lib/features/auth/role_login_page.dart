import 'package:flutter/material.dart';

class RoleLoginPage extends StatefulWidget {
  final String role;

  const RoleLoginPage({super.key, required this.role});

  @override
  State<RoleLoginPage> createState() => _RoleLoginPageState();
}

class _RoleLoginPageState extends State<RoleLoginPage> {
  final TextEditingController usernameController = TextEditingController();

  final TextEditingController passwordController = TextEditingController();

  bool isLoading = false;
  bool obscurePassword = true;
  String? errorMessage;

  static const Color primaryGreen = Color(0xFF16845B);

  bool get isPanchayat => widget.role == 'Panchayat';
  bool get isWorker => widget.role == 'Worker';

  String get expectedUsername {
    if (isPanchayat) return 'panchayat';
    if (isWorker) return 'worker';
    return 'villager';
  }

  String get destination {
    if (isPanchayat) return '/panchayat-dashboard';
    if (isWorker) return '/worker-dashboard';
    return '/villager-dashboard';
  }

  Future<void> demoLogin() async {
    final username = usernameController.text.trim();
    final password = passwordController.text.trim();

    setState(() {
      errorMessage = null;
    });

    if (username != expectedUsername || password != '123456') {
      setState(() {
        errorMessage = 'Invalid demo username or password. Please try again.';
      });
      return;
    }

    setState(() {
      isLoading = true;
    });

    await Future.delayed(const Duration(milliseconds: 500));

    if (!mounted) return;

    Navigator.pushReplacementNamed(context, destination);
  }

  @override
  void dispose() {
    usernameController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F8F5),
      appBar: AppBar(
        title: Text('${widget.role} Demo Login'),
        backgroundColor: const Color(0xFFF5F8F5),
        foregroundColor: const Color(0xFF183B2B),
        elevation: 0,
      ),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 420),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Icon(
                    isPanchayat
                        ? Icons.account_balance
                        : isWorker
                        ? Icons.engineering_outlined
                        : Icons.groups,
                    size: 75,
                    color: primaryGreen,
                  ),
                  const SizedBox(height: 20),
                  Text(
                    '${widget.role} Login',
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF183B2B),
                    ),
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    'Access GREENWISE using demo credentials',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 14, color: Colors.black54),
                  ),
                  const SizedBox(height: 30),
                  TextField(
                    controller: usernameController,
                    decoration: InputDecoration(
                      labelText: 'Demo Username',
                      prefixIcon: const Icon(Icons.person_outline),
                      filled: true,
                      fillColor: Colors.white,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
                  const SizedBox(height: 18),
                  TextField(
                    controller: passwordController,
                    obscureText: obscurePassword,
                    onSubmitted: (_) => demoLogin(),
                    decoration: InputDecoration(
                      labelText: 'Demo Password',
                      prefixIcon: const Icon(Icons.lock_outline),
                      suffixIcon: IconButton(
                        onPressed: () {
                          setState(() {
                            obscurePassword = !obscurePassword;
                          });
                        },
                        icon: Icon(
                          obscurePassword
                              ? Icons.visibility_outlined
                              : Icons.visibility_off_outlined,
                        ),
                      ),
                      filled: true,
                      fillColor: Colors.white,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
                  if (errorMessage != null) ...[
                    const SizedBox(height: 16),
                    Text(
                      errorMessage!,
                      style: const TextStyle(color: Colors.red, fontSize: 13),
                      textAlign: TextAlign.center,
                    ),
                  ],
                  const SizedBox(height: 24),
                  SizedBox(
                    height: 54,
                    child: ElevatedButton.icon(
                      onPressed: isLoading ? null : demoLogin,
                      icon: isLoading
                          ? const SizedBox(
                              height: 20,
                              width: 20,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                color: Colors.white,
                              ),
                            )
                          : const Icon(Icons.login),
                      label: Text(
                        isLoading ? 'Please wait...' : 'Demo Login',
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: primaryGreen,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                  Card(
                    elevation: 0,
                    color: const Color(0xFFE5F3E9),
                    child: Padding(
                      padding: const EdgeInsets.all(18),
                      child: Column(
                        children: [
                          const Icon(
                            Icons.science_outlined,
                            size: 32,
                            color: primaryGreen,
                          ),
                          const SizedBox(height: 10),
                          const Text(
                            'DEMO MODE',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: primaryGreen,
                              letterSpacing: 1,
                            ),
                          ),
                          const SizedBox(height: 12),
                          Text('Username: $expectedUsername'),
                          const SizedBox(height: 6),
                          const Text('Password: 123456'),
                          const SizedBox(height: 12),
                          const Text(
                            'Frontend demonstration only. '
                            'Firebase authentication is temporarily bypassed.',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 12,
                              color: Colors.black54,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
