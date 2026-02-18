import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/entities/category.dart';
import '../../domain/entities/item.dart';
import '../bloc/category/category_bloc.dart';
import '../bloc/item/item_bloc.dart';
import '../bloc/option/option_bloc.dart';
import '../../domain/entities/product_option_group_assignment.dart';
import '../../../../../injection_container.dart' as di;

class ItemManagementPage extends StatelessWidget {
  const ItemManagementPage({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => di.sl<ItemBloc>()..add(LoadItems())),
        BlocProvider(create: (_) => di.sl<CategoryBloc>()..add(LoadCategories())),
        BlocProvider(create: (_) => di.sl<OptionBloc>()..add(LoadOptionGroups())),
      ],
      child: const ItemManagementView(),
    );
  }
}

class ItemManagementView extends StatelessWidget {
  const ItemManagementView({super.key});

  @override
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: const Text('Manage Items', style: TextStyle(color: Colors.black)),
        iconTheme: const IconThemeData(color: Colors.black),
      ),
      body: BlocBuilder<ItemBloc, ItemState>(
        builder: (context, state) {
          if (state is ItemLoading) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is ItemLoaded) {
            if (state.items.isEmpty) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.fastfood, size: 64, color: Colors.grey[300]),
                    const SizedBox(height: 16),
                    Text('No items found', style: TextStyle(color: Colors.grey[600], fontSize: 18)),
                  ],
                ),
              );
            }
            return ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: state.items.length,
              itemBuilder: (context, index) {
                final item = state.items[index];
                return Card(
                  margin: const EdgeInsets.only(bottom: 16),
                  elevation: 2,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                  child: Padding(
                    padding: const EdgeInsets.all(12.0),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Image
                        ClipRRect(
                          borderRadius: BorderRadius.circular(12),
                          child: item.dispImage != null && item.dispImage!.isNotEmpty
                              ? Image.network(
                                  item.dispImage!,
                                  width: 80,
                                  height: 80,
                                  fit: BoxFit.cover,
                                  errorBuilder: (_, __, ___) => Container(
                                    width: 80,
                                    height: 80,
                                    color: Colors.grey[200],
                                    child: const Icon(Icons.broken_image, color: Colors.grey),
                                  ),
                                )
                              : Container(
                                  width: 80,
                                  height: 80,
                                  color: Colors.orange.withOpacity(0.1),
                                  child: const Icon(Icons.fastfood, color: Colors.orange, size: 40),
                                ),
                        ),
                        const SizedBox(width: 16),
                        // Details
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                item.itemDesc,
                                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                              const SizedBox(height: 4),
                              Text(
                                '\$${item.price.toStringAsFixed(2)}',
                                style: const TextStyle(color: Colors.green, fontWeight: FontWeight.bold, fontSize: 14),
                              ),
                              const SizedBox(height: 4),
                              if (item.printDesc != null && item.printDesc!.isNotEmpty)
                                Text(
                                  item.printDesc!,
                                  style: TextStyle(color: Colors.grey[600], fontSize: 12),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              const SizedBox(height: 8),
                              // Status Chip
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                decoration: BoxDecoration(
                                  color: item.itemStatus ? Colors.green.withOpacity(0.1) : Colors.red.withOpacity(0.1),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Text(
                                  item.itemStatus ? "Active" : "Inactive",
                                  style: TextStyle(
                                    color: item.itemStatus ? Colors.green : Colors.red,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 11,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        // Actions
                        Column(
                          children: [
                            IconButton(
                              icon: const Icon(Icons.settings, color: Colors.purple),
                              tooltip: 'Manage Options',
                              onPressed: () {
                                if (item.barcode == null || item.barcode!.isEmpty) {
                                  ScaffoldMessenger.of(
                                    context,
                                  ).showSnackBar(const SnackBar(content: Text('Item has no barcode!')));
                                  return;
                                }
                                _showOptionsDialog(context, item);
                              },
                            ),
                            Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                IconButton(
                                  icon: const Icon(Icons.edit, color: Colors.blue),
                                  onPressed: () => _showAddEditDialog(context, item),
                                ),
                                IconButton(
                                  icon: const Icon(Icons.delete, color: Colors.red),
                                  onPressed: () => context.read<ItemBloc>().add(DeleteItemEvent(item.id)),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                );
              },
            );
          } else if (state is ItemError) {
            return Center(child: Text('Error: ${state.message}'));
          }
          return const SizedBox.shrink();
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: Colors.black,
        icon: const Icon(Icons.add, color: Colors.white),
        label: const Text("Add Item", style: TextStyle(color: Colors.white)),
        onPressed: () => _showAddEditDialog(context, null),
      ),
    );
  }

  void _showAddEditDialog(BuildContext context, Item? item) {
    final TextEditingController nameController = TextEditingController(text: item?.itemDesc ?? '');
    final TextEditingController codeController = TextEditingController(text: item?.itemCode ?? '');
    final TextEditingController printDescController = TextEditingController(text: item?.printDesc ?? '');
    final TextEditingController priceController = TextEditingController(text: item?.price.toString() ?? '');
    final TextEditingController costPriceController = TextEditingController(text: item?.costPrice.toString() ?? '');
    final TextEditingController imageController = TextEditingController(text: item?.dispImage ?? '');
    bool isActive = item?.itemStatus ?? true;
    int? selectedCatId = item?.categoryId;
    final parentContext = context;

    showDialog(
      context: context,
      builder: (dialogContext) {
        return StatefulBuilder(
          builder: (context, setState) {
            return Dialog(
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: SingleChildScrollView(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        item == null ? 'Add Item' : 'Edit Item',
                        style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 20),
                      TextField(
                        controller: nameController,
                        decoration: InputDecoration(
                          labelText: 'Item Name (Desc)',
                          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                          filled: true,
                          fillColor: Colors.grey[50],
                        ),
                      ),
                      const SizedBox(height: 16),
                      Row(
                        children: [
                          Expanded(
                            child: TextField(
                              controller: codeController,
                              decoration: InputDecoration(
                                labelText: 'Item Code',
                                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                                filled: true,
                                fillColor: Colors.grey[50],
                              ),
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: TextField(
                              controller: printDescController,
                              decoration: InputDecoration(
                                labelText: 'Print Desc',
                                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                                filled: true,
                                fillColor: Colors.grey[50],
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      Row(
                        children: [
                          Expanded(
                            child: TextField(
                              controller: priceController,
                              decoration: InputDecoration(
                                labelText: 'Price',
                                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                                filled: true,
                                fillColor: Colors.grey[50],
                              ),
                              keyboardType: const TextInputType.numberWithOptions(decimal: true),
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: TextField(
                              controller: costPriceController,
                              decoration: InputDecoration(
                                labelText: 'Cost Price',
                                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                                filled: true,
                                fillColor: Colors.grey[50],
                              ),
                              keyboardType: const TextInputType.numberWithOptions(decimal: true),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      TextField(
                        controller: imageController,
                        decoration: InputDecoration(
                          labelText: 'Image URL',
                          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                          filled: true,
                          fillColor: Colors.grey[50],
                        ),
                      ),
                      const SizedBox(height: 16),
                      // Dropdown for Category
                      BlocBuilder<CategoryBloc, CategoryState>(
                        bloc: parentContext.read<CategoryBloc>(),
                        builder: (context, state) {
                          List<Category> categories = [];
                          if (state is CategoryLoaded) {
                            categories = state.categories;
                          }
                          return DropdownButtonFormField<int>(
                            value: selectedCatId,
                            decoration: InputDecoration(
                              labelText: 'Category',
                              border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                              filled: true,
                              fillColor: Colors.grey[50],
                            ),
                            items: categories.map((cat) {
                              return DropdownMenuItem<int>(value: cat.id, child: Text(cat.catName));
                            }).toList(),
                            onChanged: (val) {
                              setState(() {
                                selectedCatId = val;
                              });
                            },
                          );
                        },
                      ),
                      const SizedBox(height: 16),
                      SwitchListTile(
                        contentPadding: EdgeInsets.zero,
                        activeColor: Colors.green,
                        title: const Text('Active Status'),
                        value: isActive,
                        onChanged: (val) => setState(() => isActive = val),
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
                              final newItem = Item(
                                id: item?.id ?? 0,
                                itemDesc: nameController.text,
                                itemCode: codeController.text,
                                printDesc: printDescController.text,
                                price: double.tryParse(priceController.text) ?? 0.0,
                                costPrice: double.tryParse(costPriceController.text) ?? 0.0,
                                dispImage: imageController.text,
                                itemStatus: isActive,
                                categoryId: selectedCatId,
                              );
                              parentContext.read<ItemBloc>().add(SaveItemEvent(newItem));
                              Navigator.pop(context);
                            },
                            child: const Text('Save'),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        );
      },
    );
  }

  void _showOptionsDialog(BuildContext context, Item item) {
    // Trigger load assignments for this item
    context.read<OptionBloc>().add(LoadProductAssignments(item.barcode!));

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (modalContext) {
        return DraggableScrollableSheet(
          initialChildSize: 0.6,
          minChildSize: 0.4,
          maxChildSize: 0.9,
          expand: false,
          builder: (context, scrollController) {
            return BlocBuilder<OptionBloc, OptionState>(
              builder: (context, state) {
                if (state.status == OptionStatus.loading) {
                  return const Center(child: CircularProgressIndicator());
                }

                final groups = state.groups;
                final assignments = state.assignments;

                return Column(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: const BoxDecoration(
                        border: Border(bottom: BorderSide(color: Colors.black12)),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Options for ${item.itemDesc}',
                            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                          ),
                          IconButton(icon: const Icon(Icons.close), onPressed: () => Navigator.pop(modalContext)),
                        ],
                      ),
                    ),
                    Expanded(
                      child: ListView.builder(
                        controller: scrollController,
                        padding: const EdgeInsets.all(16),
                        itemCount: groups.length,
                        itemBuilder: (context, index) {
                          final group = groups[index];
                          // Check if assigned in general (for this product)
                          // Note: assignments list here contains assignments for the *current* barcode
                          // because we filtered/loaded them.
                          // Wait, LoadProductAssignments might filter the state.assignments,
                          // but the Bloc state might contain *all* assignments if not handled carefully.
                          // Actually, the Bloc state .assignments ideally should be all assignments or filtered.
                          // Let's assume the state has assignments for the requested barcode or we filter.
                          // Re-reading Bloc Logic: LoadProductAssignments usually sets the state.assignments to the result.

                          final assignment = assignments.where((a) => a.optionGroupId == group.id).firstOrNull;
                          final isAssigned = assignment != null;

                          return Card(
                            elevation: 0,
                            color: isAssigned ? Colors.green.withOpacity(0.05) : Colors.white,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                              side: BorderSide(color: isAssigned ? Colors.green : Colors.grey.shade300),
                            ),
                            margin: const EdgeInsets.only(bottom: 8),
                            child: CheckboxListTile(
                              activeColor: Colors.green,
                              title: Text(
                                group.name,
                                style: TextStyle(fontWeight: isAssigned ? FontWeight.bold : FontWeight.normal),
                              ),
                              subtitle: Text(isAssigned ? 'Assigned' : 'Not Assigned'),
                              secondary: Icon(Icons.layers, color: isAssigned ? Colors.green : Colors.grey),
                              value: isAssigned,
                              onChanged: (val) {
                                if (val == true) {
                                  // Add assignment
                                  final newAssignment = ProductOptionGroupAssignment(
                                    id: 0,
                                    barcode: item.barcode!,
                                    optionGroupId: group.id,
                                    displayOrder: 0,
                                    isOverride: false,
                                  );
                                  context.read<OptionBloc>().add(SaveProductAssignmentEvent(newAssignment));
                                } else {
                                  // Remove assignment
                                  if (assignment != null) {
                                    context.read<OptionBloc>().add(DeleteProductAssignmentEvent(assignment.id));
                                  }
                                }
                              },
                            ),
                          );
                        },
                      ),
                    ),
                  ],
                );
              },
            );
          },
        );
      },
    );
  }
}
