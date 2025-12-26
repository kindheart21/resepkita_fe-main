import 'package:flutter/material.dart';

class UaiInputBar extends StatelessWidget {
  final VoidCallback onTapAdd;
  final ValueChanged<String> onChanged;
  final VoidCallback onSend;

  const UaiInputBar({
    super.key,
    required this.onTapAdd,
    required this.onChanged,
    required this.onSend,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
      decoration: const BoxDecoration(
        color: Color(0xFF9CB178),
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: Row(
        children: [
          InkWell(
            onTap: onTapAdd,
            borderRadius: BorderRadius.circular(999),
            child: Container(
              width: 40,
              height: 40,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white,
              ),
              child: const Icon(Icons.add, color: Colors.black),
            ),
          ),
          const SizedBox(width: 12),

          Expanded(
            child: TextField(
              onChanged: onChanged,
              decoration: const InputDecoration(
                hintText: 'Apa yang mau kamu masak?',
                hintStyle: TextStyle(
                  color: Colors.black54,
                  fontWeight: FontWeight.w500,
                ),
                isDense: true,
                border: InputBorder.none,
              ),
            ),
          ),

          const SizedBox(width: 12),

          InkWell(
            onTap: onSend,
            child: const Icon(Icons.send, color: Colors.black, size: 22),
          ),
        ],
      ),
    );
  }
}
