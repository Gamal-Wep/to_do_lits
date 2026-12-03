import 'package:flutter/material.dart';
import 'package:to_o_lit/model/task_model.dart';
import 'package:to_o_lit/services/task_services.dart';

class TaskProvider extends ChangeNotifier {
  Tasks? model;
  Future<void> getTaskes() async {
    model = await TaskServices.fetcData();
  }

  Future<void> addTask(String titel) async {
    await TaskServices.addTask(titel: titel);
    await TaskServices.fetcData();
  }

  Future<void> editeTask({required String titel, required int id}) async {
    await TaskServices.edetTask(id: id, titel: titel);
    await TaskServices.fetcData();
  }

  Future<void> deleteTask({required int id}) async {
    await TaskServices.deleteTask(id: id);

    await TaskServices.fetcData();
  }
}
