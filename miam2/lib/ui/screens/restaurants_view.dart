import 'package:flutter/material.dart';
import 'package:miam2/models/restaurant_type.dart';
import 'package:miam2/ui/widgets/chip/restaurant_type_chip.dart';
import 'package:miam2/ui/screens/restaurant_comments_view.dart';
import '../../models/restaurant.dart';
import '../theme.dart';

class RestaurantsView extends StatefulWidget {
  const RestaurantsView({super.key, required this.restaurants});

  final List<Restaurant> restaurants;

  @override
  State<RestaurantsView> createState() => _RestaurantsViewState();
}

class _RestaurantsViewState extends State<RestaurantsView> {
  bool isChecked = false;
  List<Restaurant> khmerRestaurant = [];

  @override
  void initState() {
    super.initState();
  }

    void trigger(){
    setState(() {
      
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.main,
        title: const Text('Miam'),
      ),

      body: Padding(
        padding: const EdgeInsets.all(15.0),
        child: SingleChildScrollView(
          child: Column(
            children: [
              _showOnlyKhmerRestaurantsWidget(),
              ListView.builder(
                physics: NeverScrollableScrollPhysics(),
                shrinkWrap: true,
                itemCount: !isChecked
                    ? widget.restaurants.length
                    : khmerRestaurant.length,
                itemBuilder: (_, index) {
                  return !isChecked
                      ? _restaurantsCard(widget.restaurants[index])
                      : _restaurantsCard(khmerRestaurant[index]);
                },
              ),
            ],
          ),
        ),
      ), // YOUR CODE
    );
  }

  List<Restaurant> filterKhmerRestaurants(List<Restaurant> restaurants) {
    List<Restaurant> filterRestaurant = restaurants.where((element) {
      return element.type == RestaurantType.khmer;
    }).toList();

    return filterRestaurant;
  }

  Widget _showOnlyKhmerRestaurantsWidget() {
    return Row(
      spacing: 7,
      children: [
        Checkbox(
          value: isChecked,
          onChanged: (bool? newValue) {
            setState(() {
              khmerRestaurant = filterKhmerRestaurants(widget.restaurants);
              isChecked = newValue!;
            });
          },
        ),
        Text(
          "Show only Khmer restaurants",
          style: TextStyle(
            fontSize: 18,
            color: Colors.black,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }

  Widget _restaurantsCard(Restaurant restaurant) {
    return GestureDetector(
      onTap: () {
        Navigator.of(context).push(
          MaterialPageRoute(
            builder: (_) {
              return RestaurantCommentsView(restaurant: restaurant, triggerSetState: trigger,);
            },
          ),
        );
      },
      child: Padding(
        padding: const EdgeInsets.all(10.0),
        child: Container(
          padding: EdgeInsets.all(10.0),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(3),
            color: Colors.grey.shade400,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                restaurant.name,
                style: TextStyle(
                  fontSize: 24,
                  color: Colors.black,
                  fontWeight: FontWeight.w700,
                ),
              ),
              Row(
                spacing: 10,
                children: [
                  RestaurantTypeChipWidget(restaurantTypeChip: restaurant.type , restaurant: restaurant,),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
