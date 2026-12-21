import 'package:f_news/Providers/Auth.dart';
import 'package:f_news/Providers/newsprovider.dart';
import 'package:f_news/screens/login_screen.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() {
  runApp( MultiProvider(providers: [
      
      ChangeNotifierProvider(create: (context)=>AuthProvider()),
      ChangeNotifierProvider(create: (context)=>Newsprovider()),
  ]
  
  ,child: MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
    
      home: LoginScreen(),
    );
  }
}

