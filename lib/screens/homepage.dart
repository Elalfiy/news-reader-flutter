import 'package:f_news/Providers/newsprovider.dart';
import 'package:f_news/screens/newspage.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class Homepage extends StatelessWidget {
  const Homepage({super.key});

  void open(BuildContext context, String catog) {
    var mypro = context.read<Newsprovider>();
    mypro.news = null;
    mypro.getd(catog);

    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => Newspage(catog: catog)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("homepage"), centerTitle: true),

      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ElevatedButton(
                onPressed: () => open(context, "business"),
                child: Text("Business"),
              ),
              SizedBox(width: 30),
              ElevatedButton(
                onPressed: () => open(context, "sports"),
                child: Text("Sports"),
              ),
            ],
          ),
          SizedBox(height: 40),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ElevatedButton(
                onPressed: () => open(context, "health"),
                child: Text("Health"),
              ),
              SizedBox(width: 30),
              ElevatedButton(
                onPressed: () => open(context, "technology"),
                child: Text("Technology"),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
