import 'package:f_news/Model/newsmodel.dart';
import 'package:f_news/Providers/newsprovider.dart';
import 'package:f_news/screens/buinesspage.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class Homepage extends StatelessWidget {
  const Homepage({super.key});
//scond
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("homepage"), centerTitle: true),

      body: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ElevatedButton(
                onPressed: () {
                  context.read<Newsprovider>().news = null;
                  
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => Buinesspage(catog: "business"),
                    ),
                  );
                  
                },
                child: Text("Buisness"),
              ),

              SizedBox(width: 30),
              ElevatedButton(onPressed: () {}, child: Text("sports")),
            ],
          ),
          SizedBox(height: 40),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ElevatedButton(onPressed: () {}, child: Text("Buisness")),

              SizedBox(width: 30),
              ElevatedButton(onPressed: () {}, child: Text("sports")),
            ],
          ),
        ],
      ),
    );
  }
}
