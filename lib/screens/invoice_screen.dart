import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class InvoiceScreen extends StatefulWidget {
  const InvoiceScreen({super.key});

  @override
  _InvoiceScreenState createState() => _InvoiceScreenState();
}

class _InvoiceScreenState extends State<InvoiceScreen> {
  final _formKey = GlobalKey<FormState>();
  final _customerCtrl = TextEditingController();
  final _amountCtrl = TextEditingController();

  @override
  void dispose() {
    _customerCtrl.dispose();
    _amountCtrl.dispose();
    super.dispose();
  }

  void _createInvoice() {
    if (!_formKey.currentState!.validate()) return;

    final customer = _customerCtrl.text.trim();
    final amount = _amountCtrl.text.trim();

    // Demo: show generated payment link dialog
    showDialog(
        context: context,
        builder: (_) => AlertDialog(
              title: Text('Invoice created'),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text('To: $customer'),
                  SizedBox(height: 8),
                  Text('Amount: USD $amount'),
                  SizedBox(height: 12),
                  Text('Payment link (demo): eHive://pay?amt=$amount')
                ],
              ),
              actions: [
                TextButton(
                    onPressed: () => Navigator.pop(context),
                    child: Text('Close')),
                ElevatedButton(
                    onPressed: () {
                      // Optional: try to open a USSD or deep link
                      final ussd = Uri.encodeComponent('*151*1*$amount#');
                      launchUrl(Uri.parse('tel:$ussd'));
                    },
                    child: Text('Simulate USSD'))
              ],
            ));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Create Invoice'),
      ),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Form(
            key: _formKey,
            child: Column(
              children: [
                TextFormField(
                  controller: _customerCtrl,
                  decoration:
                      InputDecoration(labelText: 'Customer name or phone'),
                  validator: (v) =>
                      v == null || v.trim().isEmpty ? 'Enter customer' : null,
                ),
                SizedBox(height: 12),
                TextFormField(
                  controller: _amountCtrl,
                  keyboardType: TextInputType.numberWithOptions(decimal: true),
                  decoration: InputDecoration(labelText: 'Amount (USD)'),
                  validator: (v) =>
                      v == null || v.trim().isEmpty ? 'Enter amount' : null,
                ),
                SizedBox(height: 18),
                ElevatedButton(
                    onPressed: _createInvoice, child: Text('Generate Invoice'))
              ],
            )),
      ),
    );
  }
}
