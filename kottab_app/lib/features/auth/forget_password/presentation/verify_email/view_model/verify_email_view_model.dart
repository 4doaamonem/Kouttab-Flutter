import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:kottab_app/config/base_response/base_response.dart';
import 'package:kottab_app/config/base_state/base_state.dart';
import 'package:kottab_app/features/auth/forget_password/domain/entities/verify_email_request_entity.dart';
import 'package:kottab_app/features/auth/forget_password/domain/entities/verify_email_response_entity.dart';
import 'package:kottab_app/features/auth/forget_password/domain/use_cases/verify_email_use_case.dart';
import 'package:kottab_app/features/auth/forget_password/presentation/verify_email/view_model/verify_email_events.dart';
import 'package:kottab_app/features/auth/forget_password/presentation/verify_email/view_model/verify_email_states.dart';
@injectable
class VerifyEmailViewModel extends Cubit<VerifyEmailStates>{
  final VerifyEmailUseCase _verifyEmailUseCase;
  VerifyEmailViewModel(this._verifyEmailUseCase):super(VerifyEmailStates());
  void doIntent(VerifyEmailEvents event){
    switch(event){
      
      case VerifyEmailUserEvent():
        _verifyEmail(event.email);
    }
  }
  Future<void> _verifyEmail(String email)async{
    emit(state.copyWith(
      verifyEmailState: BaseState<VerifyEmailResponseEntity>(
        isLoading: true
      )
    ));
    final res=await _verifyEmailUseCase.call(VerifyEmailRequestEntity(email: email));
    switch(res){
      
      case SuccessResponse<VerifyEmailResponseEntity>():
        emit(state.copyWith(
          verifyEmailState: BaseState<VerifyEmailResponseEntity>(
            isLoading: false,
            data: res.data
          )
        ));
      case ErrorResponse<VerifyEmailResponseEntity>():
        emit(state.copyWith(
          verifyEmailState: BaseState<VerifyEmailResponseEntity>(
            isLoading: false,
            errorMessage: res.error.message
          )
        ));
    }
  }
}