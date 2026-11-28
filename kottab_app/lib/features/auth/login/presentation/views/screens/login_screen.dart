import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kottab_app/config/di/di.dart';
import 'package:kottab_app/core/resources/app_assets.dart';
import 'package:kottab_app/core/resources/app_colors.dart';
import 'package:kottab_app/core/routes/app_routes.dart';
import 'package:kottab_app/core/validators/app_validators.dart';
import 'package:kottab_app/features/auth/login/presentation/view_model/login_events.dart';
import 'package:kottab_app/features/auth/login/presentation/view_model/login_states.dart';
import 'package:kottab_app/features/auth/login/presentation/view_model/login_view_model.dart';
import 'package:kottab_app/features/auth/login/presentation/views/widgets/notebook_paper_clipper.dart';
import 'package:kottab_app/l10n/app_localizations.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final LoginViewModel viewModel = getIt<LoginViewModel>();
  final _formKey = GlobalKey<FormState>();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  // --- Notebook calibration ---
  static const int _holeCount = 15;
  static const double _wireWidthRatio = 0.087; // wire width / screen width
  static const double _wireOverhangRatio =
      0.016; // how far rings stick out of the card
  static const double _holeDxRatio =
      0.056; // hole center from card right edge / screen width
  static const double _holeDy = 0.0; // + moves holes down, - up (dp)

  double? _wireAspect; // image height / width
  List<double>? _nodeCenters; // node centers, fraction of image height
  ImageStream? _wireStream;
  ImageStreamListener? _wireListener;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_wireListener != null) return;
    _wireStream = AssetImage(AppAssets.wireImage)
        .resolve(createLocalImageConfiguration(context));
    _wireListener = ImageStreamListener((info, _) => _analyzeWire(info.image));
    _wireStream!.addListener(_wireListener!);
  }

  /// Finds the vertical center of every ring in the PNG by scanning its alpha,
  /// so holes always match the real image no matter how it was exported.
  Future<void> _analyzeWire(ui.Image image) async {
    final w = image.width;
    final h = image.height;
    final evenly = List<double>.generate(
      _holeCount,
      (i) => (i + 0.5) / _holeCount,
    );
    List<double> centers = evenly;

    try {
      final data = await image.toByteData(format: ui.ImageByteFormat.rawRgba);
      if (data != null) {
        // 1. which rows contain visible pixels
        final filled = List<bool>.filled(h, false);
        for (int y = 0; y < h; y++) {
          for (int x = 0; x < w; x++) {
            if (data.getUint8((y * w + x) * 4 + 3) > 100) {
              filled[y] = true;
              break;
            }
          }
        }

        // 2. consecutive filled rows -> runs
        final runs = <List<int>>[];
        int? start;
        for (int y = 0; y < h; y++) {
          if (filled[y] && start == null) start = y;
          if (!filled[y] && start != null) {
            runs.add([start, y - 1]);
            start = null;
          }
        }
        if (start != null) runs.add([start, h - 1]);

        // 3. merge runs split by tiny gaps, drop specks
        final pitch = h / _holeCount;
        final merged = <List<int>>[];
        for (final r in runs) {
          if (merged.isNotEmpty && r[0] - merged.last[1] - 1 <= pitch * 0.15) {
            merged.last[1] = r[1];
          } else {
            merged.add([r[0], r[1]]);
          }
        }
        merged.removeWhere((r) => (r[1] - r[0] + 1) < pitch * 0.2);

        debugPrint(
          'Wire nodes detected: ${merged.length} (expected $_holeCount)',
        );

        if (merged.length == _holeCount) {
          centers = merged.map((r) => (r[0] + r[1] + 1) / 2 / h).toList();
        }
      }
    } catch (e) {
      debugPrint('Wire analysis failed: $e');
    }

    if (!mounted) return;
    setState(() {
      _wireAspect = h / w;
      _nodeCenters = centers;
    });
  }

  @override
  void dispose() {
    if (_wireListener != null) _wireStream?.removeListener(_wireListener!);
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final height = MediaQuery.sizeOf(context).height;
    final l10n = AppLocalizations.of(context)!;

    final double cardRadius = 0.1 * width;

    final double wireWidth = _wireWidthRatio * width;
    final double wireHeight = (_wireAspect ?? 0) * wireWidth;
    final nodes = _nodeCenters;

    // average real pitch on screen (only used to size the holes)
    final double holeSpacing = (nodes != null && nodes.length > 1)
        ? (nodes.last - nodes.first) / (nodes.length - 1) * wireHeight
        : 0.119 * width;
    // Content is centered slightly left of the card center (room for the rings).
    final contentPadding = EdgeInsets.only(
      left: 0.057 * width,
      right: 0.12 * width,
    );

    final scrollPadding = EdgeInsets.only(
      top: 0.05 * height,
      bottom: 0.02 * height,
      left: 0.041 * width,
      right: 0.054 * width, // extra room on the right for the rings
    );

    return Stack(
      children: [
        // Background
        Image.asset(
          AppAssets.bgImage,
          width: double.infinity,
          height: double.infinity,
          fit: BoxFit.cover,
        ),

        BlocProvider<LoginViewModel>(
          create: (context) => viewModel,
          child: BlocConsumer<LoginViewModel, LoginStates>(
            listener: (context, state) {},
            builder: (context, state) {
              return SafeArea(
                child: Scaffold(
                  backgroundColor: AppColors.transparentColor,
                  body: LayoutBuilder(
                    builder: (context, box) {
                      return SingleChildScrollView(
                        padding: scrollPadding,
                        child: ConstrainedBox(
                          // Card fills the screen like in the design
                          constraints: BoxConstraints(
                            minHeight: box.maxHeight - scrollPadding.vertical,
                          ),
                          child: Stack(
                            fit: StackFit.passthrough,
                            clipBehavior: Clip.none, // rings overflow the card
                            children: [
                              // 1. White paper with holes
                              ClipPath(
                                clipper: NotebookPaperClipper(
                                  radius: cardRadius,
                                  centerFractions: nodes ?? const [],
                                  wireHeight: wireHeight,
                                  holeOffsetFromRight: _holeDxRatio * width,
                                  verticalShift: _holeDy,
                                  holeRadiusX: holeSpacing * 0.17,
                                  holeRadiusY: holeSpacing * 0.30,
                                ),
                                child: Container(
                                  width: double.infinity,
                                  color: AppColors.whiteColor,
                                  child: _buildCardContent(
                                    context,
                                    state,
                                    l10n,
                                    width,
                                    height,
                                    contentPadding,
                                  ),
                                ),
                              ),

                              // 2. Wire rings (on top, overflowing the right edge)
                              if (_wireAspect != null)
                                Positioned.fill(
                                  child: IgnorePointer(
                                    child: LayoutBuilder(
                                      builder: (context, c) {
                                        return Stack(
                                          clipBehavior: Clip.none,
                                          children: [
                                            Positioned(
                                              top:
                                                  (c.maxHeight - wireHeight) /
                                                  2, // same center as the holes
                                              right:
                                                  -_wireOverhangRatio * width,
                                              width: wireWidth,
                                              height: wireHeight,
                                              child: Image.asset(
                                                AppAssets.wireImage,
                                                fit: BoxFit.fill,
                                              ),
                                            ),
                                          ],
                                        );
                                      },
                                    ),
                                  ),
                                ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildCardContent(
    BuildContext context,
    LoginStates state,
    AppLocalizations l10n,
    double width,
    double height,
    EdgeInsets contentPadding,
  ) {
    final theme = Theme.of(context).textTheme;

    return Column(
      children: [
        // Header: pattern + logo (always LTR, like the design)
        Padding(
          padding: EdgeInsets.only(left: 0.057 * width),
          child: Directionality(
            textDirection: TextDirection.ltr,
            child: Row(
              children: [
                Image.asset(
                  AppAssets.decorationImage,
                  width: 0.29 * width,
                  height: 0.125 * height,
                ),
                SizedBox(width: 0.013 * width),
                Image.asset(
                  AppAssets.kouttabLogo,
                  width: 0.19 * width,
                  height: 0.095 * height,
                ),
              ],
            ),
          ),
        ),
        SizedBox(height: 0.015 * height),

        // Title + greeting
        Padding(
          padding: contentPadding,
          child: Column(
            children: [
              Text(l10n.login, style: theme.titleLarge),
              SizedBox(height: 0.012 * height),
              SizedBox(
                width: 0.55 * width,
                child: Text(
                  l10n.login_greeting,
                  style: theme.headlineMedium,
                  textAlign: TextAlign.center,
                ),
              ),
            ],
          ),
        ),
        SizedBox(height: 0.11 * height),

        // Form
        Form(
          key: _formKey,
          child: Padding(
            padding: contentPadding,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(l10n.email, style: theme.titleSmall),
                SizedBox(height: 0.01 * height),
                TextFormField(
                  controller: emailController,
                  keyboardType: TextInputType.emailAddress,
                  decoration: InputDecoration(
                    prefixIcon: const Icon(
                      Icons.email_outlined,
                      color: AppColors.darkGreyTextColor,
                    ),
                    hintText: l10n.enter_your_email,
                  ),
                  autovalidateMode: AutovalidateMode.onUserInteraction,
                  validator: (value) =>
                      AppValidators.validateEmail(value, context),
                ),
                SizedBox(height: 0.02 * height),
                Text(l10n.password, style: theme.titleSmall),
                SizedBox(height: 0.01 * height),
                TextFormField(
                  controller: passwordController,
                  obscureText: state.isPasswordHidden ?? true,
                  decoration: InputDecoration(
                    prefixIcon: const Icon(
                      Icons.lock_outline_rounded,
                      color: AppColors.darkGreyTextColor,
                    ),
                    hintText: l10n.enter_password,
                    suffixIcon: IconButton(
                      onPressed: () =>
                          viewModel.doIntent(TogglePasswordVisibilityEvent()),
                      icon: Icon(
                        (state.isPasswordHidden ?? true)
                            ? Icons.visibility_off_outlined
                            : Icons.visibility_outlined,
                        color: AppColors.darkGreyTextColor,
                      ),
                    ),
                  ),
                  autovalidateMode: AutovalidateMode.onUserInteraction,
                  validator: (value) =>
                      AppValidators.validatePassword(value, context),
                ),
                SizedBox(height: 0.012 * height),
                Align(
                  alignment: AlignmentDirectional.centerStart,
                  child: InkWell(
                    onTap: () {
                      Navigator.pushNamed(context, AppRoutes.forgetPassword);
                    },
                    child: Text(
                      l10n.forgot_password_question,
                      style: theme.labelMedium,
                    ),
                  ),
                ),
                SizedBox(height: 0.10 * height),

                // Login button
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      if (_formKey.currentState?.validate() == true) {
                        // TODO: Call API
                      }
                    },
                    child: Text(l10n.login),
                  ),
                ),
                SizedBox(height: 0.03 * height),

                // "or" divider
                Row(
                  children: [
                    const Expanded(
                      child: Divider(color: AppColors.textFieldBorderColor),
                    ),
                    SizedBox(width: 0.06 * width),
                    Text(
                      l10n.or,
                      style: theme.headlineMedium?.copyWith(
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    SizedBox(width: 0.06 * width),
                    const Expanded(
                      child: Divider(color: AppColors.textFieldBorderColor),
                    ),
                  ],
                ),
                SizedBox(height: 0.025 * height),

                // Google button
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      foregroundColor: AppColors.darkGreenColor,
                      backgroundColor: AppColors.whiteColor,
                      padding: const EdgeInsets.symmetric(
                        vertical: 12,
                        horizontal: 16,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                        side: const BorderSide(color: AppColors.darkGreenColor),
                      ),
                    ),
                    onPressed: () {},
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Image.asset(AppAssets.googleIcon),
                        SizedBox(width: 0.04 * width),
                        Text(
                          l10n.continue_with_google,
                          style: theme.titleSmall?.copyWith(
                            color: AppColors.darkGreenColor,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                SizedBox(height: 0.035 * height),

                // Create account
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(l10n.do_not_have_account, style: theme.headlineSmall),
                    SizedBox(width: 0.01 * width),
                    InkWell(
                      onTap: () {
                        Navigator.pushNamed(context, AppRoutes.register);
                      },
                      child: Text(
                        l10n.create_new_account,
                        style: theme.headlineLarge,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 0.03 * height),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
