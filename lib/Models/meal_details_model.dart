class MealDetailsModel {
  String strMeal;
  String strMealThumb;
  String strInstructions;
  String strCategory;
  String strArea;

  MealDetailsModel({
   required this.strMeal,
   required this.strMealThumb,
   required this.strInstructions,
   required this.strCategory,
   required this.strArea,
});

  factory MealDetailsModel.fromJson(Map<String, dynamic> json) {
    return MealDetailsModel(
        strMeal: json['strMeal'],
        strMealThumb: json['strMealThumb'],
        strInstructions: json['strInstructions'],
        strCategory: json['strCategory'],
        strArea: json['strArea'],
    );
  }

}