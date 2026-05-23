import 'package:appdid_task/API_Services/api_service.dart';
import 'package:flutter/material.dart';

import '../../Models/meal_model.dart';
import 'meal_detail_screen.dart';

class MealScreen extends StatefulWidget {
  final String category;
  const MealScreen({super.key, required this.category});

  @override
  State<MealScreen> createState() => _MealScreenState();
}

class _MealScreenState extends State<MealScreen> {

  late Future<List<MealModel>> meals;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    meals = ApiService.getMeals(widget.category);
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.category),
      ),
      body: FutureBuilder(
          future: meals,
          builder: (context, snapshot){
            if(snapshot.connectionState == ConnectionState.waiting) {
              return const Center(
                child:  CircularProgressIndicator(),
              );
            }

            if(snapshot.hasError){
              print(snapshot.error);

              return Center(
                child: Text(
                  "Error: ${snapshot.error}",
                ),
              );
            }

            if(!snapshot.hasData || snapshot.data == null || snapshot.data!.isEmpty){
              return const Center(
                child: Text("No data Found"),
              );
            }

            var data = snapshot.data!;

            return ListView.builder(
                itemCount: data.length,
                itemBuilder: (context, index){
                  return ListTile(
                    leading: Image.network(data[index].strMealThumb, width: 60,),

                    title: Text(data[index].strMeal),

                    onTap: (){
                      Navigator.push(
                          context,
                          MaterialPageRoute(builder: (_) =>
                            MealDetailScreen(id: data[index].idMeal)
                          )
                      );
                    },
                  );
                }
            );
          }
      ),
    );
  }
}
