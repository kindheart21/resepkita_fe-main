import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:http/http.dart' as http;
import 'package:resepkita_fe/core/theme/app_colors.dart';
import 'package:resepkita_fe/core/widgets/app_button.dart';

import 'auth_scaffold.dart';

/// ✅ Arguments dari halaman sebelumnya (EMAIL OTP)
class RegisterOtpArgs {
  final String email;

  RegisterOtpArgs({required this.email});
}

class RegisterOtpPage extends StatefulWidget {
  static const routeName = '/register-otp';
  const RegisterOtpPage({super.key});

  @override
  State<RegisterOtpPage> createState() => _RegisterOtpPageState();
}

class _RegisterOtpPageState extends State<RegisterOtpPage> {
  final TextEditingController otpCtrl = TextEditingController();

  static const int _otpLength = 6;
  static const int _resendSeconds = 60;

  Timer? _timer;
  int _secondsLeft = _resendSeconds;

  bool _loading = false;

  String? _email;

  bool get _isOtpValid => otpCtrl.text.trim().length == _otpLength;

  @override
  void initState() {
    super.initState();
    _startTimer();
    otpCtrl.addListener(() => setState(() {}));
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_email != null) return;

    final args = ModalRoute.of(context)?.settings.arguments;
    if (args is RegisterOtpArgs) {
      _email = args.email;
    }
  }

  void _startTimer() {
    _timer?.cancel();
    setState(() => _secondsLeft = _resendSeconds);

    _timer = Timer.periodic(const Duration(seconds: 1), (t) {
      if (!mounted) return;
      if (_secondsLeft <= 1) {
        t.cancel();
        setState(() => _secondsLeft = 0);
      } else {
        setState(() => _secondsLeft -= 1);
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    otpCtrl.dispose();
    super.dispose();
  }

  /// ✅ Verifikasi OTP EMAIL (panggil backend kamu)
  Future<void> _verifyOtp() async {
    if (!_isOtpValid) return;

    final email = _email;
    if (email == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Email tidak ditemukan. Kembali dan kirim OTP ulang.')),
      );
      return;
    }

    setState(() => _loading = true);
    FocusScope.of(context).unfocus();

    try {
      final otp = otpCtrl.text.trim();

      // TODO: ganti URL ini dengan endpoint kamu
      final res = await http.post(
        Uri.parse('https://API_KAMU/verify-email-otp'),
        body: {
          'email': email,
          'otp': otp,
        },
      );

      if (!mounted) return;

      if (res.statusCode == 200) {
        // ✅ OTP benar
        Navigator.pushReplacementNamed(context, '/register-success');
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('OTP salah / kadaluarsa')),
        );
      }
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Terjadi error: $e')),
      );
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  /// ✅ Kirim ulang OTP EMAIL (panggil backend kamu)
  Future<void> _resendOtp() async {
    if (_secondsLeft > 0) return;

    final email = _email;
    if (email == null) return;

    setState(() => _loading = true);

    try {
      // TODO: ganti URL ini dengan endpoint kamu
      final res = await http.post(
        Uri.parse('https://API_KAMU/send-email-otp'),
        body: {'email': email},
      );

      if (!mounted) return;

      if (res.statusCode == 200) {
        _startTimer();
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('OTP berhasil dikirim ulang')),
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Gagal mengirim ulang OTP')),
        );
      }
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Terjadi error: $e')),
      );
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final dest = _email;

    return AuthScaffold(
      child: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(18, 12, 18, 18),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 8),
              const Text(
                'Masukkan kode OTP',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: AppColors.text,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                dest == null
                    ? 'Kami telah mengirim kode OTP 6 digit.'
                    : 'Kami telah mengirim kode OTP 6 digit ke\n$dest',
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 12, color: AppColors.text),
              ),
              const SizedBox(height: 18),

              _OtpField(controller: otpCtrl, length: _otpLength),

              const SizedBox(height: 14),

              Center(
                child: TextButton(
                  onPressed: (_secondsLeft == 0 && !_loading) ? _resendOtp : null,
                  child: Text(
                    _secondsLeft == 0
                        ? 'Kirim ulang OTP'
                        : 'Kirim ulang dalam ${_secondsLeft}s',
                    style: TextStyle(
                      fontSize: 12,
                      color: _secondsLeft == 0
                          ? AppColors.text
                          : AppColors.text.withOpacity(0.6),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 18),

              AppButton(
                label: _loading ? 'Loading...' : 'Verifikasi',
                onPressed: (_loading || !_isOtpValid) ? null : _verifyOtp,
              ),

              const SizedBox(height: 10),

              TextButton(
                onPressed: _loading ? null : () => Navigator.pop(context),
                child: const Text(
                  'Kembali',
                  style: TextStyle(fontSize: 12, color: AppColors.text),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _OtpField extends StatelessWidget {
  final TextEditingController controller;
  final int length;

  const _OtpField({
    required this.controller,
    required this.length,
  });

  @override
  Widget build(BuildContext context) {
    const fill = Color(0xFFEAEAEA);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Kode OTP',
          style: TextStyle(fontSize: 12, color: AppColors.text),
        ),
        const SizedBox(height: 6),
        Container(
          height: 52,
          padding: const EdgeInsets.symmetric(horizontal: 12),
          decoration: BoxDecoration(
            color: fill,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: Colors.black12),
          ),
          alignment: Alignment.center,
          child: TextField(
            controller: controller,
            keyboardType: TextInputType.number,
            textAlign: TextAlign.center,
            maxLength: length,
            style: const TextStyle(
              fontSize: 18,
              letterSpacing: 8,
              fontWeight: FontWeight.w600,
            ),
            decoration: const InputDecoration(
              counterText: '',
              border: InputBorder.none,
              hintText: '••••••',
            ),
            inputFormatters: [
              FilteringTextInputFormatter.digitsOnly,
              LengthLimitingTextInputFormatter(length),
            ],
          ),
        ),
      ],
    );
  }
}
