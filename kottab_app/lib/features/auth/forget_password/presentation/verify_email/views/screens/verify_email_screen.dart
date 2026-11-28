import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kottab_app/config/di/di.dart';
import 'package:kottab_app/core/resources/app_assets.dart';
import 'package:kottab_app/core/resources/app_colors.dart';
import 'package:kottab_app/core/routes/app_routes.dart';
import 'package:kottab_app/features/auth/forget_password/presentation/verify_email/view_model/verify_email_states.dart';
import 'package:kottab_app/features/auth/forget_password/presentation/verify_email/view_model/verify_email_view_model.dart';
import 'package:kottab_app/l10n/app_localizations.dart';

class VerifyEmailScreen extends StatefulWidget {
  const new({super.key});

  @override
  State<VerifyEmailScreen> createState() => _VerifyEmailScreenState();
}

class _VerifyEmailScreenState extends State<VerifyEmailScreen> {
  VerifyEmailViewModel viewModel=getIt<VerifyEmailViewModel>();
  @override
  Widget build(BuildContext context) {
    var width=MediaQuery.sizeOf(context).width;
    var height=MediaQuery.sizeOf(context).height;
    String email = ModalRoute.of(context)?.settings.arguments as String;
    return Stack(
      children: [
        Image.asset(AppAssets.bgImage,width: double.infinity,height: double.infinity,fit: BoxFit.cover,),
        BlocProvider<VerifyEmailViewModel>(
          create: (context) => viewModel,
          child: BlocConsumer<VerifyEmailViewModel,VerifyEmailStates>(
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
                                    ],
                                  ),
                                ),
                              ),
                              SizedBox(height: 0.12*height,),
                              Padding(
                                padding:EdgeInsets.only(left: 0.04*width,right: 0.12*width),
                                child: Column(
                                  children: [
                                    Container(
                                      width: 0.2*width,
                                      height: 0.2*width,
                                      alignment: Alignment.center,
                                      decoration: BoxDecoration(
                                        color: AppColors.emailBadgeColor,
                                        shape: BoxShape.circle
                                      ),
                                      child: Icon(Icons.email_outlined,color: AppColors.goldenColor,size: 0.1*width,),
                                    ),
                                    SizedBox(height: 0.01*height,),
                                    Text(AppLocalizations.of(context)!.check_your_email,style: Theme.of(context).textTheme.titleLarge),
                                    SizedBox(height: 0.01*height,),
                                    Text(AppLocalizations.of(context)!.verify_link_instruction_1,style: Theme.of(context).textTheme.headlineMedium,),
                                    Text(email,style: Theme.of(context).textTheme.headlineMedium,),
                                    Text(AppLocalizations.of(context)!.verify_link_instruction_2,style: Theme.of(context).textTheme.headlineMedium,),
                                    SizedBox(height: 0.07*height,),
                                    SizedBox(
                                      width: double.infinity,
                                      child: ElevatedButton(
                                        onPressed: () {
                                            Navigator.pushNamed(context, AppRoutes.resetPassword,arguments: email);
                                        }, 
                                        child: Text(AppLocalizations.of(context)!.open_mail)
                                      ),
                                    ),
                                    SizedBox(height: 0.03*height,),
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      children: [
                                        Text(AppLocalizations.of(context)!.did_not_receive_email,style: Theme.of(context).textTheme.headlineSmall,),
                                        SizedBox(width: 0.01*width,),
                                        InkWell(
                                          onTap: () {
                                              
                                          },
                                          child: Text(AppLocalizations.of(context)!.resend,style: Theme.of(context).textTheme.headlineLarge,)
                                        )
                                      ],
                                    ),
                                    Text(AppLocalizations.of(context)!.static_resend_duration,style: Theme.of(context).textTheme.headlineSmall,)
                                  ],
                                ),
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
}