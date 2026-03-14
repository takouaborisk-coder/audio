import 'package:audio/pages/playpage.dart';
import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';

class ListPage extends StatefulWidget {
  const ListPage({super.key});

  @override
  State<ListPage> createState() => _ListPageState();
}

class _ListPageState extends State<ListPage> {

  int? currentIndex;
  bool isPlaying = false;


  final player = AudioPlayer();
  Duration duration = Duration.zero;
  Duration position = Duration.zero;



  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_){
      precacheImage(const AssetImage('assets/images/sons.png'), context);
      precacheImage(const AssetImage('assets/images/plays.png'), context);
    });

    player.onDurationChanged.listen((d) {
      setState(() {
        duration = d;
      });
    });

    player.onPositionChanged.listen((p) {
      setState(() {
        position = p;
      });
    });

    player.onPlayerStateChanged.listen((state){
      setState(() {
        isPlaying = state == PlayerState.playing;
      });
    });
  }

  late List<Sound> sounds = [
    Sound('Une fois', 'Dadju', 'audios/09.Dadju - Une fois mais pas deux.mp3'),
    Sound('Mafuzzy', 'Dadju', 'audios/13.Dadju - Mafuzzy Style.mp3'),
    Sound('Verite', 'Dadju', 'audios/[drczic]_dadju_la verite_audio.mp3'),
    Sound('Lonely', 'Akon', 'audios/Akon_-_Lonely__Official_Music_Video_(256k).mp3'),
    Sound('Play', 'Alan_Walker', 'audios/Alan_Walker,_K-391,_Tungevaag,_Mangoo_-_PLAY__Alan_Walker_s_Video_(256k).mp3'),
    Sound('Nostalgic', 'Alan_Walker', 'audios/Alan_Walker_-_Nostalgic_Nights__New_Song_2023_(256k).mp3'),
    Sound('Unity', 'Alan_Walker', 'Alan_x_Walkers_feat._SAPPHIRE_-_Unity(256k).mp3'),
    Sound('Ta_Ta_Ta', 'Bayanni', 'audios/Bayanni_-_Ta_Ta_Ta_(Official_Lyric_Audio)(128k) - Copie.m4a'),
    Sound('I_love_you', 'Dadju', 'audios/Dadju___Tayc_-_Acte_IV___I_love_you__Lyrics_video_(256k).mp3'),
    Sound('Agora_hills', 'Doja_Cat', 'audios/Doja_Cat_-_Agora_Hills__Lyrics_(256k).mp3'),
    Sound('The_Memory_Of_The_Trees', 'Enya', 'audios/Enya__The_Memory_Of_The_Trees_(256k).mp3'),
    Sound('Demain', 'Gims', 'audios/GIMS___Carla_Bruni_-_DEMAIN__Audio_Officiel_(256k).mp3'),
  ];

  @override
  void dispose(){
    player.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 90,
        backgroundColor: Color(0xff6750a4),
        title: Text(
          'AudioApp',
          style: TextStyle(color: Colors.white, fontSize: 30),
        ),
      ),
      body: Padding(
        padding: EdgeInsets.all(15),
        child: ListView.separated(
          physics: BouncingScrollPhysics(),
          itemCount: sounds.length,
          itemBuilder: (context, index) {
            bool isselected = currentIndex == index;
            int current = index;
            return GestureDetector(
              onTap: () async {

                setState(() {
                  currentIndex = index;
                });
                await player.stop();
                await player.setSource(AssetSource(sounds[index].sons));
                await player.resume();

                Navigator.push(context, MaterialPageRoute(builder: (context) => PlayPage(player: player, duration: duration, position: position, isPlaying: isPlaying, currentIndex: current, sound1: sounds)));

              },
              child: ListTile(
                leading: Container(
                  height: 50,
                  width: 50,
                  decoration: BoxDecoration(
                    color: Color(0xff2196f3),
                    image: DecorationImage(image: AssetImage('assets/images/sons.png'),)
                    // borderRadius: BorderRadius.circular(30),
                  ),),
                title: Text(sounds[index].title),
                subtitle: Text(sounds[index].subtitle),
                trailing: isselected? Text('en cour..', style: TextStyle(fontSize: 14),): Text(''),
              ),
            );
          },
          separatorBuilder: (BuildContext context, int index) {
            return Divider();
          },
        ),
      ),
      floatingActionButton: isPlaying
          ? FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => PlayPage(
                player: player,
                duration: duration,
                position: position,
                isPlaying: isPlaying,
                currentIndex: currentIndex!,
                sound1: sounds,
              ),
            ),
          );
        },
        backgroundColor: Color(0xff2196f3),
        child: Image.asset('assets/images/plays.png', fit: BoxFit.cover),
      )
          : null,
    );
  }
}

class Sound {
  String title;
  String subtitle;
  String sons;

  Sound(this.title, this.subtitle, this.sons);
}
