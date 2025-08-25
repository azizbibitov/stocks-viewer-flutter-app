import '../constants/constants.dart';
import 'database_service.dart';

abstract class ISearchService {
  Future<List<String>> getSearchHistory();
  List<String> getPopularRequests();
  Future<void> addToSearchHistory(String query);
  Future<void> clearSearchHistory();
}

class SearchService implements ISearchService {
  final IDatabaseService _databaseService;

  SearchService({IDatabaseService? databaseService}) 
      : _databaseService = databaseService ?? DatabaseService();

  @override
  Future<List<String>> getSearchHistory() async {
    return await _databaseService.getSearchHistory();
  }

  @override
  List<String> getPopularRequests() {
    return AppConstants.popularRequests;
  }

  @override
  Future<void> addToSearchHistory(String query) async {
    await _databaseService.addToSearchHistory(query);
  }

  @override
  Future<void> clearSearchHistory() async {
    await _databaseService.clearSearchHistory();
  }
} 