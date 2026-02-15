import 'package:demoapi/ApiService.dart';
import 'package:demoapi/ModelData.dart';
import 'package:flutter/material.dart';
class login extends StatefulWidget {
  const login({super.key});

  @override
  State<login> createState() => _LoginState();
}

class _LoginState extends State<login> {
  bool isReady = false;
  ModelData? users;

  @override
  void initState() {
    super.initState();
    getSingleData();
  }

  void getSingleData() async {
    setState(() => isReady = true);

    users = await Apiservice().getData();

    setState(() => isReady = false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: isReady
            ? const CircularProgressIndicator()
            : Text(
          users?.title ?? "No Data Found",
          style: const TextStyle(fontSize: 24),
        ),
      ),
    );
  }
}

