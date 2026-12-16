import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/custom_code/widgets/index.dart' as custom_widgets;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'home_page_model.dart';
export 'home_page_model.dart';

class HomePageWidget extends StatefulWidget {
  const HomePageWidget({super.key});

  static String routeName = 'HomePage';
  static String routePath = '/homePage';

  @override
  State<HomePageWidget> createState() => _HomePageWidgetState();
}

class _HomePageWidgetState extends State<HomePageWidget> {
  late HomePageModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => HomePageModel());
  }

  @override
  void dispose() {
    _model.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
        FocusManager.instance.primaryFocus?.unfocus();
      },
      child: Scaffold(
        key: scaffoldKey,
        backgroundColor: FlutterFlowTheme.of(context).primaryBackground,
        body: Column(
          mainAxisSize: MainAxisSize.max,
          children: [
            Expanded(
              child: Container(
                width: double.infinity,
                height: double.infinity,
                child: custom_widgets.AviationDictionaryPro(
                  width: double.infinity,
                  height: double.infinity,
                  onTermsClick: () async {
                    await launchURL(
                        'https://doc-hosting.flycricket.io/aviation-acronyms-pro-terms-of-use/02020120-2790-443c-92bf-0cc8847481b5/terms');
                  },
                  onPrivacyClick: () async {
                    await launchURL(
                        'https://doc-hosting.flycricket.io/aviation-acronyms-pro-privacy-policy/79afde2d-5b04-4ed9-8d8d-afd881e6b0a4/privacy');
                  },
                  onContactUsClick: () async {
                    await launchURL('https://discord.com/invite/3jJkuQeKaz');
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
