import 'package:flutter/material.dart';
import 'catFact.dart';

class CatFactItem extends StatelessWidget {
  const CatFactItem({super.key, required this.item});

  final CatFact item;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(2),
      height: 100,
      child: Card(
        elevation: 5,
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: <Widget>[
              Text(
                item.fact,
                style: const TextStyle(fontWeight: FontWeight.bold),
                overflow: TextOverflow.ellipsis,
                maxLines: 2,
              ),
              Text("Length: ${item.length}"),
            ],
          ),
        ),
      ),
    );
  }
}
