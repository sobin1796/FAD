import 'package:FAD/constants/app_endpoints.dart';
import 'package:FAD/core/dio_provider/api_error.dart';
import 'package:FAD/core/dio_provider/api_response.dart';
import 'package:FAD/core/dio_provider/dio_api_client.dart';
import 'package:FAD/features/password_change/data/model/password_change_response.dart';
import 'package:dartz/dartz.dart';

class PasswordChangeRemoteSource {
  const PasswordChangeRemoteSource(this._client);
  final DioApiClient _client;

  Future<Either<AppError, ApiResponse<PasswordChangeResponse>>>
      sendNewPassword({
    required String email,
    required String token,
    required String newPassword,
  }) async {
    try {
      final response = await _client.post<dynamic>(
        AppEndpoints.authResetpassword,
        body: {
          'email': email,
          'token': token,
          'newPassword': newPassword,
        },
      );

      return right(
        ApiResponse(data: PasswordChangeResponse.fromJson(response)),
      );
    } catch (e) {
      if (e is ApiErrorResponse) {
        return left(e);
      } else {
        return left(const InternalAppError(message: 'Something went wrong '));
      }
    }
  }
}
