import 'dart:convert';

import 'package:http/http.dart' as http;
import '../models/user.dart';
import '../config/api_config.dart';


class UserService {
  Future<List<User>> getUsers({
    required int page,
    int perPage = 8
  }) async {
    final response = await http.get(
      Uri.parse('${ApiConfig.baseUrl}/api/users?page=$page&per_page=$perPage')
    );

    if (response.statusCode == 200) {
      final Map<String, dynamic> jsonData = jsonDecode(response.body);

      final List<dynamic> userList = jsonData['data'];

      return userList.map((user) {
        return User.fromJson(user);
      }).toList();
    
    } else {
      throw Exception('Failed to load users');
    } 
  }
}