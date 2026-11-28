import 'package:kottab_app/config/base_response/base_response.dart';
import 'package:kottab_app/features/auth/login/domain/entities/user_entity.dart';
import 'package:kottab_app/features/auth/register/domain/entities/register_request_entity.dart';

abstract class RegisterRepoContract {
  Future<BaseResponse<UserEntity>> register(RegisterRequestEntity request);
}