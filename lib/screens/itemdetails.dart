import 'package:f_news/Model/newsmodel.dart';
import 'package:flutter/material.dart';
class NewsDetailsPage extends StatelessWidget {
  final News news;

  const NewsDetailsPage({super.key, required this.news});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(news.title)),
      
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            Image.network(
              
              news.urlimage,
              width: double.infinity,
              height: 200,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  width: double.infinity,
                  height: 200,
                  color: Colors.grey[300],
                  child: Icon(Icons.broken_image, size: 50),
                );
              },

            ),
            SizedBox(height: 10),
            Text(
              news.title,
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 10),
            Text(
              news.descreption,
              style: TextStyle(fontSize: 16),
            ),
          ],
        ),
      ),
    );
  }
}
