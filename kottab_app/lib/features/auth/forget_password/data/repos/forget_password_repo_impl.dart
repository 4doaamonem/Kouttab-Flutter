import 'package:injectable/injectable.dart';
import 'package:kottab_app/config/base_response/base_response.dart';
import 'package:kottab_app/features/auth/forget_password/domain/entities/forget_password_request_entity.dart';
import 'package:kottab_app/features/auth/forget_password/domain/entities/forget_password_response_entity.dart';
import 'package:kottab_app/features/auth/forget_password/domain/entities/reset_password_request_entity.dart';
import 'package:kottab_app/features/auth/forget_password/domain/entities/reset_password_response_entity.dart';
import 'package:kottab_app/features/auth/forget_password/domain/entities/verify_email_request_entity.dart';
import 'package:kottab_app/features/auth/forget_password/domain/entities/verify_email_response_entity.dart';
import 'package:kottab_app/features/auth/forget_password/domain/repos/forget_password_repo_contract.dart';
@Injectable(as: ForgetPasswordRepoContract)
class ForgetPasswordRepoImpl implements ForgetPasswordRepoContract{
  @override
  Future<BaseResponse<ForgetPasswordResponseEntity>> forgetPassword(ForgetPasswordRequestEntity request) async{
    // TODO: implement forgetPassword
    throw UnimplementedError();
  }

  @override
  Future<BaseResponse<VerifyEmailResponseEntity>> verifyEmail(VerifyEmailRequestEntity request) async{
    // TODO: implement verifyEmail
    throw UnimplementedError();
  }

  @override
  Future<BaseResponse<ResetPasswordResponseEntity>> resetPassword(ResetPasswordRequestEntity request) async{
    // TODO: implement resetPassword
    throw UnimplementedError();
  }

}