import 'package:FAD/constants/app_endpoints.dart';
import 'package:FAD/core/dio_provider/api_error.dart';
import 'package:FAD/core/dio_provider/api_response.dart';
import 'package:FAD/core/dio_provider/dio_api_client.dart';
import 'package:dartz/dartz.dart';

class OtpVerifyRemoteSource {
  const OtpVerifyRemoteSource(this._client);
  final DioApiClient _client;

  Future<Either<AppError, ApiResponse<String>>> sendEmailAndOtp({
    required String email,
    required int otp,
  }) async {
    try {
      final response = await _client.patch<dynamic>(
        AppEndpoints.authVerifyEmail,
        body: {
          'email': email,
          'code': otp,
        },
      );

      return right(
        ApiResponse(data: response['success']),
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
