import 'package:contact_app/model/info.dart';
import 'package:contact_app/utils/app_colors.dart';
import 'package:contact_app/widgets/contact_bottom_sheet.dart';
import 'package:contact_app/widgets/info_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lottie/lottie.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController searchController = TextEditingController();

  // Dummy Data
  final List<Info> infoList = [
    Info(
      profileImage: '',
      userName: 'Ahmed Mohamed',
      userEmail: 'ahmed@gmail.com',
      userPhone: '01012345678',
    ),
    Info(
      profileImage: '',
      userName: 'Ali Hassan',
      userEmail: 'ali@gmail.com',
      userPhone: '01112345678',
    ),
    Info(
      profileImage: '',
      userName: 'Omar Khaled',
      userEmail: 'omar@gmail.com',
      userPhone: '01212345678',
    ),
    Info(
      profileImage: '',
      userName: 'Mohamed Adel',
      userEmail: 'mohamed@gmail.com',
      userPhone: '01512345678',
    ),
  ];

  List<Info> get filteredInfoList {
    final query = searchController.text.trim().toLowerCase();

    if (query.isEmpty) return infoList;

    return infoList.where((contact) {
      return contact.userName.toLowerCase().contains(query) ||
          contact.userPhone.contains(query);
    }).toList();
  }

  // Open Contact Bottom Sheet only
  void showContactSheet() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return ContactBottomSheet();
      },
    );
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  Widget buildContactsGrid(List<Info> contacts) {
    return Padding(
      padding: EdgeInsets.all(15.w),
      child: GridView.builder(
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          mainAxisSpacing: 15.h,
          crossAxisSpacing: 15.w,
          mainAxisExtent: 280.h,
        ),
        itemCount: contacts.length,
        itemBuilder: (context, index) {
          final contact = contacts[index];

          return InfoWidget(
            profileImage: contact.profileImage,
            userName: contact.userName,
            userEmail: contact.userEmail,
            userPhone: contact.userPhone,
          );
        },
      ),
    );
  }

  Widget buildEmptyState({required bool isSearching}) {
    return Center(
      child: SingleChildScrollView(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Lottie.asset(
              'assets/animations/empty_list.json',
              width: 220.w,
              height: 220.h,
            ),
            SizedBox(height: 15.h),
            Text(
              isSearching
                  ? 'No Contacts Found'
                  : 'There is No Contacts Added Here',
              textAlign: TextAlign.center,
              style: GoogleFonts.marhey(
                color: AppColors.goldColor,
                fontSize: 20.sp,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget buildSearchBar() {
    return Padding(
      padding: EdgeInsets.fromLTRB(16.w, 20.h, 16.w, 15.h),
      child: TextField(
        controller: searchController,
        onChanged: (_) => setState(() {}),
        style: TextStyle(color: AppColors.goldColor, fontSize: 14.sp),
        cursorColor: AppColors.goldColor,
        decoration: InputDecoration(
          hintText: 'Search contacts...',
          hintStyle: GoogleFonts.marhey(
            color: AppColors.goldColor,
            fontSize: 14.sp,
          ),
          suffixIcon: Icon(
            Icons.search,
            color: AppColors.goldColor,
            size: 22.r,
          ),
          contentPadding: EdgeInsets.symmetric(
            horizontal: 16.w,
            vertical: 15.h,
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(18.r),
            borderSide: BorderSide(color: AppColors.goldColor),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(18.r),
            borderSide: BorderSide(color: AppColors.goldColor, width: 1.5),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final contacts = filteredInfoList;

    return Scaffold(
      backgroundColor: AppColors.darkBlueColor,

      floatingActionButton: infoList.isEmpty
          ? FloatingActionButton(
              onPressed: showContactSheet,
              backgroundColor: AppColors.goldColor,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20.r),
              ),
              child: Icon(
                Icons.add,
                color: AppColors.darkBlueColor,
                size: 28.r,
              ),
            )
          : Column(
              mainAxisSize: MainAxisSize.min,
              spacing: 12.h,
              children: [
                FloatingActionButton(
                  heroTag: 'deleteAll',
                  onPressed: () {},
                  backgroundColor: AppColors.redColor,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20.r),
                  ),
                  child: Icon(
                    Icons.delete_sweep,
                    color: AppColors.whiteColor,
                    size: 26.r,
                  ),
                ),
                FloatingActionButton(
                  heroTag: 'addContact',
                  onPressed: showContactSheet,
                  backgroundColor: AppColors.goldColor,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20.r),
                  ),
                  child: Icon(
                    Icons.add,
                    color: AppColors.darkBlueColor,
                    size: 28.r,
                  ),
                ),
              ],
            ),

      body: SafeArea(
        child: Column(
          children: [
            buildSearchBar(),
            Expanded(
              child: infoList.isEmpty
                  ? buildEmptyState(isSearching: false)
                  : contacts.isEmpty
                  ? buildEmptyState(isSearching: true)
                  : buildContactsGrid(contacts),
            ),
          ],
        ),
      ),
    );
  }
}
