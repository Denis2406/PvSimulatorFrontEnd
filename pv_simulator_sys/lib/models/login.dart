class LoginUser {
  late int id;
  late String email;
  late String userPassword;

  LoginUser({
    required this.id,
    required this.email,
    required this.userPassword,
  });

  LoginUser.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    email = json['email'];
    userPassword = json['userPassword'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['email'] = email;
    data['userPassword'] = userPassword;
    return data;
  }
}

class UserLoginResponse {
  bool isSucced;
  String message;

  UserLoginResponse({required this.isSucced, required this.message});

  UserLoginResponse.fromJson(Map<String, dynamic> json)
      : isSucced = json['isSucced'],
        message = json['message'];

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['isSucceed'] = isSucced;
    data['message'] = message;
    return data;
  }
}

// class UserLoginResponse {
//   late final bool isSucced;
//   late final String message;

//   UserLoginResponse({required this.isSucced, required this.message});

//   UserLoginResponse.fromJson(Map<String, dynamic> json) {
//     if (json['isSucced'] == 200) {
//       isSucced = true;
//     } else {
//       isSucced = false;
//     }

//     // if (json['message'] != null) {
//     //   message = json['message'];
//     // } else {
//     //   message = 'what is going on....Login?';
//     // }
//     // Extracting the token if it exists, or set it to an empty string
//     message = json.containsKey('message') ? json['message'] as String : '';
//   }

//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = new Map<String, dynamic>();
//     data['isSucced'] = this.isSucced;
//     data['message'] = this.message;
//     return data;
//   }
// }
