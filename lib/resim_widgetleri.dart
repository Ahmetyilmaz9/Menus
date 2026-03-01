import 'package:flutter/material.dart';

class ResimWidgetleri extends StatelessWidget {
  const ResimWidgetleri({super.key});
  final _url = "https://cdn.mos.cms.futurecdn.net/LLpZKzbgYAcZKovGXwx2bj.jpg";
  @override
  Widget build(context) {
    return Scaffold(
      appBar: AppBar(title: Text('Resim widgetleri')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Container(
                    width: 300,
                    height: 300,
                    color: Colors.blueGrey,
                    child: Image.asset(
                      'assets/images/Twitch_0.jpg',
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                SizedBox(height: 8),
                Expanded(
                  child: Container(
                    width: 300,
                    height: 300,
                    color: Colors.blueGrey,
                    child: Image.network(_url, fit: BoxFit.cover),
                  ),
                ),
              ],
            ),
            FadeInImage.assetNetwork(
              placeholder: 'assets/images/Khazix.webp',
              image: _url,
            ),
            const Expanded(child: Placeholder(color: Colors.amber)),
            const Expanded(
              child: CircleAvatar(
                backgroundImage: AssetImage('assets/images/Khazix.webp'),
                radius: 60,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
