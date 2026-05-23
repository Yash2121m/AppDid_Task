import 'package:appdid_task/API_Services/api_service.dart';
import 'package:appdid_task/Screens/Home_Screen/search_screen.dart';
import 'package:appdid_task/Screens/Login_Screen/login_screen.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../Models/category_model.dart';
import '../Meal_Screen/meal_screen.dart';
import '../Meal_Screen/random_meal_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late Future<List<CategoryModel>> categories;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    print("Home Screen Init");
    categories = ApiService.getCategories();
  }


  Future<void> logout() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();

    await prefs.clear();

    Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) =>
          const LoginScreen(),
        )
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Meal Categories"),
        actions: [
          IconButton(
              onPressed: (){
                Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) =>
                        const SearchScreen(),
                    )
                );
              },
              icon: const Icon(Icons.search),
          ),

          IconButton(onPressed: (){
            Navigator.push(
                context,
                MaterialPageRoute(builder: (_) =>
                const RandomMealScreen(),
                )
            );
          },
            icon: const Icon(Icons.shuffle),
          ),

          IconButton(onPressed: logout,
            icon: const Icon(Icons.logout),
          ),
        ],
      ),

      body: FutureBuilder(
          future: categories,
          builder: (context, snapshot) {
            if(snapshot.connectionState == ConnectionState.waiting){
              return const Center(
                child: CircularProgressIndicator(),
              );
            }
            if(!snapshot.hasData){
              return const Center(
                child: Text("No Data"),
              );
            }

            var data = snapshot.data!;

            return GridView.builder(
                itemCount: data.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2
                ),
                itemBuilder: (context,  index) {
                  return GestureDetector(
                    onTap: (){
                      Navigator.push(
                          context,
                          MaterialPageRoute(builder: (_) =>
                            MealScreen(category : data[index].strCategory,
                            )
                          )
                      );
                    },
                    child: Card(
                      child: Column(
                        children: [
                          Expanded(
                              child: Image.network(data[index].strCategoryThumb),
                          ),
                          Padding(
                              padding: const EdgeInsets.all(8),
                              child: Text(data[index].strCategory),

                          ),
                        ],
                      ),
                    ),
                  );
                }
            );
          }
      ),
    );
  }
}
