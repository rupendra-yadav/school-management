import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter/foundation.dart';

class AuthService extends ChangeNotifier {
  final _storage = const FlutterSecureStorage();
  
  bool _isAuthenticated = false;
  String? _role;
  String? _phoneNumber;

  bool get isAuthenticated => _isAuthenticated;
  String? get role => _role;
  String? get phoneNumber => _phoneNumber;

  // Mock login - accepts any phone number and OTP
  Future<void> login(String phoneNumber, String otp) async {
    // Simulate network delay
    await Future.delayed(const Duration(milliseconds: 500));
    
    // Mock validation - accept any 6-digit OTP for demo
    if (otp.length == 6) {
      _isAuthenticated = true;
      _phoneNumber = phoneNumber;
      _role = 'teacher'; // Default role for demo
      
      // Store authentication state locally
      await _storage.write(key: 'auth_token', value: 'mock_token_$phoneNumber');
      await _storage.write(key: 'phone_number', value: phoneNumber);
      await _storage.write(key: 'role', value: _role);
      
      notifyListeners();
    } else {
      throw Exception('Invalid OTP');
    }
  }

  Future<void> logout() async {
    await _storage.delete(key: 'auth_token');
    await _storage.delete(key: 'phone_number');
    await _storage.delete(key: 'role');
    _isAuthenticated = false;
    _role = null;
    _phoneNumber = null;
    notifyListeners();
  }

  Future<void> checkAuthStatus() async {
    try {
      String? token = await _storage.read(key: 'auth_token');
      String? storedPhone = await _storage.read(key: 'phone_number');
      String? storedRole = await _storage.read(key: 'role');
      
      if (token != null && storedPhone != null) {
        _isAuthenticated = true;
        _phoneNumber = storedPhone;
        _role = storedRole ?? 'teacher';
        notifyListeners();
      } else {
        _isAuthenticated = false;
      }
    } catch (e) {
      print("Error checking auth status: $e");
      _isAuthenticated = false;
    }
  }
}
