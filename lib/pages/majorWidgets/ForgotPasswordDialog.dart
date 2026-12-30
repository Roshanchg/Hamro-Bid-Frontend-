import 'dart:developer';

import 'package:hamro_bid/imports/colors.dart';
import 'package:hamro_bid/services/network/errors/APIError.dart';
import 'package:hamro_bid/services/network/passwordReset.dart';
import 'package:hamro_bid/services/validators.dart';
import 'package:material_ui/material_ui.dart';

class ForgotPasswordDialog extends StatefulWidget {
  const ForgotPasswordDialog();
  @override
  State<StatefulWidget> createState() => _ForgotPasswordDialogState();
}

class _ForgotPasswordDialogState extends State<ForgotPasswordDialog> {
  final _emailCtrl = TextEditingController();
  final _otpCtlr = TextEditingController();
  final _passwordCtlr = TextEditingController();
  String? _emailErr;
  String? _otpErr;
  String? _passErr;
  bool _otpRequested = false;
  bool _otpRequesting = false;
  bool _otpSubmitting = false;
  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    _emailCtrl.dispose();
    _otpCtlr.dispose();
    _passwordCtlr.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text((_otpRequested) ? "Reequest OTP" : "Reset Password"),
      scrollable: true,
      content: Column(
        children: [
          TextField(
            enabled: (!_otpRequested),
            onChanged: (value) {
              if (!mounted) return;
              setState(() {
                _emailErr = null;
              });
            },
            controller: _emailCtrl,
            decoration: InputDecoration(
              labelText: "Email",
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
              ),

              isDense: true,
              errorText: _emailErr,
            ),
          ),
          const SizedBox(height: 12),
          (_otpRequested)
              ? TextField(
                  maxLength: 6,
                  onChanged: (value) {
                    if (!mounted) return;
                    setState(() {
                      _otpErr = null;
                    });
                  },
                  controller: _otpCtlr,
                  decoration: InputDecoration(
                    labelText: "OTP",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    isDense: true,
                    errorText: _otpErr,
                  ),
                )
              : const SizedBox.shrink(),
          (_otpRequested)
              ? const SizedBox(height: 12)
              : const SizedBox.shrink(),
          (_otpRequested)
              ? TextField(
                  onChanged: (value) {
                    if (!mounted) return;
                    setState(() {
                      _passErr = null;
                    });
                  },
                  controller: _passwordCtlr,
                  decoration: InputDecoration(
                    labelText: "password",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    isDense: true,
                    errorText: _passErr,
                  ),
                )
              : const SizedBox.shrink(),
          (_otpRequested)
              ? const SizedBox(height: 12)
              : const SizedBox.shrink(),

          TextButton(
            style: TextButton.styleFrom(
              backgroundColor: (_otpRequesting || _otpSubmitting)
                  ? Colors.grey
                  : SEEDCOLOR,
              foregroundColor: Colors.white,
              elevation: 2,
              minimumSize: const Size(double.infinity, 40),
            ),
            onPressed: () async {
              if (_otpRequesting) return;
              if (_otpRequested) {
                await _handleFinalSubmission();
                return;
              }
              if (!isValidEmail(_emailCtrl.text)) {
                if (!mounted) return;
                setState(() {
                  _emailErr = "Invalid Email";
                });
                return;
              }
              if (!mounted) return;
              setState(() {
                _otpRequesting = true;
              });
              try {
                await requestPasswordOtp(email: _emailCtrl.text);
                if (!mounted) return;
                setState(() {
                  _otpRequested = true;
                });
              } on APIError catch (e) {
                if (e.error_type == "Validation Error") {
                  if (!mounted) return;
                  setState(() {
                    _emailErr = "Invalid Email";
                  });
                } else {
                  if (!mounted) return;
                  setState(() {
                    _emailErr = e.msg;
                  });
                }
                log(e.error_type);
                if (!mounted) return;
                setState(() {
                  _otpRequested = false;
                });
              } finally {
                if (!mounted) return;
                setState(() {
                  _otpRequesting = false;
                });
              }
            },
            child: Text(
              (_otpRequested)
                  ? "Change Password"
                  : (_otpSubmitting)
                  ? "Submitting..."
                  : (_otpRequesting)
                  ? "OTP Requesting..."
                  : "Request OTP",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight(550)),
            ),
          ),
          TextButton(
            onPressed: () {
              if (!mounted) return;
              Navigator.pop(context);
            },
            child: Text("Cancel"),
          ),
        ],
      ),
    );
  }

  Future<void> _handleFinalSubmission() async {
    if (_otpCtlr.text.length != 6) {
      if (!mounted) return;
      setState(() {
        _otpErr = "OTP Must be 6 letter long";
      });
      return;
    }
    if (!isValidPassword(_passwordCtlr.text)) {
      if (!mounted) return;

      setState(() {
        _passErr = "Password Must be atleast 8 letters long";
      });
    }
    try {
      setState(() {
        _otpSubmitting = true;
      });
      await resetPassword(
        email: _emailCtrl.text,
        otp: _otpCtlr.text,
        newPassword: _passwordCtlr.text,
      );
      if (!mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("Password Reset Successfully !!")));
      if (!mounted) return;
      Navigator.pop(context);
    } on APIError catch (e) {
      if (e.error_type == "Validation Error") {
        if (!mounted) return;
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text("Invalid Fields")));
      } else if (e.error_type == "Not Found") {
        if (!mounted) return;

        setState(() {
          _otpErr = "OTP Does not exist";
        });
      } else if (e.error_type == "Limit Crossesd") {
        if (!mounted) return;

        setState(() {
          _otpErr = "Limit Crossed per otp.";
        });
      } else if (e.error_type == "Not Acceptable") {
        if (!mounted) return;

        setState(() {
          _otpErr = "Invalid OTP";
        });
      } else {
        if (!mounted) return;
      }
    } finally {
      if (!mounted) return;
      setState(() {
        _otpSubmitting = false;
      });
    }
  }
}
