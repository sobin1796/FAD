class PasswordChangeResponse {
  PasswordChangeResponse({this.success, this.message, this.email});
  PasswordChangeResponse.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    message = json['message'];
    email = json['email'];
  }
  bool? success;
  String? message;
  String? email;

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['success'] = this.success;
    data['message'] = this.message;
    data['email'] = this.email;
    return data;
  }
}
