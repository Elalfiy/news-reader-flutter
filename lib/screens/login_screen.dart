import 'package:f_news/Providers/Auth.dart';
import 'package:f_news/screens/homepage.dart';
import 'package:f_news/screens/sig_up.dart';
import 'package:f_news/widget/custom_text.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class LoginScreen extends StatelessWidget {
  final TextEditingController emailcon = TextEditingController();
  final TextEditingController passcon = TextEditingController();
  final fromkey = GlobalKey<FormState>();
  LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    var myprovider = Provider.of<AuthProvider>(context, listen: false);
    final scheme = Theme.of(context).colorScheme;

    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 420),
              child: Form(
                key: fromkey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    CircleAvatar(
                      radius: 40,
                      backgroundColor: scheme.primaryContainer,
                      child: Icon(Icons.newspaper, size: 40, color: scheme.primary),
                    ),
                    const SizedBox(height: 16),
                    Text("News Reader", textAlign: TextAlign.center, style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w600)),
                    const SizedBox(height: 4),
                    Text("Sign in to continue", textAlign: TextAlign.center, style: TextStyle(color: scheme.outline)),
                    const SizedBox(height: 28),
                    CustomText(
                      controller: emailcon,
                      label: "Email",
                      icon: Icons.email_outlined,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return "Please enter your email";
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 14),
                    CustomText(
                      controller: passcon,
                      label: "Password",
                      icon: Icons.lock_outline,
                      obscure: true,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return "Please enter your password";
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 22),
                    FilledButton(
                      onPressed: () async {
                        if (!fromkey.currentState!.validate()) return;
                        await myprovider.login(email: emailcon.text, password: passcon.text);
                        if (!context.mounted) return;
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            duration: const Duration(seconds: 2),
                            content: Text(myprovider.userModel?.massege ?? "No response"),
                          ),
                        );
                        if (myprovider.userModel?.status == true) {
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (context) => const Homepage()),
                          );
                        }
                      },
                      child: const Text("Login"),
                    ),
                    const SizedBox(height: 8),
                    OutlinedButton(
                      style: OutlinedButton.styleFrom(
                        minimumSize: const Size.fromHeight(50),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                      ),
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => const Homepage()),
                        );
                      },
                      child: const Text("Continue as guest"),
                    ),
                    const SizedBox(height: 12),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Text("Don't have an account?"),
                        TextButton(
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(builder: (context) => SigUp()),
                            );
                          },
                          child: const Text("Register"),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
