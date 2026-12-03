import 'dart:async';
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class MedicineReminder {
  const MedicineReminder({
    required this.id,
    required this.medicineName,
    required this.hour,
    required this.minute,
  });

  factory MedicineReminder.fromJson(String encoded) {
    final json = jsonDecode(encoded) as Map<String, dynamic>;
    return MedicineReminder(
      id: json['id'] as String,
      medicineName: json['medicineName'] as String,
      hour: json['hour'] as int,
      minute: json['minute'] as int,
    );
  }

  final String id;
  final String medicineName;
  final int hour;
  final int minute;

  TimeOfDay get time => TimeOfDay(hour: hour, minute: minute);

  bool isDueAt(DateTime now) => hour == now.hour && minute == now.minute;

  String toJson() => jsonEncode({
        'id': id,
        'medicineName': medicineName,
        'hour': hour,
        'minute': minute,
      });
}

abstract class MedicineReminderStore {
  Future<List<MedicineReminder>> load();
  Future<void> save(List<MedicineReminder> reminders);
}

class SharedPreferencesMedicineReminderStore implements MedicineReminderStore {
  const SharedPreferencesMedicineReminderStore();

  static const _storageKey = 'parent_approved_medicine_reminders_v1';

  @override
  Future<List<MedicineReminder>> load() async {
    final preferences = await SharedPreferences.getInstance();
    final encoded = preferences.getStringList(_storageKey) ?? const [];
    return encoded.map(MedicineReminder.fromJson).toList();
  }

  @override
  Future<void> save(List<MedicineReminder> reminders) async {
    final preferences = await SharedPreferences.getInstance();
    final saved = await preferences.setStringList(
      _storageKey,
      reminders.map((reminder) => reminder.toJson()).toList(),
    );
    if (!saved) {
      throw StateError('The medicine reminders could not be saved.');
    }
  }
}

class MedicineRemindersScreen extends StatefulWidget {
  MedicineRemindersScreen({
    super.key,
    MedicineReminderStore? store,
    DateTime Function()? clock,
  })  : store = store ?? const SharedPreferencesMedicineReminderStore(),
        clock = clock ?? DateTime.now,
        refreshClock = clock == null;

  final MedicineReminderStore store;
  final DateTime Function() clock;
  final bool refreshClock;

  @override
  State<MedicineRemindersScreen> createState() =>
      _MedicineRemindersScreenState();
}

class _MedicineRemindersScreenState extends State<MedicineRemindersScreen> {
  List<MedicineReminder> _reminders = [];
  bool _isLoading = true;
  bool _loadFailed = false;
  String? _errorMessage;
  Timer? _clockTimer;

  @override
  void initState() {
    super.initState();
    _loadReminders();
    if (widget.refreshClock) {
      final now = DateTime.now();
      final untilNextMinute = const Duration(minutes: 1) -
          Duration(seconds: now.second, milliseconds: now.millisecond);
      _clockTimer = Timer(untilNextMinute, () {
        if (!mounted) return;
        setState(() {});
        _clockTimer = Timer.periodic(
          const Duration(minutes: 1),
          (_) {
            if (mounted) setState(() {});
          },
        );
      });
    }
  }

  @override
  void dispose() {
    _clockTimer?.cancel();
    super.dispose();
  }

  Future<void> _loadReminders() async {
    try {
      final reminders = await widget.store.load();
      if (!mounted) return;
      setState(() {
        _reminders = reminders;
        _isLoading = false;
        _loadFailed = false;
        _errorMessage = null;
      });
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _isLoading = false;
        _loadFailed = true;
        _errorMessage =
            'Saved reminders could not be loaded. Please try again.';
      });
    }
  }

  void _retryLoad() {
    setState(() => _isLoading = true);
    _loadReminders();
  }

  Future<void> _showEditor({MedicineReminder? existing}) async {
    final reminder = await showDialog<MedicineReminder>(
      context: context,
      builder: (context) => _ReminderEditorDialog(
        existing: existing,
        now: widget.clock(),
      ),
    );
    if (reminder == null) return;

    final updated = [..._reminders];
    final index = updated.indexWhere((item) => item.id == reminder.id);
    if (index == -1) {
      updated.add(reminder);
    } else {
      updated[index] = reminder;
    }
    await _saveReminders(updated);
  }

  Future<void> _removeReminder(MedicineReminder reminder) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) =>
          _RemoveReminderDialog(medicineName: reminder.medicineName),
    );
    if (confirmed != true) return;
    await _saveReminders(
      _reminders.where((item) => item.id != reminder.id).toList(),
    );
  }

  Future<void> _saveReminders(List<MedicineReminder> reminders) async {
    try {
      await widget.store.save(reminders);
      if (!mounted) return;
      setState(() {
        _reminders = reminders;
        _loadFailed = false;
        _errorMessage = null;
      });
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _loadFailed = false;
        _errorMessage =
            'This change could not be saved. Your previous reminders are unchanged.';
      });
    }
  }

  List<MedicineReminder> get _sortedReminders {
    final reminders = [..._reminders];
    reminders.sort((first, second) {
      final hourComparison = first.hour.compareTo(second.hour);
      return hourComparison != 0
          ? hourComparison
          : first.minute.compareTo(second.minute);
    });
    return reminders;
  }

  @override
  Widget build(BuildContext context) {
    final now = widget.clock();
    final dueReminders =
        _sortedReminders.where((reminder) => reminder.isDueAt(now)).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Sugar Quest'),
        centerTitle: false,
        backgroundColor: Theme.of(context).colorScheme.surface,
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            Text(
              'My medicine reminders',
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: 8),
            Text(
              'A parent or caregiver can help you remember the times on your plan.',
              style: Theme.of(context).textTheme.bodyLarge,
            ),
            const SizedBox(height: 16),
            _InfoCard(
              icon: Icons.family_restroom,
              title: 'Set with your grown-up',
              message:
                  'Ask a parent or caregiver to add or change a reminder. Sugar Quest does not choose medicines or treatment.',
            ),
            const SizedBox(height: 12),
            _InfoCard(
              icon: Icons.notifications_active_outlined,
              title: 'While Sugar Quest is open',
              message:
                  'Your daily reminders appear here. Keep the app open to see a reminder when it is time.',
            ),
            if (dueReminders.isNotEmpty) ...[
              const SizedBox(height: 16),
              Card(
                color: Theme.of(context).colorScheme.primaryContainer,
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Icon(
                        Icons.notifications_active,
                        color: Theme.of(context).colorScheme.onPrimaryContainer,
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "It's time to check in!",
                              style: Theme.of(context)
                                  .textTheme
                                  .titleMedium
                                  ?.copyWith(fontWeight: FontWeight.bold),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              'Please ask a parent or caregiver about your scheduled medicine.',
                              style: Theme.of(context)
                                  .textTheme
                                  .bodyMedium,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
            const SizedBox(height: 24),
            Row(
              children: [
                Expanded(
                  child: Text(
                    'Daily schedule',
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                ),
                FilledButton.icon(
                  key: const Key('add-reminder'),
                  onPressed: _isLoading ? null : () => _showEditor(),
                  icon: const Icon(Icons.add),
                  label: const Text('Add reminder'),
                ),
              ],
            ),
            const SizedBox(height: 12),
            if (_errorMessage != null)
              _ErrorCard(
                message: _errorMessage!,
                onRetry: _loadFailed && !_isLoading ? _retryLoad : null,
              ),
            if (_isLoading)
              const Padding(
                padding: EdgeInsets.all(32),
                child: Center(child: CircularProgressIndicator()),
              )
            else if (_sortedReminders.isEmpty && _errorMessage == null)
              const _EmptyScheduleCard()
            else if (_sortedReminders.isNotEmpty)
              ..._sortedReminders.map(
                (reminder) => _ReminderCard(
                  reminder: reminder,
                  isDue: reminder.isDueAt(now),
                  onEdit: () => _showEditor(existing: reminder),
                  onRemove: () => _removeReminder(reminder),
                ),
              ),
            const SizedBox(height: 20),
            Text(
              'If you are unsure about a reminder, ask your parent, caregiver, or doctor.',
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ],
        ),
      ),
    );
  }
}

class _InfoCard extends StatelessWidget {
  const _InfoCard({
    required this.icon,
    required this.title,
    required this.message,
  });

  final IconData icon;
  final String title;
  final String message;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: Theme.of(context).colorScheme.primary),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: Theme.of(context)
                        .textTheme
                        .titleSmall
                        ?.copyWith(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 4),
                  Text(message),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ReminderCard extends StatelessWidget {
  const _ReminderCard({
    required this.reminder,
    required this.isDue,
    required this.onEdit,
    required this.onRemove,
  });

  final MedicineReminder reminder;
  final bool isDue;
  final VoidCallback onEdit;
  final VoidCallback onRemove;

  @override
  Widget build(BuildContext context) {
    final time = reminder.time.format(context);
    return Card(
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: Theme.of(context).colorScheme.secondaryContainer,
          child: const Icon(Icons.medication_outlined),
        ),
        title: Text(reminder.medicineName),
        subtitle: Text(isDue ? 'Check in with your grown-up now' : time),
        trailing: Wrap(
          spacing: 0,
          children: [
            IconButton(
              tooltip: 'Parent or caregiver: edit ${reminder.medicineName}',
              onPressed: onEdit,
              icon: const Icon(Icons.edit_outlined),
            ),
            IconButton(
              tooltip: 'Parent or caregiver: remove ${reminder.medicineName}',
              onPressed: onRemove,
              icon: const Icon(Icons.delete_outline),
            ),
          ],
        ),
      ),
    );
  }
}

class _EmptyScheduleCard extends StatelessWidget {
  const _EmptyScheduleCard();

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            Icon(
              Icons.event_note,
              size: 40,
              color: Theme.of(context).colorScheme.primary,
            ),
            const SizedBox(height: 12),
            Text(
              'No reminders yet',
              style: Theme.of(context)
                  .textTheme
                  .titleMedium
                  ?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 4),
            const Text(
              'Ask a parent or caregiver to add the times from your plan.',
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}

class _ErrorCard extends StatelessWidget {
  const _ErrorCard({required this.message, required this.onRetry});

  final String message;
  final VoidCallback? onRetry;

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Theme.of(context).colorScheme.errorContainer,
      child: ListTile(
        title: Text(message),
        trailing: IconButton(
          tooltip: 'Retry loading reminders',
          onPressed: onRetry,
          icon: const Icon(Icons.refresh),
        ),
      ),
    );
  }
}

class _ReminderEditorDialog extends StatefulWidget {
  const _ReminderEditorDialog({required this.existing, required this.now});

  final MedicineReminder? existing;
  final DateTime now;

  @override
  State<_ReminderEditorDialog> createState() => _ReminderEditorDialogState();
}

class _ReminderEditorDialogState extends State<_ReminderEditorDialog> {
  late final TextEditingController _nameController = TextEditingController(
    text: widget.existing?.medicineName ?? '',
  );
  late TimeOfDay _time = widget.existing?.time ??
      TimeOfDay(hour: widget.now.hour, minute: widget.now.minute);
  bool _caregiverConfirmed = false;

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  Future<void> _chooseTime() async {
    final selected = await showTimePicker(context: context, initialTime: _time);
    if (selected == null || !mounted) return;
    setState(() => _time = selected);
  }

  void _save() {
    final name = _nameController.text.trim();
    if (name.isEmpty || !_caregiverConfirmed) return;
    Navigator.of(context).pop(
      MedicineReminder(
        id: widget.existing?.id ??
            '${widget.now.microsecondsSinceEpoch}-${name.hashCode}',
        medicineName: name,
        hour: _time.hour,
        minute: _time.minute,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(widget.existing == null ? 'Add a reminder' : 'Edit reminder'),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'A parent or caregiver should enter the medicine name and time from the child’s existing plan.',
            ),
            const SizedBox(height: 16),
            TextField(
              key: const Key('medicine-name'),
              controller: _nameController,
              textCapitalization: TextCapitalization.words,
              decoration: const InputDecoration(
                labelText: 'Medicine name',
                border: OutlineInputBorder(),
              ),
              onChanged: (_) => setState(() {}),
            ),
            const SizedBox(height: 12),
            OutlinedButton.icon(
              key: const Key('choose-time'),
              onPressed: _chooseTime,
              icon: const Icon(Icons.access_time),
              label: Text('Every day at ${_time.format(context)}'),
            ),
            const SizedBox(height: 8),
            CheckboxListTile(
              contentPadding: EdgeInsets.zero,
              controlAffinity: ListTileControlAffinity.leading,
              value: _caregiverConfirmed,
              onChanged: (value) => setState(
                () => _caregiverConfirmed = value ?? false,
              ),
              title: const Text(
                "I am the child's parent or caregiver, and this matches our existing plan.",
              ),
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Cancel'),
        ),
        FilledButton(
          key: const Key('save-reminder'),
          onPressed: _nameController.text.trim().isNotEmpty &&
                  _caregiverConfirmed
              ? _save
              : null,
          child: const Text('Save reminder'),
        ),
      ],
    );
  }
}

class _RemoveReminderDialog extends StatefulWidget {
  const _RemoveReminderDialog({required this.medicineName});

  final String medicineName;

  @override
  State<_RemoveReminderDialog> createState() => _RemoveReminderDialogState();
}

class _RemoveReminderDialogState extends State<_RemoveReminderDialog> {
  bool _caregiverConfirmed = false;

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Remove this reminder?'),
      content: CheckboxListTile(
        contentPadding: EdgeInsets.zero,
        controlAffinity: ListTileControlAffinity.leading,
        value: _caregiverConfirmed,
        onChanged: (value) =>
            setState(() => _caregiverConfirmed = value ?? false),
        title: Text(
          "I am the child's parent or caregiver and want to remove ${widget.medicineName}.",
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(false),
          child: const Text('Keep reminder'),
        ),
        FilledButton(
          onPressed: _caregiverConfirmed
              ? () => Navigator.of(context).pop(true)
              : null,
          child: const Text('Remove'),
        ),
      ],
    );
  }
}
