import 'package:restaurant_app/model/data/restaurant_detail.dart';

class RestaurantDetailResponse {
  final bool error;
  final String message;
  final RestaurantDetail restaurantDetail;

  RestaurantDetailResponse({
    required this.error,
    required this.message,
    required this.restaurantDetail,
  });
}
