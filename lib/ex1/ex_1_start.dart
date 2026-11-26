import 'package:flutter/material.dart';

List<String> colors = ["red", "blue", "green"];
List<Widget> getColorLabels() {
  return colors.map((color) => Text(color)).toList();
}
void main() {
  runApp(
    MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        body: Padding(
          padding: const EdgeInsets.all(10),
          child: ListView(
            children: [
              Label("Method 1: Loop in Array", bold: true),
              for (var i = 0; i < colors.length; i++)
              Text(colors[i]),
              SizedBox(height: 20,),
              // TODO
              Label("Method 2: Map", bold: true),
              ...colors.map((color) => Text(color)).toList(),
              SizedBox(height: 20,),
              // TODO
              Label("Method 3: Dedicated Function", bold: true),
              ...getColorLabels(),
              // TODO
            ],
          ),
        ),
      ),
    ),
  );
}

class Label extends StatelessWidget {
  const Label(this.text, {super.key, this.bold = false});

  final bool bold;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: TextStyle(
        fontWeight: (bold ? FontWeight.bold : FontWeight.normal),
      ),
    );
  }
}
