import 'package:flutter/material.dart';

class UaiIntroText extends StatelessWidget {
  const UaiIntroText({super.key});

  @override
  Widget build(BuildContext context) {
    return Text(
      "Hai! Saya adalah asisten kamu untuk menjadikan masakanmu sebuah resep.\n\n"
      "Silahkan tulis nama masakannya, apa saja yang kamu pakai, dan hal-hal khusus lainnya. "
      "Saya akan membuat draft berdasarkan deskripsimu dan menyimpannya di folder kamu.",
      style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: Colors.black,
    )
    );
  }
}
