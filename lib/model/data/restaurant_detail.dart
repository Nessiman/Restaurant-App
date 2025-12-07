class RestaurantDetail {
  final String id;
  final String name;
  final String description;
  final String city;
  final String address;
  final String pictureId;
  final double rating;
  final List<String> categories;
  final List<String> food;
  final List<String> drink;

  RestaurantDetail({
    required this.id,
    required this.name,
    required this.description,
    required this.city,
    required this.address,
    required this.pictureId,
    required this.rating,
    required this.categories,
    required this.food,
    required this.drink,
  });

  factory RestaurantDetail.fromJson(Map<String, dynamic> json) {
    final restaurantDetail = json["restaurant"];

    return RestaurantDetail(
      id: json["id"] as String,
      name: json["name"] as String,
      description: json["description"] as String,
      city: json["city"],
      address: json["address"] as String,
      pictureId: json["pictureId"] as String,
      rating: (json["rating"] as num).toDouble(),
      categories: List<String>.from(
        restaurantDetail["categories"].map((c) => c["name"]),
      ),
      food: List<String>.from(
        restaurantDetail["menus"]["food"].map((f) => f["name"]),
      ),
      drink: List<String>.from(
        restaurantDetail["menus"]["drinks"].map((d) => d["name"]),
      ),
    );
  }
}
