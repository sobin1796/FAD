class UserResponse {
  int? id;
  String? name;
  String? email;
  String? password;
  String? role;
  bool? isVerified;
  String? verificationCode;
  String? verificationExpiresAt;
  String? resetToken;
  String? resetTokenExpiresAt;
  String? status;
  String? currentBalance;
  String? totalEarned;
  String? referralsEarned;
  int? adsWatchedCount;
  String? lastActiveAt;
  String? ipAddress;
  String? profilePicture;
  String? bio;
  String? createdAt;
  String? updatedAt;

  UserResponse(
      {this.id,
      this.name,
      this.email,
      this.password,
      this.role,
      this.isVerified,
      this.verificationCode,
      this.verificationExpiresAt,
      this.resetToken,
      this.resetTokenExpiresAt,
      this.status,
      this.currentBalance,
      this.totalEarned,
      this.referralsEarned,
      this.adsWatchedCount,
      this.lastActiveAt,
      this.ipAddress,
      this.profilePicture,
      this.bio,
      this.createdAt,
      this.updatedAt});

  UserResponse.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    email = json['email'];
    password = json['password'];
    role = json['role'];
    isVerified = json['is_verified'];
    verificationCode = json['verification_code'];
    verificationExpiresAt = json['verification_expires_at'];
    resetToken = json['reset_token'];
    resetTokenExpiresAt = json['reset_token_expires_at'];
    status = json['status'];
    currentBalance = json['current_balance'];
    totalEarned = json['total_earned'];
    referralsEarned = json['referrals_earned'];
    adsWatchedCount = json['ads_watched_count'];
    lastActiveAt = json['last_active_at'];
    ipAddress = json['ip_address'];
    profilePicture = json['profile_picture'];
    bio = json['bio'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['name'] = this.name;
    data['email'] = this.email;
    data['password'] = this.password;
    data['role'] = this.role;
    data['is_verified'] = this.isVerified;
    data['verification_code'] = this.verificationCode;
    data['verification_expires_at'] = this.verificationExpiresAt;
    data['reset_token'] = this.resetToken;
    data['reset_token_expires_at'] = this.resetTokenExpiresAt;
    data['status'] = this.status;
    data['current_balance'] = this.currentBalance;
    data['total_earned'] = this.totalEarned;
    data['referrals_earned'] = this.referralsEarned;
    data['ads_watched_count'] = this.adsWatchedCount;
    data['last_active_at'] = this.lastActiveAt;
    data['ip_address'] = this.ipAddress;
    data['profile_picture'] = this.profilePicture;
    data['bio'] = this.bio;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    return data;
  }
}
