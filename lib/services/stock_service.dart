import '../models/models.dart';
import '../constants/constants.dart';
import 'api_service.dart';
import 'database_service.dart';

abstract class IStockService {
  Future<List<Stock>> getAllStocks();
  Future<List<Stock>> getFavoriteStocks();
  List<Stock> searchStocks(String query);
  List<Stock> searchFavorites(String query);
  Future<void> toggleFavorite(String symbol);
  Stock? getStockBySymbol(String symbol);
  Future<void> refreshStocks();
  Future<bool> isFavorite(String symbol);
}

class StockService implements IStockService {
  final List<Stock> _stocks = [];
  final IApiService _apiService;
  final IDatabaseService _databaseService;
  bool _isLoading = false;

  StockService({
    IApiService? apiService,
    IDatabaseService? databaseService,
  }) : _apiService = apiService ?? ApiService(),
       _databaseService = databaseService ?? DatabaseService();

  @override
  Future<List<Stock>> getAllStocks() async {
    if (_stocks.isEmpty && !_isLoading) {
      await refreshStocks();
    }
    return List.unmodifiable(_stocks);
  }

  @override
  Future<List<Stock>> getFavoriteStocks() async {
    final favoriteSymbols = await _databaseService.getFavoriteSymbols();
    final favoriteStocks = _stocks.where((stock) => favoriteSymbols.contains(stock.symbol)).toList();
    
    // Ensure all favorite stocks have isFavorite = true
    for (final stock in favoriteStocks) {
      stock.isFavorite = true;
    }
    
    return favoriteStocks;
  }

  @override
  List<Stock> searchStocks(String query) {
    if (query.isEmpty) return _stocks;
    
    final lowercaseQuery = query.toLowerCase();
    return _stocks.where((stock) {
      return stock.symbol.toLowerCase().contains(lowercaseQuery) ||
             stock.name.toLowerCase().contains(lowercaseQuery);
    }).toList();
  }

  @override
  List<Stock> searchFavorites(String query) {
    if (query.isEmpty) return [];
    
    final lowercaseQuery = query.toLowerCase();
    return _stocks.where((stock) {
      return stock.isFavorite &&
             (stock.symbol.toLowerCase().contains(lowercaseQuery) ||
              stock.name.toLowerCase().contains(lowercaseQuery));
    }).toList();
  }

  @override
  Future<void> toggleFavorite(String symbol) async {
    await _databaseService.toggleFavorite(symbol);
    
    // Update the in-memory stock object
    final stockIndex = _stocks.indexWhere((stock) => stock.symbol == symbol);
    if (stockIndex != -1) {
      _stocks[stockIndex].isFavorite = await _databaseService.isFavorite(symbol);
    }
  }

  @override
  Stock? getStockBySymbol(String symbol) {
    try {
      return _stocks.firstWhere((stock) => stock.symbol == symbol);
    } catch (e) {
      return null;
    }
  }

  @override
  Future<bool> isFavorite(String symbol) async {
    return await _databaseService.isFavorite(symbol);
  }

  @override
  Future<void> refreshStocks() async {
    if (_isLoading) return;
    
    _isLoading = true;
    try {
      final apiStocks = await _apiService.fetchStocks();
      
      // Update favorite status from database
      for (final stock in apiStocks) {
        stock.isFavorite = await _databaseService.isFavorite(stock.symbol);
      }
      
      _stocks.clear();
      _stocks.addAll(apiStocks);
    } catch (e) {
      // If API fails, use fallback data
      final fallbackStocks = <Stock>[];
      for (final stockData in AppConstants.fallbackStockItems) {
        final stock = Stock(
          symbol: stockData.symbol,
          name: stockData.name,
          price: stockData.price,
          change: stockData.change,
          changePercent: stockData.changePercent,
          logo: stockData.logo,
        );
        stock.isFavorite = await _databaseService.isFavorite(stock.symbol);
        fallbackStocks.add(stock);
      }
      
      _stocks.clear();
      _stocks.addAll(fallbackStocks);
    } finally {
      _isLoading = false;
    }
  }

  bool get isLoading => _isLoading;
} 