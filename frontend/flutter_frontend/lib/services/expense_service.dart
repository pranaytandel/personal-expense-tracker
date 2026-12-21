import 'dart:ffi';

import 'package:dio/dio.dart';
import 'package:flutter_frontend/models/expnse_model.dart';

class ExpenseService {
  final Dio _dio = Dio(
    BaseOptions(
      // baseUrl: 'http://10.0.2.2:8000/api/',
      baseUrl: 'http://192.168.0.103:8000/api/',
      headers: {'Content-Type': 'application/json'},
    ),
  );

  // Get Method
  Future<List<Expense>> getExpenses() async {
    try {
      final response = await _dio.get('expenses/');

      return (response.data as List)
          .map((json) => Expense.fromJson(json))
          .toList();
    } catch (e) {
      throw Exception('Feild to fetch expenses $e');
    }
  }

  // POst Method
  Future<void> addExpenses({
    required String title,
    required double amount,
    required String Category,
    required String date,
    String? description,
  }) async {
    try {
      await _dio.post(
        'expenses/',
        data: {
          'title': title,
          'amount': amount,
          'category': Category,
          'date': date,
          'description': description,
        },
      );
    } catch (e) {
      throw Exception('Failed to add expenses : $e');
    }
  }

  //Patch Method
  Future<void> UpdeateExpeneses({
    required int id,
    required String title,
    required double amount,
    required String category,
    required String date,
    String? description,
  }) async {
    try {
      await _dio.patch(
        'expenses/$id/',
        data: {
          'title': title,
          'amount': amount,
          'category': category,
          'date': date,
          'description': description,
        },
      );
    } catch (e) {
      throw Exception('Faild to update Expenses : $e');
    }
  }

  // delete method
  Future<void> DeleteExpenses({required int id}) async {
    try {
      await _dio.delete('expenses/$id/');
    } catch (e) {
      throw Exception('Field to Delete Data');
    }
  }
}
