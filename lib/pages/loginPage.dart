import 'dart:developer';

import 'package:hamro_bid/imports/SomeConstants.dart';
import 'package:hamro_bid/imports/colors.dart';
import 'package:hamro_bid/pages/majorWidgets/LoginForm.dart';
import 'package:hamro_bid/pages/majorWidgets/RegisterForm.dart';
import 'package:hamro_bid/pages/navigation.dart';
import 'package:material_ui/material_ui.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});
  @override
  State<StatefulWidget> createState() {
    return _LoginPageState();
  }
}

class _LoginPageState extends State<LoginPage> {
  final List<bool> _isSelected = [true, false];

  @override
  void initState() {
    super.initState();
    loginPageIdx.addListener(_onChangeForm);
  }

  void _onChangeForm() {
    log(_isSelected.toString());
    for (int i = 0; i < _isSelected.length; i++) {
      _isSelected[i] = false;
    }
    if (!mounted) return;
    setState(() {
      _isSelected[loginPageIdx.value] = true;
    });
  }

  @override
  void dispose() {
    loginPageIdx.removeListener(_onChangeForm);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(toolbarHeight: 20),
      body: SizedBox(
        child: Padding(
          padding: EdgeInsetsGeometry.directional(top: 20, start: 8, end: 8),
          child: Column(
            children: [
              Image.asset("assets/images/logo.png", height: 80, width: 80),
              const SizedBox(height: 12),
              const Text(
                AppName,
                style: TextStyle(fontSize: 24, fontWeight: FontWeight(550)),
              ),
              const SizedBox(height: 12),
              SizedBox(
                width: context.widthOfPercentage(80),
                child: const Text(
                  "Nepal's First Live Second-Hand Auction Platform",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight(450),
                    color: Color(0x99000000),
                  ),
                ),
              ),
              const SizedBox(height: 12),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Container(
                    width: context.widthOfPercentage(90),
                    alignment: AlignmentGeometry.center,

                    decoration: BoxDecoration(
                      color: BOXBACKGROUND,
                      boxShadow: [DownShadow],
                      borderRadius: BorderRadius.circular(12),
                    ),
                    padding: EdgeInsets.symmetric(vertical: 4, horizontal: 0),
                    height: 50,
                    child: ToggleButtons(
                      isSelected: _isSelected,
                      onPressed: (index) {
                        log(index.toString());
                        loginPageIdx.value = index;
                        if (!mounted) return;
                        setState(() {});
                      },
                      borderRadius: BorderRadius.circular(12),
                      borderWidth: 0,
                      borderColor: Colors.transparent,
                      color: Colors.black,
                      selectedColor: SEEDCOLOR,
                      fillColor: Colors.transparent,
                      focusColor: Colors.transparent,
                      hoverColor: Colors.transparent,
                      highlightColor: Colors.transparent,
                      selectedBorderColor: Colors.transparent,
                      splashColor: Colors.transparent,
                      children: [
                        Container(
                          width: context.widthOfPercentage(43),
                          alignment: AlignmentGeometry.center,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(12),
                            color: (_isSelected[0] == true)
                                ? Colors.white
                                : Colors.transparent,
                          ),

                          padding: EdgeInsetsGeometry.symmetric(
                            vertical: 8,
                            horizontal: 8,
                          ),
                          child: Text(
                            "Log In",
                            style: TextStyle(fontWeight: FontWeight(550)),
                          ),
                        ),
                        Container(
                          width: context.widthOfPercentage(43),
                          alignment: AlignmentGeometry.center,
                          padding: EdgeInsetsGeometry.symmetric(
                            vertical: 8,
                            horizontal: 8,
                          ),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(12),
                            color: (_isSelected[1] == true)
                                ? Colors.white
                                : Colors.transparent,
                          ),
                          child: Text(
                            "Sign Up",
                            style: TextStyle(fontWeight: FontWeight(550)),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),

              Expanded(
                child: AnimatedSwitcher(
                  duration: const Duration(milliseconds: 300),
                  child: (_isSelected[0] == true)
                      ? LoginForm()
                      : RegisterForm(),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
