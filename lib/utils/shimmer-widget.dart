import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

class ListShimmerWidget extends StatelessWidget {
  const ListShimmerWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Shimmer(
        gradient: LinearGradient(colors: [
          Theme.of(context).highlightColor,
          Theme.of(context).focusColor,
          Theme.of(context).shadowColor
        ]),
        direction: ShimmerDirection.ltr,
        child: ListView.builder(itemBuilder: (context, index) => const Card()));
  }
}
