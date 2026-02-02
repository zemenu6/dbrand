import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:form_builder_validators/form_builder_validators.dart';

class ShoeFilterDialog extends StatefulWidget {
  final String? selectedBrand;
  final int? minSize;
  final int? maxSize;
  final double? minPrice;
  final double? maxPrice;
  final Function(String?, int?, int?, double?, double?) onApply;
  final VoidCallback onClear;

  const ShoeFilterDialog({
    super.key,
    this.selectedBrand,
    this.minSize,
    this.maxSize,
    this.minPrice,
    this.maxPrice,
    required this.onApply,
    required this.onClear,
  });

  @override
  State<ShoeFilterDialog> createState() => _ShoeFilterDialogState();
}

class _ShoeFilterDialogState extends State<ShoeFilterDialog> {
  final _formKey = GlobalKey<FormBuilderState>();
  final List<String> _brands = ['Nike', 'Adidas', 'Converse', 'Vans', 'Puma'];

  @override
  void initState() {
    super.initState();
    // Initialize form values
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_formKey.currentState != null) {
        _formKey.currentState!.patchValue({
          'brand': widget.selectedBrand,
          'minSize': widget.minSize?.toString(),
          'maxSize': widget.maxSize?.toString(),
          'minPrice': widget.minPrice?.toString(),
          'maxPrice': widget.maxPrice?.toString(),
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Filter Shoes'),
      content: SizedBox(
        width: double.maxFinite,
        child: FormBuilder(
          key: _formKey,
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                FormBuilderDropdown<String>(
                  name: 'brand',
                  decoration: const InputDecoration(
                    labelText: 'Brand',
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.branding_watermark),
                  ),
                  items: ['All', ..._brands]
                      .map((brand) => DropdownMenuItem(
                            value: brand == 'All' ? null : brand,
                            child: Text(brand),
                          ))
                      .toList(),
                ),
                const SizedBox(height: 16),
                
                Row(
                  children: [
                    Expanded(
                      child: FormBuilderTextField(
                        name: 'minSize',
                        decoration: const InputDecoration(
                          labelText: 'Min Size',
                          border: OutlineInputBorder(),
                          prefixIcon: Icon(Icons.accessibility_new),
                        ),
                        keyboardType: TextInputType.number,
                        validator: FormBuilderValidators.compose([
                          FormBuilderValidators.numeric(),
                          FormBuilderValidators.min(1),
                        ]),
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: FormBuilderTextField(
                        name: 'maxSize',
                        decoration: const InputDecoration(
                          labelText: 'Max Size',
                          border: OutlineInputBorder(),
                          prefixIcon: Icon(Icons.accessibility_new),
                        ),
                        keyboardType: TextInputType.number,
                        validator: FormBuilderValidators.compose([
                          FormBuilderValidators.numeric(),
                          FormBuilderValidators.min(1),
                        ]),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                
                Row(
                  children: [
                    Expanded(
                      child: FormBuilderTextField(
                        name: 'minPrice',
                        decoration: const InputDecoration(
                          labelText: 'Min Price',
                          border: OutlineInputBorder(),
                          prefixIcon: Icon(Icons.attach_money),
                        ),
                        keyboardType: TextInputType.number,
                        validator: FormBuilderValidators.compose([
                          FormBuilderValidators.numeric(),
                          FormBuilderValidators.min(0),
                        ]),
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: FormBuilderTextField(
                        name: 'maxPrice',
                        decoration: const InputDecoration(
                          labelText: 'Max Price',
                          border: OutlineInputBorder(),
                          prefixIcon: Icon(Icons.attach_money),
                        ),
                        keyboardType: TextInputType.number,
                        validator: FormBuilderValidators.compose([
                          FormBuilderValidators.numeric(),
                          FormBuilderValidators.min(0),
                        ]),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () {
            widget.onClear();
            Navigator.pop(context);
          },
          child: const Text('Clear'),
        ),
        TextButton(
          onPressed: () {
            Navigator.pop(context);
          },
          child: const Text('Cancel'),
        ),
        ElevatedButton(
          onPressed: () {
            if (_formKey.currentState?.saveAndValidate() ?? false) {
              final values = _formKey.currentState!.value;
              
              final brand = values['brand'] as String?;
              final minSize = values['minSize'] != null 
                  ? int.tryParse(values['minSize'].toString()) 
                  : null;
              final maxSize = values['maxSize'] != null 
                  ? int.tryParse(values['maxSize'].toString()) 
                  : null;
              final minPrice = values['minPrice'] != null 
                  ? double.tryParse(values['minPrice'].toString()) 
                  : null;
              final maxPrice = values['maxPrice'] != null 
                  ? double.tryParse(values['maxPrice'].toString()) 
                  : null;
              
              widget.onApply(brand, minSize, maxSize, minPrice, maxPrice);
            }
          },
          child: const Text('Apply'),
        ),
      ],
    );
  }
}
