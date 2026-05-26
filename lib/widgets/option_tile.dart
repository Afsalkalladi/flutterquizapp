import 'package:flutter/material.dart';

class OptionTile extends StatelessWidget {
  final String text;
  final VoidCallback onTap;
  final Color backgroundColor;
  final bool isDisabled;

  const OptionTile({
    super.key,
    required this.text,
    required this.onTap,
    required this.backgroundColor,
    required this.isDisabled,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(
        bottom: 16,
      ),
      child: SizedBox(
        width: double.infinity,
        child: ElevatedButton(
          onPressed: isDisabled
              ? null
              : onTap,
          style: ElevatedButton.styleFrom(
            backgroundColor:
                backgroundColor,
            foregroundColor: Colors.white,
            padding:
                const EdgeInsets.symmetric(
              vertical: 18,
            ),
            shape:
                RoundedRectangleBorder(
              borderRadius:
                  BorderRadius.circular(
                14,
              ),
            ),
          ),
          child: Text(
            text,
            style: const TextStyle(
              fontSize: 18,
              fontWeight:
                  FontWeight.w600,
            ),
          ),
        ),
      ),
    );
  }
}