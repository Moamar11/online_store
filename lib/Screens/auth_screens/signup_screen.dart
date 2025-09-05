import 'package:flutter/material.dart';
import 'package:online_store/Screens/bottom_page.dart';
import 'package:online_store/Services/firebase_services.dart';
import 'package:online_store/utils/styles.dart';
import 'package:online_store/widgets/store_button.dart';
import 'package:online_store/widgets/storetextfield.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  TextEditingController emailC = TextEditingController();

  TextEditingController passwordC = TextEditingController();

  TextEditingController retrypasswordC = TextEditingController();
  FocusNode? passwordfocus;
  FocusNode? retypepasswordfocus;
  final formkey = GlobalKey<FormState>();

  bool ispassword = true;
  bool isretypepassword = true;
  bool formStateLoading = false;
  @override
  void dispose() {
    emailC.dispose();
    passwordC.dispose();
    retrypasswordC.dispose();
    super.dispose();
  }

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
      if (passwordC.text == retrypasswordC.text) {
        String? accountstatus =
            await FirebaseServices.createAccount(emailC.text, passwordC.text);
        if (accountstatus != null) {
          storeDialogue(accountstatus);
          setState(() {
            formStateLoading = false;
          });
        } else {
          Navigator.pop(context);

          Navigator.push(
              context, MaterialPageRoute(builder: (_) => const BottomPage()));
        }
      } else {
        storeDialogue("Passwords do not match");
        setState(() {
          formStateLoading = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: SafeArea(
          child: SizedBox(
            width: double.infinity,
            child: Column(
              //mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  "Welcome \n Please Create your Account",
                  textAlign: TextAlign.center,
                  style: StoreStyle.boldStyle,
                ),
                const SizedBox(height: 50),
                Column(
                  children: [
                    SingleChildScrollView(
                      child: Form(
                        key: formkey,
                        child: Column(
                          children: [
                            StoreTextfield(
                              check: true,
                              validate: (v) {
                                if (v!.isEmpty ||
                                    !v.contains("@") ||
                                    !v.contains(".com")) {
                                  return "Email is badly formated";
                                }
                                return null;
                              },
                              inputAction: TextInputAction.next,
                              isPassword: false,
                              controller: emailC,
                              hintText: "Email...",
                              icon: const Icon(Icons.email),
                            ),
                            StoreTextfield(
                              maxLines: 1,
                              validate: (v) {
                                if (v!.isEmpty) {
                                  return "Password should not be empty";
                                }
                                return null;
                              },
                              focusNode: passwordfocus,
                              inputAction: TextInputAction.next,
                              isPassword: ispassword,
                              controller: passwordC,
                              hintText: "Password...",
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
                            ),
                            StoreTextfield(
                              maxLines: 1,
                              isPassword: isretypepassword,
                              controller: retrypasswordC,
                              validate: (v) {
                                if (v!.isEmpty) {
                                  return "password should not be empty";
                                }
                                return null;
                              },
                              hintText: "Retry password...",
                              icon: IconButton(
                                onPressed: () {
                                  setState(() {
                                    isretypepassword = !isretypepassword;
                                  });
                                },
                                icon: isretypepassword
                                    ? const Icon(Icons.visibility)
                                    : const Icon(Icons.visibility_off),
                              ),
                            ),
                            StoreButton(
                              title: "SIGNUP",
                              isLoginButton: true,
                              onPress: () {
                                submit();
                              },
                              isLoading: formStateLoading,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 50),
                StoreButton(
                  title: "BACK TO LOGIN",
                  onPress: () {
                    Navigator.pop(context);
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
