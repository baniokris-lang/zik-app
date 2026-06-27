import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../theme/app_theme.dart';

class _ContactPerson {
  final String name;
  final String location;
  final List<String> addresses;
  final String phone;
  final String email;
  final String booksyUrl;

  const _ContactPerson({
    required this.name,
    required this.location,
    required this.addresses,
    required this.phone,
    required this.email,
    required this.booksyUrl,
  });
}

class ContactScreen extends StatelessWidget {
  const ContactScreen({super.key});

  static const _websiteUrl = 'https://centrumfeedbacku.pl/fundacja/';
  static const _facebookUrl =
      'https://www.facebook.com/profile.php?id=61576654861790';
  static const _foundationEmail = 'kontakt@centrumfeedbacku.pl';

  static const _contacts = [
    _ContactPerson(
      name: 'Alina Chodzicka',
      location: 'Wrocław · Neurofeedback/Biofeedback, Coaching, Szkolenia',
      addresses: [
        'ul. Spiżowa 6, 53-442 Wrocław',
        'ul. Wileńska 22, 56-400 Oleśnica',
      ],
      phone: '+48 501 204 252',
      email: 'wroclaw@centrumfeedbacku.pl',
      booksyUrl:
          'https://booksy.com/pl-pl/342924_biofeedback-centrum_psychoterapia_13750_wroclaw?do=invite&utm_medium=profile_share_from_profile',
    ),
    _ContactPerson(
      name: 'Beata Klemczak',
      location: 'Bydgoszcz · Neurofeedback/Biofeedback, Coaching, Szkolenia',
      addresses: ['ul. Słoneczna 3, 86-021 Żołędowo'],
      phone: '+48 600 918 560',
      email: 'bydgoszcz@centrumfeedbacku.pl',
      booksyUrl:
          'https://booksy.com/pl-pl/342923_centrum-feedbacku_psychoterapia_22779_maksymilianowo?do=invite&utm_medium=profile_share_from_profile',
    ),
  ];

  Future<void> _openUrl(String url) async {
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  Future<void> _callPhone(String phone) async {
    final uri = Uri.parse('tel:${phone.replaceAll(' ', '')}');
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
    }
  }

  Future<void> _sendEmail(String email) async {
    final uri = Uri.parse('mailto:$email');
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Kontakt z fundacją'),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.fromLTRB(
          16,
          16,
          16,
          15 + MediaQuery.paddingOf(context).bottom,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _foundationHeader(),
            const SizedBox(height: 20),
            _sectionTitle('Strona internetowa'),
            const SizedBox(height: 8),
            _linkTile(
              icon: Icons.language,
              label: 'centrumfeedbacku.pl/fundacja',
              onTap: () => _openUrl(_websiteUrl),
            ),
            const SizedBox(height: 20),
            _sectionTitle('Media społecznościowe'),
            const SizedBox(height: 8),
            Row(
              children: [
                _socialButton(
                  icon: Icons.facebook,
                  label: 'Facebook',
                  onTap: () => _openUrl(_facebookUrl),
                ),
                const SizedBox(width: 12),
                _socialButton(
                  icon: Icons.email_outlined,
                  label: 'E-mail',
                  onTap: () => _sendEmail(_foundationEmail),
                ),
              ],
            ),
            const SizedBox(height: 24),
            _sectionTitle('Nasze gabinety'),
            const SizedBox(height: 12),
            ..._contacts.asMap().entries.map(
              (entry) => _contactCard(
                entry.value,
                isLast: entry.key == _contacts.length - 1,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _foundationHeader() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [AppColors.primary, AppColors.primaryLight],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(Icons.favorite, color: Colors.white),
              ),
              const SizedBox(width: 14),
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Fundacja Centrum Feedbacku',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 4),
                    Text(
                      'ZIK – Zdrowie Intymne Kobiet',
                      style: TextStyle(
                        color: Colors.white70,
                        fontSize: 13,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          const Text(
            'Skontaktuj się z nami – chętnie odpowiemy na pytania i pomożemy znaleźć najlepszą formę wsparcia.',
            style: TextStyle(
              color: Colors.white70,
              fontSize: 14,
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }

  Widget _sectionTitle(String title) {
    return Text(
      title,
      style: const TextStyle(
        color: AppColors.textPrimary,
        fontSize: 16,
        fontWeight: FontWeight.bold,
      ),
    );
  }

  Widget _linkTile({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
  }) {
    return Material(
      color: AppColors.cardBackground,
      borderRadius: BorderRadius.circular(14),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(14),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          child: Row(
            children: [
              Icon(icon, color: AppColors.primary, size: 22),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  label,
                  style: const TextStyle(
                    color: AppColors.primary,
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              const Icon(
                Icons.open_in_new,
                color: AppColors.textSecondary,
                size: 18,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _socialButton({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
  }) {
    return Expanded(
      child: Material(
        color: AppColors.cardBackground,
        borderRadius: BorderRadius.circular(14),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(14),
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 16),
            child: Column(
              children: [
                Icon(icon, color: AppColors.primary, size: 28),
                const SizedBox(height: 6),
                Text(
                  label,
                  style: const TextStyle(
                    color: AppColors.textPrimary,
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _contactCard(_ContactPerson person, {required bool isLast}) {
    return Container(
      width: double.infinity,
      margin: EdgeInsets.only(bottom: isLast ? 0 : 14),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            person.name,
            style: const TextStyle(
              color: AppColors.textPrimary,
              fontSize: 17,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            person.location,
            style: const TextStyle(
              color: AppColors.textSecondary,
              fontSize: 13,
              height: 1.4,
            ),
          ),
          const SizedBox(height: 14),
          ...person.addresses.map(
            (address) => Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Icon(
                    Icons.location_on_outlined,
                    color: AppColors.primary,
                    size: 20,
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      address,
                      style: const TextStyle(
                        color: AppColors.textPrimary,
                        fontSize: 14,
                        height: 1.4,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 4),
          _contactAction(
            icon: Icons.phone_outlined,
            label: person.phone,
            onTap: () => _callPhone(person.phone),
          ),
          const SizedBox(height: 8),
          _contactAction(
            icon: Icons.email_outlined,
            label: person.email,
            onTap: () => _sendEmail(person.email),
          ),
          const SizedBox(height: 14),
          SizedBox(
            width: double.infinity,
            height: 46,
            child: OutlinedButton.icon(
              onPressed: () => _openUrl(person.booksyUrl),
              icon: const Icon(Icons.calendar_month, size: 18),
              label: const Text('Umów wizytę na Booksy'),
              style: OutlinedButton.styleFrom(
                foregroundColor: AppColors.primary,
                side: const BorderSide(color: AppColors.primary),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _contactAction({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 2),
        child: Row(
          children: [
            Icon(icon, color: AppColors.primary, size: 20),
            const SizedBox(width: 8),
            Text(
              label,
              style: const TextStyle(
                color: AppColors.primary,
                fontSize: 14,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
