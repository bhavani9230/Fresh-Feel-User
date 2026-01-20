import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

import '../../../controllers/address_controller.dart';
import '../../../data/models/user_address_model.dart';

class AddressForm extends StatefulWidget {
  const AddressForm({super.key});

  @override
  State<AddressForm> createState() => _AddressFormState();
}

class _AddressFormState extends State<AddressForm> {
  final _formKey = GlobalKey<FormState>();
  final AddLocationController controller = Get.find<AddLocationController>();
  AddressLocation selectedLocation = AddressLocation.Home;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('ADDRESS'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'EDIT ADDRESS',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.grey[700],
                ),
              ),
              const SizedBox(height: 16.0),

              // Name field
              TextFormField(
                initialValue: 'Pavan',
                decoration: const InputDecoration(
                  labelText: 'Name *',
                ),
              ),
              const SizedBox(height: 16.0),

              // Mobile field
              TextFormField(
                initialValue: '8121435417',
                decoration: const InputDecoration(
                  labelText: 'Mobile *',
                ),
                keyboardType: TextInputType.phone,
              ),
              const SizedBox(height: 16.0),

              const Divider(),

              // Pincode and State fields (Row)
              Row(
                children: [
                  Expanded(
                    child: TextFormField(
                      initialValue: '500032',
                      decoration: const InputDecoration(
                        labelText: 'Pincode *',
                      ),
                      keyboardType: TextInputType.number,
                    ),
                  ),
                  const SizedBox(width: 16.0),
                  Expanded(
                    child: TextFormField(
                      initialValue: 'TELANGANA',
                      decoration: const InputDecoration(
                        labelText: 'State *',
                      ),
                      enabled: false,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16.0),

              // Address field
              TextFormField(
                initialValue: "404, SAI's Magna Park View Towers, Telecom Nag",
                decoration: const InputDecoration(
                  labelText: 'Address (House No, Building, Street, Area) *',
                ),
                maxLines: 2,
              ),
              const SizedBox(height: 16.0),

              // Locality/Town field
              TextFormField(
                initialValue: 'Gachibowli',
                decoration: const InputDecoration(
                  labelText: 'Locality/Town *',
                ),
              ),
              const SizedBox(height: 16.0),

              // City/District field
              TextFormField(
                initialValue: 'Hyderabad',
                decoration: const InputDecoration(
                  labelText: 'City/District *',
                ),
              ),
              const SizedBox(height: 24.0),

              // Cancel and Save buttons
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      child: const Text('CANCEL'),
                    ),
                  ),
                  const SizedBox(width: 16.0),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () {
                        if (_formKey.currentState!.validate()) {
                          // Save action
                        }
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.pinkAccent,
                      ),
                      child: Text('SAVE'),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
