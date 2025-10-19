import 'package:flutter/material.dart';
import '../models/product_data.dart';
import '../widgets/form_fields.dart';
import '../widgets/category_radio_group.dart';
import '../widgets/result_dialog.dart';

class ProductFormScreen extends StatefulWidget {
  const ProductFormScreen({super.key});

  @override
  State<ProductFormScreen> createState() => _ProductFormScreenState();
}

class _ProductFormScreenState extends State<ProductFormScreen> {
  final _formKey = GlobalKey<FormState>();

  final _nameCtrl = TextEditingController();
  final _serialCtrl = TextEditingController();
  final _priceCtrl = TextEditingController();

  String _selectedCategory = 'Electronics';

  void _submitForm() {
    if (_formKey.currentState!.validate()) {
      final product = ProductData.fromControllers(
        nameCtrl: _nameCtrl,
        serialCtrl: _serialCtrl,
        priceCtrl: _priceCtrl,
        category: _selectedCategory,
      );

      showDialog(
        context: context,
        builder: (_) => ResultDialog(
          title: 'Product Registered',
          data: product.toMap(),
        ),
      );
    }
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _serialCtrl.dispose();
    _priceCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Product Registration Form')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              CustomTextFormField(
                controller: _nameCtrl,
                label: 'Product Name',
                validator: (value) =>
                value!.isEmpty ? 'Enter product name' : null,
              ),
              CustomTextFormField(
                controller: _serialCtrl,
                label: 'Serial Number',
                validator: (value) =>
                value!.isEmpty ? 'Enter serial number' : null,
              ),
              CustomTextFormField(
                controller: _priceCtrl,
                label: 'Price',
                keyboardType: TextInputType.number,
                validator: (value) {
                  if (value!.isEmpty) return 'Enter price';
                  final price = double.tryParse(value);
                  if (price == null || price <= 0) {
                    return 'Enter a valid positive number';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 10),
              CategoryRadioGroup(
                selectedCategory: _selectedCategory,
                onChanged: (val) {
                  setState(() {
                    _selectedCategory = val!;
                  });
                },
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: _submitForm,
                child: const Text('Submit'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
