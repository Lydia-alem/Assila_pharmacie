import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';
import '../l10n/app_localizations.dart';
import '../models/product.dart';
import '../services/api_service.dart';

class AddEditProductScreen extends ConsumerStatefulWidget {
  final Product? product;
  const AddEditProductScreen({super.key, this.product});
  @override
  ConsumerState<AddEditProductScreen> createState() =>
      _AddEditProductScreenState();
}

class _AddEditProductScreenState extends ConsumerState<AddEditProductScreen> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _name, _desc, _price, _qty;
  XFile? _selectedImage;
  Uint8List? _selectedImageBytes;
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    final p = widget.product;
    _name = TextEditingController(text: p?.name ?? '');
    _desc = TextEditingController(text: p?.description ?? '');
    _price = TextEditingController(text: p?.price.toString() ?? '');
    _qty = TextEditingController(text: p?.quantity.toString() ?? '');
  }

  Future<void> _pickImage() async {
    final image = await ImagePicker().pickImage(source: ImageSource.gallery);
    if (image == null) return;
    final bytes = await image.readAsBytes();
    if (!mounted) return;
    setState(() {
      _selectedImage = image;
      _selectedImageBytes = bytes;
    });
  }

  Future<void> _save() async {
    if (_saving || !_formKey.currentState!.validate()) return;
    setState(() => _saving = true);

    final l = AppLocalizations.of(context);
    try {
      var imageUrl = widget.product?.imageUrl;
      final selectedImage = _selectedImage;
      final imageBytes = _selectedImageBytes;
      if (selectedImage != null && imageBytes != null) {
        imageUrl = await ApiService.uploadProductImage(
          selectedImage.name,
          imageBytes,
        );
      }

      final p = Product(
        id: widget.product?.id,
        name: _name.text.trim(),
        description: _desc.text.trim(),
        price: double.parse(_price.text),
        quantity: int.parse(_qty.text),
        imageUrl: imageUrl,
      );

      if (widget.product == null) {
        await ApiService.addProduct(p);
      } else {
        await ApiService.updateProduct(p);
      }
      if (!mounted) return;
      Navigator.pop(context);
    } catch (error) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('${l.t('could_not_save')}: $error'),
        ),
      );
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  Widget _imagePreview() {
    final bytes = _selectedImageBytes;
    if (bytes != null) return Image.memory(bytes, fit: BoxFit.cover);
    final imageUrl = widget.product?.imageUrl;
    if (imageUrl != null && imageUrl.isNotEmpty) {
      return Image.network(
        ApiService.productImageUrl(imageUrl),
        fit: BoxFit.cover,
        errorBuilder: (_, __, ___) => _imagePlaceholder(),
      );
    }
    return _imagePlaceholder();
  }

  Widget _imagePlaceholder() => const Center(
    child: Icon(Icons.add_photo_alternate_outlined, size: 56),
  );

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final isEdit = widget.product != null;
    return Scaffold(
      appBar: AppBar(
        title: Text(isEdit ? l.t('edit_product') : l.t('new_product')),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              SizedBox(
                height: 190,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: ColoredBox(
                    color: Colors.teal.shade50,
                    child: _imagePreview(),
                  ),
                ),
              ),
              const SizedBox(height: 10),
              OutlinedButton.icon(
                onPressed: _saving ? null : _pickImage,
                icon: const Icon(Icons.photo_library_outlined),
                label: Text(_selectedImage == null
                    ? l.t('product_photo_choose')
                    : l.t('product_photo_change')),
              ),
              const SizedBox(height: 14),
              TextFormField(
                controller: _name,
                decoration: InputDecoration(
                  labelText: l.t('product_name'),
                  border: const OutlineInputBorder(),
                ),
                validator: (v) =>
                (v == null || v.isEmpty) ? l.t('required') : null,
              ),
              const SizedBox(height: 14),
              TextFormField(
                controller: _desc,
                maxLines: 3,
                decoration: InputDecoration(
                  labelText: l.t('product_description'),
                  border: const OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 14),
              TextFormField(
                controller: _price,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  labelText: l.t('product_price_da'),
                  border: const OutlineInputBorder(),
                ),
                validator: (v) =>
                (double.tryParse(v ?? '') == null)
                    ? l.t('invalid_number')
                    : null,
              ),
              const SizedBox(height: 14),
              TextFormField(
                controller: _qty,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  labelText: l.t('product_quantity'),
                  border: const OutlineInputBorder(),
                ),
                validator: (v) =>
                (int.tryParse(v ?? '') == null)
                    ? l.t('invalid_number')
                    : null,
              ),
              const SizedBox(height: 24),
              FilledButton.icon(
                onPressed: _saving ? null : _save,
                icon: _saving
                    ? const SizedBox(
                  width: 18,
                  height: 18,
                  child: CircularProgressIndicator(strokeWidth: 2),
                )
                    : const Icon(Icons.save),
                label: Text(_saving
                    ? l.t('saving')
                    : (isEdit ? l.t('update') : l.t('create'))),
              ),
            ],
          ),
        ),
      ),
    );
  }
}