import 'package:flutter/material.dart';
import 'package:flutter_performance/config/providers/pokemon_provider.dart';
import 'package:flutter_performance/domain/pokemon/domain/models/pokemon/pokemon.dart';
import 'package:flutter_performance/ui/design_system/atoms/weincode_separeted.dart';

import 'package:provider/provider.dart';

class NetworkExample extends StatelessWidget {
  const NetworkExample({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final providerPokemons = Provider.of<PokemonProvider>(context);
    return Scaffold(
      appBar: AppBar(title: const Text('Pokemon APP')),
      body: Center(
        child: Column(
          children: [
            Text(
              'Some Pokemons Names:',
              style: Theme.of(context).textTheme.displayMedium,
            ),

            const WeincodeSepareted(nSepareted: 0.5),
            FutureBuilder<List<PokeDetail>>(
              future: providerPokemons.pokemonUseCase.getAllPokemons(),
              builder: (context, snapshot) {
                if (snapshot.hasData) {
                  return Container(
                    decoration: const BoxDecoration(color: Colors.amber),
                    height: 350,
                    child: ListView.separated(
                      separatorBuilder: (context, index) =>
                          const WeincodeSepareted(nSepareted: 0.2),
                      itemCount: snapshot.data!.length,
                      itemBuilder: ((context, index) {
                        PokeDetail pokeDetail = snapshot.data![index];
                        return Text(
                          pokeDetail.name,
                          style: Theme.of(context).textTheme.headlineSmall,
                          textAlign: TextAlign.center,
                        );
                      }),
                    ),
                  );
                } else if (snapshot.hasError) {
                  return Text('${snapshot.hasError}');
                }
                return const Center(
                  child: SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
