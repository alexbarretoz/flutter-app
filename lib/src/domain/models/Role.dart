class Role {
    String id;
    String name;
    String image;
    String route;
    DateTime created;
    DateTime updatedAt;

    Role({
        required this.id,
        required this.name,
        required this.image,
        required this.route,
        required this.created,
        required this.updatedAt,
    });

    factory Role.fromJson(Map<String, dynamic> json) => Role(
        id: json["id"],
        name: json["name"],
        image: json["image"],
        route: json["route"],
        created: DateTime.parse(json["created"]),
        updatedAt: DateTime.parse(json["updated_at"]),
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "image": image,
        "route": route,
        "created": created.toIso8601String(),
        "updated_at": updatedAt.toIso8601String(),
    };
}
