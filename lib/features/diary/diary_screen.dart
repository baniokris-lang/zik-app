import 'package:flutter/material.dart';
import '../../theme/app_theme.dart';
import 'diary_entry_model.dart';
import 'diary_database.dart';
import 'diary_entry_form.dart';

class DiaryScreen extends StatefulWidget {
  const DiaryScreen({super.key});

  @override
  State<DiaryScreen> createState() => _DiaryScreenState();
}

class _DiaryScreenState extends State<DiaryScreen> {
  List<DiaryEntry> _entries = [];

  @override
  void initState() {
    super.initState();
    _loadEntries();
  }

  Future<void> _loadEntries() async {
    final entries = await DiaryDatabase.instance.getAllEntries();
    setState(() => _entries = entries);
  }

  Future<void> _openForm() async {
    await Navigator.push(
      context,
      PageRouteBuilder(
        pageBuilder: (_, animation, __) => const DiaryEntryForm(),
        transitionsBuilder: (_, animation, __, child) {
          return SlideTransition(
            position: Tween<Offset>(
              begin: const Offset(0, 1),
              end: Offset.zero,
            ).animate(CurvedAnimation(
              parent: animation,
              curve: Curves.easeOutCubic,
            )),
            child: child,
          );
        },
        transitionDuration: const Duration(milliseconds: 350),
      ),
    );
    _loadEntries();
  }

  Future<void> _deleteEntry(int id) async {
    await DiaryDatabase.instance.deleteEntry(id);
    _loadEntries();
  }

  Color _painColor(int level) {
    if (level <= 3) return AppColors.painLow;
    if (level <= 6) return AppColors.painMedium;
    return AppColors.painHigh;
  }

  String _formatDate(DateTime date) {
    return '${date.day.toString().padLeft(2, '0')}.${date.month.toString().padLeft(2, '0')}.${date.year}';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Dziennik objawów'),
      ),
      body: _entries.isEmpty
          ? const Center(
              child: Text(
                'Brak wpisów.\nDodaj pierwszy wpis poniżej.',
                textAlign: TextAlign.center,
                style: TextStyle(color: AppColors.textSecondary),
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: _entries.length,
              itemBuilder: (context, index) {
                final e = _entries[index];
                return Container(
                  margin: const EdgeInsets.only(bottom: 12),
                  decoration: BoxDecoration(
                    color: AppColors.cardBackground,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: ListTile(
                    contentPadding:
                        const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    title: Text(
                      _formatDate(e.date),
                      style: const TextStyle(
                        color: AppColors.textPrimary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 4),
                        Row(
                          children: [
                            Icon(Icons.circle,
                                size: 10, color: _painColor(e.painLevel)),
                            const SizedBox(width: 6),
                            Text('Ból: ${e.painLevel}/10',
                                style: const TextStyle(
                                    color: AppColors.textSecondary)),
                            const SizedBox(width: 16),
                            const Icon(Icons.mood,
                                size: 14, color: AppColors.primaryLight),
                            const SizedBox(width: 6),
                            Text('Nastrój: ${e.moodLevel}/10',
                                style: const TextStyle(
                                    color: AppColors.textSecondary)),
                          ],
                        ),
                        const SizedBox(height: 4),
                        Text(e.cyclePhase,
                            style: const TextStyle(
                              color: AppColors.primaryLight,
                              fontSize: 12,
                            )),
                        if (e.notes != null && e.notes!.isNotEmpty) ...[
                          const SizedBox(height: 4),
                          Text(
                            e.notes!,
                            style: const TextStyle(
                              color: AppColors.textSecondary,
                              fontSize: 12,
                            ),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ],
                    ),
                    trailing: IconButton(
                      icon: const Icon(Icons.delete_outline,
                          color: AppColors.textSecondary),
                      onPressed: () => _deleteEntry(e.id!),
                    ),
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _openForm,
        backgroundColor: AppColors.primary,
        icon: const Icon(Icons.add),
        label: const Text('Nowy wpis'),
      ),
    );
  }
}
