import 'package:FAD/constants/app_endpoints.dart';
import 'package:FAD/core/dio_provider/api_error.dart';
import 'package:FAD/core/dio_provider/api_response.dart';
import 'package:FAD/core/dio_provider/dio_api_client.dart';
import 'package:FAD/features/sign_in/data/model/sign_in_response.dart';
import 'package:dartz/dartz.dart';

class SignUpRemoteSource {
  const SignUpRemoteSource(this._client);
  final DioApiClient _client;
  Future<Either<AppError, ApiResponse<SignInResponse>>> signUp({
    required String email,
    required String password,
    required String name,
  }) async {
    try {
      final response = await _client.post<Map<String, dynamic>>(
        AppEndpoints.authRegister,
        body: {
          'name': name,
          'email': email,
          'password': password,
        },
      );

      final signInResponse = SignInResponse.fromJson(response);
      return right(ApiResponse<SignInResponse>(data: signInResponse));
    } catch (e) {
      if (e is ApiErrorResponse) {
        return left(e);
      } else {
        return left(const InternalAppError(message: 'Something went wrong'));
      }
    }
  }
}
