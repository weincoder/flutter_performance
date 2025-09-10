import 'package:flutter/material.dart';
import 'package:flutter_performance/config/routes/app_routes.dart';
import 'package:flutter_performance/ui/design_system/atoms/weincode_separeted.dart';
import 'package:flutter_performance/ui/design_system/molecules/circle_accionable_card.dart';

class HomePage extends StatelessWidget {
  const HomePage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Perfo Example App 📈')),
      body: Center(
        child: ListView(
          children: [
            const WeincodeSepareted(nSepareted: 0.5),
            WeincodeCircleAccionableCard(
              nameOfCardLabel: 'Screen with low performance',
              descriptionOfActionLabel: 'Screen with low performance',
              title: 'Low Perfo',
              routeAssetImage: 'images/low-performance.png',
              actionCard: () =>
                  Navigator.of(context).pushNamed(AppRoutes.lowPerfo),
            ),
            const WeincodeSepareted(nSepareted: 0.5),
            WeincodeCircleAccionableCard(
              nameOfCardLabel: 'Screen with high performance',
              descriptionOfActionLabel: 'Screen with high performance',
              title: 'High Perfo',
              routeAssetImage: 'images/performance.png',
              actionCard: () =>
                  Navigator.of(context).pushNamed(AppRoutes.highPerfo),
            ),
            const WeincodeSepareted(nSepareted: 0.5),
            WeincodeCircleAccionableCard(
              nameOfCardLabel: 'show the network field example',
              descriptionOfActionLabel: 'show the network field example',
              title: 'Network',
              routeAssetImage: 'images/global.png',
              actionCard: () =>
                  Navigator.of(context).pushNamed(AppRoutes.networkExample),
            ),
            const WeincodeSepareted(nSepareted: 0.5),
            WeincodeCircleAccionableCard(
              nameOfCardLabel: 'show the poc performance example',
              descriptionOfActionLabel: 'show the poc performance example',
              title: 'POC Perfo',
              routeAssetImage: 'images/global.png',
              actionCard: () =>
                  Navigator.of(context).pushNamed(AppRoutes.pocPerfo),
            ),
          ],
        ),
      ),
    );
  }
}
