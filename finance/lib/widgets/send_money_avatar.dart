import 'package:flutter/material.dart';

class SendMoneyAvatar extends StatelessWidget {
  final String? imageUrl;
  final bool isAddButton;

  const SendMoneyAvatar({
    super.key,
    this.imageUrl,
    this.isAddButton = false,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 14),
      child: isAddButton
          ? Container(
              width: 58,
              height: 58,
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.1),
                borderRadius: BorderRadius.circular(50),
                border: Border.all(color: Colors.white30, width: 1),
              ),
              child: const Icon(Icons.add, color: Colors.white, size: 28),
            )
          : Container(
              width: 58,
              height: 58,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: Colors.white30, width: 1),
                image: DecorationImage(
                  image: AssetImage(imageUrl!),
                  fit: BoxFit.cover,
                ),
              ),
            ),
    );
  }
}
