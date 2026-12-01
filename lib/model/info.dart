import 'dart:io';

class Info {
  int? id;
  File? profileImage;
  String userName;
  String userEmail;
  String userPhone;

  Info({
    this.id,
    this.profileImage,
    required this.userName,
    required this.userEmail,
    required this.userPhone,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'user_name': userName,
      'user_email': userEmail,
      'user_phone': userPhone,
      'profile_image': profileImage?.path,
    };
  }

  factory Info.fromMap(Map<String, dynamic> map) {
    return Info(
      id: map['id'] as int,
      userName: map['user_name'] as String,
      userEmail: map['user_email'] as String,
      userPhone: map['user_phone'] as String,
      profileImage: map['profile_image'] != null
          ? File(map['profile_image'] as String)
          : null,
    );
  }
}
