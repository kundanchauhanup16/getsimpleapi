import 'dart:convert';

import 'package:demoapi/ModelData.dart';
import 'package:http/http.dart' as http;

class Apiservice {
  Future<ModelData?> getData() async {
    try {
      var url = Uri.parse("https://jsonplaceholder.typicode.com/posts/1");
      var response = await http.get(url);

      print("Status Code: ${response.statusCode}");
      print("Response Body: ${response.body}");

      if (response.statusCode == 200) {
        return ModelData.fromJson(
          jsonDecode(response.body),
        );
      } else {
        print("API Failed");
        return null;
      }
    } catch (e) {
      print("Error: $e");
      return null;
    }
  }
}
