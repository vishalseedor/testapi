import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:testapi/Login/loginpage.dart';
import 'package:testapi/Register/cutsom_regsietbutton.dart';
import 'package:testapi/Register/registercustomtextfield.dart';


class RegisterationPage extends StatefulWidget {
  static const routeName = 'register_screen';
  const RegisterationPage({super.key});

  @override
  State<RegisterationPage> createState() => _RegisterationPageState();
}

class _RegisterationPageState extends State<RegisterationPage> {
  final _formKey = GlobalKey<FormState>();

  final firstnameController = TextEditingController();
  final lastnameController = TextEditingController();
  final emailController = TextEditingController();
  final phoneController = TextEditingController();
  final passwordController = TextEditingController();
  final stateController = TextEditingController();
  final cityController = TextEditingController();

  Future<void> registerCommunityGarden(
    String firstname,
    String lastname,
    String email,
    String phone,
    String password,
    String state,
    String city,
  ) async {
    final url =
        'http://campus.sicsglobal.co.in/Project/communitygarden/api/user_registration.php';

    final body = {
      'firstname': firstname,
      'lastname': lastname,
      'email': email,
      'phone': phone,
      'password': password,
      'state': state,
      'city': city,
    };

    try {
      final response = await http.post(Uri.parse(url), body: body);
      final jsonData = json.decode(response.body);

      if (response.statusCode == 200 && jsonData['status'] == true) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            backgroundColor: Color.fromARGB(255, 23, 77, 25),
            content: Text(
              'Registration Successful!',
              style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
            ),
            duration: Duration(seconds: 4),
          ),
        );
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const LoginPage()),
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            backgroundColor: Color.fromARGB(255, 23, 77, 25),
            content: Text(
              'Email or phone already exists',
              style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
            ),
            duration: Duration(seconds: 4),
          ),
        );
      }
    } catch (error) {
      print('Error: $error');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 50),
              const Text(
                'Signup',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 25),
              ),
              const SizedBox(height: 20),

              /// First Name
              Registercustomtextfield(
                controller: firstnameController,
                hintText: 'First Name',
                icon: Icons.person,
                keyboardType: TextInputType.text,
                validator: (value) =>
                    value!.isEmpty ? 'Please enter your first name' : null,
              ),
              const SizedBox(height: 20),

              /// Last Name
              Registercustomtextfield(
                controller: lastnameController,
                hintText: 'Last Name',
                icon: Icons.person_outline,
                keyboardType: TextInputType.text,
                validator: (value) =>
                    value!.isEmpty ? 'Please enter your last name' : null,
              ),
              const SizedBox(height: 20),

              /// Email
              Registercustomtextfield(
                controller: emailController,
                hintText: 'Email',
                icon: Icons.email,
                keyboardType: TextInputType.emailAddress,
                validator: (value) =>
                    value!.isEmpty ? 'Please enter your email' : null,
              ),
              const SizedBox(height: 20),

              /// Phone
              Registercustomtextfield(
                controller: phoneController,
                hintText: 'Phone',
                icon: Icons.phone,
                keyboardType: TextInputType.phone,
                validator: (value) =>
                    value!.isEmpty ? 'Please enter your phone' : null,
              ),
              const SizedBox(height: 20),

              /// Password
              Registercustomtextfield(
                controller: passwordController,
                hintText: 'Password',
                icon: Icons.lock,
                keyboardType: TextInputType.visiblePassword,
                validator: (value) =>
                    value!.isEmpty ? 'Please enter your password' : null,
                isPassword: true,
              ),
              const SizedBox(height: 20),

              /// State
              Registercustomtextfield(
                controller: stateController,
                hintText: 'State',
                icon: Icons.location_city,
                keyboardType: TextInputType.text,
                validator: (value) =>
                    value!.isEmpty ? 'Please enter your state' : null,
              ),
              const SizedBox(height: 20),

              /// City
              Registercustomtextfield(
                controller: cityController,
                hintText: 'City',
                icon: Icons.location_on,
                keyboardType: TextInputType.text,
                validator: (value) =>
                    value!.isEmpty ? 'Please enter your city' : null,
              ),
              const SizedBox(height: 40),

              /// Register Button
              Center(
                child: CutsomRegsietbutton(
                  text: 'Register',
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      registerCommunityGarden(
                        firstnameController.text,
                        lastnameController.text,
                        emailController.text,
                        phoneController.text,
                        passwordController.text,
                        stateController.text,
                        cityController.text,
                      );
                    }
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
