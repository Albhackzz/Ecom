// ignore_for_file: use_build_context_synchronously, library_private_types_in_public_api

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class AddressScreen extends StatefulWidget {
  static const routName = "/AddressScreen";
  const AddressScreen({super.key});

  @override
  _AddressScreenState createState() => _AddressScreenState();
}

class _AddressScreenState extends State<AddressScreen> {
  final _formKey = GlobalKey<FormState>();
  String _street = '';
  String _city = '';
  String _state = '';
  String _zipCode = '';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Address'),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: <Widget>[
            Form(
              key: _formKey,
              child: Column(
                children: <Widget>[
                  TextFormField(
                    decoration: const InputDecoration(labelText: 'Street'),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter a street';
                      }
                      return null;
                    },
                    onSaved: (value) {
                      _street = value!;
                    },
                  ),
                  TextFormField(
                    decoration: const InputDecoration(labelText: 'City'),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter a city';
                      }
                      return null;
                    },
                    onSaved: (value) {
                      _city = value!;
                    },
                  ),
                  TextFormField(
                    decoration: const InputDecoration(labelText: 'State'),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter a state';
                      }
                      return null;
                    },
                    onSaved: (value) {
                      _state = value!;
                    },
                  ),
                  TextFormField(
                    decoration: const InputDecoration(labelText: 'Zip Code'),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter a zip code';
                      }
                      return null;
                    },
                    onSaved: (value) {
                      _zipCode = value!;
                    },
                  ),
                ],),
            ),
            ElevatedButton(
              onPressed: () async {
                if (_formKey.currentState!.validate()) {
                  _formKey.currentState!.save();
                  // Save the address details to Firestore.
                  try {
                    final FirebaseFirestore firestore = FirebaseFirestore.instance;
                    await firestore.collection('user_addresses').add({
                      'street': _street,
                      'city': _city,
                      'state': _state,
                      'zipCode': _zipCode,
                      'userId': FirebaseAuth.instance.currentUser!.uid,
                    });
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Address saved successfully')),
                    );
                  } catch (e) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('Error saving address: $e')),
                    );
                  }
                  Navigator.pop(context);
                }
              },
              child: const Text('Save'),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.pop(context);
        },
        child: const Icon(Icons.arrow_back),
      ),
    );
  }
}