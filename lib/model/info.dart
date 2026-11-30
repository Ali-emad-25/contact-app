class Info {
  int? id;
  String? profileImage;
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
}
