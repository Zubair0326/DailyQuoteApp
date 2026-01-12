import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:quoteapp/services/quote_services.dart';
import '../models/quote.dart';


class QuoteController extends GetxController {
  final QuoteService _quoteService = QuoteService();
  final GetStorage _storage = GetStorage();
  
  // Observables
  final Rx<Quote?> currentQuote = Rx<Quote?>(null);
  final RxList<Quote> favoriteQuotes = <Quote>[].obs;
  final RxBool isLoading = false.obs;
  final RxString errorMessage = ''.obs;
  final RxInt selectedIndex = 0.obs;

  @override
  void onInit() {
    super.onInit();
    loadFavorites();
    fetchRandomQuote();
  }

  // Fetch a random quote from API
  Future<void> fetchRandomQuote() async {
    try {
      isLoading.value = true;
      errorMessage.value = '';
      
      final quote = await _quoteService.getRandomQuote();
      
      // Check if this quote is in favorites
      final favIndex = favoriteQuotes.indexWhere((q) => q.id == quote.id);
      if (favIndex != -1) {
        quote.isFavorite = true;
      }
      
      currentQuote.value = quote;
    } catch (e) {
      errorMessage.value = 'Failed to load quote. Please try again.';
    } finally {
      isLoading.value = false;
    }
  }

  // Toggle favorite status
  void toggleFavorite(Quote quote) {
    final index = favoriteQuotes.indexWhere((q) => q.id == quote.id);
    
    if (index != -1) {
      // Remove from favorites
      favoriteQuotes.removeAt(index);
      quote.isFavorite = false;
      
      // Update current quote if it's the same
      if (currentQuote.value?.id == quote.id) {
        currentQuote.value = quote.copyWith(isFavorite: false);
      }
    } else {
      // Add to favorites
      quote.isFavorite = true;
      favoriteQuotes.add(quote);
      
      // Update current quote if it's the same
      if (currentQuote.value?.id == quote.id) {
        currentQuote.value = quote.copyWith(isFavorite: true);
      }
    }
    
    saveFavorites();
  }

  // Check if a quote is favorited
  bool isFavorited(String quoteId) {
    return favoriteQuotes.any((q) => q.id == quoteId);
  }

  // Save favorites to local storage
  void saveFavorites() {
    final favoritesJson = favoriteQuotes.map((q) => q.toJson()).toList();
    _storage.write('favorites', favoritesJson);
  }

  // Load favorites from local storage
  void loadFavorites() {
    final favoritesJson = _storage.read<List>('favorites');
    if (favoritesJson != null) {
      favoriteQuotes.value = favoritesJson
          .map((json) => Quote.fromStorage(json as Map<String, dynamic>))
          .toList();
    }
  }

  // Remove a specific favorite
  void removeFavorite(Quote quote) {
    favoriteQuotes.removeWhere((q) => q.id == quote.id);
    
    // Update current quote if it's the same
    if (currentQuote.value?.id == quote.id) {
      currentQuote.value = currentQuote.value?.copyWith(isFavorite: false);
    }
    
    saveFavorites();
  }

  // Clear all favorites
  void clearAllFavorites() {
    favoriteQuotes.clear();
    if (currentQuote.value != null) {
      currentQuote.value = currentQuote.value?.copyWith(isFavorite: false);
    }
    saveFavorites();
  }

  // Change selected tab
  void changeTab(int index) {
    selectedIndex.value = index;
  }
}