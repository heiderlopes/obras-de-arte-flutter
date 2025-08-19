import 'package:flutter/material.dart';
import 'package:obras_de_arte/data/artwork_repository.dart';
import 'package:obras_de_arte/data/favorites_repository.dart';
import 'package:obras_de_arte/data/models/artwork.dart';
import 'package:obras_de_arte/routes.dart';
import 'package:obras_de_arte/widget/artwork_list_item.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    final repository = ArtworkRepository();
    final favoritesRepository = FavoritesRepository();
    return Scaffold(
      appBar: AppBar(title: const Text("Obras de Arte")),
      body: FutureBuilder<List<dynamic>>(
        future: Future.wait([
          repository.fetchArtworks(),
          favoritesRepository.loadFavorites(),
        ]),
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return const Center(child: Text('Erro ao carregar obras'));
          }

          final artworks = snapshot.data![0] as List<Artwork>;
          final favorites = snapshot.data![1] as List<Artwork>;

          if (artworks.isEmpty) {
            return const Center(child: Text('Nenhuma obra encontrada'));
          }

          return ListView.builder(
            itemCount: artworks.length,
            itemBuilder: (context, index) {
              final art = artworks[index];
              final isFavorite = favorites.contains(art);
              return GestureDetector(
                onTap: () {
                  Navigator.pushNamed(
                    context,
                    Routes.details,
                    arguments: ArtworkDetailScreenArguments(art),
                  );
                },
                child: ArtworkListItem(
                  artwork: art,
                  isFavorite: isFavorite,
                  onFavoriteToggle: () async {
                    await favoritesRepository.toggleFavorite(art);
                    setState(() {});
                  },
                ),
              );
            },
          );
        },
      ),
    );
  }
}
