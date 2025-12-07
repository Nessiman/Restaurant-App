sealed class RestaurantState {}

class RestaurantLoading extends RestaurantState {}

class RestaurantHasData extends RestaurantState {
  final List restaurants;
  RestaurantHasData(this.restaurants);
}

class RestaurantError extends RestaurantState {
  final String message;
  RestaurantError(this.message);
}

class RestaurantNoData extends RestaurantState {
  final String message;
  RestaurantNoData(this.message);
}
