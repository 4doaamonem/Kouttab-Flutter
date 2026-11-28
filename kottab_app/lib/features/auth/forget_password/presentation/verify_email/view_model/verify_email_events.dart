sealed class VerifyEmailEvents {}
class VerifyEmailUserEvent extends VerifyEmailEvents{
  final String email;
  VerifyEmailUserEvent(this.email);
}