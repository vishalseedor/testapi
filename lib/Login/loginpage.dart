import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_iconly/flutter_iconly.dart';
import 'package:http/http.dart' as http;
import 'package:testapi/Login/custombutton.dart';
import 'package:testapi/Login/customtextfield.dart';
import 'package:testapi/Register/registerpage.dart';


class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  late bool _passwordVisible;

  final _formKey = GlobalKey<FormState>();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  /// API login function
  Future<void> loginCommunityGarden(String email, String password) async {
    const url = 'http://campus.sicsglobal.co.in/Project/communitygarden/api/login.php';

    Map<String, String> body = {'email': email, 'password': password};

    try {
      final response = await http.post(Uri.parse(url), body: body);
      var jsonData = json.decode(response.body);

      if (response.statusCode == 200) {
        if (jsonData['status'] == true) {
          List user = jsonData['userDetails'];

          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              backgroundColor: Color.fromARGB(255, 23, 77, 25),
              content: Text(
                'Login Successful!',
                style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
              ),
              duration: Duration(seconds: 4),
            ),
          );

          print("User details: $user");
        } else {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              backgroundColor: Color.fromARGB(255, 23, 77, 25),
              content: Text(
                'Invalid email or password',
                style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
              ),
              duration: Duration(seconds: 4),
            ),
          );
        }
      } else {
        print('Unexpected response code: ${response.statusCode}');
      }
    } catch (error) {
      print('Error: $error');
    }
  }

  @override
  void initState() {
    super.initState();
    _passwordVisible = false;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: SafeArea(
          minimum: const EdgeInsets.all(20),
          child: Center(
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Logo
                  ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 400),
                    child: Image.asset('assets/new.png'),
                  ),
                  const SizedBox(height: 20),

                  const Text(
                    'Login',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 25),
                  ),
                  const SizedBox(height: 25),

                  // Email field
                  CustomTextField(
                    controller: emailController,
                    hintText: 'Email',
                    prefixIcon: IconlyBold.message,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter your email';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 20),

                  // Password field with toggle visibility
                  CustomTextField(
                    controller: passwordController,
                    hintText: 'Password',
                    prefixIcon: IconlyBold.password,
                    obscureText: !_passwordVisible,
                    suffixIcon: IconButton(
                      icon: Icon(
                        _passwordVisible ? Icons.visibility : Icons.visibility_off,
                        color: Colors.green,
                      ),
                      onPressed: () {
                        setState(() {
                          _passwordVisible = !_passwordVisible;
                        });
                      },
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter your password';
                      }
                      return null;
                    },
                  ),

                  const SizedBox(height: 35),

                  // Login button
                  Center(
                    child: CustomButton(
                      text: 'Login',
                      onPressed: () {
                        if (_formKey.currentState!.validate()) {
                          loginCommunityGarden(
                            emailController.text.trim(),
                            passwordController.text.trim(),
                          );
                        }
                      },
                    ),
                  ),

                  const SizedBox(height: 10),

                  // Register link
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text(
                        "Don't have an account?",
                        style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
                      ),
                      TextButton(
                        onPressed: () {
                        Navigator.push(context,MaterialPageRoute(builder: (context)=>RegisterationPage()));
                        },
                        child: const Text(
                          'Register',
                          style: TextStyle(color: Colors.green, fontWeight: FontWeight.bold),
                        ),
                      ),
                    ],
                  )
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
