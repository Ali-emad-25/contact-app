import 'dart:io';

import 'package:contact_app/model/info.dart';
import 'package:contact_app/utils/app_colors.dart';
import 'package:contact_app/widgets/text_form_field_widget.dart';
import 'package:email_validator/email_validator.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:image_picker/image_picker.dart';
import 'package:lottie/lottie.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as p;

class ContactBottomSheet extends StatefulWidget {
  final Info? contact;
  final ValueChanged<Info> onSave;

  const ContactBottomSheet({super.key, this.contact, required this.onSave});

  @override
  State<ContactBottomSheet> createState() => _ContactBottomSheetState();
}

class _ContactBottomSheetState extends State<ContactBottomSheet> {
  final _formKey = GlobalKey<FormState>();

  late final TextEditingController nameController;
  late final TextEditingController emailController;
  late final TextEditingController phoneController;

  final ImagePicker _picker = ImagePicker();

  File? selectedImage;

  bool get isEditing => widget.contact != null;

  @override
  void initState() {
    super.initState();

    nameController = TextEditingController(
      text: widget.contact?.userName ?? '',
    );

    emailController = TextEditingController(
      text: widget.contact?.userEmail ?? '',
    );

    phoneController = TextEditingController(
      text: widget.contact?.userPhone ?? '',
    );

    selectedImage = widget.contact?.profileImage;
  }

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    phoneController.dispose();
    super.dispose();
  }

  Future<void> pickImage() async {
    final XFile? image = await _picker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 80,
    );

    if (image == null) return;

    final directory = await getApplicationDocumentsDirectory();

    final imageDirectory = Directory(p.join(directory.path, 'contact_images'));

    if (!await imageDirectory.exists()) {
      await imageDirectory.create(recursive: true);
    }

    final fileName =
        'contact_${DateTime.now().microsecondsSinceEpoch}${p.extension(image.path)}';

    final savedImage = await File(image.path)
        .copy(p.join(imageDirectory.path, fileName));

    if (!mounted) return;

    setState(() {
      selectedImage = savedImage;
    });
  }

  void saveContact() {
    if (!_formKey.currentState!.validate()) return;

    final contact = Info(
      profileImage: selectedImage,
      userName: nameController.text.trim(),
      userEmail: emailController.text.trim(),
      userPhone: phoneController.text.trim(),
    );

    widget.onSave(contact);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(20.r),
      height: 520.h,
      width: double.infinity,
      decoration: BoxDecoration(
        color: AppColors.darkBlueColor,
        borderRadius: BorderRadius.vertical(top: Radius.circular(40.r)),
      ),
      child: Column(
        spacing: 25.h,
        children: [
          Container(
            width: 40.w,
            height: 5.h,
            decoration: BoxDecoration(
              color: AppColors.goldColor,
              borderRadius: BorderRadius.circular(10.r),
            ),
          ),
          Expanded(
            child: SingleChildScrollView(
              child: Form(
                key: _formKey,
                child: Column(
                  spacing: 8.h,
                  children: [
                    GestureDetector(
                      onTap: pickImage,
                      child: Stack(
                        children: [
                          Container(
                            width: 140.w,
                            height: 145.h,
                            decoration: BoxDecoration(
                              border: Border.all(color: AppColors.goldColor),
                              borderRadius: BorderRadius.circular(40.r),
                            ),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(39.r),
                              child: selectedImage == null
                                  ? Lottie.asset(
                                      'assets/animations/image_picker.json',
                                    )
                                  : Image.file(
                                      selectedImage!,
                                      fit: BoxFit.cover,
                                    ),
                            ),
                          ),

                          if (selectedImage != null)
                            Positioned(
                              top: 1.h,
                              right: 1.w,
                              child: GestureDetector(
                                onTap: () {
                                  setState(() {
                                    selectedImage = null;
                                  });
                                },
                                child: Container(
                                  padding: EdgeInsets.all(5.r),
                                  decoration: BoxDecoration(
                                    color: AppColors.darkBlueColor,
                                    shape: BoxShape.circle,
                                    border: Border.all(
                                      width: 1,
                                      color: AppColors.goldColor,
                                    ),
                                  ),
                                  child: Icon(
                                    Icons.close,
                                    color: AppColors.goldColor,
                                    size: 18.r,
                                  ),
                                ),
                              ),
                            ),
                        ],
                      ),
                    ),

                    SizedBox(height: 10.h),

                    TextFormFieldWidget(
                      hintText: 'Enter User Name',
                      controller: nameController,
                      onChanged: (_) => setState(() {}),
                      validate: (value) {
                        if (value == null || value.trim().isEmpty) {
                          return 'Please enter your name';
                        }
                        return null;
                      },
                    ),

                    TextFormFieldWidget(
                      hintText: 'Enter User Email',
                      controller: emailController,
                      onChanged: (_) => setState(() {}),
                      textInputType: TextInputType.emailAddress,
                      validate: (value) {
                        if (value == null || value.trim().isEmpty) {
                          return 'Please enter your email';
                        }

                        if (!EmailValidator.validate(value)) {
                          return 'Invalid email';
                        }

                        return null;
                      },
                    ),

                    TextFormFieldWidget(
                      hintText: 'Enter User Phone',
                      controller: phoneController,
                      onChanged: (_) => setState(() {}),
                      textInputType: TextInputType.phone,
                      validate: (value) {
                        if (value == null || value.trim().isEmpty) {
                          return 'Please enter phone number';
                        }

                        if (value.length != 11) {
                          return 'Phone must be 11 digits';
                        }

                        return null;
                      },
                    ),

                    SizedBox(height: 1.h),

                    ElevatedButton(
                      onPressed: saveContact,
                      style: ElevatedButton.styleFrom(
                        minimumSize: Size(double.infinity, 55.h),
                        backgroundColor: AppColors.goldColor,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20.r),
                        ),
                      ),
                      child: Text(
                        isEditing ? 'Update Contact' : 'Add Contact',
                        style: GoogleFonts.marhey(
                          color: AppColors.darkBlueColor,
                          fontSize: 20.sp,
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
    );
  }
}
