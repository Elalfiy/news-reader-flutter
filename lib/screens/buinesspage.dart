import 'package:f_news/Providers/newsprovider.dart';
import 'package:f_news/widget/Cardwidget.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class Buinesspage extends StatelessWidget {
  final String catog;
  const Buinesspage({super.key, required this.catog});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("business"), centerTitle: true),

      body: Consumer<Newsprovider>(

        builder: (context, value, child) {

          var newss = value.news?.news;
          
          if (newss == null) {
            value.getd(catog);
            return Center(child: CircularProgressIndicator());

          } else {
            
            return ListView.builder(
              itemCount: newss.length,
              itemBuilder: (context, index) {
                return Cardwidget(news: newss[index]);
              },
            );
          }
        },
      ),
    );
  }
}
