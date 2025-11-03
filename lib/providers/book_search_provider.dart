import 'package:flutter/material.dart';
import '../models/book_model.dart';
import '../services/api_service.dart';

enum SearchState { initial, loading, success, error }

class BookSearchProvider with ChangeNotifier {
  final ApiService _apiService = ApiService();

  List<Book> _books = [];
  SearchState _state = SearchState.initial;
  String _errorMessage = '';

  List<Book> get books => _books;
  SearchState get state => _state;
  String get errorMessage => _errorMessage;

  Future<void> searchBooks(String query) async {
    _state = SearchState.loading;
    _errorMessage = '';
    notifyListeners();

    try {
      _books = await _apiService.searchBooks(query);
      
      if (_books.isEmpty) {
        _errorMessage = 'Nenhum livro encontrado para "$query".';
        _state = SearchState.error;
      } else {
        _state = SearchState.success;
      }
      
    } catch (e) {
      _books = [];
      _errorMessage = e.toString().replaceAll('Exception: ', '');
      _state = SearchState.error;
    }

    notifyListeners();
  }

  void clearSearch() {
    _books = [];
    _errorMessage = '';
    _state = SearchState.initial;
    notifyListeners();
  }
}