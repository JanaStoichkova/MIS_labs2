import 'package:flutter/material.dart';
import '../models/meal.dart';
import '../models/meal_details.dart';
import '../services/api_service.dart';
import '../services/favorites_service.dart';
import '../widgets/meal_card.dart';
import 'meal_detail_screen.dart';

class FavoritesScreen extends StatefulWidget {
  const FavoritesScreen({Key? key}) : super(key: key);

  @override
  State<FavoritesScreen> createState() => _FavoritesScreenState();
}

class _FavoritesScreenState extends State<FavoritesScreen> {
  List<MealDetail> _favoriteMeals = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadFavorites();
  }

  Future<void> _loadFavorites() async {
    try {
      setState(() => _isLoading = true);
      final favoriteIds = await FavoritesService.getFavorites();

      final List<MealDetail> meals = [];
      for (final String id in favoriteIds) {
        try {
          final meal = await ApiService.fetchMealDetail(id);
          meals.add(meal);
        } catch (e) {
          // keep your behavior
          // ignore: avoid_print
          print('Error loading meal $id: $e');
        }
      }

      setState(() {
        _favoriteMeals = meals;
        _isLoading = false;
      });
    } catch (e) {
      setState(() => _isLoading = false);
      _showError('Failed to load favorites: $e');
    }
  }

  void _showError(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  Future<void> _removeFavorite(String mealId) async {
    await FavoritesService.removeFavorite(mealId);
    _loadFavorites();
    _showError('Removed from favorites');
  }

  @override
  Widget build(BuildContext context) {
    const bg = Color(0xFF0F0F0F);
    const panel = Color(0xFF141414);
    const accent = Colors.greenAccent;

    return Scaffold(
      backgroundColor: bg,
      appBar: AppBar(
        backgroundColor: panel,
        elevation: 0,
        title: const Text(
          'My Favorites',
          style: TextStyle(color: Colors.white),
        ),
        iconTheme: const IconThemeData(color: accent),
      ),
      body: _isLoading
          ? const Center(
        child: CircularProgressIndicator(
          valueColor: AlwaysStoppedAnimation<Color>(accent),
        ),
      )
          : _favoriteMeals.isEmpty
          ? Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: const [
            Icon(
              Icons.favorite_border,
              size: 80,
              color: accent,
            ),
            SizedBox(height: 16),
            Text(
              'No favorites yet!',
              style: TextStyle(
                fontSize: 20,
                color: Colors.white,
                fontWeight: FontWeight.w600,
              ),
            ),
            SizedBox(height: 8),
            Text(
              'Start adding your favorite recipes',
              style: TextStyle(
                fontSize: 14,
                color: Colors.white70,
              ),
            ),
          ],
        ),
      )
          : GridView.builder(
        padding: const EdgeInsets.all(16),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          childAspectRatio: 0.85,
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,
        ),
        itemCount: _favoriteMeals.length,
        itemBuilder: (context, index) {
          final meal = _favoriteMeals[index];

          return Stack(
            children: [
              MealCard(
                meal: Meal(
                  id: meal.id,
                  name: meal.name,
                  thumbnail: meal.thumbnail,
                ),
                onTap: () async {
                  await Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => MealDetailScreen(mealId: meal.id),
                    ),
                  );
                  _loadFavorites();
                },
                showFavoriteButton: false,
              ),
              Positioned(
                top: 8,
                right: 8,
                child: CircleAvatar(
                  backgroundColor: panel,
                  radius: 18,
                  child: IconButton(
                    icon: const Icon(
                      Icons.favorite,
                      color: accent,
                      size: 18,
                    ),
                    padding: EdgeInsets.zero,
                    onPressed: () => _removeFavorite(meal.id),
                    tooltip: 'Remove',
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
