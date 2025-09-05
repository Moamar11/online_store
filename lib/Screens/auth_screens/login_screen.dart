import 'package:flutter/material.dart';
import 'package:online_store/Screens/auth_screens/signup_screen.dart';
import 'package:online_store/Screens/bottom_page.dart';
import 'package:online_store/Services/firebase_services.dart';
import 'package:online_store/utils/styles.dart';
import 'package:online_store/widgets/store_button.dart';
import 'package:online_store/widgets/storetextfield.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  TextEditingController emailC = TextEditingController();

  TextEditingController passwordC = TextEditingController();
  FocusNode? passwordfocus;
  Future<void> storeDialogue(String error) async {
    showDialog(
        context: context,
        builder: (_) {
          return AlertDialog(
            title: Text(error),
            actions: [
              StoreButton(
                title: 'CLOSE',
                onPress: () {
                  Navigator.pop(context);
                },
              )
            ],
          );
        });
  }

  submit() async {
    if (formkey.currentState!.validate()) {
      setState(() {
        formStateLoading = true;
      });
      String? accountstatus =
          await FirebaseServices.signInAccount(emailC.text, passwordC.text);
      if (accountstatus != null) {
        storeDialogue(accountstatus);
        setState(() {
          formStateLoading = false;
        });
      } else {
        Navigator.push(
            context, MaterialPageRoute(builder: (_) => const BottomPage()));
      }
    }
  }

  final formkey = GlobalKey<FormState>();
  bool formStateLoading = false;
  bool ispassword = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SizedBox(
          width: double.infinity,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                "Welcome \n Please Login First",
                textAlign: TextAlign.center,
                style: StoreStyle.boldStyle,
              ),
              Column(
                children: [
                  Form(
                    key: formkey,
                    child: Column(
                      children: [
                        StoreTextfield(
                          controller: emailC,
                          hintText: "Email...",
                          icon: const Icon(Icons.email),
                          validate: (v) {
                            if (v!.isEmpty) {
                              return "Email is badly formated";
                            }
                            return null;
                          },
                        ),
                        StoreTextfield(
                          maxLines: 1,
                          focusNode: passwordfocus,
                          inputAction: TextInputAction.next,
                          isPassword: ispassword,
                          controller: passwordC,
                          hintText: "password...",
                          icon: IconButton(
                            onPressed: () {
                              setState(() {
                                ispassword = !ispassword;
                              });
                            },
                            icon: ispassword
                                ? const Icon(Icons.visibility)
                                : const Icon(Icons.visibility_off),
                          ),
                          validate: (v) {
                            if (v!.isEmpty) {
                              return "Passwword should not be empty";
                            }
                            return null;
                          },
                        ),
                        StoreButton(
                          title: "Login",
                          isLoading: formStateLoading,
                          isLoginButton: true,
                          onPress: () {
                            submit();
                          },
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              StoreButton(
                title: "CREATE NEW ACCOUNT",
                onPress: () {
                  Navigator.push(context,
                      MaterialPageRoute(builder: (_) => const SignupScreen()));
                },
                isLoginButton: false,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
