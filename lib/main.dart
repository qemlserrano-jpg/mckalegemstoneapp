import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class Gem {
  final String name;
  final String description;
  final String coverPath; 
  final String picturePath; 

  Gem({
    required this.name,
    required this.description,
    required this.coverPath,
    required this.picturePath,
  });
}

final List<Gem> gems = [
  Gem(
    name: 'Emerald',
    description:
        'Emerald is a vibrant green variety of beryl prized for its rich color and natural inclusions known as “jardin,” which give each stone a unique character. It is associated with renewal, love, wisdom, and growth, and has long symbolized rebirth and vitality in many cultures. Major sources include Colombia, Zambia, and Brazil.',
    coverPath: 'assets/images/emerald/cover.png',
    picturePath: 'assets/images/emerald/picture.png',
  ),
  Gem(
    name: 'Pearl',
    description:
        'Pearl is an organic gemstone formed within mollusks, admired for its soft luster and smooth, luminous surface rather than crystalline structure. It represents purity, calm, and wisdom gained through experience, often symbolizing sincerity and emotional balance. Notable sources include Japan, Australia, and China.',
    coverPath: 'assets/images/pearl/cover.png',
    picturePath: 'assets/images/pearl/picture.png',
  ),
  Gem(
    name: 'Diamond',
    description:
        'Diamond is the hardest known natural material, composed of pure carbon arranged in a crystal lattice that gives it exceptional brilliance and fire. It signifies strength, eternal love, clarity, and invincibility, making it a traditional symbol of enduring commitment. Significant sources include Botswana, Russia, and Canada.',
    coverPath: 'assets/images/diamond/cover.png',
    picturePath: 'assets/images/diamond/picture.png',
  ),
  Gem(
    name: 'Lapis Lazuli',
    description:
        'Lapis Lazuli is a deep blue metamorphic stone flecked with golden pyrite, treasured since antiquity for its intense celestial color. It symbolizes truth, wisdom, and spiritual insight, historically associated with royalty and the divine. Its most renowned source is Afghanistan, particularly the ancient mines of Badakhshan.',
    coverPath: 'assets/images/lapis/cover.png',
    picturePath: 'assets/images/lapis/picture.png',
  ),
  Gem(
    name: 'Garnet',
    description:
        'Garnet refers to a group of silicate minerals that appear in a range of colors, though deep red varieties are the most widely recognized. It is linked to passion, protection, and vitality, often believed to inspire love and energize the wearer. Important sources include India, Sri Lanka, and Madagascar.',
    coverPath: 'assets/images/garnet/cover.png',
    picturePath: 'assets/images/garnet/picture.png',
  ),
];

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Gemstones',
      theme: ThemeData(
        primarySwatch: Colors.blueGrey,
      ),
      home: const SplashScreen(),
    );
  }
}

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(milliseconds: 900), () {
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(builder: (_) => const HomeScreen()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF65635D),
      body: Center(
        child: Image.asset(
          'assets/images/splashicon.png',
          width: 160,
          height: 160,
          fit: BoxFit.contain,
        ),
      ),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Image.asset(
          'assets/images/toptitleicon.png',
          height: 42,
          fit: BoxFit.contain,
        ),
        centerTitle: true,
        backgroundColor: Colors.white,
        elevation: 1,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: gems.length,
        itemBuilder: (context, index) {
          final gem = gems[index];
          return Padding(
            padding: const EdgeInsets.only(bottom: 12.0),
            child: InkWell(
              onTap: () {
                Navigator.of(context).push(MaterialPageRoute(
                    builder: (_) => GemPage(gem: gem)));
              },
              child: Card(
                clipBehavior: Clip.hardEdge,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                child: SizedBox(
                  height: 260,
                  child: Column(
                    children: [
                      Expanded(
                        flex: 3,
                        child: Image.asset(
                          gem.coverPath,
                          width: double.infinity,
                          fit: BoxFit.cover,
                          errorBuilder: (_, _, _) => Container(
                            color: Colors.grey.shade300,
                            child: const Center(child: Icon(Icons.image)),
                          ),
                        ),
                      ),
                      Expanded(
                        flex: 1,
                        child: Container(
                          width: double.infinity,
                          color: Colors.white,
                          alignment: Alignment.center,
                          child: Text(
                            gem.name,
                            style: const TextStyle(
                                fontSize: 20, fontWeight: FontWeight.w600),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

class GemPage extends StatelessWidget {
  final Gem gem;

  const GemPage({super.key, required this.gem});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Image.asset(
          'assets/images/toptitleicon.png',
          height: 42,
          fit: BoxFit.contain,
        ),
        centerTitle: true,
        backgroundColor: Colors.white,
        elevation: 1,
      ),
      body: Column(
        children: [
          Expanded(
            flex: 3,
            child: Image.asset(
              gem.picturePath,
              width: double.infinity,
              fit: BoxFit.cover,
              errorBuilder: (_, _, _) => Container(
                color: Colors.grey.shade300,
                child: const Center(child: Icon(Icons.image)),
              ),
            ),
          ),
          Expanded(
            flex: 1,
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    gem.name,
                    style: const TextStyle(
                        fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  Expanded(
                    child: SingleChildScrollView(
                      child: Text(
                        gem.description,
                        style: const TextStyle(fontSize: 16),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}