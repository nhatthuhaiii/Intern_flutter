class UserFirebase {
  String? id;
  String? name;
  String? email;
  String? pass;
  UserFirebase(
      {required this.id,
      required this.name,
      required this.email,
      required this.pass});

  factory UserFirebase.fromJson(Map<String, dynamic> json) {
    return UserFirebase(
      id: json['id'] ?? "",
      name: json['name'] ?? "",
      email: json['email'] ?? "",
      pass: json['pass'] ?? "",
    );
  }
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'pass': pass,
    };
  }

  @override
  String toString() {
    // TODO: implement toString
    return 'UserFirebase{id: $id, name: $name, email: $email, pass: $pass}';
  }
}
