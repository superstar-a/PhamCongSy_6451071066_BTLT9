import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/task_model.dart';

class TaskRepository {
  final CollectionReference _col =
      FirebaseFirestore.instance.collection('tasks');

  Stream<List<TaskModel>> getTasks() {
    return _col
        .orderBy('createdAt', descending: false)
        .snapshots()
        .map((snap) => snap.docs.map(TaskModel.fromDoc).toList());
  }

  Future<void> addTask(String title) async {
    await _col.add({
      'title': title,
      'isDone': false,
      'createdAt': FieldValue.serverTimestamp(),
    });
  }

  Future<void> toggleDone(String id, bool current) async {
    await _col.doc(id).update({'isDone': !current});
  }

  Future<void> deleteTask(String id) async {
    await _col.doc(id).delete();
  }
}
