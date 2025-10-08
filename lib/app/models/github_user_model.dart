class GithubUserProfile {
  final String? login;
  final int? id;

  final String? avatarUrl;

  final String? bio;

  final int? publicRepos;

  final DateTime? createdAt;
  final DateTime? updatedAt;

  GithubUserProfile({
    this.login,
    this.id,

    this.avatarUrl,

    this.bio,

    this.publicRepos,

    this.createdAt,
    this.updatedAt,
  });

  factory GithubUserProfile.fromJson(Map<String, dynamic> json) =>
      GithubUserProfile(
        login: json["login"],
        id: json["id"],

        avatarUrl: json["avatar_url"],

        bio: json["bio"],

        publicRepos: json["public_repos"],

        createdAt: json["created_at"] == null
            ? null
            : DateTime.parse(json["created_at"]),
        updatedAt: json["updated_at"] == null
            ? null
            : DateTime.parse(json["updated_at"]),
      );

  Map<String, dynamic> toJson() => {
    "login": login,
    "id": id,

    "avatar_url": avatarUrl,

    "bio": bio,

    "public_repos": publicRepos,

    "created_at": createdAt?.toIso8601String(),
    "updated_at": updatedAt?.toIso8601String(),
  };
}
