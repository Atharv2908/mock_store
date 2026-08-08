import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../controllers/role_controller.dart';
import 'customer/nearby_store_screen.dart';
import 'store/store_dashboard_screen.dart';

class RoleSelectScreen extends StatelessWidget {
  const RoleSelectScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text('Mock Store', style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
              const SizedBox(height: 32),
              ElevatedButton(
                style: ElevatedButton.styleFrom(minimumSize: const Size(double.infinity, 50)),
                onPressed: () {
                  context.read<RoleController>().setRole(UserRole.seller);
                  Navigator.push(context, MaterialPageRoute(builder: (_) => const StoreDashboardScreen()));
                },
                child: const Text("I'm a Store Owner"),
              ),
              const SizedBox(height: 16),
              ElevatedButton(
                style: ElevatedButton.styleFrom(minimumSize: const Size(double.infinity, 50)),
                onPressed: () {
                  context.read<RoleController>().setRole(UserRole.customer);
                  Navigator.push(context, MaterialPageRoute(builder: (_) => const NearbyStoresScreen()));
                },
                child: const Text("I'm a Customer"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}