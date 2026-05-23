import 'package:appdid_task/API_Services/api_service.dart';
import 'package:appdid_task/Models/meal_details_model.dart';
import 'package:flutter/material.dart';
import 'package:share_plus/share_plus.dart';

class MealDetailScreen extends StatefulWidget {
  final String id;
  const MealDetailScreen({super.key, required this.id});

  @override
  State<MealDetailScreen> createState() => _MealDetailScreenState();
}

class _MealDetailScreenState extends State<MealDetailScreen> {

  late Future<MealDetailsModel> meal;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    meal = ApiService.getMealDetails(widget.id);
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Meal Detail"),
      ),
      body: FutureBuilder(
          future: meal,
          builder: (context, snapshot){
            if(snapshot.connectionState == ConnectionState.waiting){
              return const Center(
                child: CircularProgressIndicator(),
              );
            }

            var data = snapshot.data!;

            return SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Image.network(data.strMealThumb),
                  Padding(padding: EdgeInsets.all(12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(data.strMeal,
                          style: const TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold
                          ),
                        ),
                        const SizedBox(height: 10,),
                        Text("Category: ${data.strCategory}"),
                        Text("Area: ${data.strArea}"),
                        const SizedBox(height: 10,),

                        Text("Instructions",
                          style: const TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold
                          ),
                        ),
                        const SizedBox(height: 10,),
                        Text(data.strInstructions),

                        const SizedBox(height: 20,),
                        ElevatedButton(onPressed: (){
                          Share.share(
                            "${data.strMeal}\n\n ${data.strInstructions}"
                          );
                        },
                            child: const Text("Share")
                        ),

                      ],
                    ),
                  ),
                ],
              ),
            );
          }
      ),
    );
  }
}
