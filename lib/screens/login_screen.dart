import 'package:f_news/Providers/Auth.dart';
import 'package:f_news/screens/homepage.dart';
import 'package:f_news/screens/sig_up.dart';
import 'package:f_news/widget/custom_text.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class LoginScreen extends StatelessWidget {
  final TextEditingController emailcon = TextEditingController();
  final TextEditingController passcon = TextEditingController();
  final Fromkey = GlobalKey<FormState>();
  LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    var myprovider = Provider.of<AuthProvider>(context, listen: false);

    return Scaffold(
      appBar: AppBar(
        title: Text("login page"),
        centerTitle: true,
        backgroundColor: Colors.teal,
      ),

      body: SingleChildScrollView(child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,

        children: [
          Icon(Icons.account_circle, size: 150, color: Colors.teal),
          SizedBox(height: 20),
          Form(
            key: Fromkey,
            child: Column(
              children: [
                CustomText(
                  controller: emailcon,
                  label: "email",
                  icon: Icons.person,

                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "please enter email";
                    }
                    return null;
                  },
                ),
                SizedBox(height: 20),

                CustomText(
                  controller: passcon,
                  label: "password",
                  icon: Icons.password,
                  obscure: true,

                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "please enter password";
                    }
                    return null;
                  },
                ),

                SizedBox(height: 20),

                ElevatedButton(
                  onPressed: () async {
                    if (!Fromkey.currentState!.validate()) return;
                    await myprovider.login(email: emailcon.text, password: passcon.text,);
                    if (!context.mounted) return;
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        duration: Duration(seconds: 2),
                        content: Text(myprovider.userModel?.massege ?? "no response "),
                      ),
                    );
                    if (myprovider.userModel?.status == true) {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => Homepage()),
                      );
                    }
                  },
                  child: Text("login"),
                ),

                TextButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => Homepage()),
                    );
                  },
                  child: Text("continue as guest"),
                ),

                SizedBox(height: 20),

                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text("dont have acc"),
                    TextButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => SigUp()),
                        );
                      },
                      child: Text("Register"),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      )),
    );
  }
}
