import 'package:f_news/Providers/newsprovider.dart';
import 'package:f_news/widget/Cardwidget.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class Newspage extends StatelessWidget {
  final String catog;
  const Newspage({super.key, required this.catog});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(catog), centerTitle: true),

      body: Consumer<Newsprovider>(

        builder: (context, value, child) {

          if (value.error != null) {
            return Center(child: Text(value.error!));
          }
          var newss = value.news?.news;
          
          if (newss == null) {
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
