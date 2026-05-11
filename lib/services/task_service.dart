import 'package:cloud_firestore/cloud_firestore.dart';

import '../models/task_model.dart';

class TaskService {
  TaskService({FirebaseFirestore? firestore})
    : _firestore = firestore ?? FirebaseFirestore.instance;

  final FirebaseFirestore _firestore;

  CollectionReference<Map<String, dynamic>> _tasksCollection(String uid) {
    return _firestore.collection('users').doc(uid).collection('tasks');
  }

  Stream<List<TaskModel>> watchTasks(String uid) {
    return _tasksCollection(uid)
        .orderBy('date')
        .snapshots()
        .map((snapshot) => snapshot.docs.map(TaskModel.fromDocument).toList());
  }

  Future<void> addTask({
    required String uid,
    required String title,
    required String description,
    required DateTime date,
  }) async {
    final task = TaskModel(
      id: '',
      title: title,
      description: description,
      date: date,
      status: TaskStatus.pending,
    );

    await _tasksCollection(uid).add(<String, dynamic>{
      ...task.toFirestore(),
      'createdAt': FieldValue.serverTimestamp(),
      'updatedAt': FieldValue.serverTimestamp(),
    });
  }

  Future<void> updateTask({required String uid, required TaskModel task}) {
    return _tasksCollection(uid).doc(task.id).update(<String, dynamic>{
      ...task.toFirestore(),
      'updatedAt': FieldValue.serverTimestamp(),
    });
  }

  Future<void> updateTaskStatus({
    required String uid,
    required TaskModel task,
    required TaskStatus status,
  }) {
    return _tasksCollection(uid).doc(task.id).update(<String, dynamic>{
      'status': status.value,
      'updatedAt': FieldValue.serverTimestamp(),
    });
  }

  Future<void> deleteTask({required String uid, required String taskId}) {
    return _tasksCollection(uid).doc(taskId).delete();
  }
}
