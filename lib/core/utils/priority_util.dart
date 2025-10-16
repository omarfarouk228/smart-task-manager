import 'package:smart_task_manager/domain/entities/task.dart';

class PriorityUtil {
  static Priority getPriority(DateTime dueDate) {
    final now = DateTime.now();
    final difference = dueDate.difference(now);

    if (difference.inHours < 24) {
      return Priority.high;
    } else if (difference.inDays < 3) {
      return Priority.medium;
    } else {
      return Priority.low;
    }
  }
}
