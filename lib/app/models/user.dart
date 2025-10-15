// class User {
//   final int id;
//   final String email;
//   final String? name;

//   User({required this.id, required this.email, this.name});

//   factory User.fromJson(Map<String, dynamic> json) {
//     return User(
//       id: json['Id'] ?? json['id'],
//       email: json['email'],
//       name: json['name'],
//     );
//   }

//   Map<String, dynamic> toJson() {
//     return {'Id': id, 'email': email, 'name': name};
//   }
// }

class User {
  final int id;
  final String email;
  final String? name;

  User({required this.id, required this.email, this.name});

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json["Id"] ?? json["id"],
      email: json["email"],
      name: json["name"],
    );
  }

  Map<String, dynamic> toJson() {
    return {"Id": id, "email": email, "name": name};
  }
}
