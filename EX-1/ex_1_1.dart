import 'package:flutter/material.dart';

class ButtonEvent extends StatefulWidget {
  const ButtonEvent({super.key});

  @override
  State<ButtonEvent> createState() => _ButtonEventState();
}

class _ButtonEventState extends State<ButtonEvent> {
  bool isButton = false;
  String get textButton => isButton ? 'Selected' : 'Not Selected';
  Color get textColor => isButton ? Colors.white : Colors.black;
  Color get backgroundColor => isButton ? Colors.blue.shade500 : Colors.blue.shade50;

  void onpressbutton() {
    setState(() {
      isButton = !isButton;
    });
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 400,
      height: 100,
      child: ElevatedButton(
        onPressed: onpressbutton,
        style: ElevatedButton.styleFrom(backgroundColor: backgroundColor),
        child: Text(textButton, style: TextStyle(color: textColor)),
      ),
    );
  }
}

void main() => runApp(
  MaterialApp(
    home: Scaffold(
      appBar: AppBar(title: const Text("Custom buttons")),
      body: Center(
        child: Column(
          children: [
            SizedBox(height: 70),
            ButtonEvent(),
            SizedBox(height: 15,),
            ButtonEvent(),
            SizedBox(height: 15),
            ButtonEvent(),
          ],
        )
      ),
    ),
  ),
);
