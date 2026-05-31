import 'package:flutter/material.dart';

class ConnectivityToggle extends StatelessWidget {
  final bool isOnline;
  final ValueChanged<bool> onChanged;

  const ConnectivityToggle({super.key, required this.isOnline, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(isOnline ? 'Online' : 'Offline', style: TextStyle(
          color: isOnline ? Colors.green: Colors.grey,
          fontWeight: FontWeight.w500,
        ),),
        SizedBox(width: 4,),
        Switch(value: isOnline, onChanged: onChanged,
        activeTrackColor: Colors.green.shade200,
          activeThumbColor: Colors.green,
        )
      ],
    );
  }
}
