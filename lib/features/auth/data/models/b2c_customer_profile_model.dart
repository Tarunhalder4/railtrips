class B2cCustomerProfileModel {
  final String customerId;
  final String name;
  final String phone;
  final String email;
  final String mobileVerified;
  final String emailVerified;
  final String createdDate;
  final String updatedDate;
  final String gender;
  final String dob;
  final String address;
  final String state;
  final String pincode;
  final String profileImage;
  final String status;
  final String errorMsg;

  B2cCustomerProfileModel({
    required this.customerId,
    required this.name,
    required this.phone,
    required this.email,
    required this.mobileVerified,
    required this.emailVerified,
    required this.createdDate,
    required this.updatedDate,
    required this.gender,
    required this.dob,
    required this.address,
    required this.state,
    required this.pincode,
    required this.profileImage,
    required this.status,
    required this.errorMsg,
  });

  factory B2cCustomerProfileModel.fromJson(Map<String, dynamic> json) {
    return B2cCustomerProfileModel(
      customerId: json['customer_id']?.toString() ?? '',
      name: json['name']?.toString() ?? '',
      phone: json['phone']?.toString() ?? '',
      email: json['email']?.toString() ?? '',
      mobileVerified: json['mobileVerified']?.toString() ?? '',
      emailVerified: json['emailVerified']?.toString() ?? '',
      createdDate: json['created_date']?.toString() ?? '',
      updatedDate: json['updated_date']?.toString() ?? '',
      gender: json['gender']?.toString() ?? '',
      dob: json['dob']?.toString() ?? '',
      address: json['address']?.toString() ?? '',
      state: json['state']?.toString() ?? '',
      pincode: json['pincode']?.toString() ?? '',
      profileImage: json['profile_image']?.toString() ?? '',
      status: json['status']?.toString() ?? '',
      errorMsg: json['ErrorMsg']?.toString() ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'customer_id': customerId,
      'name': name,
      'phone': phone,
      'email': email,
      'mobileVerified': mobileVerified,
      'emailVerified': emailVerified,
      'created_date': createdDate,
      'updated_date': updatedDate,
      'gender': gender,
      'dob': dob,
      'address': address,
      'state': state,
      'pincode': pincode,
      'profile_image': profileImage,
      'status': status,
      'ErrorMsg': errorMsg,
    };
  }

  // Helper method to check if mobile is verified
  bool get isMobileVerified => mobileVerified.toLowerCase() == 'yes';

  // Helper method to check if email is verified
  bool get isEmailVerified => emailVerified.toLowerCase() == 'yes';

  // Helper method to check if profile is active
  bool get isActive => status == '1';
}
