import 'package:flutter/material.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:url_launcher/url_launcher.dart';
import '../services/api_service.dart';
import 'login_screen.dart';

class AssignmentsScreen extends StatefulWidget {
  const AssignmentsScreen({super.key});

  @override
  State<AssignmentsScreen> createState() => _AssignmentsScreenState();
}

class _AssignmentsScreenState extends State<AssignmentsScreen> {
  int _tabIndex = 0;
  bool _loading = true;
  List<dynamic> _assignments = [];
  List<dynamic> _history = [];
  Map<String, dynamic>? _phlebotomist;
  String? _error;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final data = await ApiService.fetchAssignments();
      final hist = await ApiService.fetchHistory();
      setState(() {
        _phlebotomist = data['phlebotomist'] as Map<String, dynamic>?;
        _assignments = data['assignments'] as List<dynamic>;
        _history = hist;
      });
    } catch (e) {
      setState(() => _error = e.toString().replaceFirst('Exception: ', ''));
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  Future<void> _openMaps(String address, String pincode) async {
    final query = Uri.encodeComponent('$address $pincode');
    final uri = Uri.parse('https://www.google.com/maps/search/?api=1&query=$query');
    await launchUrl(uri, mode: LaunchMode.externalApplication);
  }

  Future<void> _callCustomer(String phone) async {
    final uri = Uri.parse('tel:$phone');
    await launchUrl(uri);
  }

  Future<void> _showCollectDialog(Map<String, dynamic> job) async {
    final barcodeCtrl = TextEditingController();
    final cashCtrl = TextEditingController(
      text: (job['amountToCollect'] ?? 0).toString(),
    );
    bool customerConfirmed = true;

    await showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setSheetState) => Padding(
          padding: EdgeInsets.only(
            left: 20,
            right: 20,
            top: 20,
            bottom: MediaQuery.of(ctx).viewInsets.bottom + 20,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text('Collect Sample: ${job['bookingCode']}', style: const TextStyle(fontSize: 17, fontWeight: FontWeight.bold)),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: barcodeCtrl,
                      decoration: const InputDecoration(
                        labelText: 'Sample Tube Barcode / QR',
                        border: OutlineInputBorder(),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  IconButton.filledTonal(
                    onPressed: () async {
                      final scanned = await Navigator.of(ctx).push<String>(
                        MaterialPageRoute(builder: (_) => const BarcodeScannerPage()),
                      );
                      if (scanned != null) {
                        setSheetState(() => barcodeCtrl.text = scanned);
                      }
                    },
                    icon: const Icon(Icons.qr_code_scanner),
                    tooltip: 'Scan QR/Barcode',
                  ),
                ],
              ),
              const SizedBox(height: 12),
              TextField(
                controller: cashCtrl,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: 'Cash / UPI Collected on Visit (INR)',
                  border: OutlineInputBorder(),
                ),
              ),
              CheckboxListTile(
                value: customerConfirmed,
                onChanged: (v) => setSheetState(() => customerConfirmed = v ?? true),
                title: const Text('Customer confirmed sample sealing & timestamp', style: TextStyle(fontSize: 13)),
                contentPadding: EdgeInsets.zero,
              ),
              FilledButton(
                onPressed: () async {
                  if (barcodeCtrl.text.trim().isEmpty) return;
                  await ApiService.collectSample(
                    bookingId: job['bookingId'],
                    barcode: barcodeCtrl.text.trim(),
                    customerConfirmed: customerConfirmed,
                    cashCollected: double.tryParse(cashCtrl.text) ?? 0,
                  );
                  if (ctx.mounted) Navigator.of(ctx).pop();
                  _load();
                },
                child: const Text('Confirm Collection & Timestamp'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_phlebotomist != null ? 'Hi, ${_phlebotomist!['fullName']}' : 'Assigned Collections'),
        actions: [
          IconButton(onPressed: _load, icon: const Icon(Icons.refresh)),
          IconButton(
            onPressed: () async {
              await ApiService.setToken(null);
              if (!mounted) return;
              Navigator.of(context).pushReplacement(MaterialPageRoute(builder: (_) => const LoginScreen()));
            },
            icon: const Icon(Icons.logout),
          ),
        ],
      ),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : _error != null
              ? Center(child: Text(_error!))
              : _tabIndex == 0
                  ? _buildAssignedList()
                  : _tabIndex == 1
                      ? _buildHistoryList()
                      : _buildAdminContact(),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _tabIndex,
        onDestinationSelected: (i) => setState(() => _tabIndex = i),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.assignment), label: 'Assigned'),
          NavigationDestination(icon: Icon(Icons.history), label: 'History'),
          NavigationDestination(icon: Icon(Icons.support_agent), label: 'Admin Desk'),
        ],
      ),
    );
  }

  Widget _buildAssignedList() {
    if (_assignments.isEmpty) {
      return const Center(child: Text('No active assigned bookings right now.'));
    }
    return ListView.builder(
      padding: const EdgeInsets.all(14),
      itemCount: _assignments.length,
      itemBuilder: (ctx, idx) {
        final job = _assignments[idx] as Map<String, dynamic>;
        final items = (job['items'] as List<dynamic>).join(', ');
        return Card(
          margin: const EdgeInsets.only(bottom: 12),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(job['bookingCode'], style: const TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF0369A1))),
                    Chip(label: Text(job['status'].toString(), style: const TextStyle(fontSize: 11))),
                  ],
                ),
                Text('${job['patientName']} (${job['age'] ?? '-'} / ${job['gender']})', style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
                const SizedBox(height: 4),
                Text('Slot: ${job['collectionDate']} • ${job['timeSlot']}', style: const TextStyle(fontSize: 13)),
                Text('Address: ${job['collectionAddress']} (${job['pincode']})', style: const TextStyle(fontSize: 13, color: Colors.black54)),
                const SizedBox(height: 6),
                Text('Tests: $items', style: const TextStyle(fontSize: 12, color: Colors.teal)),
                Text('Payment: ${job['paymentStatus']} (Collect: ₹${job['amountToCollect']})', style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600)),
                const SizedBox(height: 12),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    OutlinedButton.icon(
                      onPressed: () => _openMaps(job['collectionAddress'], job['pincode']),
                      icon: const Icon(Icons.navigation, size: 16),
                      label: const Text('Navigate'),
                    ),
                    OutlinedButton.icon(
                      onPressed: () => _callCustomer(job['contactPhone']),
                      icon: const Icon(Icons.phone, size: 16),
                      label: const Text('Call'),
                    ),
                    ElevatedButton(
                      onPressed: () async {
                        await ApiService.acceptAssignment(job['bookingId']);
                        _load();
                      },
                      child: const Text('Accept'),
                    ),
                    FilledButton.icon(
                      onPressed: () => _showCollectDialog(job),
                      icon: const Icon(Icons.qr_code_scanner, size: 16),
                      label: const Text('Collect Sample'),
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

  Widget _buildHistoryList() {
    if (_history.isEmpty) return const Center(child: Text('No samples collected yet today.'));
    return ListView.builder(
      padding: const EdgeInsets.all(14),
      itemCount: _history.length,
      itemBuilder: (ctx, idx) {
        final s = _history[idx] as Map<String, dynamic>;
        return Card(
          child: ListTile(
            leading: const Icon(Icons.check_circle, color: Colors.teal),
            title: Text('${s['bookingCode']} • Barcode: ${s['barcode']}'),
            subtitle: Text('Collected at: ${s['collectedAt']}'),
          ),
        );
      },
    );
  }

  Widget _buildAdminContact() {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Operations & Dispatch Desk', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              const Text('Contact CRM supervisor for sample issues, address updates, or urgent lab drop-offs.'),
              const SizedBox(height: 16),
              FilledButton.icon(
                onPressed: () => _callCustomer('+911800000000'),
                icon: const Icon(Icons.call),
                label: const Text('Call Operations Supervisor'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class BarcodeScannerPage extends StatelessWidget {
  const BarcodeScannerPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Scan Sample Tube Barcode')),
      body: MobileScanner(
        onDetect: (capture) {
          final code = capture.barcodes.firstOrNull?.rawValue;
          if (code != null) {
            Navigator.of(context).pop(code);
          }
        },
      ),
    );
  }
}
