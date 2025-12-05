// import 'package:flutter/material.dart';
// import 'package:interview_task/models/itemss.dart';
// import '../services/api_service.dart';

// class MenuScreen extends StatefulWidget {
//   const MenuScreen({super.key});

//   @override
//   State<MenuScreen> createState() => _MenuScreenState();
// }

// class _MenuScreenState extends State<MenuScreen> {
//   ApiService apiService = ApiService();
//   MenuResponse? menuResponse;
//   bool isLoading = true;

//   @override
//   void initState() {
//     super.initState();
//     loadMenu();
//   }

//   void loadMenu() async {
//     menuResponse = await apiService.fetchMenu();
//     setState(() {
//       isLoading = false;
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     if (isLoading) {
//       return const Scaffold(
//         body: Center(child: CircularProgressIndicator()),
//       );
//     }

//     if (menuResponse == null) {
//       return const Center(child: Text("Failed to load menu"));
//     }

//     return Scaffold(
//       appBar: AppBar(title: const Text("Menu")),
//       body: ListView.builder(
//         itemCount: menuResponse!.categories.length,
//         itemBuilder: (context, index) {
//           final category = menuResponse!.categories[index];
//           return ExpansionTile(
//             title: Text(
//               category.name,
//               style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
//             ),
//             children: category.dishes.map((dish) {
//               return ListTile(
//                 leading: CircleAvatar(
//                   backgroundImage: NetworkImage(dish.imageUrl),
//                 ),
//                 title: Text(dish.name),
//                 subtitle: Text(dish.description),
//                 trailing: Text("₹${dish.price}"),
//               );
//             }).toList(),
//           );
//         },
//       ),
//     );
//   }
// }
