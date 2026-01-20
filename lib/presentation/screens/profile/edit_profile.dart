import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:vavfoods/constants/app_colors.dart';
import 'package:vavfoods/controllers/profile_controller.dart';
import 'package:vavfoods/presentation/widgets/inkwell_button.dart';
import 'package:vavfoods/presentation/widgets/mytext.dart';

class EditAccountScreen extends StatefulWidget {
  const EditAccountScreen({Key? key}) : super(key: key);

  @override
  _EditAccountScreenState createState() => _EditAccountScreenState();
}

class _EditAccountScreenState extends State<EditAccountScreen> {
  final ProfileController profileController = Get.find<ProfileController>();
  final TextEditingController nameController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    nameController.text = profileController.name.value;
  }

  @override
  void dispose() {
    nameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: const Icon(
            Icons.arrow_back_ios,
            size: 25,
          ),
        ),
        title: HeadText(
          text: 'EDIT PROFILE',
          textWeight: FontWeight.w600,
          textColor: AppColors.primaryBlack,
          textSize: 18,
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              const SizedBox(height: 15.0),
              Theme(
                data: Theme.of(context).copyWith(
                  inputDecorationTheme: InputDecorationTheme(
                    labelStyle: TextStyle(color: AppColors.primaryGreen),
                    hintStyle: TextStyle(color: AppColors.primaryBlack),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(color: AppColors.primaryBlack),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide:
                          BorderSide(color: AppColors.primaryBlack, width: 2.0),
                    ),
                    errorBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide:
                          BorderSide(color: AppColors.redColor, width: 2.0),
                    ),
                    focusedErrorBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide:
                          BorderSide(color: AppColors.redColor, width: 2.0),
                    ),
                  ),
                ),
                child: TextFormField(
                  controller: nameController,
                  decoration: InputDecoration(
                    labelText: 'Name',
                    hintText: 'Enter your updated name',
                    prefixIcon: Icon(Icons.person),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  onChanged: (value) =>
                      profileController.name.value = value, // Sync changes
                  validator: (value) =>
                      profileController.validateName(value ?? ""),
                ),
              ),
              const SizedBox(height: 30),
              Obx(() => InkWellButton(
                    text: profileController.isLoading.value
                        ? 'Updating...'
                        : 'Update',
                    onPressed: () async {
                      if (_formKey.currentState!.validate()) {
                        profileController.name.value = nameController.text;
                        await profileController.updateUserDetails();
                        Get.back();
                        Future.delayed(const Duration(milliseconds: 300), () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('Successfully updated!'),
                              backgroundColor: Colors.green,
                            ),
                          );
                        });
                      }
                    },
                  )),
            ],
          ),
        ),
      ),
    );
  }
}
