import 'package:flutter/material.dart';

import '../../design_system/widgets/app_widgets.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _selectedIndex = 0;
  final _projectController = TextEditingController();

  @override
  void dispose() {
    _projectController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const AppTopBar(title: 'Hackathon Starter'),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Text(
            'A tua próxima ideia começa aqui.',
            style: Theme.of(context).textTheme.headlineSmall,
          ),
          const SizedBox(height: 8),
          Text(
            'Uma base pronta para começares a construir.',
            style: Theme.of(context).textTheme.bodyLarge,
          ),
          const SizedBox(height: 24),
          AppTextField(
            label: 'Nome do projeto',
            hint: 'Ex.: EcoTrack',
            controller: _projectController,
          ),
          const SizedBox(height: 16),
          AppButton(
            label: 'Criar projeto',
            icon: Icons.rocket_launch_outlined,
            onPressed: () => AppDialog.show<void>(
              context: context,
              title: 'Vamos a isso!',
              content: Text(
                _projectController.text.isEmpty
                    ? 'Personaliza este ecrã para a tua ideia.'
                    : 'O projeto "${_projectController.text}" está pronto para começar.',
              ),
            ),
          ),
          const SizedBox(height: 16),
          AppCard(
            onTap: () => AppBottomSheet.show<void>(
              context: context,
              child: const AppEmptyState(
                title: 'Ainda não há projetos',
                description: 'Quando criares o primeiro, ele aparece aqui.',
              ),
            ),
            child: const Row(
              children: [
                Icon(Icons.lightbulb_outline),
                SizedBox(width: 12),
                Expanded(child: Text('Explora os componentes do starter')),
                Icon(Icons.chevron_right),
              ],
            ),
          ),
          const SizedBox(height: 16),
          const AppSkeletonizer(itemCount: 2),
        ],
      ),
      bottomNavigationBar: AppNavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: (index) {
          setState(() => _selectedIndex = index);
        },
      ),
    );
  }
}
