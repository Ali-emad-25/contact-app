import 'package:contact_app/database/database_helper.dart';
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

  final DatabaseHelper databaseHelper = DatabaseHelper.instance;

  List<Info> infoList = [];

  bool isLoading = true;

  List<Info> get filteredInfoList {
    final query = searchController.text.trim().toLowerCase();

    if (query.isEmpty) return infoList;

    return infoList.where((contact) {
      return contact.userName.toLowerCase().contains(query) ||
          contact.userPhone.contains(query);
    }).toList();
  }

  @override
  void initState() {
    super.initState();
    loadContacts();
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  Future<void> loadContacts() async {
    final contacts = await databaseHelper.getContacts();

    if (!mounted) return;

    setState(() {
      infoList = contacts;
      isLoading = false;
    });
  }

  Future<void> showContactSheet({Info? contact}) async {
    await showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      enableDrag: true,
      isDismissible: true,
      backgroundColor: Colors.transparent,
      barrierColor: AppColors.bgColor,
      builder: (sheetContext) {
        return Padding(
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(sheetContext).viewInsets.bottom,
          ),
          child: ContactBottomSheet(
            contact: contact,
            onSave: (updatedContact) async {
              final savedContact = Info(
                id: contact?.id,
                profileImage: updatedContact.profileImage,
                userName: updatedContact.userName,
                userEmail: updatedContact.userEmail,
                userPhone: updatedContact.userPhone,
              );

              if (contact == null) {
                final id = await databaseHelper.insertContact(savedContact);
                savedContact.id = id;
              } else {
                await databaseHelper.updateContact(savedContact);
              }

              if (!mounted) return;

              setState(() {
                if (contact == null) {
                  infoList.insert(0, savedContact);
                } else {
                  final index = infoList.indexWhere(
                    (item) => item.id == contact.id,
                  );

                  if (index != -1) {
                    infoList[index] = savedContact;
                  }
                }
              });

              Navigator.pop(sheetContext);
            },
          ),
        );
      },
    );
  }

  Future<void> deleteContact(Info contact) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          backgroundColor: AppColors.darkBlueColor,
          title: Text(
            'Delete Contact',
            style: TextStyle(color: AppColors.goldColor, fontSize: 18.sp),
          ),
          content: Text(
            'Are you sure you want to delete ${contact.userName}?',
            style: TextStyle(color: AppColors.whiteColor, fontSize: 14.sp),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext, false),
              child: Text(
                'Cancel',
                style: TextStyle(color: AppColors.goldColor),
              ),
            ),
            TextButton(
              onPressed: () => Navigator.pop(dialogContext, true),
              child: Text(
                'Delete',
                style: TextStyle(color: AppColors.redColor),
              ),
            ),
          ],
        );
      },
    );

    if (confirmed != true || contact.id == null) return;

    await databaseHelper.deleteContact(contact.id!);

    if (!mounted) return;

    setState(() {
      infoList.removeWhere((item) => item.id == contact.id);
    });
  }

  Future<void> deleteAllContacts() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          backgroundColor: AppColors.darkBlueColor,
          title: Text(
            'Delete All Contacts',
            style: TextStyle(color: AppColors.goldColor, fontSize: 18.sp),
          ),
          content: Text(
            'Are you sure you want to delete all contacts?',
            style: TextStyle(color: AppColors.whiteColor, fontSize: 14.sp),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext, false),
              child: Text(
                'Cancel',
                style: TextStyle(color: AppColors.goldColor),
              ),
            ),
            TextButton(
              onPressed: () => Navigator.pop(dialogContext, true),
              child: Text(
                'Delete All',
                style: TextStyle(color: AppColors.redColor),
              ),
            ),
          ],
        );
      },
    );

    if (confirmed != true) return;

    await databaseHelper.deleteAllContacts();

    if (!mounted) return;

    setState(() {
      infoList.clear();
      searchController.clear();
    });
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
            onPressedDelete: () => deleteContact(contact),
            onPressedEdit: () => showContactSheet(contact: contact),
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
              onPressed: () => showContactSheet(),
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
                  onPressed: deleteAllContacts,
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
                  onPressed: () => showContactSheet(),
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
              child: isLoading
                  ? Center(
                      child: CircularProgressIndicator(
                        color: AppColors.goldColor,
                      ),
                    )
                  : infoList.isEmpty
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
