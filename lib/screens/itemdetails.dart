import 'package:f_news/Model/newsmodel.dart';
import 'package:flutter/material.dart';

class NewsDetailsPage extends StatelessWidget {
  final News news;

  const NewsDetailsPage({super.key, required this.news});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    return Scaffold(
      appBar: AppBar(title: const Text("Article")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(14),
              child: Image.network(
                news.urlimage,
                width: double.infinity,
                height: 210,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    width: double.infinity,
                    height: 210,
                    color: scheme.primaryContainer,
                    child: Icon(Icons.image_outlined, size: 48, color: scheme.primary),
                  );
                },
              ),
            ),
            const SizedBox(height: 16),
            Text(news.title, style: text.titleLarge?.copyWith(fontWeight: FontWeight.w600, height: 1.3)),
            const SizedBox(height: 12),
            Text(news.descreption, style: text.bodyLarge?.copyWith(height: 1.6, color: const Color(0xFF3D4650))),
          ],
        ),
      ),
    );
  }
}
