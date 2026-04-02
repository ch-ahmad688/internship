class Models {
  final int? id;
  final String name;
  final String email;
  final String bio;
  final String? profileimage;

  Models({
    this.id,
    required this.name,
    required this.email,
    required this.bio,
    this.profileimage,
  });

  Models.fromMap(Map<String, dynamic> res)
      : id = res['id'],
        name = res['name'],
        email = res['email'],
        bio = res['bio'],
        profileimage = res['profileimage'];

  Map<String, Object?> toMap() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'bio': bio,
      'profileimage': profileimage,
    };
  }
}