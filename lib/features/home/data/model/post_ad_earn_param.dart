class PostAdEarnParam {
  int? userId;
  int? campaignId;
  int? viewDuration;
  int? fullDuration;
  int? completionPercentage;
  String? deviceType;
  String? ipAddress;
  bool? isCompleted;

  PostAdEarnParam(
      {this.userId,
      this.campaignId,
      this.viewDuration,
      this.fullDuration,
      this.completionPercentage,
      this.deviceType,
      this.ipAddress,
      this.isCompleted});

  PostAdEarnParam.fromJson(Map<String, dynamic> json) {
    userId = json['user_id'];
    campaignId = json['campaign_id'];
    viewDuration = json['view_duration'];
    fullDuration = json['full_duration'];
    completionPercentage = json['completion_percentage'];
    deviceType = json['device_type'];
    ipAddress = json['ip_address'];
    isCompleted = json['is_completed'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['user_id'] = this.userId;
    data['campaign_id'] = this.campaignId;
    data['view_duration'] = this.viewDuration;
    data['full_duration'] = this.fullDuration;
    data['completion_percentage'] = this.completionPercentage;
    data['device_type'] = this.deviceType;
    data['ip_address'] = this.ipAddress;
    data['is_completed'] = this.isCompleted;
    return data;
  }
}
