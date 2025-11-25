import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
// constants not needed here
import 'package:password_manager/src/data/models/password_model.dart';
import 'package:password_manager/src/domain/entities/password_entity.dart';
import 'package:password_manager/src/data/repository/password_repository.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final PasswordRepository _repo = GetIt.I.get<PasswordRepository>();
  List<IPasswordEntity> _items = [];

  @override
  void initState() {
    super.initState();
    _loadItems();
  }

  Future<void> _loadItems() async {
    final items = await _repo.getAllCredentials();
    setState(() {
      _items = items;
    });
  }

  Future<void> _showAddDialog() async {
    final loginController = TextEditingController();
    final passwordController = TextEditingController();
    final parentNavigator = Navigator.of(context);

    await showDialog<void>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Add credential'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: loginController,
                decoration: const InputDecoration(hintText: 'Login'),
              ),
              TextField(
                controller: passwordController,
                decoration: const InputDecoration(hintText: 'Password'),
                obscureText: true,
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () async {
                final model = PasswordModel(
                  createdAt: DateTime.now().toIso8601String(),
                  login: loginController.text,
                  password: passwordController.text,
                );
                await _repo.addCredential(model);
                if (!mounted) return;
                parentNavigator.pop();
                await _loadItems();
              },
              child: const Text('Save'),
            ),
          ],
        );
      },
    );
  }

  Future<void> _showEditDialog(int index, IPasswordEntity item) async {
    final loginController = TextEditingController(text: item.login ?? '');
    final passwordController = TextEditingController(text: item.password ?? '');

    final parentNavigator = Navigator.of(context);

    await showDialog<void>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Edit credential'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: loginController,
                decoration: const InputDecoration(hintText: 'Login'),
              ),
              TextField(
                controller: passwordController,
                decoration: const InputDecoration(hintText: 'Password'),
                obscureText: true,
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () async {
                final model = PasswordModel(
                  createdAt: item.createdAt,
                  login: loginController.text,
                  password: passwordController.text,
                  id: item.id,
                );
                await _repo.updateAt(index, model);
                if (!mounted) return;
                parentNavigator.pop();
                await _loadItems();
              },
              child: const Text('Save'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Passwords'),
      ),
      body: _items.isEmpty
          ? const Center(child: Text('No saved credentials'))
          : ListView.separated(
              padding: const EdgeInsets.all(12),
              itemCount: _items.length,
              separatorBuilder: (_, __) => const Divider(),
              itemBuilder: (context, index) {
                final item = _items[index];
                final login = item.login ?? '';
                final password = item.password ?? '';
                final createdAt = item.createdAt;

                return ListTile(
                  title: Text(login.isNotEmpty ? login : 'No login'),
                  subtitle: Text('Saved: $createdAt ${password.isNotEmpty ? '· ••••••' : ''}'),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        icon: const Icon(Icons.edit),
                        onPressed: () async {
                          await _showEditDialog(index, item);
                        },
                      ),
                      IconButton(
                        icon: const Icon(Icons.delete),
                        onPressed: () async {
                          await _repo.deleteAt(index);
                          await _loadItems();
                        },
                      ),
                    ],
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: _showAddDialog,
        child: const Icon(Icons.add),
      ),
    );
  }
}