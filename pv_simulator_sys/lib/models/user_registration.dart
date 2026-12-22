class RegisterUser {
  late String id;
  late String name;
  late String userName;
  late String userSurname;
  late String email;
  late String phoneNo;
  late String userAddress;
  late String userPassword;
  late String confirmPassword;

  RegisterUser({
    required this.id,
    required this.name,
    required this.userName,
    required this.userSurname,
    required this.email,
    required this.userAddress,
    required this.userPassword,
    required this.phoneNo,
    required this.confirmPassword,
  });

  //  RegisterUser.fromJson(Map<String, dynamic> json,) {
  //   id = json['id'] ?? '';
  //   name = json['name'] ?? '';
  //   userName = json['userName'] ?? '';
  //   userSurname = json['userSurname'] ?? '';
  //   email = json['email'] ?? '';
  //   userAddress = json['userAddress'] ?? '';
  //   phoneNo = json['phoneNo'] ?? '';
  //   confirmPassword = json['confirmPassword'] ?? '';
  //   userPassword = json['userPassword'] ?? '';

  // }
  factory RegisterUser.fromJson(Map<String, dynamic> json) {
    // var list = json['pdfs'] as List;
    // List<PdfFile> pdfList = list.map((i) => PdfFile.fromJson(i)).toList();

    return RegisterUser(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      userName: json['userName'] ?? '',
      userSurname: json['userSurname'] ?? '',
      email: json['email'] ?? '',
      userAddress: json['userAddress'] ?? '',
      phoneNo: json['phoneNo'] ?? '',
      confirmPassword: json['confirmPassword'] ?? '',
      userPassword: json['userPassword'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['name'] = name;
    data['userName'] = userName;
    data['userSurname'] = userSurname;
    data['email'] = email;
    data['userAddress'] = userAddress;
    data['phoneNo'] = phoneNo;
    data['confirmPassword'] = confirmPassword;
    data['userPassword'] = userPassword;
    return data;
  }
}

class UserRegisterResponse {
  late bool isSucced;
  late String message;
  late RegisterUser? data;

  UserRegisterResponse(
      {required this.isSucced, required this.message, required this.data});

  UserRegisterResponse.fromJson(Map<String, dynamic> json) {
    if (json['isSucced'] == 200) {
      isSucced = true;
    } else {
      isSucced = false;
    }

    if (json['message'] != null) {
      message = json['message'];
    } else {
      message = 'what is going on....user message is comming as null?';
    }
    data = (json['data'] != null) ? RegisterUser.fromJson(json['data']) : null;
  }

  get user => null;

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['isSucced'] = isSucced;
    data['message'] = message;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    return data;
  }
}

class UserListResponse {
  late final bool isSucced;
  late final String message;
  late final List<RegisterUser> data;

  UserListResponse(
      {required this.isSucced, required this.message, required this.data});

  UserListResponse.fromJson(Map<String, dynamic> json) {
    isSucced = json['isSucced'];
    message = json['message'];
    if (json['data'] != null) {
      data = <RegisterUser>[];
      json['data'].forEach((v) {
        data.add(RegisterUser.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['isSucced'] = isSucced;
    data['message'] = message;
    data['data'] = this.data.map((v) => v.toJson()).toList();
    return data;
  }
}

class UpdatePermissions {
  final String email;
  final String userId;

  UpdatePermissions({required this.email, required this.userId});

  Map<String, dynamic> toJson() => {
        'email': email,
        'userId': userId,
      };
}

class AuthServicesResponse {
  final bool isSucced;
  final String message;

  AuthServicesResponse({required this.isSucced, required this.message});

  factory AuthServicesResponse.fromJson(Map<String, dynamic> json) {
    return AuthServicesResponse(
      isSucced: json['isSucced'],
      message: json['message'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'isSucced': isSucced,
      'message': message,
    };
  }
}
