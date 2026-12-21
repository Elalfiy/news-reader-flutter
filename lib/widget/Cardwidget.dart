import 'package:f_news/Model/newsmodel.dart';
import 'package:f_news/screens/itemdetails.dart';
import 'package:flutter/material.dart';

class Cardwidget extends StatelessWidget {
  final News news;
  const Cardwidget({super.key, required this.news});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => NewsDetailsPage(news: news)),
        );
      },
      child: Card(
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(50),

              child: Image.network(
                news.urlimage,
                width: 90,
                height: 90,
                fit: BoxFit.cover,

                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    width: 90,
                    height: 90,
                    color: Colors.white,

                    child: Icon(Icons.broken_image, size: 30),
                  );
                },
              ),
            ),

            SizedBox(width: 10),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text(
                    news.title,
                    style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 8),

                  Text(
                    news.descreption,
                    style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
