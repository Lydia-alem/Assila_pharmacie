import 'package:flutter/material.dart';
import '../l10n/app_localizations.dart';
import '../models/order.dart';
import '../services/api_service.dart';

class OrderDetailsScreen extends StatelessWidget {
  final int orderId;
  const OrderDetailsScreen({super.key, required this.orderId});

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(
        title: Text(l.t('order_number', args: {'id': '$orderId'})),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
      ),
      body: FutureBuilder<Order>(
        future: ApiService.fetchOrderDetails(orderId),
        builder: (context, snap) {
          if (snap.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snap.hasError) {
            return Center(
                child: Text('${l.t('error_prefix')}: ${snap.error}'));
          }
          final order = snap.data!;

          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        l.t('order_number', args: {'id': '${order.id}'}),
                        style: Theme.of(context).textTheme.titleLarge,
                      ),
                      const SizedBox(height: 8),
                      Text(
                          '${l.t('date')}: ${order.createdAt.toLocal().toString().split('.').first}'),
                      Text('${l.t('status')}: ${order.status}'),
                      Text(
                          '${l.t('total')}: ${order.totalPrice.toStringAsFixed(2)} DA',
                          style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              color: Colors.teal)),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Text(l.t('items'),
                  style: Theme.of(context).textTheme.titleMedium),
              const SizedBox(height: 8),
              ...order.items.map((item) => Card(
                child: ListTile(
                  title: Text(item.name),
                  subtitle: Text(
                      '${item.quantity} × ${item.unitPrice.toStringAsFixed(2)} DA'),
                  trailing: Text(
                      '${item.lineTotal.toStringAsFixed(2)} DA',
                      style: const TextStyle(
                          fontWeight: FontWeight.bold)),
                ),
              )),
            ],
          );
        },
      ),
    );
  }
}