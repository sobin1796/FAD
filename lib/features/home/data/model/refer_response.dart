import 'package:FAD/features/home/data/model/user_response.dart';

class ReferResponse {
  ReferResponse({
    this.id,
    this.earnedAmount,
    this.createdAt,
    this.newUser,
  });

  int? id;
  String? earnedAmount; // updated to String to match JSON
  String? createdAt; // timestamp string
  UserResponse? newUser;

  /// From JSON
  factory ReferResponse.fromJson(Map<String, dynamic> json) => ReferResponse(
        id: json['id'],
        earnedAmount: json['earned_amount']?.toString(),
        createdAt: json['created_at']?.toString(),
        newUser: json['new_user'] != null
            ? UserResponse.fromJson(json['new_user'])
            : null,
      );

  /// To JSON
  Map<String, dynamic> toJson() => {
        'id': id,
        'earned_amount': earnedAmount,
        'created_at': createdAt,
        'new_user': newUser?.toJson(),
      };
}
