import 'package:flutter_test/flutter_test.dart';
import 'package:mydays/models/task.dart';

void main() {
  final date = DateTime(2026, 10, 28); // a Tuesday
  final nextWeek = DateTime(2026, 11, 4);
  const s1 = SubTask(id: 'sub1', title: '30 push ups');
  const s2 = SubTask(id: 'sub2', title: '150 jump rope');

  Task makeTask({RecurrenceType recurrence = RecurrenceType.none}) => Task(
        id: 'task1',
        title: 'Physical exercise',
        subtasks: const [s1, s2],
        scope: TaskScope.day,
        recurrence: recurrence,
        referenceDate: date,
        memberIds: const ['kidA', 'kidB'],
        completions: const {'kidA': false, 'kidB': false},
        createdAt: date,
      );

  test('non-recurring: one member ticking a subtask does NOT affect the other', () {
    var task = makeTask();
    // kidA completes sub1
    final key = task.subtaskKeyFor('sub1', date, 'kidA');
    task = task.copyWith(subtaskCompletions: {key: true});

    expect(task.isSubtaskDoneForDate('sub1', date, 'kidA'), isTrue);
    expect(task.isSubtaskDoneForDate('sub1', date, 'kidB'), isFalse); // not shared!
    expect(task.subtasksDoneCountForDate(date, 'kidA'), 1);
    expect(task.subtasksDoneCountForDate(date, 'kidB'), 0);
  });

  test('recurring: completion is isolated by member AND by date', () {
    var task = makeTask(recurrence: RecurrenceType.daily);
    final kAtoday = task.subtaskKeyFor('sub1', date, 'kidA');
    final kBnext = task.subtaskKeyFor('sub2', nextWeek, 'kidB');
    task = task.copyWith(subtaskCompletions: {kAtoday: true, kBnext: true});

    // kidA done today, kidB not
    expect(task.isSubtaskDoneForDate('sub1', date, 'kidA'), isTrue);
    expect(task.isSubtaskDoneForDate('sub1', date, 'kidB'), isFalse);
    // same member, different date = independent
    expect(task.isSubtaskDoneForDate('sub1', nextWeek, 'kidA'), isFalse);
    // kidB's next-week sub2 is its own thing
    expect(task.isSubtaskDoneForDate('sub2', nextWeek, 'kidB'), isTrue);
    expect(task.subtasksDoneCountForDate(nextWeek, 'kidB'), 1);
    expect(task.subtasksDoneCountForDate(date, 'kidB'), 0);
  });

  test('keys for different members are distinct', () {
    final task = makeTask();
    expect(task.subtaskKeyFor('sub1', date, 'kidA'),
        isNot(task.subtaskKeyFor('sub1', date, 'kidB')));
  });
}
