import 'package:flutter/material.dart';
import '../../theme/app_theme.dart';

class EducationTopic {
  final String title;
  final String subtitle;
  final IconData icon;
  final Color color;
  final List<EducationSection> sections;

  const EducationTopic({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.color,
    required this.sections,
  });
}

class EducationSection {
  final String heading;
  final String content;

  const EducationSection({required this.heading, required this.content});
}

const List<EducationTopic> kTopics = [
  EducationTopic(
    title: 'Endometrioza',
    subtitle: 'Objawy, leczenie, operacja',
    icon: Icons.health_and_safety,
    color: Color(0xFF9B59B6),
    sections: [
      EducationSection(
        heading: 'Co to jest endometrioza?',
        content:
            'Endometrioza to choroba, w której tkanka podobna do błony śluzowej macicy (endometrium) rośnie poza macicą – na jajnikach, jajowodach, pęcherzu lub jelitach. Tkanka ta reaguje na hormony cyklu tak samo jak endometrium, powodując stan zapalny, ból i zrosty.',
      ),
      EducationSection(
        heading: 'Objawy',
        content:
            '• Silny ból miesiączkowy (dysmenorrhea)\n• Ból podczas współżycia (dyspareunia)\n• Ból podczas oddawania moczu lub stolca\n• Obfite lub nieregularne krwawienia\n• Trudności z zajściem w ciążę\n• Przewlekłe zmęczenie',
      ),
      EducationSection(
        heading: 'Diagnostyka',
        content:
            'Złotym standardem jest laparoskopia z pobraniem wycinka. USG i MRI mogą sugerować chorobę, ale nie dają pewnej diagnozy. Średni czas od pierwszych objawów do diagnozy wynosi w Polsce 7–10 lat.',
      ),
      EducationSection(
        heading: 'Leczenie',
        content:
            'Leczenie hormonalne (tabletki, spirala hormonalna, analogi GnRH) łagodzi objawy, ale nie usuwa ognisk. Leczenie chirurgiczne – laparoskopia – pozwala usunąć ogniska endometriozy i zrosty, co znacząco poprawia jakość życia i płodność.',
      ),
      EducationSection(
        heading: 'Kiedy zgłosić się do lekarza?',
        content:
            'Jeśli ból miesiączkowy uniemożliwia normalne funkcjonowanie, nasila się z cyklu na cykl lub towarzyszą mu problemy z zajściem w ciążę – nie zwlekaj z wizytą u ginekologa.',
      ),
    ],
  ),
  EducationTopic(
    title: 'Nietrzymanie moczu',
    subtitle: 'Typy, ćwiczenia Kegla, zabiegi',
    icon: Icons.water_drop,
    color: Color(0xFF3498DB),
    sections: [
      EducationSection(
        heading: 'Czym jest nietrzymanie moczu?',
        content:
            'Nietrzymanie moczu (NM) to niekontrolowany wyciek moczu. Dotyka ok. 30% kobiet po 40. roku życia. Jest częstym problemem po porodach, w menopauzie i po operacjach ginekologicznych. Mimo powszechności – jest uleczalne lub znacznie łagodzalne.',
      ),
      EducationSection(
        heading: 'Typy',
        content:
            '• Wysiłkowe NM – wyciek przy kichaniu, kaszlu, skoku\n• Naglące NM – silne nagłe parcie niemożliwe do opanowania\n• Mieszane NM – połączenie obu typów\n• Przepełnieniowe NM – przy niedrożności odpływu moczu',
      ),
      EducationSection(
        heading: 'Ćwiczenia Kegla',
        content:
            'Ćwiczenia mięśni dna miednicy to podstawa leczenia wysiłkowego NM. Napnij mięśnie jak przy zatrzymywaniu moczu, utrzymaj 5–10 sekund, rozluźnij. Powtarzaj 10–15 razy, 3 razy dziennie. Efekty widoczne po 6–12 tygodniach regularnych ćwiczeń.',
      ),
      EducationSection(
        heading: 'Leczenie',
        content:
            '• Fizjoterapia dna miednicy\n• Pessary (wkładki dopochwowe)\n• Leki (antymuskarynowe, duloksetyna)\n• Zabieg TVT/TOT – wszczepienie taśmy podpierającej cewkę\n• Zastrzyki z botoxynu do pęcherza przy NM naglącym',
      ),
    ],
  ),
  EducationTopic(
    title: 'Mięśniaki macicy',
    subtitle: 'Rodzaje, objawy, kiedy operować',
    icon: Icons.circle_outlined,
    color: Color(0xFFE67E22),
    sections: [
      EducationSection(
        heading: 'Co to są mięśniaki?',
        content:
            'Mięśniaki (fibromyoma uteri) to łagodne guzy zbudowane z mięśni gładkich macicy. Występują u ok. 70% kobiet do 50. roku życia, choć większość nie daje objawów. Rosną pod wpływem estrogenów, dlatego często zmniejszają się po menopauzie.',
      ),
      EducationSection(
        heading: 'Rodzaje',
        content:
            '• Podśluzówkowe – w jamie macicy, najczęściej powodują krwawienia\n• Śródścienne – w ścianie macicy, najczęstsze\n• Podsurowicówkowe – na zewnątrz macicy, mogą uciskać sąsiednie narządy',
      ),
      EducationSection(
        heading: 'Objawy',
        content:
            '• Obfite i długie krwawienia miesiączkowe\n• Ból i uczucie ucisku w podbrzuszu\n• Częste oddawanie moczu (ucisk na pęcherz)\n• Zaparcia (ucisk na jelito)\n• Trudności z zajściem lub utrzymaniem ciąży',
      ),
      EducationSection(
        heading: 'Kiedy operować?',
        content:
            'Operacja (miomektomia lub histerektomia) jest wskazana gdy mięśniaki powodują niedokrwistość z niedoboru żelaza, silny ból, problemy z płodnością lub szybko rosną. Dostępne są też metody małoinwazyjne: embolizacja tętnic macicznych (UAE) i ablacja ultradźwiękowa (HIFU).',
      ),
    ],
  ),
  EducationTopic(
    title: 'Zapalenie narządów miednicy (PID)',
    subtitle: 'Przyczyny, objawy, leczenie',
    icon: Icons.local_fire_department,
    color: Color(0xFFE74C3C),
    sections: [
      EducationSection(
        heading: 'Co to jest PID?',
        content:
            'Zapalenie narządów miednicy mniejszej (Pelvic Inflammatory Disease) to zakażenie macicy, jajowodów i/lub jajników. Najczęściej wywołane przez bakterie przenoszone drogą płciową (Chlamydia trachomatis, Neisseria gonorrhoeae), ale może też być wywołane florą bakteryjną pochwy.',
      ),
      EducationSection(
        heading: 'Objawy',
        content:
            '• Ból w podbrzuszu, często obustronny\n• Gorączka powyżej 38°C\n• Nieprawidłowe upławy o nieprzyjemnym zapachu\n• Ból podczas współżycia\n• Ból podczas badania ginekologicznego\n• Nudności i wymioty (przy ciężkim przebiegu)',
      ),
      EducationSection(
        heading: 'Leczenie',
        content:
            'PID leczy się antybiotykami (najczęściej kombinacja ceftriaksonu, doksycykliny i metronidazolu). Leczenie ambulatoryjne przez 14 dni. Ciężki przebieg wymaga hospitalizacji i dożylnej antybiotykoterapii. Nieleczone PID może prowadzić do niepłodności i ciąży pozamacicznej.',
      ),
      EducationSection(
        heading: 'Kiedy natychmiast do lekarza?',
        content:
            'Wysoka gorączka + silny ból brzucha + wymioty to sygnał do natychmiastowej wizyty na SOR. PID może przejść w ropień jajowodowo-jajnikowy wymagający operacji.',
      ),
    ],
  ),
  EducationTopic(
    title: 'Pęknięcie torbieli jajnika',
    subtitle: 'Objawy alarmowe, kiedy na SOR',
    icon: Icons.warning_amber,
    color: Color(0xFFF39C12),
    sections: [
      EducationSection(
        heading: 'Co to jest torbiel jajnika?',
        content:
            'Torbiel jajnika to wypełniony płynem pęcherzyk na jajniku. Większość torbieli jest funkcjonalna i znika samoistnie w ciągu 1–3 cykli. Niektóre (endometrialne, dermoidalne, surowicze) wymagają leczenia.',
      ),
      EducationSection(
        heading: 'Objawy pęknięcia',
        content:
            '• Nagły, ostry ból w podbrzuszu (często jednostronny)\n• Ból nasilający się przy ruchu i oddychaniu\n• Nudności i wymioty\n• Zawroty głowy, omdlenie\n• Tachykardia (szybkie bicie serca)\n• Przy krwawieniu do jamy brzusznej – bladość, zimne poty',
      ),
      EducationSection(
        heading: 'Kiedy dzwonić po pomoc?',
        content:
            'Natychmiast dzwoń na 112 lub jedź na SOR gdy: nagły silny ból pojawia się nagle jak cios, towarzyszą mu omdlenia lub zawroty głowy, masz bardzo niskie ciśnienie. Pęknięcie torbieli z krwawieniem do otrzewnej to stan zagrożenia życia.',
      ),
      EducationSection(
        heading: 'Leczenie',
        content:
            'Małe pęknięcia bez aktywnego krwawienia leczy się zachowawczo (obserwacja, leki przeciwbólowe). Duże krwawienie do otrzewnej wymaga laparoskopii lub laparotomii ratunkowej.',
      ),
    ],
  ),
  EducationTopic(
    title: 'Krwotok z dróg rodnych',
    subtitle: 'Kiedy dzwonić po pomoc',
    icon: Icons.emergency,
    color: Color(0xFFC0392B),
    sections: [
      EducationSection(
        heading: 'Czym różni się krwotok od obfitego krwawienia?',
        content:
            'Obfite krwawienie miesiączkowe (menorrhagia) to kłopot wymagający diagnostyki, ale nie nagłej interwencji. Krwotok to krwawienie zagrażające życiu – bardzo duża ilość krwi w krótkim czasie, powodująca zawroty głowy, omdlenie, bladość i spadek ciśnienia.',
      ),
      EducationSection(
        heading: 'Przyczyny krwotoku',
        content:
            '• Poronienie lub ciąża pozamaciczna\n• Pęknięcie torbieli jajnika z krwawieniem\n• Mięśniaki podśluzówkowe\n• Rak endometrium lub szyjki macicy\n• Zaburzenia krzepnięcia\n• Powikłania po zabiegach ginekologicznych',
      ),
      EducationSection(
        heading: 'Objawy alarmowe – dzwoń 112',
        content:
            '• Przemoczenie podpaski/tamponu częściej niż co godzinę przez 2+ godziny\n• Wydalanie skrzepów większych niż 5 cm\n• Zawroty głowy, omdlenie, bladość\n• Silny ból brzucha towarzyszący krwawieniu\n• Krwawienie u kobiety po menopauzie',
      ),
      EducationSection(
        heading: 'Co robić przed przyjazdem karetki?',
        content:
            'Połóż się, unieś nogi powyżej poziomu serca. Nie przyjmuj ibuprofenu (rozrzedza krew). Możesz przyjąć paracetamol na ból. Miej przy sobie dokumenty i listę przyjmowanych leków. Nie jedź sama samochodem przy zawrotach głowy.',
      ),
    ],
  ),
];

class EducationScreen extends StatelessWidget {
  const EducationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Edukacja'),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: kTopics.length,
        itemBuilder: (context, index) {
          final topic = kTopics[index];
          return Container(
            margin: const EdgeInsets.only(bottom: 12),
            decoration: BoxDecoration(
              color: AppColors.cardBackground,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: topic.color.withOpacity(0.3),
                width: 1.5,
              ),
            ),
            child: ListTile(
              contentPadding:
                  const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              leading: Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: topic.color.withOpacity(0.12),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(topic.icon, color: topic.color, size: 22),
              ),
              title: Text(
                topic.title,
                style: const TextStyle(
                  color: AppColors.textPrimary,
                  fontWeight: FontWeight.w600,
                  fontSize: 15,
                ),
              ),
              subtitle: Padding(
                padding: const EdgeInsets.only(top: 4),
                child: Text(
                  topic.subtitle,
                  style: const TextStyle(
                    color: AppColors.textSecondary,
                    fontSize: 13,
                  ),
                ),
              ),
              trailing: Icon(
                Icons.chevron_right,
                color: topic.color,
              ),
              onTap: () => Navigator.push(
                context,
                PageRouteBuilder(
                  pageBuilder: (_, animation, __) =>
                      EducationDetailScreen(topic: topic),
                  transitionsBuilder: (_, animation, __, child) {
                    return FadeTransition(
                      opacity: CurvedAnimation(
                        parent: animation,
                        curve: Curves.easeIn,
                      ),
                      child: SlideTransition(
                        position: Tween<Offset>(
                          begin: const Offset(1, 0),
                          end: Offset.zero,
                        ).animate(CurvedAnimation(
                          parent: animation,
                          curve: Curves.easeOutCubic,
                        )),
                        child: child,
                      ),
                    );
                  },
                  transitionDuration: const Duration(milliseconds: 350),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

class EducationDetailScreen extends StatelessWidget {
  final EducationTopic topic;

  const EducationDetailScreen({super.key, required this.topic});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(topic.title),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: topic.sections.length,
        itemBuilder: (context, index) {
          final section = topic.sections[index];
          return Container(
            margin: const EdgeInsets.only(bottom: 16),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppColors.cardBackground,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: topic.color.withOpacity(0.15),
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      width: 4,
                      height: 18,
                      decoration: BoxDecoration(
                        color: topic.color,
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        section.heading,
                        style: TextStyle(
                          color: topic.color,
                          fontWeight: FontWeight.w700,
                          fontSize: 15,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Text(
                  section.content,
                  style: const TextStyle(
                    color: AppColors.textPrimary,
                    fontSize: 14,
                    height: 1.6,
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
