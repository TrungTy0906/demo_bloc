import 'package:bloc_app/login/auth_validator';
import 'package:bloc_app/login/bloc/login_bloc.dart';
import 'package:bloc_app/login/contact_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController email = TextEditingController();
  final TextEditingController password = TextEditingController();
  final isPasswordVisible = ValueNotifier(false);
  final formKey = GlobalKey<FormState>();
  @override
  void dispose() {
    email.dispose();
    password.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final double width = MediaQuery.of(context).size.width;
    final double height = MediaQuery.of(context).size.height;

    return BlocConsumer<LoginBloc, LoginState>(
      listener: (context, state) {
        if (state is Sucess) {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (_) => const ContactScreen()),
          );
        } else if (state is Error) {
          showDialog(
            context: context,
            builder: (_) => AlertDialog(
              title: const Text("Đăng nhập thất bại"),
              content: Text(state.errorMessage),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text("OK"),
                ),
              ],
            ),
          );
        }
      },
      builder: (context, state) {
        if (state is Loading) {
          return const Center(child: CircularProgressIndicator());
        }
        return Scaffold(
          body: Container(
            width: width,
            height: height,
            decoration: BoxDecoration(
              color: Colors.white,
              image: DecorationImage(
                image: AssetImage("assets/background.png"),
                fit: BoxFit.cover,
              ),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Padding(
                  padding: EdgeInsets.only(left: 46, right: 45),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Text(
                        'Welcome back',
                        style: TextStyle(
                          fontSize: 24,
                          color: Colors.black,
                          decoration: TextDecoration.none,
                          fontWeight: FontWeight.w500,
                          letterSpacing: -0.3,
                        ),
                      ),
                      SizedBox(height: 8),
                    ],
                  ),
                ),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20),
                  child: Padding(
                    padding: EdgeInsets.only(top: 78),
                    child: Form(
                      key: formKey,
                      autovalidateMode: AutovalidateMode.onUnfocus,
                      child: Column(
                        children: [
                          TextFormField(
                            style: TextStyle(
                              color: Colors.black.withValues(alpha: 0.8),
                            ),
                            validator: validateEmail,
                            onTapOutside: (_) {
                              FocusScope.of(context).unfocus();
                            },
                            controller: email,
                            decoration: InputDecoration(
                              labelText: 'Email',
                              labelStyle: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w400,
                                color: Colors.black.withValues(alpha: 0.8),
                              ),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                                borderSide: BorderSide(
                                  color: Colors.black.withValues(alpha: 0.8),
                                ),
                              ),
                            ),
                          ),
                          SizedBox(height: 20),
                          ValueListenableBuilder(
                            valueListenable: isPasswordVisible,
                            builder: (context, isVisible, _) {
                              return TextFormField(
                                style: TextStyle(
                                  color: Colors.black.withValues(alpha: 0.8),
                                ),
                                validator: validatePassword,
                                controller: password,
                                onTapOutside: (_) {
                                  FocusScope.of(context).unfocus();
                                },
                                obscureText: !isVisible,
                                decoration: InputDecoration(
                                  labelText: 'Password',
                                  labelStyle: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w400,
                                    color: Colors.black.withValues(alpha: 0.8),
                                  ),
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(12),
                                    borderSide: BorderSide(color: Colors.grey),
                                  ),
                                  suffixIcon: IconButton(
                                    icon: !isVisible
                                        ? Icon(Icons.visibility_off)
                                        : Icon(Icons.visibility),
                                    onPressed: () {
                                      isPasswordVisible.value = !isVisible;
                                    },
                                  ),
                                ),
                              );
                            },
                          ),
                          SizedBox(height: 40),
                          SizedBox(
                            width: 150,
                            height: 60,
                            child: ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.green[400],
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(15),
                                ),
                              ),
                              onPressed: () {
                                if (formKey.currentState!.validate()) {
                                  context.read<LoginBloc>().add(
                                    LoginRequest(email.text, password.text),
                                  );
                                }
                              },
                              child: Text(
                                "Login",
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
