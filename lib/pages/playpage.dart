import 'package:audio/pages/listpage.dart';
import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';

class PlayPage extends StatefulWidget {
  final AudioPlayer player;
  late Duration duration;
  late Duration position;
  bool isPlaying;
  int currentIndex;
  final List<Sound>sound1;
  PlayPage({super.key, required this.player, required this.duration, required this.position, required this.isPlaying, required this.currentIndex, required this.sound1});

  @override
  State<PlayPage> createState() => _PlayPageState();
}

class _PlayPageState extends State<PlayPage> {

  @override
  void initState() {
    super.initState();

    widget.player.onDurationChanged.listen((d) {
      setState(() {
        widget.duration = d;
      });
    });

    widget.player.onPositionChanged.listen((p) {
      setState(() {
        widget.position = p;
      });
    });
  }

  Future<void> playPause() async {
    if (widget.isPlaying) {
      await widget.player.pause();
    } else {
      await widget.player.resume();
    }

    setState(() {
      widget.isPlaying = !widget.isPlaying;
    });
  }

  Future<void> previousSong() async {
    if (widget.currentIndex > 0) {
      widget.currentIndex--;

      await widget.player.stop();
      await widget.player.play(
        AssetSource(widget.sound1[widget.currentIndex].sons),
      );

      setState(() {});
    }
  }

  Future<void> nextSong() async {
    if (widget.currentIndex < widget.sound1.length - 1) {
      widget.currentIndex++;

      await widget.player.stop();
      await widget.player.play(
        AssetSource(widget.sound1[widget.currentIndex].sons),
      );

      setState(() {});
    }
  }



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Padding(
        padding: EdgeInsets.all(15),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Container(
              height: MediaQuery.of(context).size.height * 0.40,
              width: MediaQuery.of(context).size.width * 0.8,
              decoration: BoxDecoration(
                color: Colors.blue,
                borderRadius: BorderRadius.circular(20),
                image: DecorationImage(image: AssetImage('assets/images/plays.png'), fit: BoxFit.cover)),
              ),
            Padding(
              padding: const EdgeInsets.only(top: 15),
              child: Container(
                alignment: Alignment.center,
                child: Column(
                  children: [
                    Text(widget.sound1[widget.currentIndex].title, style: TextStyle(
                      fontSize: 25,
                    ),),
                    Text('- ${widget.sound1[widget.currentIndex].subtitle} -', style: TextStyle(fontSize: 18),),
                    SizedBox(height: MediaQuery.of(context).size.height * 0.07,),
                    Slider(
                      min: 0,
                      max: widget.duration.inSeconds.toDouble(),
                      value: widget.position.inSeconds.toDouble(),
                      onChanged: (value) async {
                        final newPosition = Duration(seconds: value.toInt());

                        await widget.player.seek(newPosition);

                        setState(() {
                          widget.position = newPosition;
                        });
                      },
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 15),
                      child: SizedBox(
                        width: MediaQuery.of(context).size.width * 0.9,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(formatTime(widget.position)),
                            Text(formatTime(widget.duration)),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: SizedBox(
        height: MediaQuery.of(context).size.height * 0.2,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            IconButton(onPressed: previousSong, icon: Icon(Icons.skip_previous, size: 50,)),
            IconButton(onPressed: playPause, icon: Icon(widget.isPlaying? Icons.pause_circle: Icons.play_circle, size: 80,)),
            IconButton(onPressed: nextSong, icon: Icon(Icons.skip_next, size: 50,)),
          ],
        ),
      ),
    );
  }
}

String formatTime(Duration d) {
  final minutes = d.inMinutes;
  final seconds = d.inSeconds % 60;

  return "$minutes:${seconds.toString().padLeft(2, '0')}";
}
