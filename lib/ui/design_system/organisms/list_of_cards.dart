import 'package:flutter/material.dart';
import 'package:flutter_performance/ui/design_system/foundations/sizes.dart';
import 'package:flutter_performance/ui/design_system/foundations/spacing.dart';
import 'package:flutter_performance/ui/design_system/molecules/card_tile.dart';

class WeincodeListOfCards extends StatelessWidget {
  final List<WeincodeCardTile> listCards;
  const WeincodeListOfCards({Key? key, required this.listCards})
    : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: WeincodeSizesFoundation.sizeCard,
      child: ListView.separated(
        itemBuilder: (contex, index) => listCards[index],
        itemCount: listCards.length,
        separatorBuilder: (BuildContext context, int index) =>
            const SizedBox(height: WeincodeSpacingFoundation.spaceBetweenCards),
      ),
    );
  }
}
