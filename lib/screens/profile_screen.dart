import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';

import '../l10n/app_localizations.dart';
import '../providers/auth_provider.dart';
import '../services/api_service.dart';
import 'map_picker_screen.dart';

class ProfileScreen extends ConsumerStatefulWidget {
  final bool showAppBar;
  const ProfileScreen({super.key, this.showAppBar = true});

  @override
  ConsumerState<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends ConsumerState<ProfileScreen> {
  late TextEditingController _nameCtrl;
  final _passCtrl = TextEditingController();

  Uint8List? _pickedAvatarBytes;
  XFile? _pickedAvatarFile;

  String? _avatarUrl;
  String? _address;
  double? _lat;
  double? _lng;

  bool _saving = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    final u = ref.read(authProvider);
    _nameCtrl = TextEditingController(text: u?.name ?? '');
    _avatarUrl = u?.avatarUrl;
    _address = u?.address;
    _lat = u?.latitude;
    _lng = u?.longitude;
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _passCtrl.dispose();
    super.dispose();
  }

  Future<void> _pickAvatar() async {
    final img = await ImagePicker()
        .pickImage(source: ImageSource.gallery, maxWidth: 512);
    if (img == null) return;
    final bytes = await img.readAsBytes();
    if (!mounted) return;
    setState(() {
      _pickedAvatarFile = img;
      _pickedAvatarBytes = bytes;
    });
  }

  Future<void> _openMapPicker() async {
    final result = await Navigator.push<MapResult>(
      context,
      MaterialPageRoute(builder: (_) => const MapPickerScreen()),
    );
    if (result == null) return;
    setState(() {
      _lat = result.latitude;
      _lng = result.longitude;
      _address = result.address ?? 'Pinned location';
    });
  }

  Future<void> _save() async {
    if (_saving) return;
    final user = ref.read(authProvider);
    if (user == null) return;
    setState(() {
      _saving = true;
      _error = null;
    });

    final l = AppLocalizations.of(context);
    try {
      var avatarUrl = _avatarUrl;
      if (_pickedAvatarFile != null && _pickedAvatarBytes != null) {
        avatarUrl = await ApiService.uploadProductImage(
          _pickedAvatarFile!.name,
          _pickedAvatarBytes!,
        );
      }

      final payload = <String, dynamic>{};
      if (_nameCtrl.text.trim() != user.name) {
        payload['name'] = _nameCtrl.text.trim();
      }
      if (_passCtrl.text.isNotEmpty) {
        payload['password'] = _passCtrl.text;
      }
      if (avatarUrl != null && avatarUrl != user.avatarUrl) {
        payload['avatar_url'] = avatarUrl;
      }
      if (_address != null) payload['address'] = _address;
      if (_lat != null) payload['latitude'] = _lat;
      if (_lng != null) payload['longitude'] = _lng;

      final res = await ApiService.updateProfile(user.id, payload);
      if (res['error'] != null) throw Exception(res['error']);

      ref.read(authProvider.notifier).state = user.copyWith(
        name: _nameCtrl.text.trim(),
        avatarUrl: avatarUrl,
        address: _address,
        latitude: _lat,
        longitude: _lng,
      );

      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l.t('profile_updated'))),
      );
      if (widget.showAppBar) Navigator.pop(context);
    } catch (e) {
      if (!mounted) return;
      setState(() => _error = e.toString());
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);

    final body = ListView(
      padding: const EdgeInsets.all(20),
      children: [
        Center(
          child: GestureDetector(
            onTap: _pickAvatar,
            child: Stack(
              children: [
                CircleAvatar(
                  radius: 56,
                  backgroundColor: Colors.teal.shade100,
                  backgroundImage: _pickedAvatarBytes != null
                      ? MemoryImage(_pickedAvatarBytes!) as ImageProvider
                      : (_avatarUrl != null && _avatarUrl!.isNotEmpty
                      ? NetworkImage(
                      ApiService.productImageUrl(_avatarUrl!))
                      : null),
                  child: _pickedAvatarBytes == null &&
                      (_avatarUrl == null || _avatarUrl!.isEmpty)
                      ? const Icon(Icons.person,
                      size: 56, color: Colors.teal)
                      : null,
                ),
                Positioned(
                  bottom: 0,
                  right: 0,
                  child: CircleAvatar(
                    radius: 16,
                    backgroundColor: Colors.teal,
                    child: const Icon(Icons.camera_alt,
                        size: 16, color: Colors.white),
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 24),
        TextField(
          controller: _nameCtrl,
          decoration: InputDecoration(
            labelText: l.t('full_name'),
            prefixIcon: const Icon(Icons.person_outline),
            border: const OutlineInputBorder(),
          ),
        ),
        const SizedBox(height: 16),
        TextField(
          controller: _passCtrl,
          obscureText: true,
          decoration: InputDecoration(
            labelText: l.t('new_password_hint'),
            prefixIcon: const Icon(Icons.lock_outline),
            border: const OutlineInputBorder(),
          ),
        ),
        const SizedBox(height: 16),
        Card(
          child: ListTile(
            leading: const Icon(Icons.map, color: Colors.teal),
            title: Text(_address ?? l.t('choose_address')),
            subtitle: _lat != null && _lng != null
                ? Text(
                '${_lat!.toStringAsFixed(5)}, ${_lng!.toStringAsFixed(5)}')
                : null,
            trailing: const Icon(Icons.chevron_right),
            onTap: _openMapPicker,
          ),
        ),
        const SizedBox(height: 16),
        if (_error != null)
          Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: Text(_error!, style: const TextStyle(color: Colors.red)),
          ),
        SizedBox(
          height: 50,
          child: FilledButton.icon(
            onPressed: _saving ? null : _save,
            icon: _saving
                ? const SizedBox(
              width: 18,
              height: 18,
              child: CircularProgressIndicator(strokeWidth: 2),
            )
                : const Icon(Icons.save),
            label: Text(_saving ? l.t('saving') : l.t('save')),
          ),
        ),
      ],
    );

    if (!widget.showAppBar) return Scaffold(body: body);

    return Scaffold(
      appBar: AppBar(
        title: Text(l.t('profile')),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
      ),
      body: body,
    );
  }
}