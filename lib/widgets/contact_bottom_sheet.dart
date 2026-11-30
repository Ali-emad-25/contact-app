
import 'dart:io';

import 'package:contact_app/model/info.dart';
import 'package:contact_app/utils/app_colors.dart';
import 'package:contact_app/widgets/text_form_field_widget.dart';
import 'package:email_validator/email_validator.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lottie/lottie.dart';

class ContactBottomSheet extends StatefulWidget {
  final Info? contact;

  const ContactBottomSheet({
    super.key,
    this.contact,
  });

  @override
  State<ContactBottomSheet> createState() =>
      _ContactBottomSheetState();
}

class _ContactBottomSheetState extends State<ContactBottomSheet> {
  final _formKey = GlobalKey<FormState>();

  late final TextEditingController nameController;
  late final TextEditingController emailController;
  late final TextEditingController phoneController;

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

  }

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    phoneController.dispose();
    super.dispose();
  }

  void removeImage() {
    setState(() {
      selectedImage = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(20.r),
      height: 520.h,
      width: double.infinity,
      decoration: BoxDecoration(
        color: AppColors.darkBlueColor,
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(40.r),
        ),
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
                      onTap: () {},
                      child: Stack(
                        children: [
                          Container(
                            width: 140.w,
                            height: 145.h,
                            decoration: BoxDecoration(
                              border: Border.all(
                                color: AppColors.goldColor,
                              ),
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
                                onTap: removeImage,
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
                      onPressed: () {
                        _formKey.currentState!.validate();
                      },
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
