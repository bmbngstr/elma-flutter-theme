// Halaman contoh untuk mengecek tema. Tidak perlu ikut dirilis.
// Jalankan:  flutter run -t lib/contoh_komponen.dart

import 'package:flutter/material.dart';

import 'theme/app_theme.dart';
import 'widgets/elma_widgets.dart';

void main() => runApp(const ContohApp());

class ContohApp extends StatelessWidget {
  const ContohApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Contoh komponen ELMA',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      home: const ContohPage(),
    );
  }
}

class ContohPage extends StatefulWidget {
  const ContohPage({super.key});

  @override
  State<ContohPage> createState() => _ContohPageState();
}

class _ContohPageState extends State<ContohPage> {
  int _tab = 0;
  int _filter = 0;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    const gap = SizedBox(height: ElmaSpacing.md);
    const filters = ['Semua', 'Kecemasan', 'Depresi', 'Stres'];

    return Scaffold(
      bottomNavigationBar: ElmaBottomNav(
        currentIndex: _tab,
        onChanged: (index) => setState(() => _tab = index),
      ),
      body: ElmaBackground(
        child: SafeArea(
          bottom: false,
          child: ListView(
            padding: const EdgeInsets.all(ElmaSpacing.lg),
            children: [
              const ElmaTopBar(title: 'Contoh komponen', subtitle: 'Tema ELMA soft 3D'),
              gap,
              ElmaHeroCard(
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const ElmaTag('Perlu perhatian', kind: ElmaTagKind.highlight),
                          const SizedBox(height: 8),
                          Text('Depresi sedang', style: text.headlineMedium?.copyWith(color: Colors.white)),
                          Text(
                            'Cemas dan stres juga terindikasi',
                            style: text.bodySmall?.copyWith(color: ElmaColors.onGreenSecondary),
                          ),
                        ],
                      ),
                    ),
                    const ElmaMascot(),
                  ],
                ),
              ),
              gap,
              const Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(child: ElmaScoreCard(label: 'Kecemasan', score: 7, indicated: true)),
                  SizedBox(width: 10),
                  Expanded(child: ElmaScoreCard(label: 'Stres', score: 3, indicated: false)),
                ],
              ),
              gap,
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  for (final (index, label) in filters.indexed)
                    ElmaFilterChip(
                      label: label,
                      selected: _filter == index,
                      onTap: () => setState(() => _filter = index),
                    ),
                ],
              ),
              gap,
              ElmaCard(
                onTap: () {},
                child: Row(
                  children: [
                    const ElmaIconTile(Icons.menu_book_rounded, tint: ElmaTint.yellow),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Pustaka EduMental', style: text.titleMedium),
                          Text('Artikel pilihan psikolog', style: text.bodySmall),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              gap,
              const ElmaCard(
                child: ElmaTextField(label: 'Email', hint: 'nama@email.com', icon: Icons.mail_outline_rounded),
              ),
              gap,
              ElmaButton(label: 'Mulai skrining', onPressed: () {}),
              gap,
              Row(
                children: [
                  Expanded(
                    child: ElmaButton(label: 'Tidak', kind: ElmaButtonKind.white, onPressed: () {}),
                  ),
                  const SizedBox(width: 12),
                  Expanded(child: ElmaButton(label: 'Ya', onPressed: () {})),
                ],
              ),
              gap,
              ElmaButton(label: 'Ngobrol dengan ELMA', kind: ElmaButtonKind.soft, onPressed: () {}),
              gap,
              ElmaButton(
                label: 'Telepon 119 ext 8',
                kind: ElmaButtonKind.crisis,
                icon: Icons.phone_in_talk_rounded,
                onPressed: () {},
              ),
              gap,
              const ElmaButton(label: 'Tombol nonaktif', onPressed: null),
              gap,
              ElmaCrisisBanner(onTap: () {}),
            ],
          ),
        ),
      ),
    );
  }
}
