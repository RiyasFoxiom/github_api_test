import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:github_api_test/app/controller/home_controller.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(HomeController());
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            spacing: 9,
            children: [
              Text("Enter User Name"),
              TextField(
                controller: controller.userNameCtrl,
                decoration: InputDecoration(
                  border: OutlineInputBorder(),
                  hint: Text("enter github username"),
                ),
              ),
              ElevatedButton(
                onPressed: () async {
                  await controller.getGithubUser();
                },
                child: Text("Search User"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
