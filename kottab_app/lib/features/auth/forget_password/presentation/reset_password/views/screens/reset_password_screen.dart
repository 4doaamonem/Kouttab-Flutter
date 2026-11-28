import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kottab_app/config/di/di.dart';
import 'package:kottab_app/core/resources/app_assets.dart';
import 'package:kottab_app/core/resources/app_colors.dart';
import 'package:kottab_app/core/validators/app_validators.dart';
import 'package:kottab_app/features/auth/forget_password/presentation/reset_password/view_model/reset_password_events.dart';
import 'package:kottab_app/features/auth/forget_password/presentation/reset_password/view_model/reset_password_states.dart';
import 'package:kottab_app/features/auth/forget_password/presentation/reset_password/view_model/reset_password_view_model.dart';
import 'package:kottab_app/l10n/app_localizations.dart';

class ResetPasswordScreen extends StatefulWidget {
  const new({super.key});

  @override
  State<ResetPasswordScreen> createState() => _ResetPasswordScreenState();
}

class _ResetPasswordScreenState extends State<ResetPasswordScreen> {
  ResetPasswordViewModel viewModel=getIt<ResetPasswordViewModel>();
  final _formKey = GlobalKey<FormState>();
  TextEditingController passwordController = TextEditingController();
  TextEditingController confirmPasswordController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    var width=MediaQuery.sizeOf(context).width;
    var height=MediaQuery.sizeOf(context).height;
    //String email = ModalRoute.of(context)?.settings.arguments as String;
    return Stack(
      children: [
        Image.asset(AppAssets.bgImage,width: double.infinity,height: double.infinity,fit: BoxFit.cover,),
        BlocProvider<ResetPasswordViewModel>(
          create: (context) => viewModel,
          child: BlocConsumer<ResetPasswordViewModel,ResetPasswordStates>(
            builder: (context, state) {
              return SafeArea(
                child: Scaffold(
                  backgroundColor: AppColors.transparentColor,
                  body: SingleChildScrollView(
                    padding: EdgeInsets.only(top: 0.05*height,bottom: 0.04*height,left: 0.04*width,right: 0.05*width),
                    child: Container(
                      width: double.infinity,
                      height: 0.99*height,
                      decoration: BoxDecoration(
                        color: AppColors.whiteColor,
                        borderRadius: BorderRadius.circular(0.1*width)
                      ),
                      child: Stack(
                        children: [
                          Positioned(
                            right: 0,
                            top: 0.06*height,
                            child: Image.asset(AppAssets.wireImage)
                          ),
                          Column(
                            children: [
                              Padding(
                                padding: EdgeInsetsGeometry.only(left: 0.055*width),
                                child: Directionality(
                                  textDirection: TextDirection.ltr,
                                  child: Row(
                                    children: [
                                      Image.asset(AppAssets.decorationImage,width: 0.26*width,height: 0.13*height,),
                                      SizedBox(width: 0.07*width,),
                                      Image.asset(AppAssets.kouttabLogo,width: 0.2*width,height: 0.09*height,),
                                    ],
                                  ),
                                ),
                              ),
                              SizedBox(height: 0.01*height,),
                              Text(AppLocalizations.of(context)!.make_new_password,style: Theme.of(context).textTheme.titleLarge,),
                              SizedBox(height: 0.01*height,),
                              Text(AppLocalizations.of(context)!.new_password_instruction,style: Theme.of(context).textTheme.headlineMedium,textAlign: TextAlign.center,),
                              SizedBox(height: 0.06*height,),
                              Form(
                                key: _formKey,
                                child: Padding(
                                  padding: EdgeInsets.only(left: 0.04*width,right: 0.12*width),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.stretch,
                                    children: [
                                      Text(AppLocalizations.of(context)!.new_password,style: Theme.of(context).textTheme.titleSmall,),
                                      SizedBox(height: 0.01*height,),
                                      TextFormField(
                                        controller: passwordController,
                                        obscureText: state.isPasswordHidden!,
                                        decoration: InputDecoration(
                                          prefixIcon: Icon(Icons.lock_outline_rounded),
                                          hintText:AppLocalizations.of(context)!.make_a_password,
                                          suffixIcon: IconButton(
                                            onPressed: () {
                                              viewModel.doIntent(TogglePasswordVisibilityEvent());
                                            }, 
                                            icon: Icon(state.isPasswordHidden==true?Icons.visibility_off_outlined:Icons.visibility_outlined,color: AppColors.darkGreyTextColor,)
                                          )
                                        ),
                                        autovalidateMode: AutovalidateMode.onUserInteraction,
                                        validator: (value) {
                                          return AppValidators.validatePassword(value, context);
                                        },
                                      ),
                                      SizedBox(height: 0.01*height,),
                                      Text(AppLocalizations.of(context)!.password_instruction_hint,style: Theme.of(context).textTheme.labelSmall,),
                                      SizedBox(height: 0.01*height,),
                                      Text(AppLocalizations.of(context)!.confirm_password,style: Theme.of(context).textTheme.titleSmall,),
                                      SizedBox(height: 0.01*height,),
                                      TextFormField(
                                        controller: confirmPasswordController,
                                        obscureText: state.isConfirmPasswordHidden!,
                                        decoration: InputDecoration(
                                          prefixIcon: Icon(Icons.lock_outline_rounded),
                                          hintText:AppLocalizations.of(context)!.re_enter_password,
                                          suffixIcon: IconButton(
                                            onPressed: () {
                                              viewModel.doIntent(ToggleConfirmPasswordVisibilityEvent());
                                            }, 
                                            icon: Icon(state.isConfirmPasswordHidden==true?Icons.visibility_off_outlined:Icons.visibility_outlined,color: AppColors.darkGreyTextColor,)
                                          )
                                        ),
                                        autovalidateMode: AutovalidateMode.onUserInteraction,
                                        validator: (value) {
                                          return AppValidators.validateConfirmPassword(value, passwordController.text, context);
                                        },
                                      ),
                                      SizedBox(height: 0.06*height,),
                                      SizedBox(
                                        width: double.infinity,
                                        child: ElevatedButton(
                                          onPressed: () {
                                            if(_formKey.currentState?.validate()==true){

                                            }
                                          }, 
                                          child: Text(AppLocalizations.of(context)!.save_password)
                                        ),
                                      ),
                                    ],
                                  ),
                                )
                              )
                            ],
                          )
                        ],
                      ),
                    ),
                  ),
                )
              );
            }, 
            listener: (context, state) {
              
            },
          ),
        )
      ],
    );
  }
  @override
  void dispose() {
    passwordController.dispose();
    confirmPasswordController.dispose();
    super.dispose();
  }
}