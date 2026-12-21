import 'package:flutter_test/flutter_test.dart';
import 'package:f_news/Model/newsmodel.dart';
import 'package:f_news/Model/user_model.dart';

void main() {
  test('read news from newsapi json', () {
    final n = Newsmodel.FromJson({
      'articles': [
        {'title': 'Final', 'description': 'late goal', 'urlToImage': 'a.jpg'}
      ]
    });
    expect(n.news.first.descreption, 'late goal');
    expect(n.news.first.urlimage, 'a.jpg');
  });

  test('empty or missing articles', () {
    expect(Newsmodel.FromJson({}).news, isEmpty);
    expect(Newsmodel.FromJson({'articles': [{}]}).news.first.title, ' ');
  });

  test('user without status is not logged in', () {
    expect(UserModel.FromJson({}).status, false);
  });
}
