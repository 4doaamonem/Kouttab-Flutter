import 'package:kottab_app/config/base_state/base_state.dart';
import 'package:kottab_app/features/auth/forget_password/domain/entities/verify_email_response_entity.dart';

class VerifyEmailStates {
  BaseState<VerifyEmailResponseEntity>? verifyEmailState;
  VerifyEmailStates({this.verifyEmailState});
  VerifyEmailStates copyWith({BaseState<VerifyEmailResponseEntity>? verifyEmailState}){
    return VerifyEmailStates(
      verifyEmailState: verifyEmailState ?? this.verifyEmailState
    );
  }
}