import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:task_manager/models/quote_model.dart';
import 'package:task_manager/models/task_model.dart';

void main() {
  test('TaskModel serializes required Firestore fields', () {
    final dueDate = DateTime.utc(2026, 5, 9);
    final task = TaskModel(
      id: 'task-1',
      title: '  Submit assignment  ',
      description: '  Record demo video  ',
      date: dueDate,
      status: TaskStatus.pending,
    );

    final firestoreMap = task.toFirestore();

    expect(firestoreMap['title'], 'Submit assignment');
    expect(firestoreMap['description'], 'Record demo video');
    expect(firestoreMap['status'], 'pending');
    expect(firestoreMap['date'], isA<Timestamp>());
  });

  test('QuoteModel uses a fallback author when the API omits it', () {
    final quote = QuoteModel.fromJson(<String, dynamic>{
      'content': 'Start where you are.',
    });

    expect(quote.content, 'Start where you are.');
    expect(quote.author, 'Unknown');
  });
}
