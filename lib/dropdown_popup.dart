import 'package:flutter/material.dart';

class DropdownPopup extends StatelessWidget {
  const DropdownPopup({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        actions: [PopupMenuKullanimi()],
        title: Text('Dropdown ve Popup'),
      ),
      body: const Center(
        child: Column(
          children: [DropdownButtonKullanim(), PopupMenuKullanimi()],
        ),
      ),
    );
  }
}

class DropdownButtonKullanim extends StatefulWidget {
  const DropdownButtonKullanim({super.key});

  @override
  State<DropdownButtonKullanim> createState() => _DropdownButtonKullanimState();
}

class _DropdownButtonKullanimState extends State<DropdownButtonKullanim> {
  var _secilenSehir = null;
  var _sehirler = ['Ankara', "Kayseri", 'Adana', 'Sivas'];
  @override
  Widget build(BuildContext context) {
    return DropdownButton<String>(
      hint: Text('Şehir seçin'),
      value: _secilenSehir,

      //items: [
      //  DropdownMenuItem(value: 'Ankara', child: Text('Ankara')),
      //  DropdownMenuItem(value: 'Kayseri', child: Text('Kayseri')),
      //  DropdownMenuItem(value: 'Adana', child: Text('Adana')),
      //],
      items: _sehirler
          .map(
            (String sehir) =>
                DropdownMenuItem(value: sehir, child: Text(sehir)),
          )
          .toList(),
      onChanged: (value) {
        debugPrint('seçilen value $value');
        setState(() {
          _secilenSehir = '$value';
        });
      },
    );
  }
}

class PopupMenuKullanimi extends StatefulWidget {
  const PopupMenuKullanimi({super.key});

  @override
  State<PopupMenuKullanimi> createState() => _PopupMenuKullanimiState();
}

class _PopupMenuKullanimiState extends State<PopupMenuKullanimi> {
  var _sehirler = ['Ankara', "Kayseri", 'Adana', 'Sivas'];
  var _secilenSehir = 'Ankara';
  @override
  Widget build(BuildContext context) {
    return PopupMenuButton(
      itemBuilder: (context) {
        return _sehirler.map((String sehir) {
          return PopupMenuItem(child: Text(sehir), value: sehir);
        }).toList();
      },
      onSelected: (value) {
        setState(() {
          _secilenSehir = value;
        });
      },
    );
  }
}
