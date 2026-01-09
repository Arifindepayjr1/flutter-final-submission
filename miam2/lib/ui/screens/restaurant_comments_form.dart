// YOUR CODE
import "package:flutter/material.dart";
import "package:miam2/models/restaurant.dart";

class RestaurantCommentsForm extends StatefulWidget {
  final Restaurant restaurant;
  final VoidCallback triggerSetState;
  final VoidCallback triggerView;
  const RestaurantCommentsForm({
    required this.triggerView,
    super.key,
    required this.restaurant,
    required this.triggerSetState,
  });

  @override
  State<RestaurantCommentsForm> createState() {
    return _RestaurantCommentsFormState();
  }
}

class _RestaurantCommentsFormState extends State<RestaurantCommentsForm> {
  final _formKey = GlobalKey<FormState>();
  int rating = 0;
  String feedBack = "";

  final _commentController = TextEditingController();

  @override
  void dispose() {
    super.dispose();
    _commentController.dispose();
  }

  String? _validateFeedback(String? value) {
    if (value == null || value.isEmpty) {
      return "Enter Your Feedback";
    }

    return null;
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(10.0),
            child: SizedBox(
              width: double.infinity,
              child: DropdownButtonFormField(
                initialValue: rating,
                items: [
                  DropdownMenuItem(value: 0, child: Text("0")),
                  DropdownMenuItem(value: 1, child: Text("1")),
                  DropdownMenuItem(value: 2, child: Text("2")),
                  DropdownMenuItem(value: 3, child: Text("3")),
                  DropdownMenuItem(value: 4, child: Text("4")),
                  DropdownMenuItem(value: 5, child: Text("5")),
                ],
                onChanged: (value) {
                  if (value != null) {
                    setState(() {
                      rating = value;
                    });
                  }
                },
              ),
            ),
          ),
          Padding(
            padding: EdgeInsetsGeometry.all(10.0),
            child: Form(
              key: _formKey,
              child: TextFormField(
                maxLength: 50,
                onChanged: (value) {
                  setState(() {
                    feedBack = value;
                  });
                },
                validator: _validateFeedback,
                controller: _commentController,
                decoration: const InputDecoration(label: Text('Any Feedback')),
              ),
            ),
          ),
          Padding(
            padding: EdgeInsetsGeometry.all(10.0),
            child: Center(
              child: ElevatedButton(
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    widget.restaurant.comments.add(feedBack);
                    widget.restaurant.rating = rating;
                    widget.triggerSetState();
                    widget.triggerView();
                    Navigator.pop(context);
                  }
                },
                child: Text(
                  "Comment",
                  style: TextStyle(
                    color: Colors.cyanAccent,
                    fontSize: 24,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
