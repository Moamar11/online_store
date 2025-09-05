import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:online_store/Screens/web_side/web_main.dart';
import 'package:online_store/Services/firebase_services.dart';
import 'package:online_store/utils/styles.dart';
import 'package:online_store/widgets/store_button.dart';
import 'package:online_store/widgets/store_dialogue.dart';
import 'package:online_store/widgets/storetextfield.dart';
import 'package:sizer/sizer.dart';

class WebLoginScreen extends StatefulWidget {
  static const String id = "weblogin";

  const WebLoginScreen({super.key});
  @override
  State<WebLoginScreen> createState() => _WebLoginScreenState();
}

class _WebLoginScreenState extends State<WebLoginScreen> {
  //const WebLogin({super.key});
  TextEditingController userNameC = TextEditingController();
  TextEditingController passwordC = TextEditingController();
  final formKey = GlobalKey<FormState>();
  bool formStateLoading = false;
  submit(BuildContext context) async {
    if (formKey.currentState!.validate()) {
      setState(() {
        formStateLoading = true;
      });
      await FirebaseServices.adminSignIn(userNameC.text).then((value) async {
        if (value['username'] == userNameC.text &&
            value['password'] == passwordC.text) {
          try {
            UserCredential user =
                await FirebaseAuth.instance.signInAnonymously();
            Navigator.pushReplacementNamed(context, WebMainScreen.id);
                    } catch (e) {
            setState(() {
              formStateLoading = false;
            });
            showDialog(
                context: context,
                builder: (_) {
                  return StoreDialogue(
                    title: e.toString(),
                  );
                });
          }
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w),
          child: Container(
            decoration: BoxDecoration(
                border: Border.all(color: Colors.black, width: 3),
                borderRadius: BorderRadius.circular(12)),
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 5.w, vertical: 5.h),
              child: Form(
                key: formKey,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Text(
                      "WELCOME ADMIN",
                      style: StoreStyle.boldStyle,
                    ),
                    const Text(
                      "Log in your Account",
                      style: StoreStyle.boldStyle,
                    ),
                    StoreTextfield(
                      controller: userNameC,
                      hintText: "Username...",
                      validate: (v) {
                        if (v!.isEmpty) {
                          return "Email should not be empty";
                        }
                        return null;
                      },
                    ),
                    StoreTextfield(
                      controller: passwordC,
                      hintText: "Password...",
                      validate: (v) {
                        if (v!.isEmpty) {
                          return "Password should not be empty";
                        }
                        return null;
                      },
                    ),
                    StoreButton(
                      isLoginButton: true,
                      isLoading: formStateLoading,
                      onPress: () {
                        submit(context);
                      },
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
