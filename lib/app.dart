import 'package:flutter/material.dart';
import 'package:flutter_performance/config/providers/pokemon_provider.dart';
import 'package:flutter_performance/config/routes/app_routes.dart';
import 'package:flutter_performance/domain/pokemon/domain/use_case/pokemon/pokemon_use_case.dart';
import 'package:flutter_performance/domain/pokemon/infraestructure/driven_adapter/api/pokemon_api/pokemon_api.dart';
import 'package:flutter_performance/ui/design_system/foundations/themes/weincode_themes.dart';
import 'package:flutter_performance/ui/pages/high_perfo.dart';
import 'package:flutter_performance/ui/pages/home.dart';
import 'package:flutter_performance/ui/pages/low_perfo.dart';
import 'package:flutter_performance/ui/pages/network_example.dart';
import 'package:flutter_performance/ui/pages/poc_perfo.dart';
import 'package:provider/provider.dart';

class PerfoExampleApp extends StatelessWidget {
  const PerfoExampleApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (context) =>
              PokemonProvider(pokemonUseCase: PokemonUseCase(PokemonApi())),
        ),
      ],
      child: MaterialApp(
        theme: ligthThemeWeincode,
        onGenerateRoute: (settings) {
          switch (settings.name) {
            case (AppRoutes.highPerfo):
              return MaterialPageRoute(
                builder: (context) => const HighPerfoPage(),
              );
            case (AppRoutes.lowPerfo):
              return MaterialPageRoute(
                builder: (context) => const LowPerfoPage(),
              );
            case (AppRoutes.networkExample):
              return MaterialPageRoute(
                builder: (context) => const NetworkExample(),
              );
            case (AppRoutes.pocPerfo):
              return MaterialPageRoute(builder: (context) => const PocPerfo());
            default:
              return MaterialPageRoute(builder: (context) => const HomePage());
          }
        },
      ),
    );
  }
}
