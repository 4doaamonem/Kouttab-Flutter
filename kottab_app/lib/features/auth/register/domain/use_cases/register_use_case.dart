import 'package:injectable/injectable.dart';
import 'package:kottab_app/config/base_response/base_response.dart';
import 'package:kottab_app/features/auth/login/domain/entities/user_entity.dart';
import 'package:kottab_app/features/auth/register/domain/entities/register_request_entity.dart';
import 'package:kottab_app/features/auth/register/domain/repos/register_repo_contract.dart';
@injectable
class RegisterUseCase {
  final RegisterRepoContract _repoContract;
  RegisterUseCase(this._repoContract);
  Future<BaseResponse<UserEntity>> call(RegisterRequestEntity request)async{
    return _repoContract.register(request);
  }
}