import 'package:flutter/material.dart';
import '../../theme/app_theme.dart';
import 'diary_entry_model.dart';
import 'diary_database.dart';

class DiaryEntryForm extends StatefulWidget {
  const DiaryEntryForm({super.key});

  @override
  State<DiaryEntryForm> createState() => _DiaryEntryFormState();
}

class _DiaryEntryFormState extends State<DiaryEntryForm> {
  int _painLevel = 0;
  int _moodLevel = 5;
  String _cyclePhase = 'Menstruacja';
  final _notesController = TextEditingController();

  final List<String> _phases = [
    'Menstruacja',
    'Folikularna',
    'Owulacja',
    'Lutealna',
  ];

  Future<void> _save() async {
    final entry = DiaryEntry(
      date: DateTime.now(),
      painLevel: _painLevel,
      moodLevel: _moodLevel,
      cyclePhase: _cyclePhase,
      notes: _notesController.text.trim().isEmpty
          ? null
          : _notesController.text.trim(),
    );
    await DiaryDatabase.instance.insertEntry(entry);
    if (mounted) Navigator.pop(context);
  }

  Widget _sliderRow(
      String label, int value, Color color, ValueChanged<double> onChanged) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(label, style: const TextStyle(color: AppColors.textPrimary)),
            Text('$value / 10',
                style: TextStyle(color: color, fontWeight: FontWeight.bold)),
          ],
        ),
        Slider(
          value: value.toDouble(),
          min: 0,
          max: 10,
          divisions: 10,
          activeColor: color,
          inactiveColor: AppColors.surface,
          onChanged: onChanged,
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final painColor = _painLevel <= 3
        ? AppColors.painLow
        : _painLevel <= 6
            ? AppColors.painMedium
            : AppColors.painHigh;

    return Scaffold(
      appBar: AppBar(title: const Text('Nowy wpis')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _sliderRow('Poziom bólu', _painLevel, painColor,
                (v) => setState(() => _painLevel = v.round())),
            const SizedBox(height: 16),
            _sliderRow('Nastrój', _moodLevel, AppColors.primaryLight,
                (v) => setState(() => _moodLevel = v.round())),
            const SizedBox(height: 24),
            const Text('Faza cyklu',
                style: TextStyle(color: AppColors.textPrimary)),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              children: _phases.map((phase) {
                final selected = _cyclePhase == phase;
                return ChoiceChip(
                  label: Text(phase),
                  selected: selected,
                  selectedColor: AppColors.primary,
                  backgroundColor: AppColors.surface,
                  labelStyle: TextStyle(
                    color: selected ? Colors.white : AppColors.textSecondary,
                  ),
                  onSelected: (_) => setState(() => _cyclePhase = phase),
                );
              }).toList(),
            ),
            const SizedBox(height: 24),
            TextField(
              controller: _notesController,
              maxLines: 4,
              style: const TextStyle(color: AppColors.textPrimary),
              decoration: InputDecoration(
                labelText: 'Notatki (opcjonalnie)',
                labelStyle: const TextStyle(color: AppColors.textSecondary),
                filled: true,
                fillColor: AppColors.cardBackground,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
            const SizedBox(height: 32),
            SizedBox(
              width: double.infinity,
              height: 52,
              child: ElevatedButton(
                onPressed: _save,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
                child: const Text(
                  'Zapisz wpis',
                  style: TextStyle(fontSize: 16, color: Colors.white),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
