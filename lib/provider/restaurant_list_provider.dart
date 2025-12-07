import 'package:flutter/cupertino.dart';
import 'package:restaurant_app/model/API/api_services.dart';
import 'package:restaurant_app/model/data/restaurant_state.dart';

class RestaurantListProvider extends ChangeNotifier {
  final ApiServices apiServices;

  // constructor fetch data from api
  RestaurantListProvider({required this.apiServices}) {
    fetchRestaurantList();
  }

  RestaurantState _state = RestaurantLoading();
  RestaurantState get state => _state;

  Future<void> fetchRestaurantList() async {
    try {
      _state = RestaurantLoading();
      notifyListeners();

      final result = await apiServices.getRestaurantList();
      final restaurants = result.restaurants;

      if (restaurants.isEmpty) {
        _state = RestaurantNoData("No data found");
      } else {
        _state = RestaurantHasData(restaurants);
      }
    } catch (e) {
      _state = RestaurantError("restaurant list provider = gak bisa load data");
    }

    notifyListeners();
  }
}
