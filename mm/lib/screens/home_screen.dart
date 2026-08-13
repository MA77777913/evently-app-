
import 'dart:io';

import 'package:flutter/material.dart';import
'package:mm/model/contact_model.dart';
import 'package:mm/uitles/app_colors.dart';
import 'package:mm/widgets/Card.dart';
import 'package:mm/widgets/text_feild.dart';
import 'package:mm/widgets/wait.dart';

import '../widgets/image_picker.dart';

class HomeScreen extends StatefulWidget {
  HomeScreen({super.key});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final nameController = TextEditingController();

  final emailController = TextEditingController();

  final phoneController = TextEditingController();
  bool ob = false;
  File? pickedImage;
  List<ContactModel> contacts = [];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.darkBlue,
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ob
            ? GridView.builder(
                itemCount: contacts.length > 6 ? 6 : contacts.length,
                gridDelegate:  SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  childAspectRatio: 0.55,
                  crossAxisSpacing: 16,
                  mainAxisSpacing: 16,
                ),
                itemBuilder: (context, index) {
                  return ContactCard(
                    name: contacts[index].name,
                    email: contacts[index].email,
                    phone: contacts[index].phone,
                    image: contacts[index].image,
                    onDelete: () {
                      setState(() {
                        contacts.removeAt(index);
                      });
                    },
                  );
                },
              )
            : Wit(),
      ),

      floatingActionButton: Column(
        mainAxisSize: MainAxisSize.min,
        spacing: 5,
        children: [
          FloatingActionButton(
            heroTag: "delete",
            onPressed: () {
              onDelete();
            },
            backgroundColor: AppColors.red,
            child: const Icon(Icons.delete, color: Colors.white),
          ),

          const SizedBox(width: 15),

          FloatingActionButton(
            heroTag: "add",
            onPressed: () {
              showModalBottomSheet(
                context: context,
                builder: (context) {
                  return StatefulBuilder(
                    builder: (context, setModalState) {
                      return (Container(
                        decoration: BoxDecoration(
                          color: AppColors.darkBlue,
                          borderRadius: BorderRadius.only(
                            topLeft: Radius.circular(16),
                            topRight: Radius.circular(16),
                          ),
                        ),
                        child: Column(
                          children: [
                            Padding(
                              padding: const EdgeInsets.all(10),
                              child: Row(
                                spacing: 20,
                                children: [
                                  ImagePickerWidget(
                                    size: 150,
                                    onImagePicked: (file) {
                                      setModalState(() {
                                        pickedImage = file;
                                      });
                                    },
                                  ),
                                  Expanded(
                                    child: Column(
                                      spacing: 10,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          nameController.text,
                                          style: TextStyle(
                                            color: AppColors.beige,
                                            fontSize: 16,
                                          ),
                                        ),

                                        Divider(
                                          color: AppColors.beige,
                                          thickness: 1,
                                          height: 2,
                                        ),
                                        Text(
                                          emailController.text,
                                          style: TextStyle(
                                            color: AppColors.beige,
                                            fontSize: 16,
                                          ),
                                        ),

                                        Divider(
                                          color: AppColors.beige,
                                          thickness: 1,
                                          height: 2,
                                        ),

                                        Text(
                                          phoneController.text,
                                          style: TextStyle(
                                            color: AppColors.beige,
                                            fontSize: 16,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            SizedBox(height: 10),
                            Padding(
                              padding: const EdgeInsets.all(15),
                              child: Column(
                                children: [
                                  CustomTextField(
                                    hintText: "Enter User Name",
                                    controller: nameController,
                                    onChanged: (value) {
                                      setModalState(() {});
                                    },
                                  ),

                                  const SizedBox(height: 16),

                                  CustomTextField(
                                    hintText: "Enter User Email",
                                    keyboardType: TextInputType.emailAddress,
                                    controller: emailController,
                                    onChanged: (value) {
                                      setModalState(() {});
                                    },
                                  ),

                                  const SizedBox(height: 16),

                                  CustomTextField(
                                    hintText: "Enter User Phone",
                                    keyboardType: TextInputType.phone,
                                    controller: phoneController,
                                    onChanged: (value) {
                                      setModalState(() {});
                                    },
                                  ),
                                ],
                              ),
                            ),

                            SizedBox(
                              width: MediaQuery.of(context).size.width * .9,
                              child: ElevatedButton(
                                onPressed: () {
                                onCaerte();
                                },
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: AppColors.beige,
                                  foregroundColor: AppColors.darkBlue,
                                  elevation: 0,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                ),
                                child: Padding(
                                  padding: const EdgeInsets.all(20),
                                  child: Text(
                                    "Enter user",
                                    style: TextStyle(
                                      fontSize: 20,
                                      fontWeight: FontWeight.normal,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ));
                    },
                  );
                },
              );
            },
            backgroundColor: AppColors.beige,
            child: const Icon(Icons.add),
          ),
        ],
      ),
    );
  }


  onCaerte(){
    setState(() {
      contacts.add(
        ContactModel(
          name: nameController.text,
          email: emailController.text,
          phone: phoneController.text,
          image: pickedImage,
        ),
      );
      ob = true;
      nameController.clear();
      emailController.clear();
      phoneController.clear();
      pickedImage = null;
       Navigator.of(context).pop();
    });
  }
  onDelete(){
    setState(() {
      contacts.clear();
      ob = false;
    });
  }
}
