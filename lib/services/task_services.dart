import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:to_o_lit/model/task_model.dart';

class TaskServices {
  static Dio dio = Dio();
  static Future<Tasks> fetcData() async {
    try {
      Response response = await dio.get(
        'https://mytodoapi.runasp.net/api/TodoItems/',
      );
      return Tasks.fromJson(response.data);
    } on DioException catch (dioError) {
      throw Exception('dio error in get data is ::: ${dioError.toString()}');
    } catch (other) {
      throw Exception('other errors in get data is ::: ${other.toString()}');
    }
  }

  static Future<void> addTask({required String titel}) async {
    try {
      await dio.post(
        'https://mytodoapi.runasp.net/api/TodoItems/',
        data: {'title': titel},
      );
    } on DioException catch (dioError) {
      throw Exception(
        'dio error in adding a task is :: ${dioError.toString()}',
      );
    } catch (other) {
      throw Exception('other error:::${other.toString()}');
    }
  }

  static Future<void> deleteTask({required int id}) async {
    try {
      await dio.delete('https://mytodoapi.runasp.net/api/TodoItems/$id');
    } on DioException catch (dioError) {
      throw Exception(
        'dio error in deleting a task is :: ${dioError.toString()}',
      );
    } catch (other) {
      throw Exception('other error:::${other.toString()}');
    }
  }

  static Future<void> edetTask({required int id, required String titel}) async {
    try {
      await dio.put(
        'https://mytodoapi.runasp.net/api/TodoItems/$id',
        data: {'title': titel},
      );
    } on DioException catch (dioError) {
      throw Exception(
        'dio error in edting a task is :: ${dioError.toString()}',
      );
    } catch (other) {
      throw Exception('other error:::${other.toString()}');
    }
  }
}
