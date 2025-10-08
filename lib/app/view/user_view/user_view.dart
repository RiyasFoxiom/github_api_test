import 'package:flutter/material.dart';
import 'package:github_api_test/app/models/github_user_model.dart';

class UserView extends StatelessWidget {
  const UserView({super.key, required this.userProfile});

  final GithubUserProfile userProfile;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Github user Profile")),
      body: Column(
        children: [
          ListTile(
            leading: CircleAvatar(
              radius: 50,
              backgroundImage: NetworkImage(userProfile.avatarUrl.toString()),
            ),
            title: Text("User Name: ${userProfile.login.toString()}"),
            subtitle: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (userProfile.bio != null) Text(userProfile.bio.toString()),

                Text("public repo ${userProfile.publicRepos}"),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
