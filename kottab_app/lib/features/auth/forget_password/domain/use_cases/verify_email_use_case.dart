import 'package:injectable/injectable.dart';
import 'package:kottab_app/config/base_response/base_response.dart';
import 'package:kottab_app/features/auth/forget_password/domain/entities/verify_email_request_entity.dart';
import 'package:kottab_app/features/auth/forget_password/domain/entities/verify_email_response_entity.dart';
import 'package:kottab_app/features/auth/forget_password/domain/repos/forget_password_repo_contract.dart';
@injectable
class VerifyEmailUseCase {
  final ForgetPasswordRepoContract _repoContract;
  VerifyEmailUseCase(this._repoContract);
  Future<BaseResponse<VerifyEmailResponseEntity>> call(VerifyEmailRequestEntity request)async{
    return _repoContract.verifyEmail(request);
  }
}