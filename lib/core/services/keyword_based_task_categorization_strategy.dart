import 'package:smart_task_manager/core/services/task_categorization_strategy.dart';

class KeywordBasedTaskCategorizationStrategy
    implements TaskCategorizationStrategy {
  final Map<String, String> keywordMap = {
    'meeting': 'Work',
    'call': 'Work',
    'buy': 'Personal',
    'groceries': 'Personal',
    'shopping': 'Personal',
  };

  @override
  Future<String> categorize(String taskDescription) async {
    for (var keyword in keywordMap.keys) {
      if (taskDescription.toLowerCase().contains(keyword)) {
        return keywordMap[keyword]!;
      }
    }
    return 'General'; // Default category
  }
}
