import 'package:flutter/material.dart';
import '../routes.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  _LoginScreenState createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _phoneCtrl = TextEditingController(text: '');
  final _nameCtrl = TextEditingController(text: '');
  final _pinCtrl = TextEditingController(text: '');
  final List<TextEditingController> _otpControllers = List.generate(6, (_) => TextEditingController());
  final List<FocusNode> _otpFocusNodes = List.generate(6, (_) => FocusNode());
  bool _isSignUp = false;
  bool _showOtp = false;
  String _storedOtp = ''; // In production, this would come from backend
  int _otpTimer = 60;
  bool _canResendOtp = false;

  @override
  void initState() {
    super.initState();
    for (int i = 0; i < _otpControllers.length; i++) {
      _otpControllers[i].addListener(() {
        if (_otpControllers[i].text.isNotEmpty && i < _otpControllers.length - 1) {
          _otpFocusNodes[i + 1].requestFocus();
        }
      });
    }
  }

  @override
  void dispose() {
    _phoneCtrl.dispose();
    _nameCtrl.dispose();
    _pinCtrl.dispose();
    for (var controller in _otpControllers) {
      controller.dispose();
    }
    for (var node in _otpFocusNodes) {
      node.dispose();
    }
    super.dispose();
  }

  void _requestOtp() {
    // Validate phone and PIN first
    if (_phoneCtrl.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Please enter your EcoCash number')),
      );
      return;
    }
    if (_pinCtrl.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Please enter your EcoCash PIN')),
      );
      return;
    }
    if (_isSignUp && _nameCtrl.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Please enter your full name')),
      );
      return;
    }

    // Generate a demo OTP (in production, this would be sent via SMS)
    _storedOtp = '123456'; // Demo OTP
    setState(() {
      _showOtp = true;
      _otpTimer = 60;
      _canResendOtp = false;
    });

    // Start countdown timer
    _startOtpTimer();

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('OTP sent to +263 ${_phoneCtrl.text}'),
        backgroundColor: Colors.green,
        duration: Duration(seconds: 2),
      ),
    );
  }

  void _startOtpTimer() {
    Future.delayed(Duration(seconds: 1), () {
      if (mounted && _otpTimer > 0) {
        setState(() {
          _otpTimer--;
        });
        _startOtpTimer();
      } else if (mounted) {
        setState(() {
          _canResendOtp = true;
        });
      }
    });
  }

  void _verifyOtp() {
    String enteredOtp = _otpControllers.map((c) => c.text).join();
    
    if (enteredOtp.length != 6) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Please enter the complete 6-digit OTP')),
      );
      return;
    }

    if (enteredOtp == _storedOtp) {
      // OTP verified successfully
      Navigator.pushReplacementNamed(context, Routes.home);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Invalid OTP. Please try again.'),
          backgroundColor: Colors.red,
        ),
      );
      // Clear OTP fields
      for (var controller in _otpControllers) {
        controller.clear();
      }
      _otpFocusNodes[0].requestFocus();
    }
  }

  void _resendOtp() {
    _storedOtp = '123456'; // Generate new demo OTP
    setState(() {
      _otpTimer = 60;
      _canResendOtp = false;
    });
    for (var controller in _otpControllers) {
      controller.clear();
    }
    _otpFocusNodes[0].requestFocus();
    _startOtpTimer();
    
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('OTP resent to +263 ${_phoneCtrl.text}'),
        backgroundColor: Colors.green,
      ),
    );
  }

  void _goBackToLogin() {
    setState(() {
      _showOtp = false;
      _otpTimer = 60;
      _canResendOtp = false;
    });
    for (var controller in _otpControllers) {
      controller.clear();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.blue[50]!, Colors.white],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: EdgeInsets.symmetric(horizontal: 20, vertical: 36),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                CircleAvatar(
                  radius: 50,
                  backgroundColor: Colors.blue[100],
                  child: Icon(Icons.business, size: 50, color: Colors.blue[700]),
                ),
                SizedBox(height: 16),
                Text('E-Hive Biz',
                    style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Colors.blue[800])),
                SizedBox(height: 8),
                Text('Empowering youth entrepreneurs in Zimbabwe',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: Colors.grey[700], fontSize: 16)),
                SizedBox(height: 32),
                Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [BoxShadow(color: Colors.grey[300]!, blurRadius: 10)],
                  ),
                  padding: EdgeInsets.all(20),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: ElevatedButton(
                              onPressed: () => setState(() => _isSignUp = false),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: !_isSignUp ? Colors.blue : Colors.grey[300],
                                foregroundColor: !_isSignUp ? Colors.white : Colors.black,
                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
                                padding: EdgeInsets.symmetric(vertical: 12),
                              ),
                              child: Text('Sign In', style: TextStyle(fontSize: 16)),
                            ),
                          ),
                          SizedBox(width: 16),
                          Expanded(
                            child: ElevatedButton(
                              onPressed: () => setState(() => _isSignUp = true),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: _isSignUp ? Colors.blue : Colors.grey[300],
                                foregroundColor: _isSignUp ? Colors.white : Colors.black,
                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
                                padding: EdgeInsets.symmetric(vertical: 12),
                              ),
                              child: Text('Sign Up', style: TextStyle(fontSize: 16)),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 24),
                      if (!_showOtp) ...[
                        Text(_isSignUp ? 'Create your account' : 'Welcome back',
                            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.blue[800])),
                        SizedBox(height: 8),
                        Text(_isSignUp
                            ? 'Sign up with your EcoCash number to get started'
                            : 'Sign in with your EcoCash number to continue',
                            textAlign: TextAlign.center,
                            style: TextStyle(color: Colors.grey[700])),
                      ],
                      SizedBox(height: 24),
                      TextField(
                        controller: _phoneCtrl,
                        keyboardType: TextInputType.phone,
                        decoration: InputDecoration(
                          labelText: 'EcoCash number',
                          prefixText: '+263 ',
                          border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(25)),
                          filled: true,
                          fillColor: Colors.grey[100],
                        ),
                      ),
                      SizedBox(height: 16),
                      TextField(
                        controller: _pinCtrl,
                        keyboardType: TextInputType.number,
                        obscureText: true,
                        decoration: InputDecoration(
                          labelText: 'EcoCash PIN',
                          border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(25)),
                          filled: true,
                          fillColor: Colors.grey[100],
                        ),
                      ),
                      if (_isSignUp && !_showOtp) ...[
                        SizedBox(height: 16),
                        TextField(
                          controller: _nameCtrl,
                          decoration: InputDecoration(
                            labelText: 'Full Name',
                            border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(25)),
                            filled: true,
                            fillColor: Colors.grey[100],
                          ),
                        ),
                      ],
                      SizedBox(height: 24),
                      if (!_showOtp) ...[
                        ElevatedButton(
                          onPressed: _requestOtp,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.blue,
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(25)),
                            padding: EdgeInsets.symmetric(vertical: 14),
                            minimumSize: Size(double.infinity, 48),
                          ),
                          child: Text(_isSignUp ? 'Send OTP' : 'Send OTP', style: TextStyle(fontSize: 18)),
                        ),
                      ] else ...[
                        // OTP Verification Section
                        Text(
                          'Enter OTP',
                          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.blue[800]),
                        ),
                        SizedBox(height: 8),
                        Text(
                          'We sent a 6-digit code to\n+263 ${_phoneCtrl.text}',
                          textAlign: TextAlign.center,
                          style: TextStyle(color: Colors.grey[700], fontSize: 14),
                        ),
                        SizedBox(height: 24),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: List.generate(6, (index) {
                            return SizedBox(
                              width: 45,
                              height: 55,
                              child: TextField(
                                controller: _otpControllers[index],
                                focusNode: _otpFocusNodes[index],
                                keyboardType: TextInputType.number,
                                textAlign: TextAlign.center,
                                maxLength: 1,
                                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                                decoration: InputDecoration(
                                  counterText: '',
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(12),
                                    borderSide: BorderSide(color: Colors.grey[300]!),
                                  ),
                                  focusedBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(12),
                                    borderSide: BorderSide(color: Colors.blue, width: 2),
                                  ),
                                  filled: true,
                                  fillColor: Colors.grey[50],
                                ),
                                onChanged: (value) {
                                  if (value.isEmpty && index > 0) {
                                    _otpFocusNodes[index - 1].requestFocus();
                                  }
                                  if (value.isNotEmpty && index == _otpControllers.length - 1) {
                                    _verifyOtp();
                                  }
                                },
                              ),
                            );
                          }),
                        ),
                        SizedBox(height: 16),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            if (_otpTimer > 0)
                              Text(
                                'Resend OTP in ${_otpTimer}s',
                                style: TextStyle(color: Colors.grey[600], fontSize: 14),
                              )
                            else
                              TextButton(
                                onPressed: _canResendOtp ? _resendOtp : null,
                                child: Text(
                                  'Resend OTP',
                                  style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
                                ),
                              ),
                          ],
                        ),
                        SizedBox(height: 16),
                        ElevatedButton(
                          onPressed: _verifyOtp,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.blue,
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(25)),
                            padding: EdgeInsets.symmetric(vertical: 14),
                            minimumSize: Size(double.infinity, 48),
                          ),
                          child: Text('Verify OTP', style: TextStyle(fontSize: 18)),
                        ),
                        SizedBox(height: 12),
                        TextButton(
                          onPressed: _goBackToLogin,
                          child: Text(
                            'Change phone number',
                            style: TextStyle(fontSize: 14),
                          ),
                        ),
                      ],
                      if (!_showOtp) ...[
                        SizedBox(height: 16),
                        Text(
                          'OR',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: Colors.grey[600],
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        SizedBox(height: 12),
                        OutlinedButton(
                          onPressed: () {
                            // Skip login and go directly to home
                            Navigator.pushReplacementNamed(context, Routes.home);
                          },
                          style: OutlinedButton.styleFrom(
                            side: BorderSide(color: Colors.blue, width: 2),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(25),
                            ),
                            padding: EdgeInsets.symmetric(vertical: 14),
                            minimumSize: Size(double.infinity, 48),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(Icons.rocket_launch, color: Colors.blue, size: 20),
                              SizedBox(width: 8),
                              Text(
                                'Continue as Demo User',
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.blue,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
                SizedBox(height: 20),
                Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [BoxShadow(color: Colors.grey[300]!, blurRadius: 10)],
                  ),
                  child: ExpansionTile(
                    title: Text('About E-Hive Biz', style: TextStyle(color: Colors.blue[800])),
                    children: [
                      Padding(
                        padding: EdgeInsets.all(16),
                        child: Text(
                          'E-Hive Biz is a platform designed to empower young entrepreneurs in Zimbabwe. '
                          'Connect with customers, manage invoices, track earnings, and grow your business with AI-powered insights. '
                          'Whether you\'re selling services or products, E-Hive Biz helps you hustle smarter.',
                          textAlign: TextAlign.center,
                          style: TextStyle(color: Colors.grey[700]),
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
    );
  }
}
