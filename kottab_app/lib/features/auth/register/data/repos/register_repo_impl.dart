import 'package:injectable/injectable.dart';
import 'package:kottab_app/config/base_response/base_response.dart';
import 'package:kottab_app/features/auth/login/domain/entities/user_entity.dart';
import 'package:kottab_app/features/auth/register/domain/entities/register_request_entity.dart';
import 'package:kottab_app/features/auth/register/domain/repos/register_repo_contract.dart';
@Injectable(as: RegisterRepoContract)
class RegisterRepoImpl implements RegisterRepoContract{
  @override
  Future<BaseResponse<UserEntity>> register(RegisterRequestEntity request) async{
    // TODO: implement register
    throw UnimplementedError();
  }

}