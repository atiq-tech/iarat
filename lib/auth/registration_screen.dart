import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:iarat/auth/login_screen.dart';
import 'package:image_picker/image_picker.dart';

class RegistrationScreen extends StatefulWidget {
  const RegistrationScreen({super.key});

  @override
  State<RegistrationScreen> createState() => _RegistrationScreenState();
}

class _RegistrationScreenState extends State<RegistrationScreen> {
  static const _blue = Color(0xFF91D0EC);
  static const _green = Color(0xFF16743B);
  final _formKey = GlobalKey<FormState>();
  final _customerId = TextEditingController(text: 'C00001');
  final _customerName = TextEditingController();
  final _ownerName = TextEditingController();
  final _address = TextEditingController();
  final _mobile = TextEditingController();
  final _officePhone = TextEditingController();
  final _previousDue = TextEditingController(text: '0');
  final _creditLimit = TextEditingController(text: '0');
  final _username = TextEditingController();
  final _password = TextEditingController();

  final List<String> _areas = ['Dhaka', 'Chattogram', 'Rajshahi', 'Khulna'];
  String _selectedArea = 'Dhaka';
  String _customerType = 'Retail';
  Uint8List? _selectedImageBytes;
  bool _hidePassword = true;

  @override
  void dispose() {
    _customerId.dispose();
    _customerName.dispose();
    _ownerName.dispose();
    _address.dispose();
    _mobile.dispose();
    _officePhone.dispose();
    _previousDue.dispose();
    _creditLimit.dispose();
    _username.dispose();
    _password.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        backgroundColor: const Color(0xFFF3F6F7),
        appBar: AppBar(
          backgroundColor: const Color(0xFFF3F6F7),
          title: const Text('Registration'),
          titleTextStyle: const TextStyle(
            color: Color(0xFF17221D),
            fontSize: 20,
            fontWeight: FontWeight.w700,
          ),
        ),
        body: SafeArea(
          top: false,
          child: LayoutBuilder(
            builder: (context, constraints) {
              final wide = constraints.maxWidth >= 780;
              return SingleChildScrollView(
                padding: EdgeInsets.all(wide ? 24 : 14),
                child: Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 1250),
                    child: Container(
                      padding: EdgeInsets.all(wide ? 20 : 15),
                      decoration: BoxDecoration(
                        color: _blue,
                        borderRadius: BorderRadius.circular(9),
                        border: Border.all(color: const Color(0xFF839DA7)),
                        boxShadow: const [
                          BoxShadow(
                            color: Color(0x18000000),
                            blurRadius: 3,
                            offset: Offset(0, 2),
                          ),
                        ],
                      ),
                      child: Form(
                        key: _formKey,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Customer Entry Form',
                              style: TextStyle(
                                color: Color(0xFF182C36),
                                fontSize: 16,
                                fontStyle: FontStyle.italic,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            const SizedBox(height: 10),
                            if (wide)
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Expanded(child: _leftFields()),
                                  const SizedBox(width: 28),
                                  Expanded(child: _rightFields()),
                                  const SizedBox(width: 24),
                                  SizedBox(width: 140, child: _imagePicker()),
                                ],
                              )
                            else ...[
                              _leftFields(),
                              const SizedBox(height: 8),
                              _rightFields(),
                              const SizedBox(height: 14),
                              Center(child: SizedBox(width: 150, child: _imagePicker())),
                            ],
                            const SizedBox(height: 14),
                            Align(
                              alignment: Alignment.centerRight,
                              child: Wrap(
                                spacing: 9,
                                children: [
                                  SizedBox(
                                    width: 94,
                                    height: 40,
                                    child: OutlinedButton(
                                      onPressed: _resetForm,
                                      style: OutlinedButton.styleFrom(
                                        backgroundColor: const Color(0xFFBD483D),
                                        foregroundColor: Colors.white,
                                        side: BorderSide.none,
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(8),
                                        ),
                                      ),
                                      child: const Text('Reset'),
                                    ),
                                  ),
                                  SizedBox(
                                    width: 94,
                                    height: 40,
                                    child: FilledButton(
                                      onPressed: _save,
                                      style: FilledButton.styleFrom(
                                        backgroundColor: const Color(0xFF428BC7),
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(8),
                                        ),
                                      ),
                                      child: const Text('Save'),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      );

  Widget _leftFields() => Column(
        children: [
          _field('Customer ID:', _customerId, enabled: false),
          _field('Customer Name:', _customerName, required: true),
          _field('Owner Name:', _ownerName, required: true),
          _field('Address:', _address, required: true),
          _field(
            'Mobile:',
            _mobile,
            required: true,
            keyboardType: TextInputType.phone,
          ),
          _areaField(),
        ],
      );

  Widget _rightFields() => Column(
        children: [
          _field('Office Phone:', _officePhone, keyboardType: TextInputType.phone),
          _field('Previous Due:', _previousDue, keyboardType: TextInputType.number),
          _field('Credit Limit:', _creditLimit, keyboardType: TextInputType.number),
          _field('Username:', _username, required: true, hint: 'Login username'),
          _field(
            'Password:',
            _password,
            required: true,
            hint: 'Login password',
            obscureText: _hidePassword,
            suffix: IconButton(
              padding: EdgeInsets.zero,
              constraints: const BoxConstraints.tightFor(width: 30, height: 30),
              onPressed: () => setState(() => _hidePassword = !_hidePassword),
              icon: Icon(
                _hidePassword ? Icons.visibility_off : Icons.visibility,
                size: 18,
              ),
            ),
          ),
          _customerTypeField(),
        ],
      );

  Widget _field(
    String label,
    TextEditingController controller, {
    bool required = false,
    bool enabled = true,
    String? hint,
    TextInputType keyboardType = TextInputType.text,
    bool obscureText = false,
    Widget? suffix,
  }) => Padding(
        padding: const EdgeInsets.only(bottom: 5),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              width: 130,
              height: 32,
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  label,
                  style: const TextStyle(
                    color: Color(0xFF263A45),
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ),
            Expanded(
              child: TextFormField(
                  controller: controller,
                  enabled: enabled,
                  keyboardType: keyboardType,
                  obscureText: obscureText,
                  style: const TextStyle(fontSize: 13, height: 1.2),
                  decoration: _fieldDecoration(hint: hint, suffix: suffix),
                  validator: required
                      ? (value) => value == null || value.trim().isEmpty
                          ? '${label.replaceAll(':', '')} is required'
                          : null
                      : null,
                ),
            ),
          ],
        ),
      );

  Widget _areaField() => Padding(
        padding: const EdgeInsets.only(bottom: 5),
        child: Row(
          children: [
            const SizedBox(
              width: 130,
              height: 32,
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'Area:',
                  style: TextStyle(
                    color: Color(0xFF263A45),
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ),
            Expanded(
              child: Row(
                children: [
                  Expanded(
                    child: SizedBox(
                      height: 32,
                      child: DropdownButtonFormField<String>(
                        value: _selectedArea,
                        isExpanded: true,
                        decoration: _fieldDecoration(),
                        icon: const Icon(Icons.keyboard_arrow_down, size: 18),
                        items: _areas
                            .map((area) => DropdownMenuItem(
                                  value: area,
                                  child: Text(area, style: const TextStyle(fontSize: 13)),
                                ))
                            .toList(),
                        onChanged: (value) {
                          if (value != null) setState(() => _selectedArea = value);
                        },
                      ),
                    ),
                  ),
                  const SizedBox(width: 5),
                  SizedBox(
                    height: 32,
                    width: 36,
                    child: FilledButton(
                      onPressed: _addArea,
                      style: FilledButton.styleFrom(
                        padding: EdgeInsets.zero,
                        backgroundColor: const Color(0xFF278FAF),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(4),
                        ),
                      ),
                      child: const Icon(Icons.add, size: 19),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      );

  Widget _customerTypeField() => Padding(
        padding: const EdgeInsets.only(top: 1, bottom: 4),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const SizedBox(
              width: 130,
              child: Text(
                'Customer Type:',
                style: TextStyle(
                  color: Color(0xFF263A45),
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            Expanded(
              child: Wrap(
                spacing: 1,
                children: ['Retail', 'Wholesale', 'Farmer'].map((type) {
                  return InkWell(
                    onTap: () => setState(() => _customerType = type),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Radio<String>(
                          value: type,
                          groupValue: _customerType,
                          onChanged: (value) {
                            if (value != null) {
                              setState(() => _customerType = value);
                            }
                          },
                          materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                          visualDensity: VisualDensity.compact,
                        ),
                        Text(type, style: const TextStyle(fontSize: 12)),
                      ],
                    ),
                  );
                }).toList(),
              ),
            ),
          ],
        ),
      );

  Widget _imagePicker() => Column(
        children: [
          Container(
            width: 100,
            height: 100,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: const Color(0xFFE6E8E9),
              border: Border.all(color: Colors.white, width: 2),
            ),
            clipBehavior: Clip.antiAlias,
            child: _selectedImageBytes == null
                ? const Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.image_not_supported_outlined,
                          color: Color(0xFF9AA0A3), size: 35),
                      SizedBox(height: 3),
                      Text(
                        'NO IMAGE\nAVAILABLE',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: Color(0xFF9AA0A3),
                          fontSize: 11,
                          height: 1.05,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ],
                  )
                : Image.memory(_selectedImageBytes!, fit: BoxFit.cover),
          ),
          const SizedBox(height: 5),
          SizedBox(
            height: 32,
            child: FilledButton(
              onPressed: _chooseImage,
              style: FilledButton.styleFrom(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                backgroundColor: const Color(0xFF278FAF),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(3),
                ),
              ),
              child: const Text('Select Image', style: TextStyle(fontSize: 12)),
            ),
          ),
        ],
      );

  InputDecoration _fieldDecoration({String? hint, Widget? suffix}) => InputDecoration(
        hintText: hint,
        filled: true,
        fillColor: Colors.white,
        contentPadding: const EdgeInsets.symmetric(horizontal: 7, vertical: 5),
        isDense: true,
        suffixIcon: suffix,
        suffixIconConstraints: const BoxConstraints(minWidth: 34, minHeight: 30),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(4),
          borderSide: const BorderSide(color: Color(0xFFD5DADD)),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(4),
          borderSide: const BorderSide(color: Color(0xFFD5DADD)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(4),
          borderSide: const BorderSide(color: Color(0xFF318FB7)),
        ),
        disabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(4),
          borderSide: const BorderSide(color: Color(0xFFD5DADD)),
        ),
      );

  Future<void> _chooseImage() async {
    final file = await ImagePicker().pickImage(
      source: ImageSource.gallery,
      imageQuality: 85,
      maxWidth: 1400,
    );
    if (file == null) return;
    final bytes = await file.readAsBytes();
    if (mounted) setState(() => _selectedImageBytes = bytes);
  }

  Future<void> _addArea() async {
    final controller = TextEditingController();
    final area = await showDialog<String>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Add area'),
        content: TextField(
          controller: controller,
          autofocus: true,
          decoration: const InputDecoration(hintText: 'Enter area name'),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, controller.text.trim()),
            child: const Text('Add'),
          ),
        ],
      ),
    );
    controller.dispose();
    if (area != null && area.isNotEmpty) {
      setState(() {
        if (!_areas.contains(area)) _areas.add(area);
        _selectedArea = area;
      });
    }
  }

  void _resetForm() {
    _formKey.currentState?.reset();
    for (final controller in [
      _customerName,
      _ownerName,
      _address,
      _mobile,
      _officePhone,
      _username,
      _password,
    ]) {
      controller.clear();
    }
    _customerId.text = 'C00001';
    _previousDue.text = '0';
    _creditLimit.text = '0';
    setState(() {
      _selectedArea = 'Dhaka';
      _customerType = 'Retail';
      _selectedImageBytes = null;
      _hidePassword = true;
    });
  }

  void _save() {
    if (!_formKey.currentState!.validate()) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Customer registration saved.')),
    );
    Navigator.of(context).pushReplacement(
      MaterialPageRoute<void>(builder: (_) => const LogInScreen()),
    );
  }
}
