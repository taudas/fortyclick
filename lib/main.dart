import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:audioplayers/audioplayers.dart';
import 'package:url_launcher/url_launcher.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Forty Click',
      theme: ThemeData(
        primarySwatch: Colors.lightGreen,
      ),
      home: MyHomePage(title: 'Forty Click - Some Say This is Relaxing'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  MyHomePage({Key? key, required this.title}) : super(key: key);
  final String title;
  @override
  _MyHomePageState createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  late AudioPlayer player;

  @override
  void initState() {
    super.initState();
    initPlayer();
  }

  void initPlayer() {
    player = AudioPlayer();
    // Preload effects are different in v6. But since we use simple play, it should be fine.
    // Loop mode is set when playing or via setReleaseMode.
  }

  @override
  void dispose() {
    player.dispose();
    super.dispose();
  }

  bool firstStateEnabled = true;

  Widget myTable(List<Widget> children) {
    return Center(
      child: Container(
        padding: EdgeInsets.all(2.0),
        child: Row(
          children: children
              .map((w) =>
              Center(child: Container(child: w,padding: EdgeInsets.all(2.0))))
              .toList(),
        ),
      ),
    );
  }

  Widget myButton(String txt, VoidCallback onPressed) {
    return ButtonTheme(
      minWidth: 16.0,
      splashColor: Colors.lightGreenAccent,
      child: ElevatedButton(
          onPressed: onPressed,
          child: Text(txt)
      ),
    );
  }

  Future<void> _playLoop(String assetPath) async {
    await player.setReleaseMode(ReleaseMode.loop);
    await player.play(AssetSource(assetPath));
  }

  Widget playerBar() {
    return FittedBox(fit: BoxFit.fitWidth,
      child: myTable([
        myButton('1',() {
           setState(() {
            _playLoop('audio1.mp3');
            firstStateEnabled = !firstStateEnabled;
          });
        }),
        myButton('2',() {
          setState(() {
            _playLoop('audio2.mp3');
            firstStateEnabled = !firstStateEnabled;
          });
        }),
        myButton('3',() {
          setState(() {
            _playLoop('audio3.mp3');
            firstStateEnabled = !firstStateEnabled;
          });
        }),
        myButton('4',() {
          setState(() {
            _playLoop('audio4.mp3');
            firstStateEnabled = !firstStateEnabled;
          });
        }),
        myButton('Stop',() => player.stop()),
      ]),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          centerTitle: true,
          title: FittedBox(fit: BoxFit.fitWidth,
              child: Text(('Some Say these Sounds are Relaxing'))
          ),
        ),
        body: Stack(
            children: <Widget>[
              AnimatedCrossFade(
                firstChild: Container(
                    decoration: new BoxDecoration(image: DecorationImage(
                        image: new AssetImage('assets/jurrasic.webp'), fit: BoxFit.fill))),
                secondChild: Container(
                    decoration: new BoxDecoration(image: DecorationImage(
                        image: AssetImage('assets/grass.webp'), fit: BoxFit.fill))),
                duration: new Duration(seconds: 9),
                crossFadeState: firstStateEnabled
                    ? CrossFadeState.showFirst : CrossFadeState.showSecond,
              ),
              ListView(
                children: [
                  Center(child: playerBar()),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: myButton(
                        'Does listening to a 40 Hz tone “clean up” the brain in Alzheimer’s patients?',
                            () =>
                            launchUrl(
                                Uri.parse('https://blog.szynalski.com/2018/03/40-hz-tone-alzheimers/'))),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: myButton('Gamma wave - Wikipedia',
                            () =>
                            launchUrl(Uri.parse('https://en.wikipedia.org/wiki/Gamma_wave'))),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: myButton(
                        'Gamma Band Neural Stimulation in Humans and the Promise of a New Modality to Prevent and Treat Alzheimer’s Disease',
                            () =>
                            launchUrl(
                                Uri.parse('https://www.ncbi.nlm.nih.gov/pmc/articles/PMC6130417/'))),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: myButton('Science Direct - Gamma Wave',
                            () =>
                            launchUrl(
                                Uri.parse('https://www.sciencedirect.com/topics/neuroscience/gamma-wave'))),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: myButton(
                        'What is the function of the various brainwaves?',
                            () =>
                            launchUrl(
                                Uri.parse('https://www.scientificamerican.com/article/what-is-the-function-of-t-1997-12-22/'))),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: myButton(
                        'Flash! Beep! Gamma Waves Stimulate Microglia, Memory',
                            () =>
                            launchUrl(
                                Uri.parse('https://www.alzforum.org/news/research-news/flash-beep-gamma-waves-stimulate-microglia-memory'))),
                  ),
                ],
              )
            ])
    );
  }
}
