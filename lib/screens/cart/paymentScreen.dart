// ignore_for_file: file_names, library_private_types_in_public_api

import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class PaymentScreen extends StatefulWidget {
  static const routName = "/paymentScreen";

  const PaymentScreen({super.key});

  @override
  _PaymentScreenState createState() => _PaymentScreenState();
}

class _PaymentScreenState extends State<PaymentScreen> {
  final _formKey = GlobalKey<FormState>();
  String _cardNumber = '';
  String _expirationDate = '';
  String _cvv = '';
  String _cardType = '';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Payment'),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                TextFormField(
                  decoration: const InputDecoration(labelText: 'Card Number'),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter a card number';
                    }
                    return null;
                  },
                  onSaved: (value) {
                    _cardNumber = value!;
                  },
                ),
                TextFormField(
                  decoration: const InputDecoration(labelText: 'Expiration Date'),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter an expiration date';
                    }
                    return null;
                  },
                  onSaved: (value) {
                    _expirationDate = value!;
                  },
                ),
                TextFormField(
                  decoration: const InputDecoration(labelText: 'CVV'),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter a CVV';
                    }
                    return null;
                  },
                  onSaved: (value) {
                    _cvv = value!;
                  },
                ),
                DropdownButtonFormField<String>(
                  decoration: const InputDecoration(labelText: 'Card Type'),
                  value: _cardType,
                  onChanged: (value) {
                    setState(() {
                      _cardType = value!;
                    });
                  },
                  items: const [
                    DropdownMenuItem(
                      value: 'Visa',
                      child: Text('Visa'),
                    ),
                    DropdownMenuItem(
                      value: 'Mastercard',
                      child: Text('Mastercard'),
                    ),
                    DropdownMenuItem(
                      value: 'American Express',
                      child: Text('American Express'),
                    ),
                  ],
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please select a card type';
                    }
                    return null;
                  },
                  onSaved: (value) {
                    _cardType = value!;
                  },
                ),
                ElevatedButton(
                  onPressed: () async {
                    if (_formKey.currentState!.validate()) {
                      _formKey.currentState!.save();
                      // Save the payment information to Firestore.
                      final FirebaseFirestore firestore = FirebaseFirestore.instance;
                      final User? user = FirebaseAuth.instance.currentUser;
                      if (user!= null) {
                        firestore.collection('user_payments').add({
                          'userId': user.uid,
                          'cardNumber': _cardNumber,
                          'expirationDate': _expirationDate,
                          'cvv': _cvv,
                          'cardType': _cardType,
                        });
                        Navigator.pop(context);
                      }
                    }
                  },
                  child: const Text('Save'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}