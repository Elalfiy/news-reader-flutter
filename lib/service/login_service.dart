import 'package:dio/dio.dart';
import 'package:f_news/Model/user_model.dart';

class Authservice {
  static Dio dio = Dio();

  static Future<UserModel> login({
    required String email,
    required String password,
  }) async {
    try {
      Response response = await dio.post(
        "https://ecommerceflutter2.runasp.net/api/Customer/login",
        data: {'email': email, 'password': password},
      );

      return UserModel.FromJson(response.data);
    } on DioException catch (ex) {
      throw Exception(ex.message);
    } catch (e) {
      throw Exception(e);
    }
  }

  static Future<UserModel> sigup({
    required String name,
    required String contact,
    required String email,
    required String password,
  }) async {
    try {
      Response response = await dio.post(
        "https://ecommerceflutter2.runasp.net/api/Customer/signup",
        data: {'email': email, 'password': password,'contact':contact,'name':name},
      );

      return UserModel.FromJson(response.data);
    } on DioException catch (ex) {
      throw Exception(ex.message);
    } catch (e) {
      throw Exception(e);
    }
  }
}
