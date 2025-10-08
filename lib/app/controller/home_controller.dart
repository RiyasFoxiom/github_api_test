import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:github_api_test/app/models/github_user_model.dart';
import 'package:github_api_test/app/view/user_view/user_view.dart';
import 'package:http/http.dart' as http;

class HomeController extends GetxController {
  TextEditingController userNameCtrl = TextEditingController();
  Rx<GithubUserProfile?> githubUser = GithubUserProfile().obs;

  getGithubUser() async {
    if (userNameCtrl.text.trim().isEmpty) {
      Get.snackbar("Error", "Enter Github User Name");
      return;
    }

    try {
      final url = Uri.parse(
        "https://api.github.com/users/${userNameCtrl.text.trim()}",
      );
      final response = await http.get(url);

      if (response.statusCode == 200 || response.statusCode == 201) {
        debugPrint("success");
        final responseData = json.decode(response.body);

        final result = GithubUserProfile.fromJson(responseData);

        Get.to(UserView(userProfile: result));
      } else {
        Get.snackbar("Error",json.decode(response.body)["message"].toString() );
        debugPrint("fail");
      }
    } catch (e) {
      debugPrint("error $e");
    }
  }
}
