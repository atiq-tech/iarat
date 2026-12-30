import 'package:flutter/material.dart';
import 'package:iarat/api_services/api_service.dart';
import 'package:iarat/auth/login_screen.dart';
import 'package:iarat/auth/registration_screen.dart';
import 'package:iarat/auth/auth_session.dart';

class AccountScreen extends StatefulWidget {
  const AccountScreen({super.key});

  @override
  State<AccountScreen> createState() => _AccountScreenState();
}

class _AccountScreenState extends State<AccountScreen> {
  static const _green = Color(0xFF16743B);
  late Future<Map<String, dynamic>?> _userFuture;
  bool _isLoggingOut = false;

  @override
  void initState() {
    super.initState();
    _userFuture = AuthSession.getUserData();
  }

  Future<void> _logout() async {
    if (_isLoggingOut) return;
    setState(() => _isLoggingOut = true);
    var serverLogoutFailed = false;
    var logoutMessage = 'Logged out successfully.';
    try {
      final token = await AuthSession.getToken();
      if (token != null && token.isNotEmpty) {
        final response = await ApiService.logoutCustomer(token: token);
        final body = response.data;
        if (body is Map) {
          serverLogoutFailed = body['success'] != true;
          logoutMessage = body['message']?.toString() ?? logoutMessage;
        } else {
          serverLogoutFailed = true;
        }
      }
    } catch (_) {
      // Always clear the local session even if the network logout fails.
      serverLogoutFailed = true;
    } finally {
      await AuthSession.clear();
    }
    if (!mounted) return;
    final messenger = ScaffoldMessenger.of(context);
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute<void>(builder: (_) => const LogInScreen()),
      (_) => false,
    );
    messenger.showSnackBar(SnackBar(
      content: Text(serverLogoutFailed
          ? 'Signed out on this device. Server logout could not be confirmed.'
          : logoutMessage),
    ));
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        backgroundColor: const Color(0xFFF5F7F8),
        body: SafeArea(
          child: FutureBuilder<Map<String, dynamic>?>(
            future: _userFuture,
            builder: (context, snapshot) {
              if (snapshot.connectionState != ConnectionState.done) {
                return const Center(child: CircularProgressIndicator(color: _green));
              }
              final user = snapshot.data;
              if (user == null) return _signedOutContent(context);
              return _signedInContent(user);
            },
          ),
        ),
      );

  Widget _signedOutContent(BuildContext context) => Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(22),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 460),
            child: Column(children: [
              const CircleAvatar(
                radius: 38,
                backgroundColor: Color(0xFFE4F1E8),
                child: Icon(Icons.person_outline_rounded, size: 40, color: _green),
              ),
              const SizedBox(height: 16),
              const Text('Your iARAT account', textAlign: TextAlign.center, style: TextStyle(color: Color(0xFF17221D), fontSize: 23, fontWeight: FontWeight.w800)),
              const SizedBox(height: 7),
              const Text('Login or create an account to see your customer information.', textAlign: TextAlign.center, style: TextStyle(color: Color(0xFF78827D), height: 1.4)),
              const SizedBox(height: 24),
              SizedBox(width: double.infinity, height: 50, child: FilledButton(onPressed: () => Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => const LogInScreen())), style: FilledButton.styleFrom(backgroundColor: _green, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(13))), child: const Text('Login', style: TextStyle(fontWeight: FontWeight.w700)))),
              const SizedBox(height: 10),
              SizedBox(width: double.infinity, height: 50, child: OutlinedButton(onPressed: () => Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => const RegistrationScreen())), style: OutlinedButton.styleFrom(foregroundColor: _green, side: const BorderSide(color: _green), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(13))), child: const Text('Create account', style: TextStyle(fontWeight: FontWeight.w700)))),
            ]),
          ),
        ),
      );

  Widget _signedInContent(Map<String, dynamic> user) {
    final name = _value(user, 'name', fallback: 'iARAT customer');
    return ListView(
      padding: const EdgeInsets.fromLTRB(18, 24, 18, 32),
      children: [
        const Text('My Account', style: TextStyle(fontSize: 25, fontWeight: FontWeight.w800, color: _green)),
        const SizedBox(height: 18),
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(18), border: Border.all(color: const Color(0xFFE4EBE6)), boxShadow: const [BoxShadow(color: Color(0x0C20352A), blurRadius: 16, offset: Offset(0, 5))]),
          child: Row(children: [
            const CircleAvatar(radius: 30, backgroundColor: Color(0xFFE4F1E8), child: Icon(Icons.person, color: _green, size: 32)),
            const SizedBox(width: 14),
            Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(name, style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 18, color: Color(0xFF24352C))), const SizedBox(height: 4), Text(_value(user, 'customer_code', fallback: 'Customer account'), style: const TextStyle(color: Colors.black54))])),
          ]),
        ),
        const SizedBox(height: 14),
        _infoTile(Icons.alternate_email_rounded, 'Username', _value(user, 'username')),
        _infoTile(Icons.phone_outlined, 'Mobile', _value(user, 'mobile')),
        _infoTile(Icons.email_outlined, 'Email', _value(user, 'email')),
        _infoTile(Icons.location_on_outlined, 'Address', _value(user, 'address')),
        _infoTile(Icons.map_outlined, 'Area', _value(user, 'area_name')),
        _infoTile(Icons.store_outlined, 'Branch', _value(user, 'branch_name')),
        _infoTile(Icons.person_outline_rounded, 'Owner', _value(user, 'owner_name')),
        const SizedBox(height: 18),
        SizedBox(
          height: 48,
          child: OutlinedButton.icon(
            onPressed: _isLoggingOut ? null : _logout,
            icon: _isLoggingOut
                ? const SizedBox.square(dimension: 18, child: CircularProgressIndicator(strokeWidth: 2))
                : const Icon(Icons.logout_rounded),
            label: Text(_isLoggingOut ? 'Logging out...' : 'Log out'),
            style: OutlinedButton.styleFrom(foregroundColor: const Color(0xFF9B3434), side: const BorderSide(color: Color(0xFFE7CACA)), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))),
          ),
        ),
      ],
    );
  }

  Widget _infoTile(IconData icon, String label, String value) => Card(
        color: Colors.white,
        elevation: 0,
        margin: const EdgeInsets.only(bottom: 8),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12), side: const BorderSide(color: Color(0xFFE8EDE9))),
        child: ListTile(leading: Icon(icon, color: _green), title: Text(label, style: const TextStyle(fontSize: 12, color: Colors.black54)), subtitle: Text(value, style: const TextStyle(fontSize: 14, color: Color(0xFF26332D), fontWeight: FontWeight.w600))),
      );

  String _value(Map<String, dynamic> user, String key, {String fallback = 'Not provided'}) {
    final value = user[key];
    if (value == null || value.toString().trim().isEmpty) return fallback;
    return value.toString();
  }
}
