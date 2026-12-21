import 'package:f_news/Model/newsmodel.dart';
import 'package:f_news/Model/user_model.dart';
import 'package:f_news/service/news_service.dart';
import 'package:flutter/material.dart';

class Newsprovider extends ChangeNotifier {


  Newsmodel? news;


   Future<void>getd(String catog)async{
    
    news=await NewsService.getdata(catog);

    notifyListeners();
  }
}