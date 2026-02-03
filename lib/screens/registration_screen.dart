import 'dart:convert';
import 'package:bibar/validator/validate.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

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

  final GlobalKey<ScaffoldMessengerState> _scaffoldMessengerKey =
      GlobalKey<ScaffoldMessengerState>();

  // API CALL and what it does is to send registration data to my backend (RestApi),
  // wait for response and react base on success or failure
  Future<void> _registerUser() async {
    try {
      final url = Uri.parse('http://192.168.0.199:3000/register');

      final response = await http.post(
        url,
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'email': _emailAddressController.text.trim(),
          'password': _passwordController.text.trim(),
        }),
      );

      if (response.statusCode == 201 || response.statusCode == 201) {
        _scaffoldMessengerKey.currentState!.showSnackBar(
          const SnackBar(content: Text('Registration successful')),
        );
        // print('Status code: ${response.statusCode}');
        // print('Body: ${response.body}');
      } else {
        _scaffoldMessengerKey.currentState!.showSnackBar(
          SnackBar(
            content: Text('Registration failed: ${response.statusCode}'),
          ),
        );
      }
    } catch (e) {
      _scaffoldMessengerKey.currentState!.showSnackBar(
        SnackBar(content: Text('Network error : $e')),
      );
    }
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
      child: ScaffoldMessenger(
        key: _scaffoldMessengerKey,
        child: Scaffold(
          backgroundColor: Colors.transparent,
          body: SingleChildScrollView(
            child: Padding(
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
                    // autovalidateMode: AutovalidateMode.onUserInteraction,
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
                            return null;
                          },
                        ),
            
                        SizedBox(height: 10),
                        TextFormField(
                          controller: _lastNameController,
                          // key: _formKey,
            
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
                            return null;
                          },
                        ),
                        SizedBox(height: 10),
                        TextFormField(
                          // key: _formKey,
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
                          // key: _formKey,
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
                      ],
                    ),
                  ),
                  SizedBox(height: 20),
            
                  ElevatedButton(
                    style: ButtonStyle(
                      fixedSize: WidgetStateProperty.resolveWith((state) {
                        return Size(500, 55);
                      }),
                      backgroundColor: WidgetStateColor.resolveWith(
                        (states) => Colors.deepOrange,
                      ),
                      shape: WidgetStateProperty.resolveWith((states) {
                        return RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        );
                      }),
                    ),
            
                    onPressed: (){
                      if (_formKey.currentState!.validate()) {
                        _registerUser();
                      }
                    },
                    child: Text(
                      'Sign Up',
                      style: TextStyle(color: Colors.white, fontSize: 20),
                    ),
                  ),
                  SizedBox(height: 10),
                  Row(
                    children: [
                      Expanded(child: Divider(thickness: 1)),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 8.0),
                        child: Text(
                          "or sign up with",
                          style: TextStyle(color: Colors.black),
                        ),
                      ),
                      Expanded(child: Divider(thickness: 1)),
                    ],
                  ),
            
                  // SizedBox(
                  //   height: 20,
                  // ),
                  Padding(
                    padding: EdgeInsets.all(8),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        CircleAvatar(
                          backgroundImage: AssetImage('assets/images/Google logo.jpg'),
                          maxRadius: 30,
                          backgroundColor: Colors.white,
            
                        ),
                        CircleAvatar(
                          backgroundImage: AssetImage('assets/images/FACEBOOK.png'),
                          maxRadius: 30,
                          backgroundColor: Colors.white,
            
                        ),
                        CircleAvatar(
                          backgroundImage: AssetImage('assets/images/Twitter logo.jpg'),
                          maxRadius: 30,
                          backgroundColor: Colors.white,
            
                        ),
                      ],
                    ),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text('Already have an account?'),
                      SizedBox(
                        width: 5,
                      ),
                      Text(
                        'Login',
                        style: TextStyle(color: Colors.deepOrangeAccent),
                      ),
                    ],
                  ),
                  // SizedBox(
                  //   height: 10,
                  // ),
                  Center(
                    child: Image.asset('assets/images/platform1.png', fit: BoxFit.fill,),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
