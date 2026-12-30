import 'package:flutter/foundation.dart';

import '../models/user.dart';
import '../services/user_service.dart';

class UserProvider extends ChangeNotifier {
  UserProvider({UserService? userService})
      : _userService = userService ?? UserService();

  final UserService _userService;
  final List<User> _users = [];
  final int _perPage = 10;

  User? _selectedUser;
  String? _error;
  int _currentPage = 1;
  bool _isLoading = false;
  bool _isLoadingMore = false;
  bool _hasMore = true;
  bool _disposed = false;

  List<User> get users => List.unmodifiable(_users);
  User? get selectedUser => _selectedUser;
  String? get error => _error;
  bool get isLoading => _isLoading;
  bool get isLoadingMore => _isLoadingMore;
  bool get hasMore => _hasMore;

  Future<void> loadUsers() async {
    if (_isLoading || _isLoadingMore || !_hasMore || _disposed) return;

    final requestedPage = _currentPage;
    if (requestedPage == 1) {
      _isLoading = true;
    } else {
      _isLoadingMore = true;
    }
    _error = null;
    notifyListeners();

    try {
      final newUsers = await _userService.getUsers(
        page: requestedPage,
        perPage: _perPage,
      );
      if (_disposed) return;

      _users.addAll(newUsers);
      if (newUsers.isEmpty || newUsers.length < _perPage) {
        _hasMore = false;
      } else {
        _currentPage++;
      }
    } catch (error) {
      if (_disposed) return;
      _error = error.toString();
    } finally {
      if (!_disposed) {
        _isLoading = false;
        _isLoadingMore = false;
        notifyListeners();
      }
    }
  }

  void selectUser(User user) {
    _selectedUser = user;
    notifyListeners();
  }

  @override
  void dispose() {
    _disposed = true;
    super.dispose();
  }
}
