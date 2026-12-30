import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_typeahead/flutter_typeahead.dart';
import 'package:dio/dio.dart';
import 'package:iarat/api_services/api_service.dart';
import 'package:iarat/auth/login_screen.dart';
import 'package:iarat/models/area_model.dart';
import 'package:iarat/providers/area_provider.dart';
import 'package:provider/provider.dart';

class RegistrationScreen extends StatefulWidget {
  const RegistrationScreen({super.key});

  @override
  State<RegistrationScreen> createState() => _RegistrationScreenState();
}

class _RegistrationScreenState extends State<RegistrationScreen> {
  static const _inputInk = Color(0xFF26332D);
  static const _deepGreen = Color(0xFF315B48);
  final _formKey = GlobalKey<FormState>();
  final _customerName = TextEditingController();
  final _address = TextEditingController();
  final _mobile = TextEditingController();
  final _areaController = TextEditingController();
  final _username = TextEditingController();
  final _password = TextEditingController();

  String _selectedArea = '';
  String _selectedAreaId = '';
  //Uint8List? _selectedImageBytes;
  bool _hidePassword = true;
  bool _isRegistering = false;

  @override
  void initState() {
    super.initState();
    Provider.of<AreaProvider>(context, listen: false).getArea();
  }

  @override
  void dispose() {
    _customerName.dispose();
    _address.dispose();
    _mobile.dispose();
    _areaController.dispose();
    _username.dispose();
    _password.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        backgroundColor: const Color(0xFFF3F6F4),
        body: SafeArea(
          child: LayoutBuilder(builder: (context, constraints) {
            final allAreaData = Provider.of<AreaProvider>(context).areaList;
            final wide = constraints.maxWidth >= 760;
            return Container(
              decoration: const BoxDecoration(color: Color(0xFFF3F6F4)),
              child: SingleChildScrollView(
                padding: EdgeInsets.fromLTRB(wide ? 24 : 18, 8, wide ? 24 : 18, 26),
                child: Center(child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 620),
                  child: Form(key: _formKey, child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                    Align(alignment: Alignment.centerLeft, child: IconButton(onPressed: () => Navigator.maybePop(context), icon: const Icon(Icons.arrow_back_rounded, color: _deepGreen))),
                    const SizedBox(height: 2),
                    const Text('Register', textAlign: TextAlign.center, style: TextStyle(color: Color.fromARGB(255, 3, 102, 49), fontSize: 25, fontWeight: FontWeight.w700)),
                    const SizedBox(height: 24),
                    Container(
                      padding: EdgeInsets.all(wide ? 24 : 18),
                      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(18), border: Border.all(color: const Color(0xFFE1E8E3)), boxShadow: const [BoxShadow(color: Color(0x0C20352A), blurRadius: 18, offset: Offset(0, 6))]),
                      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                        if (wide) Row(crossAxisAlignment: CrossAxisAlignment.start, children: [Expanded(child: _leftFields(allAreaData)), const SizedBox(width: 18), Expanded(child: _rightFields())]) else ...[_leftFields(allAreaData), _rightFields()],
                        const SizedBox(height: 4),
                        SizedBox(
                          height: 46,
                          child: FilledButton(
                            onPressed: _isRegistering ? null : _save,
                            style: FilledButton.styleFrom(
                              backgroundColor: const Color.fromARGB(255, 4, 112, 51),
                              foregroundColor: Colors.white,
                              disabledBackgroundColor: const Color(0xFF8AA996),
                              elevation: 0,
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                            ),
                            child: _isRegistering
                                ? const SizedBox.square(
                                    dimension: 20,
                                    child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white),
                                  )
                                : const Text('Create Account', style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700)),
                          ),
                        ),
                        const SizedBox(height: 8),
                        SizedBox(height: 42, child: OutlinedButton(onPressed: () => Navigator.maybePop(context), style: OutlinedButton.styleFrom(foregroundColor: _deepGreen, backgroundColor: const Color(0xFFF6F8F6), side: const BorderSide(color: Color.fromARGB(255, 3, 114, 31)), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10))), child: const Text('Cancel', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600)))),
                        Align(alignment: Alignment.centerRight, child: TextButton(onPressed: _resetForm, style: TextButton.styleFrom(foregroundColor: const Color.fromARGB(255, 8, 107, 46)), child: const Text('Reset form', style: TextStyle(fontSize: 12)))),
                      ]),
                    ),
                  ])),
                )),
              ),
            );
          }),
        ),
      );

  Widget _leftFields(List<AreaModel> allAreaData) => Column(
        children: [
          _field('Name:', _customerName, required: true, icon: Icons.person_outline_rounded),
          _field('Address:', _address, required: true, icon: Icons.location_on_outlined),
          _field(
            'Mobile:',
            _mobile,
            required: true,
            keyboardType: TextInputType.phone,
            icon: Icons.phone_outlined,
          ),
          _areaField(allAreaData),
        ],
      );

  Widget _rightFields() => Column(
        children: [
          _field('Username:', _username, required: true, hint: 'Enter username', icon: Icons.person_outline_rounded),
          _field(
            'Password:',
            _password,
            required: true,
            hint: 'Login password',
            icon: Icons.lock_outline_rounded,
            obscureText: _hidePassword,
            suffix: IconButton(
              padding: EdgeInsets.zero,
              constraints: const BoxConstraints.tightFor(width: 30, height: 30),
              onPressed: () => setState(() => _hidePassword = !_hidePassword),
              icon: Icon(
                _hidePassword ? Icons.visibility_off : Icons.visibility,
                size: 18,
                color: const Color(0xFF64816E),
              ),
            ),
          ),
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
    IconData icon = Icons.edit_outlined,
  }) => Padding(
        padding: const EdgeInsets.only(bottom: 13),
        child: SizedBox(
                height: 43.h,
                child: TextFormField(
                      controller: controller,
                      enabled: enabled,
                      keyboardType: keyboardType,
                      obscureText: obscureText,
                      style: TextStyle(fontSize: 12.sp, color: _inputInk),
                      decoration: _fieldDecoration(hint: hint ?? label.replaceAll(':', ''), suffix: suffix, icon: icon),
                      validator: required
                          ? (value) => value == null || value.trim().isEmpty
                              ? '${label.replaceAll(':', '')} is required'
                              : null
                          : null,
                    ),
              ),
      );

  Widget _areaField(List<AreaModel> allAreaData) => Padding(
        padding: const EdgeInsets.only(bottom: 13),
        child: SizedBox(
          height: 43.h,
          child: TypeAheadFormField<AreaModel>(
            textFieldConfiguration: TextFieldConfiguration(
              controller: _areaController,
              style: TextStyle(fontSize: 12.sp, color: _inputInk),
              onChanged: (value) {
                if (value != _selectedArea && _selectedArea.isNotEmpty) {
                  setState(() {
                    _selectedArea = '';
                    _selectedAreaId = '';
                  });
                }
              },
              decoration: _fieldDecoration(
                hint: 'Select Area',
                icon: Icons.location_city_outlined,
                suffix: _selectedArea.isEmpty
                    ? null
                    : IconButton(
                        tooltip: 'Clear area',
                        padding: EdgeInsets.zero,
                        constraints: const BoxConstraints.tightFor(width: 34, height: 30),
                        onPressed: () {
                          setState(() {
                            _areaController.clear();
                            _selectedArea = '';
                            _selectedAreaId = '';
                          });
                        },
                        icon: const Icon(Icons.close, size: 17, color: Color(0xFF64816E)),
                      ),
              ),
            ),
            suggestionsCallback: (pattern) {
              final query = pattern.trim().toLowerCase();
              return allAreaData.where((area) {
                final areaName = area.districtName?.toString() ?? '';
                return areaName.toLowerCase().contains(query);
              }).toList();
            },
            itemBuilder: (context, suggestion) => Padding(
              padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 10.h),
              child: Text(
                suggestion.districtName?.toString() ?? '',
                style: TextStyle(fontSize: 13.sp, color: _inputInk),
              ),
            ),
            transitionBuilder: (context, suggestionsBox, controller) => suggestionsBox,
            onSuggestionSelected: (AreaModel suggestion) {
              final areaName = suggestion.districtName?.toString() ?? '';
              setState(() {
                _selectedArea = areaName;
                _selectedAreaId = suggestion.districtSlNo.toString();
                _areaController.text = areaName;
              });
            },
            validator: (value) => _selectedAreaId.isEmpty ? 'Please select an area' : null,
          ),
        ),
      );
  InputDecoration _fieldDecoration({String? hint, Widget? suffix, IconData icon = Icons.edit_outlined}) => InputDecoration(
        hintText: hint,
        filled: true,
        fillColor: const Color(0xFFF7F9F7),
        hintStyle: TextStyle(color: const Color(0xFF78857D), fontSize: 12.sp),
        prefixIcon: Icon(icon, color: const Color(0xFF64816E), size: 19),
        prefixIconConstraints: const BoxConstraints(minWidth: 43),
        contentPadding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 10.h),
        suffixIcon: suffix,
        suffixIconConstraints: const BoxConstraints(minWidth: 34, minHeight: 30),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10.r),
          borderSide: const BorderSide(color: Color.fromARGB(255, 207, 207, 207)),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10.r),
          borderSide: const BorderSide(color: Color.fromARGB(255, 192, 192, 192)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10.r),
          borderSide: const BorderSide(color: Color(0xFF688A74), width: 1.4),
        ),
        disabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10.r),
          borderSide: const BorderSide(color: Color(0xFFD6E0D9)),
        ),
      );
  void _resetForm() {
    _formKey.currentState?.reset();
    for (final controller in [
      _customerName,
      _address,
      _mobile,
      _areaController,
      _username,
      _password,
    ]) {
      controller.clear();
    }
    setState(() {
      _selectedArea = '';
      _selectedAreaId = '';
      //_selectedImageBytes = null;
      _hidePassword = true;
    });
  }

  Future<void> _save() async {
    if (_isRegistering || !_formKey.currentState!.validate()) return;

    setState(() => _isRegistering = true);
    try {
      final parsedAreaId = int.tryParse(_selectedAreaId) ?? _selectedAreaId;
      final response = await ApiService.registerCustomer(
        name: _customerName.text.trim(),
        address: _address.text.trim(),
        mobile: _mobile.text.trim(),
        areaId: parsedAreaId,
        username: _username.text.trim(),
        password: _password.text,
      );

      if (!mounted) return;
      final responseData = response.data;
      final message = responseData is Map && responseData['message'] != null
          ? responseData['message'].toString()
          : 'Customer registration completed.';
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));
      Navigator.of(context).pushReplacement(
        MaterialPageRoute<void>(builder: (_) => const LogInScreen()),
      );
    } on DioException catch (error) {
      if (!mounted) return;
      final responseData = error.response?.data;
      final message = responseData is Map && responseData['message'] != null
          ? responseData['message'].toString()
          : 'Registration failed. Please try again.';
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Registration failed. Please try again.')),
      );
    } finally {
      if (mounted) setState(() => _isRegistering = false);
    }
  }
}
