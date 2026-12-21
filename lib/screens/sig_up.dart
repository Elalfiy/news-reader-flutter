import 'package:f_news/Providers/Auth.dart';
import 'package:f_news/main.dart';
import 'package:f_news/screens/homepage.dart';
import 'package:f_news/widget/custom_text.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class SigUp extends StatelessWidget {
  final TextEditingController namecom = TextEditingController();
  final TextEditingController emailcon = TextEditingController();
  final TextEditingController contactcon = TextEditingController();
  final TextEditingController passcon = TextEditingController();
  final Fromkey = GlobalKey<FormState>();
  SigUp({super.key});

  @override
  Widget build(BuildContext context) {
    var myprovider = Provider.of<AuthProvider>(context, listen: false);

    return Scaffold(
      appBar: AppBar(
        title: Text("login page"),
        centerTitle: true,
        backgroundColor: Colors.teal,
      ),

      body: Column(
        crossAxisAlignment: CrossAxisAlignment.center,

        children: [
          Icon(Icons.account_circle, size: 150, color: Colors.teal),
          SizedBox(height: 20),
          Form(
            key: Fromkey,
            child: Column(
              children: [
                CustomText(
                  controller: namecom,
                  label: "name",
                  icon: Icons.person,

                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "please enter name";
                    }
                    return null;
                  },
                ),
                SizedBox(height: 20),
                CustomText(
                  controller: emailcon,
                  label: "emai",
                  icon: Icons.email,

                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "please enter email";
                    }
                    return null;
                  },
                ),
                SizedBox(height: 20),

                CustomText(
                  controller: contactcon,
                  label: "contact",
                  icon: Icons.phone,

                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "please enter phone";
                    }
                    return null;
                  },
                ),
                SizedBox(height: 20),

                CustomText(
                  controller: passcon,
                  label: "passowrd",
                  icon: Icons.password,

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
                    if (Fromkey.currentState!.validate()) {
                      await myprovider.sigup(
                        email: emailcon.text,
                        password: passcon.text,
                        name: namecom.text,
                        contact: passcon.text,
                      );
                    }
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        duration: Duration(seconds: 2),
                        content: Text(myprovider.userModel?.massege ?? " "),
                      ),
                    );
                    if (myprovider.userModel?.status == true) {
                    Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => Homepage()),
                      );
                    }
                  },
                  child: Text("register"),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
