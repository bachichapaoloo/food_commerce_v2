import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../domain/entities/option_value_preset.dart';
import '../../bloc/option/option_bloc.dart';

class OptionPresetsTab extends StatelessWidget {
  const OptionPresetsTab({super.key});

  @override
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      // Use Scaffold for FAB inside tab
      body: BlocBuilder<OptionBloc, OptionState>(
        builder: (context, state) {
          if (state.status == OptionStatus.loading) {
            return const Center(child: CircularProgressIndicator());
          } else if (state.valuePresets.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.list_alt, size: 64, color: Colors.grey[300]),
                  const SizedBox(height: 16),
                  Text('No presets found', style: TextStyle(color: Colors.grey[600], fontSize: 18)),
                ],
              ),
            );
          } else {
            return ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: state.valuePresets.length,
              itemBuilder: (context, index) {
                final preset = state.valuePresets[index];
                return Card(
                  margin: const EdgeInsets.only(bottom: 12),
                  elevation: 2,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Row(
                      children: [
                        Container(
                          width: 50,
                          height: 50,
                          decoration: BoxDecoration(
                            color: Colors.teal.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: const Icon(Icons.list_alt, color: Colors.teal),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Text(preset.name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                        ),
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            IconButton(
                              icon: const Icon(Icons.edit, color: Colors.blue),
                              onPressed: () => _showAddEditDialog(context, preset),
                            ),
                            IconButton(
                              icon: const Icon(Icons.delete, color: Colors.red),
                              onPressed: () => context.read<OptionBloc>().add(DeleteOptionValuePresetEvent(preset.id)),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                );
              },
            );
          }
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
        heroTag: 'add_preset', // Unique tag for tab view
        backgroundColor: Colors.black,
        icon: const Icon(Icons.add, color: Colors.white),
        label: const Text("Add Preset", style: TextStyle(color: Colors.white)),
        onPressed: () => _showAddEditDialog(context, null),
      ),
    );
  }

  void _showAddEditDialog(BuildContext context, OptionValuePreset? preset) {
    final TextEditingController nameController = TextEditingController(text: preset?.name ?? '');

    final parentContext = context;

    showDialog(
      context: context,
      builder: (dialogContext) {
        return Dialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  preset == null ? 'Add Preset' : 'Edit Preset',
                  style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 20),
                TextField(
                  controller: nameController,
                  decoration: InputDecoration(
                    labelText: 'Preset Name',
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                    filled: true,
                    fillColor: Colors.grey[50],
                  ),
                ),
                const SizedBox(height: 24),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    TextButton(
                      onPressed: () => Navigator.pop(context),
                      child: Text("Cancel", style: TextStyle(color: Colors.grey[600])),
                    ),
                    const SizedBox(width: 8),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.black,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      ),
                      onPressed: () {
                        final newPreset = OptionValuePreset(
                          id: preset?.id ?? 0, // 0 for new ID, handled by DB/Repo
                          name: nameController.text,
                        );
                        parentContext.read<OptionBloc>().add(SaveOptionValuePresetEvent(newPreset));
                        Navigator.pop(context);
                      },
                      child: const Text('Save'),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
