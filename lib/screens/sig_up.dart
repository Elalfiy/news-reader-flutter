import 'package:f_news/Providers/Auth.dart';
import 'package:f_news/screens/homepage.dart';
import 'package:f_news/widget/custom_text.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class SigUp extends StatelessWidget {
  final TextEditingController namecom = TextEditingController();
  final TextEditingController emailcon = TextEditingController();
  final TextEditingController contactcon = TextEditingController();
  final TextEditingController passcon = TextEditingController();
  final fromkey = GlobalKey<FormState>();
  SigUp({super.key});

  String? need(String? value, String msg) => (value == null || value.isEmpty) ? msg : null;

  @override
  Widget build(BuildContext context) {
    var myprovider = Provider.of<AuthProvider>(context, listen: false);

    return Scaffold(
      appBar: AppBar(title: const Text("Create account")),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 420),
            child: Form(
              key: fromkey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  CustomText(controller: namecom, label: "Name", icon: Icons.person_outline, validator: (v) => need(v, "Please enter your name")),
                  const SizedBox(height: 14),
                  CustomText(controller: emailcon, label: "Email", icon: Icons.email_outlined, validator: (v) => need(v, "Please enter your email")),
                  const SizedBox(height: 14),
                  CustomText(controller: contactcon, label: "Phone", icon: Icons.phone_outlined, validator: (v) => need(v, "Please enter your phone")),
                  const SizedBox(height: 14),
                  CustomText(controller: passcon, label: "Password", icon: Icons.lock_outline, obscure: true, validator: (v) => need(v, "Please enter a password")),
                  const SizedBox(height: 22),
                  FilledButton(
                    onPressed: () async {
                      if (!fromkey.currentState!.validate()) return;
                      await myprovider.sigup(
                        email: emailcon.text,
                        password: passcon.text,
                        name: namecom.text,
                        contact: contactcon.text,
                      );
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
                    child: const Text("Register"),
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
