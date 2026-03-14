import 'package:audio/pages/listpage.dart';
import 'package:flutter/material.dart';


void main(){
  runApp(const AudioApp());
}


class AudioApp extends StatefulWidget {
  const AudioApp({super.key});

  @override
  State<AudioApp> createState() => _AudioAppState();
}

class _AudioAppState extends State<AudioApp> {
  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'AudioApp',
      home: ListPage(),
    );
  }
}
