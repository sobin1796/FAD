import 'package:FAD/constants/app_endpoints.dart';
import 'package:FAD/core/dio_provider/api_error.dart';
import 'package:FAD/core/dio_provider/api_response.dart';
import 'package:FAD/core/dio_provider/dio_api_client.dart';
import 'package:dartz/dartz.dart';

class ForgotPasswordRemoteSource {
  const ForgotPasswordRemoteSource(this._client);
  final DioApiClient _client;

  Future<Either<AppError, ApiResponse<String>>> sendEmail({
    required String email,
  }) async {
    try {
      await _client.post<dynamic>(
        AppEndpoints.authRequestReset,
        body: {
          'email': email,
        },
      );

      return right(
        const ApiResponse(),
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
