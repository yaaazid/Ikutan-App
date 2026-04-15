import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:ikutan/services/auth_service.dart';
import 'package:ikutan/utils/helper.dart';

class ProfileTab extends StatelessWidget {
  ProfileTab({super.key});

  final _authService = Get.find<AuthService>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(20),
          child: Column(
            children: [
              Card(
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    vertical: 24,
                    horizontal: 16,
                  ),
                  child: Column(
                    children: [
                      CircleAvatar(
                        radius: 36,
                        child: Icon(Icons.person, size: 36),
                      ),
                      Text(
                        _authService.user.value!.name!,
                        style: Theme.of(context).textTheme.displayLarge,
                      ),
                      Text(
                        _authService.user.value!.email!,
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      Chip(
                        label: Text(_authService.user.value!.role!),
                        backgroundColor:
                            _authService.user.value!.role == 'admin'
                            ? Colors.red.shade700
                            : Colors.green.shade700,
                        labelStyle: Theme.of(
                          context,
                        ).textTheme.bodySmall?.copyWith(color: Colors.white),
                        visualDensity: VisualDensity.compact,
                        padding: const EdgeInsets.all(4),
                      ),
                      const Divider(height: 20),
                      Text('Joined on'),
                      Text(
                        Helper.formatDate(_authService.user.value!.createdAt!),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: () => _authService.logout(),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red.shade700,
                  foregroundColor: Colors.white,
                ),
                child: const Text('Logout'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
