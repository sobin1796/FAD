class SettingResponse {
  int? id;
  String? platformName;
  String? platformDescription;
  String? defaultCurrency;
  String? timezone;
  int? dailyAdLimit;
  int? minViewDuration;
  String? costPerView;
  String? costPerPoint;
  bool? ipTrackingEnabled;
  bool? multipleAccountDetection;
  bool? twoFactorAuth;
  bool? loginNotification;
  bool? antiFraudDetection;
  int? minimumWithdrawal;
  int? sessionTimeout;
  String? backupFrequency;
  bool? maintenanceMode;
  int? referralBonus;
  bool? mobileApp;
  bool? backendApi;
  bool? paymentSystem;
  bool? databaseStatus;
  String? createdAt;
  String? updatedAt;

  SettingResponse(
      {this.id,
      this.platformName,
      this.platformDescription,
      this.defaultCurrency,
      this.timezone,
      this.dailyAdLimit,
      this.minViewDuration,
      this.costPerView,
      this.costPerPoint,
      this.ipTrackingEnabled,
      this.multipleAccountDetection,
      this.twoFactorAuth,
      this.loginNotification,
      this.antiFraudDetection,
      this.minimumWithdrawal,
      this.sessionTimeout,
      this.backupFrequency,
      this.maintenanceMode,
      this.referralBonus,
      this.mobileApp,
      this.backendApi,
      this.paymentSystem,
      this.databaseStatus,
      this.createdAt,
      this.updatedAt});

  SettingResponse.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    platformName = json['platform_name'];
    platformDescription = json['platform_description'];
    defaultCurrency = json['default_currency'];
    timezone = json['timezone'];
    dailyAdLimit = json['daily_ad_limit'];
    minViewDuration = json['min_view_duration'];
    costPerView = json['cost_per_view'];
    costPerPoint = json['cost_per_point'];
    ipTrackingEnabled = json['ip_tracking_enabled'];
    multipleAccountDetection = json['multiple_account_detection'];
    twoFactorAuth = json['two_factor_auth'];
    loginNotification = json['login_notification'];
    antiFraudDetection = json['anti_fraud_detection'];
    minimumWithdrawal = json['minimum_withdrawal'];
    sessionTimeout = json['session_timeout'];
    backupFrequency = json['backup_frequency'];
    maintenanceMode = json['maintenance_mode'];
    referralBonus = json['referral_bonus'];
    mobileApp = json['mobile_app'];
    backendApi = json['backend_api'];
    paymentSystem = json['payment_system'];
    databaseStatus = json['database_status'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['platform_name'] = this.platformName;
    data['platform_description'] = this.platformDescription;
    data['default_currency'] = this.defaultCurrency;
    data['timezone'] = this.timezone;
    data['daily_ad_limit'] = this.dailyAdLimit;
    data['min_view_duration'] = this.minViewDuration;
    data['cost_per_view'] = this.costPerView;
    data['cost_per_point'] = this.costPerPoint;
    data['ip_tracking_enabled'] = this.ipTrackingEnabled;
    data['multiple_account_detection'] = this.multipleAccountDetection;
    data['two_factor_auth'] = this.twoFactorAuth;
    data['login_notification'] = this.loginNotification;
    data['anti_fraud_detection'] = this.antiFraudDetection;
    data['minimum_withdrawal'] = this.minimumWithdrawal;
    data['session_timeout'] = this.sessionTimeout;
    data['backup_frequency'] = this.backupFrequency;
    data['maintenance_mode'] = this.maintenanceMode;
    data['referral_bonus'] = this.referralBonus;
    data['mobile_app'] = this.mobileApp;
    data['backend_api'] = this.backendApi;
    data['payment_system'] = this.paymentSystem;
    data['database_status'] = this.databaseStatus;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    return data;
  }
}
