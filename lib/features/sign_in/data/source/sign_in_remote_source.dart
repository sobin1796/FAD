import 'package:FAD/constants/app_endpoints.dart';
import 'package:FAD/core/dio_provider/api_error.dart';
import 'package:FAD/core/dio_provider/api_response.dart';
import 'package:FAD/core/dio_provider/dio_api_client.dart';
import 'package:FAD/core/preferences/preferences.dart';
import 'package:dartz/dartz.dart';
import 'package:get/get.dart';

class SignInRemoteSource {
  const SignInRemoteSource(this._client);
  final DioApiClient _client;
  Future<Either<AppError, ApiResponse<String>>> login({
    required String email,
    required String password,
  }) async {
    try {
      final response = await _client.post<dynamic>(
        AppEndpoints.login,
        body: {
          'email': email,
          'password': password,
        },
      );
      if (response['success'] == false) {
        return left(
          ApiErrorResponse(
            message: response['message']?.toString() ?? 'Something went wrong',
          ),
        );
      }

      final token = response['token'];
      if (token == null || token is! String) {
        return left(
          const InternalAppError(message: 'Token missing in response'),
        );
      }
      await Get.find<Preferences>().saveString(
        Preference.accessToken,
        token,
      );
      return right(
        ApiResponse(
          data: response['message']?.toString() ?? 'Login successful',
        ),
      );
    } catch (e) {
      if (e is ApiErrorResponse) {
        return left(e);
      }
      return left(
        const InternalAppError(message: 'Something went wrong'),
      );
    }
  }

  Future<Either<AppError, ApiResponse<String>>> resendOtp({
    required String email,
  }) async {
    try {
      final response = await _client.post<Map<String, dynamic>>(
        AppEndpoints.authRequestReset,
        body: {
          'email': email,
        },
      );
      return right(ApiResponse(data: response['message'] as String));
    } catch (e) {
      if (e is ApiErrorResponse) {
        return left(e);
      } else {
        return left(const InternalAppError(message: 'Something went wrong'));
      }
    }
  }
}
