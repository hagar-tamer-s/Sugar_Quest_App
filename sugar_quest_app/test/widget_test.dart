import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sugar_quest_app/features/parent/presentation/screens/medicine_reminders_screen.dart';

void main() {
  testWidgets(
    'a reminder cannot be saved until a parent or caregiver confirms it',
    (tester) async {
      final store = _MemoryReminderStore();
      await tester.pumpWidget(
        MaterialApp(
          home: MedicineRemindersScreen(
            store: store,
            clock: () => DateTime(2026, 11, 28, 8),
          ),
        ),
      );
      await tester.pumpAndSettle();

      await tester.ensureVisible(find.byKey(const Key('add-reminder')));
      await tester.tap(find.byKey(const Key('add-reminder')));
      await tester.pumpAndSettle();

      final saveButton = find.byKey(const Key('save-reminder'));
      expect(tester.widget<FilledButton>(saveButton).onPressed, isNull);

      await tester.enterText(
        find.byKey(const Key('medicine-name')),
        'Medicine A',
      );
      await tester.pump();
      expect(tester.widget<FilledButton>(saveButton).onPressed, isNull);

      await tester.tap(find.byType(Checkbox));
      await tester.pump();
      expect(tester.widget<FilledButton>(saveButton).onPressed, isNotNull);

      await tester.tap(saveButton);
      await tester.pumpAndSettle();

      expect(find.text('Medicine A'), findsOneWidget);
      expect(store.reminders, hasLength(1));
      expect(store.reminders.single.medicineName, 'Medicine A');
    },
  );

  testWidgets('a due reminder prompts a child to check in with a caregiver',
      (tester) async {
    final reminder = MedicineReminder(
      id: 'morning',
      medicineName: 'Medicine B',
      hour: 8,
      minute: 30,
    );
    await tester.pumpWidget(
      MaterialApp(
        home: MedicineRemindersScreen(
          store: _MemoryReminderStore([reminder]),
          clock: () => DateTime(2026, 11, 28, 8, 30),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text("It's time to check in!"), findsOneWidget);
    expect(
      find.text(
        'Please ask a parent or caregiver about your scheduled medicine.',
      ),
      findsOneWidget,
    );
    expect(find.textContaining('mg'), findsNothing);
    expect(find.textContaining('dose'), findsNothing);
    expect(find.textContaining('taken'), findsNothing);
  });
}

class _MemoryReminderStore implements MedicineReminderStore {
  _MemoryReminderStore([List<MedicineReminder> reminders = const []])
      : reminders = [...reminders];

  List<MedicineReminder> reminders;

  @override
  Future<List<MedicineReminder>> load() async => [...reminders];

  @override
  Future<void> save(List<MedicineReminder> reminders) async {
    this.reminders = [...reminders];
  }
}
