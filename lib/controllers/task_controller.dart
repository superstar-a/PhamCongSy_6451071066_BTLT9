import '../models/task_model.dart';
import '../repositories/task_repository.dart';

class TaskController {
  final TaskRepository _repository = TaskRepository();

  Stream<List<TaskModel>> get taskStream => _repository.getTasks();

  Future<void> addTask(String title) => _repository.addTask(title);

  Future<void> toggleDone(String id, bool current) =>
      _repository.toggleDone(id, current);

  Future<void> deleteTask(String id) => _repository.deleteTask(id);
}
