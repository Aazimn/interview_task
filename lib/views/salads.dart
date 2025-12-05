import 'package:flutter/material.dart';
import 'package:interview_task/models/itemss.dart';
import 'package:interview_task/services/Api_service.dart';

class Salads extends StatefulWidget {
  const Salads({super.key});

  @override
  State<Salads> createState() => _SaladsState();
}

class _SaladsState extends State<Salads> {
  ApiService apiService = ApiService();
  List<Category>? plist;

  @override
  void initState() {
    super.initState();
    loadData();
  }

  void loadData() async {
    plist = (await apiService.fetchMenu()) as List<Category>?;

    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: plist!.length,
              itemBuilder: (BuildContext context, int index) {
                return Container(
                  height: 100,
                  width: 100,
                  color: Colors.yellow,
                  child: Center(child: Text("${plist![index].name}")),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
