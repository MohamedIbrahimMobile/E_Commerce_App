import 'dart:async';

import 'package:flutter/material.dart';

class ResendCodeTimer extends StatefulWidget {
  const ResendCodeTimer({super.key, required this.onResend});

  final Future<bool> Function() onResend;

  @override
  State<ResendCodeTimer> createState() => _ResendCodeTimerState();
}

class _ResendCodeTimerState extends State<ResendCodeTimer> {
  static const int _initialSeconds = 60;

  Timer? _timer;
  int _remainingSeconds = _initialSeconds;
  bool _isResending = false;

  @override
  void initState() {
    super.initState();
    _startTimer();
  }

  void _startTimer() {
    _timer?.cancel();

    setState(() {
      _remainingSeconds = _initialSeconds;
    });

    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_remainingSeconds <= 1) {
        timer.cancel();

        setState(() {
          _remainingSeconds = 0;
        });
      } else {
        setState(() {
          _remainingSeconds--;
        });
      }
    });
  }

  Future<void> _resendCode() async {
    setState(() {
      _isResending = true;
    });

    final success = await widget.onResend();

    if (!mounted) return;

    setState(() {
      _isResending = false;
    });

    if (success) {
      _startTimer();
    }
  }

  String get _formattedTime {
    final minutes = (_remainingSeconds ~/ 60).toString().padLeft(2, '0');
    final seconds = (_remainingSeconds % 60).toString().padLeft(2, '0');

    return '$minutes:$seconds';
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Row(
      spacing: 10,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          "Didn't receive the code? ",
          style: textTheme.bodySmall?.copyWith(color: colors.onSurfaceVariant),
        ),
        if (_remainingSeconds > 0)
          Text(
            _formattedTime,
            style: textTheme.bodySmall?.copyWith(
              color: colors.primary,
              fontWeight: FontWeight.w600,
            ),
          )
        else
          GestureDetector(
            onTap: _isResending ? null : _resendCode,
            child: _isResending
                ? const SizedBox(
                    width: 16,
                    height: 16,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : Text(
                    'Resend Code',
                    style: textTheme.titleSmall?.copyWith(
                      color: colors.primary,
                    ),
                  ),
          ),
      ],
    );
  }
}
