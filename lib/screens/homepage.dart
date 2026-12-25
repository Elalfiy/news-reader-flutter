import 'package:f_news/Providers/newsprovider.dart';
import 'package:f_news/screens/newspage.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class Homepage extends StatelessWidget {
  const Homepage({super.key});

  static const categories = [
    ("business", "Business", Icons.business_center_outlined),
    ("sports", "Sports", Icons.sports_soccer_outlined),
    ("health", "Health", Icons.favorite_outline),
    ("technology", "Technology", Icons.memory_outlined),
  ];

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
    final scheme = Theme.of(context).colorScheme;
    return Scaffold(
      appBar: AppBar(title: const Text("Categories")),
      body: GridView.count(
        padding: const EdgeInsets.all(16),
        crossAxisCount: 2,
        mainAxisSpacing: 14,
        crossAxisSpacing: 14,
        children: [
          for (final c in categories)
            Material(
              color: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
                side: const BorderSide(color: Color(0xFFE3E7EB)),
              ),
              child: InkWell(
                borderRadius: BorderRadius.circular(16),
                onTap: () => open(context, c.$1),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    CircleAvatar(
                      radius: 28,
                      backgroundColor: scheme.primaryContainer,
                      child: Icon(c.$3, color: scheme.primary, size: 28),
                    ),
                    const SizedBox(height: 12),
                    Text(c.$2, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }
}
