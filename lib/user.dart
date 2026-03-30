class User {
  String firstname;

  User({required this.firstname});

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      firstname: json['firstname'],
    );
  }
}