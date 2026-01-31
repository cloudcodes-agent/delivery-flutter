import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../main.dart';

class OrdersPage extends ConsumerStatefulWidget {
  const OrdersPage({super.key});

  @override
  ConsumerState<OrdersPage> createState() => _OrdersPageState();
}

class _OrdersPageState extends ConsumerState<OrdersPage> {
  List<dynamic> _orders = [];
  bool _loading = true;

  Future<void> _fetch() async {
    final api = ref.read(apiProvider);
    final data = await api.listOrders();
    setState(() {
      _orders = data;
      _loading = false;
    });
  }

  @override
  void initState() {
    super.initState();
    _fetch();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Orders')),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : RefreshIndicator(
              onRefresh: _fetch,
              child: ListView.builder(
                itemCount: _orders.length,
                itemBuilder: (context, i) {
                  final o = _orders[i];
                  return ListTile(
                    title: Text('${o['productName']} — ${o['productPrice']}'),
                    subtitle: Text('${o['storeName']} • Status: ${o['status']}'),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () => Navigator.of(context).push(MaterialPageRoute(
                      builder: (_) => OrderDetails(order: o, onChanged: _fetch),
                    )),
                  );
                },
              ),
            ),
    );
  }
}

class OrderDetails extends ConsumerStatefulWidget {
  final Map<String, dynamic> order;
  final Future<void> Function() onChanged;
  const OrderDetails({super.key, required this.order, required this.onChanged});

  @override
  ConsumerState<OrderDetails> createState() => _OrderDetailsState();
}

class _OrderDetailsState extends ConsumerState<OrderDetails> {
  final _bidCtrl = TextEditingController();
  bool _busy = false;

  @override
  Widget build(BuildContext context) {
    final api = ref.read(apiProvider);
    final o = widget.order;
    return Scaffold(
      appBar: AppBar(title: Text(o['productName'] ?? 'Order')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Store: ${o['storeName']}'),
            Text('Price: ${o['productPrice']}'),
            Text('Suggested fee: ${o['suggestedDeliveryFee'] ?? o['deliveryFeeOffer'] ?? ''}'),
            const SizedBox(height: 12),
            TextField(
              controller: _bidCtrl,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: 'Bid amount'),
            ),
            const SizedBox(height: 8),
            FilledButton(
              onPressed: _busy
                  ? null
                  : () async {
                      setState(() => _busy = true);
                      try {
                        // In a real app we’d use the authenticated user id; placeholder here
                        await api.createBid(o['id'] as String, double.parse(_bidCtrl.text), 'current-user-id');
                        if (mounted) {
                          ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Bid submitted')));
                          await widget.onChanged();
                          Navigator.of(context).pop();
                        }
                      } catch (e) {
                        if (mounted) {
                          ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Error: $e')));
                        }
                      } finally {
                        if (mounted) setState(() => _busy = false);
                      }
                    },
              child: const Text('Submit Bid'),
            )
          ],
        ),
      ),
    );
  }
}
