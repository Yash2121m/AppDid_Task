class MealModel {
  String idMeal;
  String strMeal;
  String strMealThumb;

  MealModel({
   required this.idMeal,
   required this.strMeal,
   required this.strMealThumb,
});

  factory MealModel.fromJson(Map<String, dynamic> json){
    return MealModel(
        idMeal: json['idMeal'],
        strMeal: json['strMeal'],
        strMealThumb: json['strMealThumb'],
    );
  }
}