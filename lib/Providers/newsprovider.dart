import 'package:f_news/Model/newsmodel.dart';
import 'package:f_news/service/news_service.dart';
import 'package:flutter/material.dart';

class Newsprovider extends ChangeNotifier {


  Newsmodel? news;
  String? error;


   Future<void>getd(String catog)async{
    
    error=null;
    try{
      news=await NewsService.getdata(catog);
    }catch(e){
      error="can't load the news";
    }

    notifyListeners();
  }
}