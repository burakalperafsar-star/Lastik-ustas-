
import 'package:flutter/material.dart';

void main() => runApp(const LastikUstasi());

class LastikUstasi extends StatelessWidget {
  const LastikUstasi({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Lastik Ustası',
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: const Color(0xFF101820),
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.amber,
          brightness: Brightness.dark,
        ),
      ),
      home: const OyunEkrani(),
    );
  }
}

class OyunEkrani extends StatefulWidget {
  const OyunEkrani({super.key});

  @override
  State<OyunEkrani> createState() => _OyunEkraniState();
}

class _OyunEkraniState extends State<OyunEkrani> {
  int seviye = 1;
  int jeton = 0;
  int seciliArac = 0;
  String mesaj = 'Aracına uygun lastiği seç!';

  final List<String> araclar = [
    'Şehir Otomobili',
    'Aile Otomobili',
    'Spor Otomobil',
  ];

  late List<String> olculer;
  late List<String> lastikler;
  late List<int> takilan;

  @override
  void initState() {
    super.initState();
    yeniSeviye();
  }

  void yeniSeviye() {
    olculer = [
      ['R16', 'R17', 'R18'],
      ['R17', 'R18', 'R16'],
      ['R18', 'R16', 'R17'],
    ][(seviye - 1) % 3];

    lastikler = [
      for (final olcu in ['R16', 'R17', 'R18'])
        for (int i = 0; i < 3; i++) olcu,
    ]..shuffle();

    takilan = [0, 0, 0];
    seciliArac = 0;
    mesaj = 'Seviye $seviye: Lastikleri doğru tak!';
  }

  void lastikTak(String lastik) {
    if (takilan.every((sayi) => sayi == 2)) return;

    final gereken = olculer[seciliArac];

    if (takilan[seciliArac] >= 2) {
      setState(() => mesaj = 'Bu aracın işi tamamlandı!');
      return;
    }

    setState(() {
      if (lastik == gereken) {
        takilan[seciliArac]++;
        lastikler.remove(lastik);
        jeton += 10;
        mesaj = 'Doğru lastik! +10 jeton';

        if (takilan.every((sayi) => sayi == 2)) {
          jeton += 30;
          mesaj = 'Servis tamamlandı! +30 bonus!';
        }
      } else {
        mesaj = 'Yanlış ölçü! Bu araç $gereken istiyor.';
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final tamam = takilan.every((sayi) => sayi == 2);

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          '🛞 LASTİK USTASI',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: const Color(0xFF1D2B36),
        actions: [
          Padding(
            padding: const EdgeInsets.all(15),
            child: Text('🪙 $jeton'),
          ),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            Card(
              margin: const EdgeInsets.all(12),
              child: ListTile(
                leading: const Icon(Icons.flag, color: Colors.amber),
                title: Text('SEVİYE $seviye'),
                subtitle: const Text('Üç aracın lastiklerini tamamla'),
                trailing: Text('${takilan.where((x) => x == 2).length}/3'),
              ),
            ),
            const Padding(
              padding: EdgeInsets.all(12),
              child: Text(
                'SERVİS ALANI',
                style: TextStyle(
                  color: Colors.amber,
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                ),
              ),
            ),
            ...List.generate(3, (i) {
              return Card(
                margin: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 5,
                ),
                color: seciliArac == i
                    ? const Color(0xFF394957)
                    : const Color(0xFF1D2B36),
                child: ListTile(
                  onTap: () => setState(() {
                    seciliArac = i;
                    mesaj = '${araclar[i]} seçildi.';
                  }),
                  leading: const Icon(
                    Icons.directions_car,
                    color: Colors.amber,
                    size: 35,
                  ),
                  title: Text(araclar[i]),
                  subtitle: Text(
                    '${takilan[i]}/2 lastik takıldı • ${olculer[i]}',
                  ),
                  trailing: takilan[i] == 2
                      ? const Icon(Icons.check_circle, color: Colors.green)
                      : const Icon(Icons.circle_outlined),
                ),
              );
            }),
            const SizedBox(height: 15),
            const Text(
              'LASTİK DEPOSU',
              style: TextStyle(
                color: Colors.amber,
                fontWeight: FontWeight.bold,
                fontSize: 18,
              ),
            ),
            Expanded(
              child: Center(
                child: Wrap(
                  spacing: 12,
                  runSpacing: 12,
                  alignment: WrapAlignment.center,
                  children: lastikler.map((lastik) {
                    return InkWell(
                      onTap: () => lastikTak(lastik),
                      child: Container(
                        width: 95,
                        padding: const EdgeInsets.all(15),
                        decoration: BoxDecoration(
                          color: const Color(0xFF263744),
                          borderRadius: BorderRadius.circular(15),
                          border: Border.all(color: Colors.amber),
                        ),
                        child: Column(
                          children: [
                            const Icon(
                              Icons.album,
                              size: 38,
                              color: Colors.amber,
                            ),
                            Text(
                              lastik,
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(12),
              child: Text(
                mesaj,
                textAlign: TextAlign.center,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
            if (tamam)
              Padding(
                padding: const EdgeInsets.all(12),
                child: ElevatedButton(
                  onPressed: () => setState(() {
                    seviye++;
                    yeniSeviye();
                  }),
                  child: const Text('SONRAKİ SEVİYE'),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
