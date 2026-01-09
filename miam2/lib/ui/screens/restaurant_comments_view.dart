import "package:flutter/material.dart";
import "package:miam2/models/restaurant.dart";
import "package:miam2/ui/widgets/chip/restaurant_type_chip.dart";
import "package:miam2/ui/screens/restaurant_comments_form.dart";

class RestaurantCommentsView extends StatefulWidget {
  final Restaurant restaurant;
  final VoidCallback triggerSetState;
  const RestaurantCommentsView({required this.restaurant, required this.triggerSetState , super.key});

  @override
  State<RestaurantCommentsView> createState() {
    return _RestaurantCommentsViewState();
  }
}


class _RestaurantCommentsViewState extends State<RestaurantCommentsView> {
  void triggerView(){
    setState(() {
    
    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        tooltip: "Feed back",
        onPressed: () {
          showModalBottomSheet(
            context: context,
            builder: (_) {
              return RestaurantCommentsForm(restaurant: widget.restaurant , triggerSetState: widget.triggerSetState, triggerView: triggerView,);
            },
          );
        },
        child: Center(child: Icon(Icons.add)),
      ),
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Icon(Icons.arrow_left),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            _restaurantHeader(widget.restaurant),
            _restaurantComment(widget.restaurant),
          ],
        ),
      ),
    );
  }

  Widget _restaurantComment(Restaurant restaurant) {
    return ListView.builder(
      physics: NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      itemCount: restaurant.comments.length,
      itemBuilder: (_, index) {
        return Padding(
          padding: const EdgeInsets.all(8.0),
          child: Container(
            decoration: BoxDecoration(
              color: Colors.grey,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              restaurant.comments[index],
              style: TextStyle(color: Colors.black, fontSize: 20),
            ),
          ),
        );
      },
    );
  }

  Widget _restaurantHeader(Restaurant restaurant) {
    return Container(
      color: Colors.cyanAccent,
      height: 250,
      width: double.infinity,
      child: Column(
        spacing: 20,
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(
            restaurant.name,
            style: TextStyle(
              fontSize: 48,
              color: Colors.black,
              fontWeight: FontWeight.w900,
            ),
          ),
          Text(
            restaurant.address,
            style: TextStyle(
              fontSize: 18,
              color: Colors.black,
              fontWeight: FontWeight.w700,
            ),
          ),
          Row(
            spacing: 20,
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              RestaurantTypeChipWidget(restaurantTypeChip: restaurant.type , restaurant: restaurant,),
            ],
          ),
        ],
      ),
    );
  }
}
