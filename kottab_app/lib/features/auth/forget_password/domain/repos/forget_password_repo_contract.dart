import 'package:kottab_app/config/base_response/base_response.dart';
import 'package:kottab_app/features/auth/forget_password/domain/entities/forget_password_request_entity.dart';
import 'package:kottab_app/features/auth/forget_password/domain/entities/forget_password_response_entity.dart';
import 'package:kottab_app/features/auth/forget_password/domain/entities/reset_password_request_entity.dart';
import 'package:kottab_app/features/auth/forget_password/domain/entities/reset_password_response_entity.dart';
import 'package:kottab_app/features/auth/forget_password/domain/entities/verify_email_request_entity.dart';
import 'package:kottab_app/features/auth/forget_password/domain/entities/verify_email_response_entity.dart';

abstract class ForgetPasswordRepoContract {
  Future<BaseResponse<ForgetPasswordResponseEntity>> forgetPassword(ForgetPasswordRequestEntity request);
  Future<BaseResponse<VerifyEmailResponseEntity>> verifyEmail(VerifyEmailRequestEntity request);
  Future<BaseResponse<ResetPasswordResponseEntity>> resetPassword(ResetPasswordRequestEntity request);
}