class ResetPasswordRequestEntity {
  String? email;
  String? newPassword;
  String? confirmNewPassword;
  ResetPasswordRequestEntity({this.email,this.newPassword,this.confirmNewPassword});
}