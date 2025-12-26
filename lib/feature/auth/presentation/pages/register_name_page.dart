import 'package:flutter/material.dart';
import 'package:resepkita_fe/core/theme/app_colors.dart';
import 'package:resepkita_fe/core/widgets/app_button.dart';
import 'package:resepkita_fe/core/widgets/app_text_field.dart';

import 'auth_scaffold.dart';

class RegisterNamePage extends StatefulWidget {
  static const routeName = '/register-name';

  const RegisterNamePage({super.key});

  @override
  State<RegisterNamePage> createState() => _RegisterNamePageState();
}

class _RegisterNamePageState extends State<RegisterNamePage> {
  final TextEditingController firstNameCtrl = TextEditingController();
  final TextEditingController lastNameCtrl = TextEditingController();

  int? selectedDay;
  int? selectedMonth;
  int? selectedYear;
  String? selectedGender;

  final List<int> days = List.generate(31, (i) => i + 1);
  late final List<int> years;

  final List<Map<String, dynamic>> months = const [
    {'value': 1, 'label': 'Januari'},
    {'value': 2, 'label': 'Februari'},
    {'value': 3, 'label': 'Maret'},
    {'value': 4, 'label': 'April'},
    {'value': 5, 'label': 'Mei'},
    {'value': 6, 'label': 'Juni'},
    {'value': 7, 'label': 'Juli'},
    {'value': 8, 'label': 'Agustus'},
    {'value': 9, 'label': 'September'},
    {'value': 10, 'label': 'Oktober'},
    {'value': 11, 'label': 'November'},
    {'value': 12, 'label': 'Desember'},
  ];

  final List<String> genders = const ['Laki-laki', 'Perempuan'];

  @override
  void initState() {
    super.initState();
    final nowYear = DateTime.now().year;
    years = List.generate(nowYear - 1950 + 1, (i) => nowYear - i);
  }

  @override
  void dispose() {
    firstNameCtrl.dispose();
    lastNameCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AuthScaffold(
      child: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(18, 12, 18, 18),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
            
            
              const SizedBox(height: 8),

              const Text(
                'bergabung dengan Resepkita\n'
                'untuk mencari dan berbagi resep\n'
                'makanan terfavorit',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 12, color: AppColors.text),
              ),

              const SizedBox(height: 16),

              const Text(
                'Masukan nama anda',
                style: TextStyle(fontSize: 12, color: AppColors.text),
              ),

              const SizedBox(height: 10),

              // ===== NAMA DEPAN / BELAKANG =====
              Row(
                children: [
                  Expanded(
                    child: AppTextField(
                      label: 'nama depan',
                      hint: '',
                      keyboardType: TextInputType.text,
                      controller: firstNameCtrl,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: AppTextField(
                      label: 'nama belakang',
                      hint: '',
                      keyboardType: TextInputType.text,
                      controller: lastNameCtrl,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 16),

              // ===== HARI / BULAN / TAHUN =====
              Row(
                children: [
                  Expanded(
                    child: _MiniDropdown<int>(
                      label: 'Hari',
                      value: selectedDay,
                      items: days
                          .map<DropdownMenuItem<int>>(
                            (d) => DropdownMenuItem<int>(
                              value: d,
                              child: Text(d.toString().padLeft(2, '0')),
                            ),
                          )
                          .toList(),
                      onChanged: (v) => setState(() => selectedDay = v),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: _MiniDropdown<int>(
                      label: 'Bulan',
                      value: selectedMonth,
                      items: months
                          .map<DropdownMenuItem<int>>(
                            (m) => DropdownMenuItem<int>(
                              value: m['value'] as int,
                              child: Text(m['label'] as String),
                            ),
                          )
                          .toList(),
                      onChanged: (v) => setState(() => selectedMonth = v),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: _MiniDropdown<int>(
                      label: 'Tahun',
                      value: selectedYear,
                      items: years
                          .map<DropdownMenuItem<int>>(
                            (y) => DropdownMenuItem<int>(
                              value: y,
                              child: Text(y.toString()),
                            ),
                          )
                          .toList(),
                      onChanged: (v) => setState(() => selectedYear = v),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 14),

              // ===== GENDER =====
              _WideDropdown<String>(
                label: 'masukan jenis kelamin',
                value: selectedGender,
                items: genders
                    .map<DropdownMenuItem<String>>(
                      (g) => DropdownMenuItem<String>(
                        value: g,
                        child: Text(g),
                      ),
                    )
                    .toList(),
                onChanged: (v) => setState(() => selectedGender = v),
              ),

              const SizedBox(height: 26),

              AppButton(
                label: 'Selanjutnya',
                onPressed: () {
                  Navigator.pushNamed(context, '/register-email-password');
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Dropdown kecil (Hari/Bulan/Tahun)
class _MiniDropdown<T> extends StatelessWidget {
  final String label;
  final T? value;
  final List<DropdownMenuItem<T>> items;
  final ValueChanged<T?> onChanged;

  const _MiniDropdown({
    required this.label,
    required this.value,
    required this.items,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    const fill = Color(0xFFEAEAEA);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(fontSize: 12, color: AppColors.text)),
        const SizedBox(height: 6),
        Container(
          height: 44,
          padding: const EdgeInsets.symmetric(horizontal: 12),
          decoration: BoxDecoration(
            color: fill,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: Colors.black12),
          ),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<T>(
              isExpanded: true,
              value: value,
              hint: const Text('V'),
              items: items,
              onChanged: onChanged,
              icon: const Icon(Icons.keyboard_arrow_down),
            ),
          ),
        ),
      ],
    );
  }
}

/// Dropdown lebar (Gender)
class _WideDropdown<T> extends StatelessWidget {
  final String label;
  final T? value;
  final List<DropdownMenuItem<T>> items;
  final ValueChanged<T?> onChanged;

  const _WideDropdown({
    required this.label,
    required this.value,
    required this.items,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    const fill = Color(0xFFEAEAEA);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(fontSize: 12, color: AppColors.text)),
        const SizedBox(height: 6),
        Container(
          height: 44,
          padding: const EdgeInsets.symmetric(horizontal: 12),
          decoration: BoxDecoration(
            color: fill,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: Colors.black12),
          ),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<T>(
              isExpanded: true,
              value: value,
              hint: const Text('V'),
              items: items,
              onChanged: onChanged,
              icon: const Icon(Icons.keyboard_arrow_down),
            ),
          ),
        ),
      ],
    );
  }
}
