import 'package:dio/dio.dart';
import 'package:f_news/Model/newsmodel.dart';

class NewsService {

 static Dio dio=Dio();

 // flutter run --dart-define=NEWS_API_KEY=your_key
 static const String apiKey=String.fromEnvironment("NEWS_API_KEY");


 static Future <Newsmodel>getdata(String catog)async{
  try{
  Response response =await dio.get("https://newsapi.org/v2/top-headlines?country=us&category=$catog&apiKey=$apiKey");

  return  Newsmodel.FromJson(response.data);

  }
  on DioException catch(ex){

    throw Exception(ex.message);
  }
  catch(e){
    throw Exception(e);
  }

 }

}