import 'dart:convert' show jsonDecode;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show rootBundle;

void main() {
  runApp(const OrtodoksApp());
}

class OrtodoksApp extends StatelessWidget {
  const OrtodoksApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Den Danske Ortodokse Kalender',
      theme: ThemeData(
        primarySwatch: Colors.red,
        scaffoldBackgroundColor: const Color(0xFFB71C1C),
      ),
      home: const KalenderSide(),
    );
  }
}

class KalenderSide extends StatefulWidget {
  const KalenderSide({super.key});

  @override
  State<KalenderSide> createState() => _KalenderSideState();
}

class _KalenderSideState extends State<KalenderSide> {
  Map<String, dynamic>? dagensData;
  bool isLoading = true;

  // Liste over alle billedfiler i assets/images/ mappen (uden 40 og 72)
  final List<String> billeder = [
    'assets/images/1.png',
    'assets/images/2.png',
    'assets/images/3.png',
    'assets/images/4.png',
    'assets/images/5.png',
    'assets/images/6.png',
    'assets/images/7.png',
    'assets/images/8.png',
    'assets/images/9.png',
    'assets/images/10.png',
    'assets/images/11.png',
    'assets/images/12.png',
    'assets/images/13.png',
    'assets/images/14.png',
    'assets/images/15.png',
    'assets/images/16.png',
    'assets/images/17.png',
    'assets/images/18.png',
    'assets/images/19.png',
    'assets/images/20.png',
    'assets/images/21.png',
    'assets/images/22.png',
    'assets/images/23.png',
    'assets/images/24.png',
    'assets/images/25.png',
    'assets/images/26.png',
    'assets/images/27.png',
    'assets/images/28.png',
    'assets/images/29.png',
    'assets/images/30.png',
    'assets/images/31.png',
    'assets/images/32.png',
    'assets/images/33.png',
    'assets/images/34.png',
    'assets/images/35.png',
    'assets/images/36.png',
    'assets/images/37.png',
    'assets/images/38.png',
    'assets/images/39.png',
    'assets/images/41.png',
    'assets/images/42.png',
    'assets/images/43.png',
    'assets/images/44.png',
    'assets/images/45.png',
    'assets/images/46.png',
    'assets/images/47.png',
    'assets/images/48.png',
    'assets/images/49.png',
    'assets/images/50.png',
    'assets/images/51.png',
    'assets/images/52.png',
    'assets/images/nevskij.png',
    'assets/images/mariaikon.png',
    'assets/images/moskvakirke.png',
    'assets/images/53.png',
    'assets/images/54.png',
    'assets/images/55.png',
    'assets/images/56.png',
    'assets/images/57.png',
    'assets/images/58.png',
    'assets/images/59.png',
    'assets/images/60.png',
    'assets/images/61.png',
    'assets/images/62.png',
    'assets/images/63.png',
    'assets/images/64.png',
    'assets/images/65.png',
    'assets/images/66.png',
    'assets/images/67.png',
    'assets/images/68.png',
    'assets/images/69.png',
    'assets/images/70.png',
    'assets/images/71.png',
    'assets/images/73.png',
    'assets/images/74.png',
    'assets/images/75.png',
    'assets/images/76.png',
    'assets/images/77.png',
    'assets/images/78.png',
    'assets/images/79.png',
    'assets/images/80.png',
  ];

  late String valgtBillede;

  @override
  void initState() {
    super.initState();
    hentDagensData();
  }

  Future<void> hentDagensData() async {
    try {
      DateTime now = DateTime.now();

      // Matematisk logik: Finder årets dag (1-365) og bruger modulo, 
      // så alle brugere får det præcis samme billede på den givne dato.
      int dayOfYear = int.parse("${now.difference(DateTime(now.year, 1, 1)).inDays + 1}");
      int billedeIndex = dayOfYear % billeder.length;
      valgtBillede = billeder[billedeIndex];

      final String response = await rootBundle.loadString('assets/kalender.json');
      final data = jsonDecode(response);

      String iDag = "${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')}";

      setState(() {
        dagensData = data[iDag];
        isLoading = false;
      });
    } catch (e) {
      setState(() {
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator(color: Colors.white)),
      );
    }

    if (dagensData == null) {
      return Scaffold(
        appBar: AppBar(
          title: const Text('Den Danske Ortodokse Kalender', style: TextStyle(color: Colors.white)),
          backgroundColor: const Color(0xFFB71C1C),
          centerTitle: true,
        ),
        body: const Center(
          child: Text('Ingen data fundet for dagens dato.', style: TextStyle(color: Colors.white, fontSize: 16)),
        ),
      );
    }

    List helgener = dagensData!['helgener'] ?? [];
    List laesninger = dagensData!['laesninger'] ?? [];
    const Color roedFarve = Color(0xFFB71C1C);

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Den Danske Ortodokse Kalender',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 18),
        ),
        backgroundColor: roedFarve,
        centerTitle: true,
        elevation: 2,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Boks til overskrift og helgener
            Card(
              color: Colors.white,
              elevation: 4,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    const Icon(Icons.church, size: 40, color: roedFarve),
                    const SizedBox(height: 8),
                    Text(
                      dagensData!['overskrift'] ?? '',
                      style: const TextStyle(fontSize: 16, color: roedFarve, fontWeight: FontWeight.bold),
                      textAlign: TextAlign.center,
                    ),
                    if (dagensData!['tone'] != null) ...[
                      const SizedBox(height: 4),
                      Text(
                        dagensData!['tone'],
                        style: const TextStyle(fontSize: 14, fontStyle: FontStyle.italic, color: Colors.grey),
                      ),
                    ],
                    const Divider(height: 24),
                    const Text(
                      'Dagens Helgener & Markeringer',
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.black87),
                    ),
                    const SizedBox(height: 8),
                    ...helgener.map((h) => Padding(
                          padding: const EdgeInsets.symmetric(vertical: 3.0),
                          child: Text(
                            '• $h',
                            textAlign: TextAlign.center,
                            style: const TextStyle(fontSize: 14, height: 1.3, color: Colors.black87),
                          ),
                        )),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),

            // Sektion til "Dagens Billede"
            Card(
              color: Colors.white,
              elevation: 4,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              child: Padding(
                padding: const EdgeInsets.all(12.0),
                child: Column(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(8.0),
                      child: Image.asset(
                        valgtBillede,
                        width: double.infinity,
                        fit: BoxFit.contain,
                      ),
                    ),
                    const SizedBox(height: 10),
                    const Text(
                      'Dagens Billede',
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: roedFarve),
                    ),
                    const SizedBox(height: 4),
                    const Text(
                      'Dette er ikke dagens Ikon fra den Ortodokse kalender! men et tilfældigt billede,ikon,maleri der skifter hver dag.',
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 11, color: Color.fromARGB(255, 3, 3, 3), fontStyle: FontStyle.italic),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),

            // Overskrift og kort til Dagens Læsninger
            const Text(
              'Dagens Læsninger',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.white),
            ),
            const SizedBox(height: 10),

            ...laesninger.map((l) => Card(
                  color: Colors.white,
                  elevation: 3,
                  margin: const EdgeInsets.only(bottom: 12),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            const Icon(Icons.menu_book, color: roedFarve),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Text(
                                l['titel'] ?? '',
                                style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.black87),
                              ),
                            ),
                          ],
                        ),
                        if (l['tekst'] != null) ...[
                          const Divider(),
                          Text(
                            l['tekst'],
                            style: const TextStyle(fontSize: 14, height: 1.4, color: Colors.black87),
                          ),
                        ]
                      ],
                    ),
                  ),
                )),
          ],
        ),
      ),
    );
  }
}