import 'package:appdid_task/API_Services/api_service.dart';
import 'package:appdid_task/Models/meal_model.dart';
import 'package:appdid_task/Screens/Meal_Screen/meal_detail_screen.dart';
import 'package:flutter/material.dart';

class SearchScreen extends StatefulWidget {

  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  List<MealModel> meals = [];

  searchMeal(String value) async{
    meals = await ApiService.searchMeal(value);

    setState(() {

    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Search Meal"),
      ),
      
      body: Column(
        children: [
          Padding(padding: EdgeInsets.all(12),
            child:  TextField(
              onChanged: searchMeal,
              
              decoration: const InputDecoration(
                hintText: "Search Meal",
                border: OutlineInputBorder()
              ),
            ),
          ),
          Expanded(
              child: ListView.builder(
                itemCount:  meals.length,
                  itemBuilder: (context, index){
                  return ListTile(
                    leading: Image.network(meals[index].strMealThumb,
                      width: 60,
                    ),
                    
                    title: Text(meals[index].strMeal),
                    
                    onTap: (){
                      Navigator.push(
                          context, 
                          MaterialPageRoute(builder: (_) => 
                            MealDetailScreen(id: meals[index].idMeal)
                          )
                      );
                    },
                  );
                  },
              ),
          ),
        ],
      ),

    );
  }
}
