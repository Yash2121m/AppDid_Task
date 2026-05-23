import 'package:appdid_task/API_Services/api_service.dart';
import 'package:appdid_task/Models/meal_details_model.dart';
import 'package:flutter/material.dart';

class RandomMealScreen extends StatefulWidget {
  const RandomMealScreen({super.key});

  @override
  State<RandomMealScreen> createState() => _RandomMealScreenState();
}

class _RandomMealScreenState extends State<RandomMealScreen> {
  late Future<MealDetailsModel> meal;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    meal = ApiService.getRandomMeal();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Random Meal"),
      ),

      body: FutureBuilder(
          future: meal,
          builder: (context, snapshot) {
            if(snapshot.connectionState == ConnectionState.waiting){
              return const Center(
                child: CircularProgressIndicator(),
              );
            }

            var data = snapshot.data!;

            return SingleChildScrollView(
              child: Column(
                children: [
                  Image.network(data.strMealThumb),
                  Padding(padding: EdgeInsets.all(12),
                    child: Text(data.strMeal,
                      style: const TextStyle(
                        fontSize: 24,
                      ),
                    ),
                  )
                ],
              ),
            );
          }
      ),
    );
  }
}
