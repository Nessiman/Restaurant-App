class Restaurant {
  final String id;
  final String name;
  final String description;
  final String pictureId;
  final String city;
  final double rating;

  Restaurant({
    required this.id,
    required this.name,
    required this.description,
    required this.pictureId,
    required this.city,
    required this.rating,
  });

  factory Restaurant.fromJson(Map<String, dynamic> json) {
    return Restaurant(
      id: json["id"] as String,
      name: json["name"] as String,
      description: json["description"] as String,
      pictureId: json["pictureId"] as String,
      city: json["city"] as String,
      rating: (json["rating"] as num).toDouble(), // menangani int dan double
    );
  }

  //   factory Restaurant.fromJson(Map<String, dynamic> json) {
  //     return switch (json) {
  //       {
  //         "id": String id,
  //         "name": String name,
  //         "description": String description,
  //         "pictureId": String pictureId,
  //         "city": String city,
  //         "rating": double rating,
  //       } =>
  //         Restaurant(
  //           id: id,
  //           name: name,
  //           description: description,
  //           pictureId: pictureId,
  //           city: city,
  //           rating: rating,
  //         ),
  //       _ => throw const FormatException('Failed load data'),
  //     };
  //   }
}
