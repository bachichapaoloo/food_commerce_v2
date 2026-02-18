import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/entities/option_group.dart';
import '../../domain/entities/option_value.dart';
import '../bloc/option/option_bloc.dart';

class OptionGroupDetailsPage extends StatelessWidget {
  final OptionGroup group;

  const OptionGroupDetailsPage({super.key, required this.group});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(group.name)),
      body: BlocBuilder<OptionBloc, OptionState>(
        builder: (context, state) {
          // Filter values for this group
          final groupValues = state.values.where((v) => v.optionGroupId == group.id).toList();

          if (state.status == OptionStatus.loading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (groupValues.isEmpty) {
            return const Center(child: Text('No option values in this group.'));
          }

          return ListView.builder(
            itemCount: groupValues.length,
            itemBuilder: (context, index) {
              final value = groupValues[index];
              return ListTile(
                title: Text(value.alias ?? 'Value ${value.id}'), // Use alias or fallback
                subtitle: Text('Price Delta: \$${value.priceDelta.toStringAsFixed(2)}'),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconButton(icon: const Icon(Icons.edit), onPressed: () => _showAddEditValueDialog(context, value)),
                    IconButton(
                      icon: const Icon(Icons.delete, color: Colors.red),
                      onPressed: () => context.read<OptionBloc>().add(DeleteOptionValueEvent(value.id)),
                    ),
                  ],
                ),
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showAddEditValueDialog(context, null),
        child: const Icon(Icons.add),
      ),
    );
  }

  void _showAddEditValueDialog(BuildContext context, OptionValue? value) {
    // We use alias as the editable name for simplicity now
    final TextEditingController nameController = TextEditingController(text: value?.alias ?? '');
    final TextEditingController priceController = TextEditingController(text: value?.priceDelta.toString() ?? '0.0');
    final TextEditingController barcodeController = TextEditingController(text: value?.barcode ?? '');
    final parentContext = context;

    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: Text(value == null ? 'Add Value' : 'Edit Value'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: nameController,
                decoration: const InputDecoration(labelText: 'Value Name (Alias)'),
              ),
              TextField(
                controller: barcodeController,
                decoration: const InputDecoration(labelText: 'Barcode'),
              ),
              TextField(
                controller: priceController,
                decoration: const InputDecoration(labelText: 'Price Delta'),
                keyboardType: const TextInputType.numberWithOptions(decimal: true),
              ),
            ],
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
            ElevatedButton(
              onPressed: () {
                final newValue = OptionValue(
                  id: value?.id ?? 0,
                  alias: nameController.text,
                  shouldUseAlias: true,
                  barcode: barcodeController.text.isEmpty
                      ? 'AUTO-${DateTime.now().millisecondsSinceEpoch}'
                      : barcodeController.text, // Simple auto-generate if empty
                  priceDelta: double.tryParse(priceController.text) ?? 0.0,
                  shouldUsePriceDelta: true,
                  optionGroupId: group.id,
                  valuePresetId: null,
                );
                parentContext.read<OptionBloc>().add(SaveOptionValueEvent(newValue));
                Navigator.pop(context);
              },
              child: const Text('Save'),
            ),
          ],
        );
      },
    );
  }
}
