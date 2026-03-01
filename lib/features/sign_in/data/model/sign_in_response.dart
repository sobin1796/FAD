class SignInResponse {
  SignInResponse({this.success, this.message});

  SignInResponse.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    message = json['message'];
  }
  bool? success;
  String? message;

  Map<String, dynamic> toJson() {
    final data = new Map<String, dynamic>();
    data['success'] = this.success;
    data['message'] = this.message;
    return data;
  }
}
