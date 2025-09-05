import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:image_picker/image_picker.dart';
import 'package:online_store/widgets/store_button.dart';
import 'package:online_store/widgets/storetextfield.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  //const ProfileScreen({super.key});
  String? profileImage;
  TextEditingController nameC = TextEditingController();
  TextEditingController phoneC = TextEditingController();
  TextEditingController houseC = TextEditingController();
  TextEditingController streetC = TextEditingController();
  TextEditingController cityC = TextEditingController();
  TextEditingController addressC = TextEditingController();
  final formkey = GlobalKey<FormState>();
  String? downloadUrl;
  bool selection = false;

  //String? buttonText;

  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      if (FirebaseAuth.instance.currentUser!.displayName == null) {
        ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('please complete profile firstly')));
      } else {
        FirebaseFirestore.instance
            .collection('user')
            .doc(FirebaseAuth.instance.currentUser!.uid)
            .get()
            .then((DocumentSnapshot<Map<String, dynamic>> snapshot) {
          nameC.text = snapshot['name'];
          phoneC.text = snapshot['phone'];
          houseC.text = snapshot['house'];
          cityC.text = snapshot['city'];
          streetC.text = snapshot['street'];
          addressC.text = snapshot['address'];
          profileImage = snapshot['profileImage'];
        });
      }
    });
    super.initState();
  }

  bool isSaving = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
            child: SingleChildScrollView(
          child: Form(
            key: formkey,
            child: Column(
              children: [
                const Text(
                  "PROFILE",
                  style: TextStyle(
                    fontSize: 27,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 20),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: GestureDetector(
                    onTap: () async {
                      final XFile? pickimage = await ImagePicker().pickImage(
                        source: ImageSource.gallery,
                        imageQuality: 50,
                      );
                      if (pickimage != null) {
                        setState(() {
                          profileImage = pickimage.path;
                          selection = true;
                        });
                      }
                    },
                    child: Container(
                      child: profileImage == null
                          ? CircleAvatar(
                              radius: 70,
                              backgroundColor: Colors.deepPurple,
                              child: Image.asset(
                                'assets/profile_image/add-photo.png',
                                height: 80,
                                width: 80,
                              ),
                            )
                          : profileImage!.contains('http')
                              ? CircleAvatar(
                                  radius: 70,
                                  backgroundImage: NetworkImage(profileImage!),
                                )
                              : CircleAvatar(
                                  radius: 70,
                                  backgroundImage:
                                      FileImage(File(profileImage!)),
                                ),
                    ),
                  ),
                ),
                StoreTextfield(
                  hintText: "enter complete name",
                  controller: nameC,
                  validate: (v) {
                    if (v!.isEmpty) {
                      return "should not be empty";
                    }
                    return null;
                  },
                ),
                StoreTextfield(
                  hintText: "enter phoneNumber",
                  controller: phoneC,
                  validate: (v) {
                    if (v!.isEmpty) {
                      return "should not be empty";
                    }
                    return null;
                  },
                ),
                StoreTextfield(
                  hintText: "enter house no",
                  controller: houseC,
                  validate: (v) {
                    if (v!.isEmpty) {
                      return "should not be empty";
                    }
                    return null;
                  },
                ),
                StoreTextfield(
                  hintText: "enter street",
                  controller: streetC,
                  validate: (v) {
                    if (v!.isEmpty) {
                      return "should not be empty";
                    }
                    return null;
                  },
                ),
                StoreTextfield(
                  hintText: "enter city",
                  controller: cityC,
                  validate: (v) {
                    if (v!.isEmpty) {
                      return "should not be empty";
                    }
                    return null;
                  },
                ),
                StoreTextfield(
                  hintText: "enter complete address",
                  controller: addressC,
                  validate: (v) {
                    if (v!.isEmpty) {
                      return "should not be empty";
                    }
                    return null;
                  },
                ),
                StoreButton(
                  title: nameC.text.isEmpty ? 'SAVE' : 'Update',
                  isLoginButton: true,
                  isLoading: isSaving,
                  onPress: () {
                    if (formkey.currentState!.validate()) {
                      SystemChannels.textInput
                          .invokeMapMethod('TextInput.hide'); //hide keyboard
                      profileImage == null
                          ? ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(content: Text('select profile pic')))
                          : nameC.text.isEmpty
                              ? saveInfo()
                              : update();
                    }
                  },
                ),
                StoreButton(
                  onPress: () {
                    FirebaseAuth.instance.signOut();
                  },
                  title: 'SIGN OUT',
                )
              ],
            ),
          ),
        )),
      ),
    );
  }

  Future<String?> uploadImage(File filepath, String? refrence) async {
    try {
      final finalName =
          '${FirebaseAuth.instance.currentUser!.uid}${DateTime.now().second}';
      final Reference fbStorage =
          FirebaseStorage.instance.ref(refrence).child(finalName);
      final UploadTask uploadTask = fbStorage.putFile(filepath);
      await uploadTask.whenComplete(() async {
        downloadUrl = await fbStorage.getDownloadURL();
      });

      return downloadUrl;
    } catch (e) {
      print(e.toString());
      return null;
    }
  }

  update() {
    setState(() {
      isSaving = true;
    });
    if (selection == true) {
      uploadImage(File(profileImage!), 'prfile').whenComplete(() {
        Map<String, dynamic> data = {
          'name': nameC.text,
          'phone': phoneC.text,
          'house': houseC.text,
          'street': streetC.text,
          'city': cityC.text,
          'address': addressC.text,
          'profileImage': downloadUrl,
        };
        FirebaseFirestore.instance
            .collection('users')
            .doc(FirebaseAuth.instance.currentUser!.uid)
            .update(data)
            .whenComplete(() {
          FirebaseAuth.instance.currentUser!.updateDisplayName(nameC.text);
          setState(() {
            isSaving = false;
          });
        });
      });
    } else {
      Map<String, dynamic> data = {
        'name': nameC.text,
        'phone': phoneC.text,
        'house': houseC.text,
        'street': streetC.text,
        'city': cityC.text,
        'address': addressC.text,
        'profileImage': profileImage,
      };
      FirebaseFirestore.instance
          .collection('users')
          .doc(FirebaseAuth.instance.currentUser!.uid)
          .update(data)
          .whenComplete(() {
        FirebaseAuth.instance.currentUser!.updateDisplayName(nameC.text);
        setState(() {
          isSaving = false;
        });
      });
    }
  }

  saveInfo() {
    setState(() {
      isSaving = true;
    });
    uploadImage(File(profileImage!), 'prfile').whenComplete(() {
      Map<String, dynamic> data = {
        'name': nameC.text,
        'phone': phoneC.text,
        'house': houseC.text,
        'street': streetC.text,
        'city': cityC.text,
        'address': addressC.text,
        'profileImage': downloadUrl,
      };
      FirebaseFirestore.instance
          .collection('users')
          .doc(FirebaseAuth.instance.currentUser!.uid)
          .set(data)
          .whenComplete(() {
        FirebaseAuth.instance.currentUser!.updateDisplayName(nameC.text);
        setState(() {
          isSaving = false;
        });
      });
    });
  }
}
