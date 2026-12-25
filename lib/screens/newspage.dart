import 'package:f_news/Providers/newsprovider.dart';
import 'package:f_news/widget/Cardwidget.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class Newspage extends StatelessWidget {
  final String catog;
  const Newspage({super.key, required this.catog});

  @override
  Widget build(BuildContext context) {
    final title = catog[0].toUpperCase() + catog.substring(1);
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: Consumer<Newsprovider>(
        builder: (context, value, child) {
          if (value.error != null) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.wifi_off, size: 48, color: Theme.of(context).colorScheme.outline),
                    const SizedBox(height: 8),
                    Text(value.error!, textAlign: TextAlign.center),
                  ],
                ),
              ),
            );
          }
          var newss = value.news?.news;
          if (newss == null) {
            return const Center(child: CircularProgressIndicator());
          }
          return ListView.builder(
            padding: const EdgeInsets.symmetric(vertical: 10),
            itemCount: newss.length,
            itemBuilder: (context, index) {
              return Cardwidget(news: newss[index]);
            },
          );
        },
      ),
    );
  }
}
