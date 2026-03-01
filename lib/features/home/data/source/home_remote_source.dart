import 'package:FAD/constants/app_endpoints.dart';
import 'package:FAD/core/dio_provider/api_error.dart';
import 'package:FAD/core/dio_provider/api_response.dart';
import 'package:FAD/core/dio_provider/dio_api_client.dart';
import 'package:FAD/features/home/data/model/ad_response.dart';
import 'package:FAD/features/home/data/model/post_ad_earn_param.dart';
import 'package:FAD/features/home/data/model/refer_response.dart';
import 'package:FAD/features/home/data/model/setting_response.dart';
import 'package:FAD/features/home/data/model/user_response.dart';
import 'package:dartz/dartz.dart';

class HomeRemoteSource {
  const HomeRemoteSource(this._client);
  final DioApiClient _client;

  Future<Either<AppError, ApiResponse<SettingResponse>>> getSettings() async {
    try {
      final response = await _client.httpGet<dynamic>(
        AppEndpoints.setting,
      );
      return right(ApiResponse(data: SettingResponse.fromJson(response)));
    } catch (e) {
      if (e is ApiErrorResponse) {
        return left(e);
      } else {
        return left(const InternalAppError(message: 'Something went wrong'));
      }
    }
  }

  Future<Either<AppError, ApiResponseForList<AdResponse>>> getAds() async {
    try {
      final response = await _client.httpGet<dynamic>(
        AppEndpoints.adsAvailable,
      );
      return right(
        ApiResponseForList(
          data:
              response.map<AdResponse>((e) => AdResponse.fromJson(e)).toList(),
        ),
      );
    } catch (e) {
      if (e is ApiErrorResponse) {
        return left(e);
      } else {
        return left(const InternalAppError(message: 'Something went wrong'));
      }
    }
  }

  Future<Either<AppError, ApiResponse<dynamic>>> postAdRevenue({
    required PostAdEarnParam param,
  }) async {
    try {
      await _client.post<dynamic>(
        AppEndpoints.adsView,
        body: param.toJson(),
      );
      return right(
        const ApiResponse(),
      );
    } catch (e) {
      if (e is ApiErrorResponse) {
        return left(e);
      } else {
        return left(const InternalAppError(message: 'Something went wrong'));
      }
    }
  }

  Future<Either<AppError, ApiResponse<UserResponse>>> getUserDetails() async {
    try {
      final response = await _client.httpGet<dynamic>(
        '/user/',
      );
      return right(
        ApiResponse(data: UserResponse.fromJson(response)),
      );
    } catch (e) {
      if (e is ApiErrorResponse) {
        return left(e);
      } else {
        return left(const InternalAppError(message: 'Something went wrong'));
      }
    }
  }

  Future<Either<AppError, ApiResponseForList<ReferResponse>>>
      getReferral() async {
    try {
      final response = await _client.httpGet<dynamic>(
        '/referral',
      );
      return right(
        ApiResponseForList(
          data: response
              .map<ReferResponse>((e) => ReferResponse.fromJson(e))
              .toList(),
        ),
      );
    } catch (e) {
      if (e is ApiErrorResponse) {
        return left(e);
      } else {
        return left(const InternalAppError(message: 'Something went wrong'));
      }
    }
  }

  Future<Either<AppError, ApiResponse<dynamic>>> payAmount({
    required int amount,
    required String method,
  }) async {
    try {
      final response = await _client.post<dynamic>(
        '/payment',
        body: {'amount': amount, 'payment_method': method},
      );
      return right(
        ApiResponse(data: response['success']),
      );
    } catch (e) {
      if (e is ApiErrorResponse) {
        return left(e);
      } else {
        return left(const InternalAppError(message: 'Something went wrong'));
      }
    }
  }
}
