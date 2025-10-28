import 'package:flutter/material.dart';
import 'package:sao/common/fake_data.dart';

class HeroDetails extends StatelessWidget {
  final HeroInfo items;
  const HeroDetails({super.key, required this.items});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(items.title)),

      body: Center(
        child: Hero(tag: items.image, child: Image.asset(items.image)),
      ),
    );
  }
}
