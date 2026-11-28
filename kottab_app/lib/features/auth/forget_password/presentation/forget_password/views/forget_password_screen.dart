import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kottab_app/config/di/di.dart';
import 'package:kottab_app/core/resources/app_assets.dart';
import 'package:kottab_app/core/resources/app_colors.dart';
import 'package:kottab_app/core/routes/app_routes.dart';
import 'package:kottab_app/core/validators/app_validators.dart';
import 'package:kottab_app/features/auth/forget_password/presentation/forget_password/view_model/forget_password_states.dart';
import 'package:kottab_app/features/auth/forget_password/presentation/forget_password/view_model/forget_password_view_model.dart';
import 'package:kottab_app/l10n/app_localizations.dart';

class ForgetPasswordScreen extends StatefulWidget {
  const new({super.key});

  @override
  State<ForgetPasswordScreen> createState() => _ForgetPasswordScreenState();
}

class _ForgetPasswordScreenState extends State<ForgetPasswordScreen> {
  ForgetPasswordViewModel viewModel=getIt<ForgetPasswordViewModel>();
  final _formKey = GlobalKey<FormState>();
  TextEditingController emailController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    var width=MediaQuery.sizeOf(context).width;
    var height=MediaQuery.sizeOf(context).height;
    return Stack(
      children: [
        Image.asset(AppAssets.bgImage,width: double.infinity,height: double.infinity,fit: BoxFit.cover,),
        BlocProvider<ForgetPasswordViewModel>(
          create: (context) => viewModel,
          child: BlocConsumer<ForgetPasswordViewModel,ForgetPasswordStates>(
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
                              Text(AppLocalizations.of(context)!.forgot_password_header,style: Theme.of(context).textTheme.titleLarge,),
                              SizedBox(height: 0.01*height,),
                              SizedBox(width: 0.6*width,child: Text(AppLocalizations.of(context)!.forgot_password_instruction,style: Theme.of(context).textTheme.headlineMedium,textAlign: TextAlign.center,)),
                              SizedBox(height: 0.11*height,),
                              Form(
                                key: _formKey,
                                child: Padding(
                                  padding: EdgeInsets.only(left: 0.04*width,right: 0.12*width),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.stretch,
                                    children: [
                                      Text(AppLocalizations.of(context)!.email,style: Theme.of(context).textTheme.titleSmall,),
                                        SizedBox(height: 0.01*height,),
                                        TextFormField(
                                          controller: emailController,
                                          decoration: InputDecoration(
                                            prefixIcon: Icon(Icons.email_outlined,color: AppColors.darkGreyTextColor,),
                                            hintText: AppLocalizations.of(context)!.enter_your_email
                                          ),
                                          autovalidateMode: AutovalidateMode.onUserInteraction,
                                          validator: (value) {
                                            return AppValidators.validateEmail(value, context);
                                          },
                                        ),
                                        SizedBox(height: 0.11*height,),
                                         SizedBox(
                                        width: double.infinity,
                                        child: ElevatedButton(
                                          onPressed: () {
                                            if(_formKey.currentState?.validate()==true){
                                              //temp code
                                              Navigator.pushNamed(context, AppRoutes.verifyEmail,arguments: emailController.text);
                                            }
                                          }, 
                                          child: Text(AppLocalizations.of(context)!.send_link)
                                        ),
                                      ),
                                      SizedBox(height: 0.03*height,),
                                      InkWell(
                                        onTap: () {
                                        Navigator.pop(context);
                                        },
                                        child: Text(AppLocalizations.of(context)!.return_to_login,style: Theme.of(context).textTheme.labelLarge,textAlign: TextAlign.center,),
                                      )
                                    ],
                                  ),
                                ),
                              ),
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
}