import 'package:bibar/validator/validate.dart';
import 'package:flutter/material.dart';

class RegistrationScreen extends StatefulWidget {
  const RegistrationScreen({super.key});

  @override
  State<RegistrationScreen> createState() => _RegistrationScreenState();
}

class _RegistrationScreenState extends State<RegistrationScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _firstNameController = TextEditingController();
  final TextEditingController _lastNameController = TextEditingController();
  final TextEditingController _emailAddressController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  // double _passwordStrength = 0;
  //
  // void _checkPasswordStrength(String password) {
  //   double strength = 0;
  //
  //   if (password.length >= 8) strength += 0.25;
  //   if (RegExp(r'[A-Z]').hasMatch(password)) strength += 0.25;
  //   if (RegExp(r'[0-9]').hasMatch(password)) strength += 0.25;
  //   if (RegExp(r'[!@#\$&*~]').hasMatch(password)) strength += 0.25;
  //
  //   setState(() => _passwordStrength = strength);
  // }

  Future<void> _registerUser()  {

}

  @override
  Widget build(BuildContext context) {
    return Container(
      height: double.infinity,
      width: double.infinity,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topRight,
          end: Alignment.bottomLeft,
          colors: [Colors.orange, Colors.orange, Colors.black45],
        ),
      ),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: Padding(
          padding: const EdgeInsets.only(left: 35.0, right: 35.0),
          child: Column(
            children: [
              SizedBox(height: 140),
              Center(
                child: Text(
                  'Create Account',
                  style: TextStyle(fontSize: 31, fontWeight: FontWeight.bold),
                ),
              ),
              SizedBox(height: 20),
              Form(
                key: _formKey,
                autovalidateMode: AutovalidateMode.onUserInteraction,
                child: Column(
                  children: [
                    TextFormField(
                      // key: _formKey,
                      controller: _firstNameController,
                      decoration: InputDecoration(
                        filled: true,
                        fillColor: Colors.white70,
                        prefixIcon: Icon(Icons.person, size: 30),
                        labelText: "First Name",
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(20),
                        ),
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return "This is required";
                        }
                      },
                    ),

                    SizedBox(height: 10),
                    TextFormField(
                      controller: _lastNameController,

                      decoration: InputDecoration(
                        filled: true,
                        fillColor: Colors.white70,
                        labelText: "Last Name",
                        prefixIcon: Icon(Icons.person, size: 30),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(20),
                        ),
                      ),

                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return "This is required";
                        }
                      },
                    ),
                    SizedBox(height: 10),
                    TextFormField(
                      keyboardType: TextInputType.emailAddress,
                      controller: _emailAddressController,
                      decoration: InputDecoration(
                        filled: true,
                        fillColor: Colors.white70,
                        labelText: "Email",
                        prefixIcon: Icon(Icons.email_outlined, size: 30),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(20),
                        ),
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return "This is required";
                        }
                        final emailRegex = RegExp(
                          r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$',
                        );

                        if (!emailRegex.hasMatch(value)) {
                          return 'Enter a valid email address';
                        }
                        return null;
                      },
                    ),

                    SizedBox(height: 10),
                    TextFormField(
                      obscureText: true,
                      controller: _passwordController,
                      decoration: InputDecoration(
                        filled: true,
                        fillColor: Colors.white70,
                        labelText: "Password",
                        prefixIcon: Icon(Icons.lock, size: 30),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(20),
                        ),
                      ),
                      validator: Validators.password,
                    ),
                    // LinearProgressIndicator(
                    //   value: _passwordStrength,
                    //   minHeight: 8,
                    //   // backgroundColor: Colors.grey,
                    //   color: _passwordStrength < 0.5
                    //       ? Colors.red
                    //       : _passwordStrength < 0.75
                    //       ? Colors.orange
                    //       : Colors.green,
                    // ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
