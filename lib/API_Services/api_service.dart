import 'dart:convert';

import 'package:appdid_task/Models/category_model.dart';
import 'package:appdid_task/Models/meal_details_model.dart';
import 'package:appdid_task/Models/meal_model.dart';
import 'package:http/http.dart' as http;

class ApiService {
  static Future<List<CategoryModel>> getCategories() async {
    var response = await http.get(
      Uri.parse("https://www.themealdb.com/api/json/v1/1/categories.php"),
    );

    print("=========== ${response.statusCode}====================");
    if(response.statusCode == 200){
      print("==============Categories============\n ${response.body}");
      var data = jsonDecode(response.body);

      List categories = data['categories'];

      return categories.map((e) => CategoryModel.fromJson(e)).toList();
    }
    else{
      throw Exception("API Failed");
    }
  }
  
  static Future<List<MealModel>> getMeals(String category) async {
    var response = await http.get(
      Uri.parse("https://www.themealdb.com/api/json/v1/1/filter.php?c=$category"),
    );

    var data = jsonDecode(response.body);

    List meals = data['meals'];
    
    return meals.map((e) => MealModel.fromJson(e)).toList();
  }
  
  static Future<MealDetailsModel> getMealDetails(String id) async {
    var response = await http.get(
      Uri.parse("https://www.themealdb.com/api/json/v1/1/lookup.php?i=$id"),
    );
    
    var data = jsonDecode(response.body);
    
    return MealDetailsModel.fromJson(data['meals'][0]);
  }

  static Future<MealDetailsModel> getRandomMeal() async {
    var response = await http.get(
      Uri.parse("https://www.themealdb.com/api/json/v1/1/random.php"),
    );

    var data = jsonDecode(response.body);

    return MealDetailsModel.fromJson(data['meals'][0]);
  }

  static Future<List<MealModel>> searchMeal(String name) async {
    var response = await http.get(
      Uri.parse("https://www.themealdb.com/api/json/v1/1/search.php?s=$name"),
    );

    var data = jsonDecode(response.body);

    if(data['meals'] == null) {
      return [];
    }

    List meals = data['meals'];

    return meals.map((e) {
      return MealModel(
          idMeal: e['idMeal'],
          strMeal: e['strMeal'],
          strMealThumb: e['strMealThumb'],
      );
    }).toList();
  }
}