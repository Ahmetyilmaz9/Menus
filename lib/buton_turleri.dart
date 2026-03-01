import 'package:flutter/material.dart';

class ButonTurleri extends StatelessWidget {
  const ButonTurleri({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Buton Türleri ')),
      body: Center(
        child: Column(
          children: [
            TextButton(
              onPressed: () {
                debugPrint('Tiklandi');
              },
              child: Text('Text Button'),
            ),
            TextButton.icon(
              onPressed: () {},
              style: ButtonStyle(
                backgroundColor: WidgetStateProperty.resolveWith((states) {
                  if (states.contains(WidgetState.pressed)) {
                    return Colors.red;
                  }
                  if (states.contains(WidgetState.hovered)) {
                    return Colors.blueGrey;
                  }
                  return null;
                }),
              ),
              icon: Icon(Icons.add),
              label: Text('Text button with Icon'),
            ),
            ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.purpleAccent,
              ),
              child: Text('Elevated Button'),
            ),
            ElevatedButton.icon(
              onPressed: () {},
              icon: Icon(Icons.read_more),
              label: Text('Elevated Button with Icon'),
            ),
            OutlinedButton(onPressed: () {}, child: Text('Outlined Button')),
            OutlinedButton.icon(
              onPressed: () {},
              icon: Icon(Icons.refresh),
              label: Text('Outlined Button with Icon'),
            ),
          ],
        ),
      ),
    );
  }
}
