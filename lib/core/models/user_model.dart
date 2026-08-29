class UserModel {
  final String id;
  final String email;
  final String firstName;
  final String lastName;
  final String mainAccountID;
  final List<Permission> permissions;

  UserModel({
    required this.id,
    required this.email,
    required this.firstName,
    required this.lastName,
    required this.mainAccountID,
    required this.permissions,
  });

  UserModel.empty()
      : id = '',
        email = '',
        firstName = '',
        lastName = '',
        mainAccountID = '',
        permissions = [];

  Map<String, dynamic> toJson() {
    return {
      'email': email,
      'firstName': firstName,
      'lastName': lastName,
      'mainAccountID': mainAccountID,
      'permissions': permissions.map((e) => e.name).toList(),
    };
  }

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'] as String,
      email: json['email'] as String,
      firstName: json['firstName'] as String,
      lastName: json['lastName'] as String,
      mainAccountID: json['mainAccountID'] as String,
      permissions: (json['permissions'] as List<dynamic>)
          .map((e) => Permission.values.firstWhere((p) => p.name == e as String))
          .toList(),
    );
  }

  @override
  String toString() {
    return 'UserModel('
        'id: $id, '
        'email: $email, '
        'firstName: $firstName, '
        'lastName: $lastName, '
        'mainAccountID: $mainAccountID, '
        'permissions: $permissions)';
  }
}

enum Permission {
  monthlyExpenses,
  cashReserve,
}
