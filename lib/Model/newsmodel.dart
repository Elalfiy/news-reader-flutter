import 'dart:convert';

class News {
  final String title;

  final String urlimage;
  final String descreption;

  News({
    required this.title,
    required this.urlimage,
    required this.descreption,
  });
}

class Newsmodel {
  
  List<News> news;
  Newsmodel({required this.news});

  factory Newsmodel.FromJson(Map<String, dynamic> json) {
    List<News> temp = (json['articles'] as List).map<News>((item) {
      return News(

        title: item['title']?? " ",
        urlimage: item['urlimage']??" ",
        descreption: item['descreption']??" ",
        
      );
    }).toList();

    return Newsmodel(news: temp);
  }
  
}
