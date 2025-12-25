import 'package:flutter/material.dart';
import '../models/product.dart';
import '../services/db_service.dart';
import '../widgets/product_tile.dart';
import '../utils/log.dart';
import 'product_page.dart';

class FavoritesPage extends StatefulWidget {
  const FavoritesPage({Key? key}) : super(key: key);

  @override
  State<FavoritesPage> createState() => _FavoritesPageState();
}

class _FavoritesPageState extends State<FavoritesPage> {
  final DatabaseService _dbService = DatabaseService();
  List<Product> _favorites = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadFavorites();
    Log.add('Ouverture page Favoris');
  }

  Future<void> _loadFavorites() async {
    setState(() => _isLoading = true);
    final favorites = await _dbService.getFavorites();
    setState(() {
      _favorites = favorites;
      _isLoading = false;
    });
  }

  Future<void> _removeFavorite(String id) async {
    await _dbService.removeFavorite(id);
    _loadFavorites();
    Log.add('Produit retiré des favoris');
    if (mounted) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Retiré des favoris')));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Mes Favoris'),
        actions: [
          if (_favorites.isNotEmpty)
            IconButton(
              icon: Icon(Icons.delete_sweep),
              onPressed: () async {
                await _dbService.clearFavorites();
                _loadFavorites();
                Log.add('Tous les favoris supprimés');
              },
            ),
        ],
      ),
      body: _isLoading
          ? Center(child: CircularProgressIndicator())
          : _favorites.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.favorite_border,
                    size: 100,
                    color: Colors.grey[300],
                  ),
                  SizedBox(height: 16),
                  Text(
                    'Aucun favori',
                    style: TextStyle(fontSize: 20, color: Colors.grey[600]),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Ajoutez des produits à vos favoris',
                    style: TextStyle(color: Colors.grey[500]),
                  ),
                ],
              ),
            )
          : RefreshIndicator(
              onRefresh: _loadFavorites,
              child: ListView.builder(
                padding: EdgeInsets.symmetric(vertical: 8),
                itemCount: _favorites.length,
                itemBuilder: (context, index) {
                  final product = _favorites[index];
                  return ProductTile(
                    product: product,
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => ProductPage(
                            product: product,
                            onAddToCart: (_) {},
                          ),
                        ),
                      );
                    },
                    onDelete: () => _removeFavorite(product.id),
                  );
                },
              ),
            ),
    );
  }
}
