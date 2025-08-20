import 'package:americlean_app/src/domain/models/Role.dart';

class User {
    int id;
    String name;
    String lastname;
    String email;
    String phone;
    dynamic image;
    dynamic notificationToken;
    DateTime created;
    DateTime updatedAt;
    List<Role> roles;

    User({
       required this.id,
       required this.name,
       required this.lastname,
       required this.email,
       required this.phone,
       required this.image,
       required this.notificationToken,
       required this.created,
       required this.updatedAt,
       required this.roles,
    });

    factory User.fromJson(Map<String, dynamic> json) => User(
        id: json["id"],
        name: json["name"],
        lastname: json["lastname"],
        email: json["email"],
        phone: json["phone"],
        image: json["image"],
        notificationToken: json["notification_token"],
        created: DateTime.parse(json["created"]),
        updatedAt: DateTime.parse(json["updated_at"]),
        roles: List<Role>.from(json["roles"].map((x) => Role.fromJson(x))),
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "lastname": lastname,
        "email": email,
        "phone": phone,
        "image": image,
        "notification_token": notificationToken,
        "created": created.toIso8601String(),
        "updated_at": updatedAt.toIso8601String(),
        "roles": List<dynamic>.from(roles.map((x) => x.toJson())),
    };
}