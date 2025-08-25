import 'package:flutter/material.dart';
import '../models/models.dart';
import '../services/services.dart';
import '../widgets/widgets.dart';

class StocksViewerScreen extends StatefulWidget {
  const StocksViewerScreen({super.key});

  @override
  State<StocksViewerScreen> createState() => _StocksViewerScreenState();
}

class _StocksViewerScreenState extends State<StocksViewerScreen> 
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  late ScrollController _scrollController;
  late TextEditingController _searchController;
  late FocusNode _searchFocusNode;
  
  late final IStockService _stockService;
  late final ISearchService _searchService;
  
  int _selectedTabIndex = 0;
  String _searchQuery = '';
  List<Stock> _stocks = [];
  List<Stock> _favoriteStocks = [];
  List<String> _searchHistory = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _initializeServices();
    _initializeControllers();
    _setupListeners();
    _loadData();
  }

  void _initializeServices() {
    _stockService = StockService();
    _searchService = SearchService();
  }

  void _initializeControllers() {
    _tabController = TabController(length: 2, vsync: this);
    _scrollController = ScrollController();
    _searchController = TextEditingController();
    _searchFocusNode = FocusNode();
  }

  void _setupListeners() {
    _tabController.addListener(_onTabChanged);
    _scrollController.addListener(_onScrollChanged);
  }

  void _onTabChanged() {
    if (mounted) {
      setState(() {
        _selectedTabIndex = _tabController.index;
      });
    }
  }

  void _onScrollChanged() {
    if (mounted) {
      setState(() {});
    }
  }

  Future<void> _loadData() async {
    try {
      final stocks = await _stockService.getAllStocks();
      final favoriteStocks = await _stockService.getFavoriteStocks();
      final searchHistory = await _searchService.getSearchHistory();
      
      if (mounted) {
        setState(() {
          _stocks = stocks;
          _favoriteStocks = favoriteStocks;
          _searchHistory = searchHistory;
          _isLoading = false;
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Failed to load data: $e')),
        );
      }
    }
  }

  Future<void> _refreshData() async {
    setState(() {
      _isLoading = true;
    });
    await _loadData();
  }

  @override
  void dispose() {
    _tabController.dispose();
    _scrollController.dispose();
    _searchController.dispose();
    _searchFocusNode.dispose();
    super.dispose();
  }

  Future<void> _toggleFavorite(String symbol) async {
    // Find the stock in the main list
    final stockIndex = _stocks.indexWhere((stock) => stock.symbol == symbol);
    if (stockIndex == -1) return;
    
    final stock = _stocks[stockIndex];
    final wasFavorite = stock.isFavorite;
    
    // Update UI immediately for better responsiveness
    setState(() {
      // Toggle the favorite status
      stock.toggleFavorite();
      
      // Handle favorites list
      if (stock.isFavorite) {
        // Add to favorites if not already there
        if (!_favoriteStocks.any((s) => s.symbol == symbol)) {
          _favoriteStocks.add(stock);
        }
      } else {
        // Remove from favorites
        _favoriteStocks.removeWhere((s) => s.symbol == symbol);
      }
    });
    
    // Sync with database
    await _stockService.toggleFavorite(symbol);
  }

  Future<void> _addToSearchHistory(String query) async {
    if (query.isNotEmpty) {
      await _searchService.addToSearchHistory(query);
      // Refresh search history
      final searchHistory = await _searchService.getSearchHistory();
      if (mounted) {
        setState(() {
          _searchHistory = searchHistory;
        });
      }
    }
  }

  Future<void> _clearSearchHistory() async {
    await _searchService.clearSearchHistory();
    if (mounted) {
      setState(() {
        _searchHistory = [];
      });
    }
  }

  void _selectSearchSuggestion(String suggestion) {
    setState(() {
      _searchController.text = suggestion;
      _searchQuery = suggestion;
    });
    _addToSearchHistory(suggestion);
  }

  void _clearSearch() {
    setState(() {
      _searchController.clear();
      _searchQuery = '';
      _searchFocusNode.unfocus();
    });
  }

  int _findOriginalIndex(String symbol) {
    return _stocks.indexWhere((stock) => stock.symbol == symbol);
  }

  List<Stock> get _filteredStocks => _stockService.searchStocks(_searchQuery);
  List<Stock> get _filteredFavorites {
    if (_searchQuery.isEmpty) {
      return _favoriteStocks;
    }
    return _stockService.searchFavorites(_searchQuery);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          SearchBarWidget(
            controller: _searchController,
            focusNode: _searchFocusNode,
            searchQuery: _searchQuery,
            onChanged: (value) => setState(() => _searchQuery = value),
            onSubmitted: _addToSearchHistory,
            onClear: _clearSearch,
          ),
          TabNavigationWidget(
            selectedTabIndex: _selectedTabIndex,
            onTabSelected: (index) {
              setState(() => _selectedTabIndex = index);
              _tabController.animateTo(index);
            },
          ),
          Expanded(
            child: _buildContent(),
          ),
        ],
      ),
    );
  }

  Widget _buildContent() {
    if (_isLoading) {
      return const Center(
        child: CircularProgressIndicator(),
      );
    }

    if (_searchFocusNode.hasFocus && _searchQuery.isEmpty) {
      return SearchSuggestionsWidget(
        popularRequests: _searchService.getPopularRequests(),
        searchHistory: _searchHistory,
        onSuggestionSelected: _selectSearchSuggestion,
        onClearHistory: _clearSearchHistory,
      );
    }
    
    return RefreshIndicator(
      onRefresh: _refreshData,
      child: TabBarView(
        controller: _tabController,
        children: [
          StocksListWidget(
            items: _filteredStocks,
            onFavoriteToggle: _toggleFavorite,
            findOriginalIndex: _findOriginalIndex,
          ),
          StocksListWidget(
            items: _filteredFavorites,
            onFavoriteToggle: _toggleFavorite,
            findOriginalIndex: _findOriginalIndex,
          ),
        ],
      ),
    );
  }
} 