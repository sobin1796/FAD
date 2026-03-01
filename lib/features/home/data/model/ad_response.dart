class AdResponse {
  int? id;
  String? facilityName;
  String? title;
  String? description;
  String? adType;
  String? contentUrl;
  String? fileSize;
  String? duration;
  String? dimensions;
  String? budget;
  String? spentAmount;
  int? targetViews;
  int? actualViews;
  String? clickThroughRate;
  String? completionRate;
  String? status;
  String? startDate;
  String? endDate;
  int? createdBy;
  int? approvedBy;
  String? paymentMethod;
  String? transactionAmount;
  String? transactionStatus;
  String? transactionCode;
  String? createdAt;
  String? updatedAt;

  AdResponse(
      {this.id,
      this.facilityName,
      this.title,
      this.description,
      this.adType,
      this.contentUrl,
      this.fileSize,
      this.duration,
      this.dimensions,
      this.budget,
      this.spentAmount,
      this.targetViews,
      this.actualViews,
      this.clickThroughRate,
      this.completionRate,
      this.status,
      this.startDate,
      this.endDate,
      this.createdBy,
      this.approvedBy,
      this.paymentMethod,
      this.transactionAmount,
      this.transactionStatus,
      this.transactionCode,
      this.createdAt,
      this.updatedAt});

  AdResponse.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    facilityName = json['facility_name'];
    title = json['title'];
    description = json['description'];
    adType = json['ad_type'];
    contentUrl = json['content_url'];
    fileSize = json['file_size'];
    duration = json['duration'];
    dimensions = json['dimensions'];
    budget = json['budget'];
    spentAmount = json['spent_amount'];
    targetViews = json['target_views'];
    actualViews = json['actual_views'];
    clickThroughRate = json['click_through_rate'];
    completionRate = json['completion_rate'];
    status = json['status'];
    startDate = json['start_date'];
    endDate = json['end_date'];
    createdBy = json['created_by'];
    approvedBy = json['approved_by'];
    paymentMethod = json['payment_method'];
    transactionAmount = json['transaction_amount'];
    transactionStatus = json['transaction_status'];
    transactionCode = json['transaction_code'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['facility_name'] = this.facilityName;
    data['title'] = this.title;
    data['description'] = this.description;
    data['ad_type'] = this.adType;
    data['content_url'] = this.contentUrl;
    data['file_size'] = this.fileSize;
    data['duration'] = this.duration;
    data['dimensions'] = this.dimensions;
    data['budget'] = this.budget;
    data['spent_amount'] = this.spentAmount;
    data['target_views'] = this.targetViews;
    data['actual_views'] = this.actualViews;
    data['click_through_rate'] = this.clickThroughRate;
    data['completion_rate'] = this.completionRate;
    data['status'] = this.status;
    data['start_date'] = this.startDate;
    data['end_date'] = this.endDate;
    data['created_by'] = this.createdBy;
    data['approved_by'] = this.approvedBy;
    data['payment_method'] = this.paymentMethod;
    data['transaction_amount'] = this.transactionAmount;
    data['transaction_status'] = this.transactionStatus;
    data['transaction_code'] = this.transactionCode;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    return data;
  }
}
