import 'package:flutter/material.dart';

class RegisterScreen extends StatelessWidget {
  const RegisterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(height: 40),
              const Text(
                'Surya',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 36,
                  fontFamily: 'Cursive',
                ),
              ),
              const SizedBox(height: 40),
              Row(
                children: [
                  Expanded(child: _inputField('Firstname')),
                  const SizedBox(width: 12),
                  Expanded(child: _inputField('Lastname')),
                ],
              ),
              const SizedBox(height: 16),
              _inputField('Email', icon: Icons.email),
              const SizedBox(height: 16),
              _inputField('Password', icon: Icons.lock, obscure: true),
              const SizedBox(height: 16),
              _inputField('Confirm Password', icon: Icons.lock, obscure: true),
              const SizedBox(height: 30),
              ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white,
                  foregroundColor: Colors.black,
                  padding:
                      const EdgeInsets.symmetric(vertical: 14, horizontal: 80),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10)),
                ),
                child: const Text('Register',
                    style:
                        TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
              ),
              const SizedBox(height: 16),
              const Text(
                'Already have an account? Sign In',
                style: TextStyle(color: Colors.white70),
              ),
              const SizedBox(height: 30),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: const [
                  _socialIcon(Icons.facebook, Colors.blue),
                  SizedBox(width: 16),
                  _socialIcon(Icons.camera_alt, Colors.purple),
                  SizedBox(width: 16),
                  _socialIcon(Icons.apple, Colors.white),
                ],
              )
            ],
          ),
        ),
      ),
    );
  }

  Widget _inputField(String label,
      {IconData? icon, bool obscure = false}) {
    return TextField(
      obscureText: obscure,
      style: const TextStyle(color: Colors.white),
      decoration: InputDecoration(
        labelText: label,
        labelStyle: const TextStyle(color: Colors.white54),
        prefixIcon: icon != null
            ? Icon(icon, color: Colors.white54)
            : null,
        filled: true,
        fillColor: const Color(0xFF1E1E1E),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }
}

class _socialIcon extends StatelessWidget {
  final IconData icon;
  final Color color;
  const _socialIcon(this.icon, this.color);

  @override
  Widget build(BuildContext context) {
    return CircleAvatar(
      backgroundColor: color,
      radius: 22,
      child: Icon(icon, color: Colors.white),
    );
  }
}

void main() {
  runApp(const MaterialApp(home: RegisterScreen()));
}