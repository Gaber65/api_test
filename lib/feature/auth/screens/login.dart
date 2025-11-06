import 'package:api_test/core/api/local/cache_helper.dart';
import 'package:api_test/feature/auth/controller/auth_cubit.dart';
import 'package:api_test/feature/auth/controller/auth_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../home/screens/homePage.dart';

class LoginScreen extends StatelessWidget {
  LoginScreen({super.key});
  var formKey = GlobalKey<FormState>();

  var passwordController = TextEditingController();
  var nameController = TextEditingController();
  var phoneController = TextEditingController();
  var emailController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => AuthCubit(),
      child: BlocConsumer<AuthCubit, AuthState>(
        listener: (context, state) {
          if (state is LoginError) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text("Email Address or Password are not valid"),
              ),
            );
          }

          if (state is LoginSuccess) {
            CacheHelper.saveData(
              key: "token",
              value: state.authLogin.data.token,
            );
            Navigator.pushAndRemoveUntil(
              context,
              MaterialPageRoute(
                builder: (context) {
                  return  HomePageScreen();
                },
              ),
              (route) => false,
            );
          }
        },
        builder: (context, state) {
          var cubit = AuthCubit.get(context);
          return Scaffold(
            body: Form(
              key: formKey,
              child: Padding(
                padding: const EdgeInsets.all(18.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    TextFormField(
                      controller: emailController,
                      decoration: InputDecoration(
                          label: const Text('Email'),
                          hintText: 'example@gmail.com',
                          prefixIcon: const Icon(
                            Icons.alternate_email,
                            size: 18,
                          ),
                          border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                              borderSide: const BorderSide(strokeAlign: 1))),
                    ),
                    const SizedBox(
                      height: 12,
                    ),
                    TextFormField(
                      controller: passwordController,
                      decoration: InputDecoration(
                          label: const Text('Password'),
                          prefixIcon: const Icon(
                            Icons.lock,
                            size: 18,
                          ),
                          border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                              borderSide: const BorderSide(strokeAlign: 1))),
                    ),
                    const SizedBox(
                      height: 12,
                    ),

                    TextFormField(
                      controller: nameController,
                      decoration: InputDecoration(
                          label: const Text('Name'),
                          hintText: 'example@gmail.com',
                          prefixIcon: const Icon(
                            Icons.person,
                            size: 18,
                          ),
                          border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                              borderSide: const BorderSide(strokeAlign: 1))),
                    ),
                    const SizedBox(
                      height: 12,
                    ),
                    TextFormField(
                      controller: phoneController,
                      decoration: InputDecoration(
                          label: const Text('Phone'),
                          prefixIcon: const Icon(
                            Icons.call,
                            size: 18,
                          ),
                          border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                              borderSide: const BorderSide(strokeAlign: 1))),
                    ),
                    const SizedBox(
                      height: 12,
                    ),
                    (state is LoginLoading)
                        ? const Center(
                            child: CircularProgressIndicator(),
                          )
                        : MaterialButton(
                            color: const Color(0xFF0C9869),
                            minWidth: double.infinity,
                            onPressed: () {
                              cubit.getLogin(
                                email: emailController.text,
                                pass: passwordController.text,
                                name: nameController.text,
                                phone: phoneController.text,
                              );
                            },
                            child: Text(
                              'LOGIN',
                              style: GoogleFonts.eduNswActFoundation(
                                  color: Colors.white, fontSize: 16),
                            ),
                          ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
