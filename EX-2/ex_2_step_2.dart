import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';

class FavCard extends StatefulWidget {
  const FavCard({super.key , required this.title});
  final String title;

  @override
  State<FavCard> createState() => _FavCardState();
}

class _FavCardState extends State<FavCard> {
  bool isFav = false;

  void onPress() {
    setState(() {
      isFav = !isFav;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 12),
                Text(
                  widget.title,
                  style: TextStyle(
                    color: Colors.blueAccent,
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                  ),
                  textAlign: TextAlign.left,
                ),
                SizedBox(height: 15),
                Text(
                  'describtion',
                  style: TextStyle(color: Colors.black, fontSize: 15),
                  textAlign: TextAlign.left,
                ),
                SizedBox(height: 12),
              ],
            ),
          ),
          IconButton(
            onPressed: () => {
              onPress()
            }, 
            icon: isFav ? Icon(Icons.favorite, color: Colors.red,) : Icon(Icons.favorite_border, color: Colors.red,) 
            )
        ],
      ),
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(
            width: .5,
            color: Colors.grey,
          )
        )
      ),
    );
  }
}

void main() => runApp(
  MaterialApp(
    home: Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: const Text("Favorite cards"),
      ),
      body: Column(
        children: [
          Container(
            // YOUR CODE
            color: Colors.white,
            child: Column(children: [
              FavCard(title: "Flutter"),
              FavCard(title: "Dart"),
              FavCard(title: "Python"),
              FavCard(title: "C"),
              FavCard(title: "C++"),
              ],
            ),
          ),
        ],
      ),
    ),
  ),
);