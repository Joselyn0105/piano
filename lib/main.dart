import 'package:flutter/material.dart';
import 'package:audioplayers/audioplayers.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: SafeArea(
        child: Scaffold(body: Center(child: Piano())),
      ),
    );
  }
}

class Piano extends StatefulWidget {
  const Piano({super.key});
  @override
  State<Piano> createState() => _PianoState();
}

class _PianoState extends State<Piano> {
  int nNOta = 0;
  void nota(int num) async {
    final player = AudioPlayer();
    await player.play(AssetSource("note$num.wav"));
    await Future.delayed(Duration(milliseconds: 1000));
    await player.stop();
    player.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Expanded(
          child: TextButton(
            style: TextButton.styleFrom(
              backgroundColor: Colors.redAccent,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.zero),
            ),
            onPressed: () {
              nota(1);
            },
            //onPressed: () async => {
            //await player.play(AssetSource("note1.wav")),},
            child: Text("rojo"),
          ),
        ),
        Expanded(
          child: TextButton(
            style: TextButton.styleFrom(
              backgroundColor: Colors.orange,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.zero),
            ),
            onPressed: () {
              nota(2);
            },
            //onPressed: () async => {
            // await player.play(AssetSource("note2.wav")),},
            child: Text("naranja"),
          ),
        ),
        Expanded(
          child: TextButton(
            style: TextButton.styleFrom(
              backgroundColor: Colors.yellow,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.zero),
            ),
            onPressed: () {
              nota(3);
            },
            //onPressed: () async => {
            //await player.play(AssetSource("note3.wav")), },
            child: Text("amarillo"),
          ),
        ),
        Expanded(
          child: TextButton(
            style: TextButton.styleFrom(
              backgroundColor: Colors.lightGreen,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.zero),
            ),
            onPressed: () {
              nota(4);
            },
            //onPressed: () async => {
            //await player.play(AssetSource("note4.wav")), },
            child: Text("verde claro"),
          ),
        ),
        Expanded(
          child: TextButton(
            style: TextButton.styleFrom(
              backgroundColor: Colors.green,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.zero),
            ),
            onPressed: () {
              nota(5);
            },
            //onPressed: () async => {
            //await player.play(AssetSource("note5.wav")), },
            child: Text("verde oscuro"),
          ),
        ),
        Expanded(
          child: TextButton(
            style: TextButton.styleFrom(
              backgroundColor: Colors.blue,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.zero),
            ),
            onPressed: () {
              nota(6);
            },
            //onPressed: () async => {
            //await player.play(AssetSource("note6.wav")), },
            child: Text("azul"),
          ),
        ),
        Expanded(
          child: TextButton(
            style: TextButton.styleFrom(
              backgroundColor: Colors.purple,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.zero),
            ),
            onPressed: () {
              nota(7);
            },
            //onPressed: () async => {
            //await player.play(AssetSource("note7.wav")),},
            child: Text("morado"),
          ),
        ),
      ],
    );
  }
}
