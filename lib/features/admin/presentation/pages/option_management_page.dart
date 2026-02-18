import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../bloc/option/option_bloc.dart';
import '../../../../../injection_container.dart' as di;
import 'tabs/option_presets_tab.dart';
import 'tabs/option_groups_tab.dart';

class OptionManagementPage extends StatelessWidget {
  const OptionManagementPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => di.sl<OptionBloc>()
        ..add(LoadOptionValuePresets())
        ..add(LoadOptionGroups())
        ..add(LoadOptionValues()), // Load initial data
      child: const OptionManagementView(),
    );
  }
}

class OptionManagementView extends StatelessWidget {
  const OptionManagementView({super.key});

  @override
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        backgroundColor: Colors.grey[50], // Consistent background
        appBar: AppBar(
          backgroundColor: Colors.white,
          elevation: 0,
          title: const Text('Manage Options', style: TextStyle(color: Colors.black)),
          iconTheme: const IconThemeData(color: Colors.black),
          bottom: const TabBar(
            labelColor: Colors.black,
            unselectedLabelColor: Colors.grey,
            indicatorColor: Colors.black,
            indicatorWeight: 3,
            tabs: [
              Tab(text: 'Option Groups'),
              Tab(text: 'Value Presets'),
            ],
          ),
        ),
        body: const TabBarView(children: [OptionGroupsTab(), OptionPresetsTab()]),
      ),
    );
  }
}
