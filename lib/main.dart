import 'package:material_ui/material_ui.dart';

void main() => runApp(const MyApp());

// Màu theo Figma (Tailwind slate)
const kBg = Color(0xFFF8FAFC);
const kDark = Color(0xFF0F172A);
const kGray = Color(0xFF64748B);
const kText = Color(0xFF334155);
const kBorder = Color(0xFFE2E8F0);
const kLight = Color(0xFFF1F5F9);

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: ProfilePage(),
    );
  }
}

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFE5E5E5), // nền canvas ngoài khung
      body: SafeArea(
        child: SingleChildScrollView(
          child: Center(
            child: Container(
              // Khung 390 x 1186: 48 + 969 (các phần) + 6*20 (khoảng cách) + 49
              width: 390,
              color: kBg,
              padding: const EdgeInsets.fromLTRB(24, 48, 24, 49),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  _TopBar(),
                  SizedBox(height: 20),
                  _ProfileHeader(),
                  SizedBox(height: 20),
                  _StatsCard(),
                  SizedBox(height: 20),
                  _AboutMe(),
                  SizedBox(height: 20),
                  _Skills(),
                  SizedBox(height: 20),
                  _FeaturedProjects(),
                  SizedBox(height: 20),
                  _ContactCard(),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// ---------- 1. TopBar: 342 x 48 ----------
class _TopBar extends StatelessWidget {
  const _TopBar();

  @override
  Widget build(BuildContext context) {
    return const SizedBox(
      height: 48,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          _SquareButton(icon: Icons.arrow_back_ios_new),
          Text(
            'Profile',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: kDark,
            ),
          ),
          _SquareButton(icon: Icons.share),
        ],
      ),
    );
  }
}

class _SquareButton extends StatelessWidget {
  const _SquareButton({required this.icon});
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 48,
      height: 48,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: kBorder),
      ),
      child: Icon(icon, size: 20, color: kDark),
    );
  }
}

// ---------- 2. Profile Header: 342 x 241 ----------
class _ProfileHeader extends StatelessWidget {
  const _ProfileHeader();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: Column(
        children: [
          // Avatar 140x140, ảnh 128x128, badge 32x32 (icon 16)
          SizedBox(
            width: 140,
            height: 140,
            child: Stack(
              children: [
                Container(
                  padding: const EdgeInsets.all(3),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.white,
                    border: Border.all(color: kBorder, width: 3),
                  ),
                  child: const CircleAvatar(
                    radius: 64,
                    backgroundImage: AssetImage('assets/images/avatar.png'),
                  ),
                ),
                Positioned(
                  right: 4,
                  bottom: 4,
                  child: Container(
                    width: 32,
                    height: 32,
                    decoration: BoxDecoration(
                      color: const Color(0xFF0284C7),
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.white, width: 2),
                    ),
                    child: const Icon(
                      Icons.check,
                      size: 16,
                      color: Colors.white,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          const Text(
            'Alex Rivers',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: kDark,
              height: 29 / 24,
            ),
          ),
          const SizedBox(height: 4),
          const Text(
            'Lead Mobile Engineer',
            style: TextStyle(fontSize: 15, color: kGray, height: 18 / 15),
          ),
          const SizedBox(height: 8),
          // Chip địa điểm 134 x 30, icon 14
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
            decoration: BoxDecoration(
              color: kLight,
              borderRadius: BorderRadius.circular(999),
              border: Border.all(color: kBorder),
            ),
            child: const Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.location_on, size: 14, color: kText),
                SizedBox(width: 8),
                Text(
                  'Tokyo, Japan',
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: kText,
                    height: 16 / 13,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ---------- 3. Stats: 3 cột 99.33 x 43, divider 1 x 28 ----------
class _StatsCard extends StatelessWidget {
  const _StatsCard();

  @override
  Widget build(BuildContext context) {
    Widget divider() => Container(width: 1, height: 28, color: kBorder);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
      decoration: _cardDecoration(20),
      child: Row(
        children: [
          const _Stat('148', 'Projects'),
          divider(),
          const _Stat('9 Yrs', 'Experience'),
          divider(),
          const _Stat('4.9', 'Rating'),
        ],
      ),
    );
  }
}

class _Stat extends StatelessWidget {
  const _Stat(this.value, this.label);
  final String value, label;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        children: [
          Text(
            value,
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: kDark,
              height: 24 / 20,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: const TextStyle(fontSize: 13, color: kGray, height: 15 / 13),
          ),
        ],
      ),
    );
  }
}

// ---------- Tiêu đề section: 18 bold, cao 21 ----------
class _SectionTitle extends StatelessWidget {
  const _SectionTitle(this.text);
  final String text;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: const TextStyle(
        fontSize: 18,
        fontWeight: FontWeight.bold,
        color: kDark,
        height: 21 / 18,
      ),
    );
  }
}

// ---------- 4. About Me: 342 x 113 ----------
class _AboutMe extends StatelessWidget {
  const _AboutMe();

  @override
  Widget build(BuildContext context) {
    return const Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _SectionTitle('About Me'),
        SizedBox(height: 8),
        Text(
          'Passionate Lead Mobile Engineer specialized in Flutter, Dart, and '
          'building high-performance cross-platform applications. Focused on '
          'elegant architecture, intuitive UX, and design systems.',
          style: TextStyle(fontSize: 14, color: Color(0xFF475569), height: 1.5),
        ),
      ],
    );
  }
}

// ---------- 5. Skills: 342 x 105, chip cao 32, cách nhau 10 / 8 ----------
class _Skills extends StatelessWidget {
  const _Skills();

  @override
  Widget build(BuildContext context) {
    return const Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _SectionTitle('Skills & Expertise'),
        SizedBox(height: 12),
        Wrap(
          spacing: 10,
          runSpacing: 8,
          children: [
            _SkillChip(
              Icons.flutter_dash,
              'Flutter',
              Color(0xFFE0F2FE),
              Color(0xFF0369A1),
            ),
            _SkillChip(
              Icons.code,
              'Dart',
              Color(0xFFDCFCE7),
              Color(0xFF15803D),
            ),
            _SkillChip(
              Icons.layers,
              'Clean Arch',
              Color(0xFFFFE4E6),
              Color(0xFFBE123C),
            ),
            _SkillChip(
              Icons.design_services,
              'UI/UX',
              Color(0xFFF3E8FF),
              Color(0xFF7E22CE),
            ),
            _SkillChip(
              Icons.local_fire_department,
              'Firebase',
              Color(0xFFFEF3C7),
              Color(0xFFB45309),
            ),
          ],
        ),
      ],
    );
  }
}

class _SkillChip extends StatelessWidget {
  const _SkillChip(this.icon, this.label, this.bg, this.fg);
  final IconData icon;
  final String label;
  final Color bg, fg;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 32,
      padding: const EdgeInsets.symmetric(horizontal: 14),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 16, color: fg),
          const SizedBox(width: 6),
          Text(
            label,
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: fg,
              height: 16 / 13,
            ),
          ),
        ],
      ),
    );
  }
}

// ---------- 6. Featured Projects: 342 x 185, card 165 x 145 ----------
class _FeaturedProjects extends StatelessWidget {
  const _FeaturedProjects();

  @override
  Widget build(BuildContext context) {
    return const Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _SectionTitle('Featured Projects'),
        SizedBox(height: 19),
        Row(
          children: [
            Expanded(
              child: _ProjectCard(
                'assets/images/eshop.png',
                'E-Shop Flutter',
                'Mobile App • 2026',
              ),
            ),
            SizedBox(width: 12),
            Expanded(
              child: _ProjectCard(
                'assets/images/crypto.png',
                'Crypto Vault',
                'Finance • Clean Arch',
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _ProjectCard extends StatelessWidget {
  const _ProjectCard(this.image, this.title, this.subtitle);
  final String image, title, subtitle;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 145,
      clipBehavior: Clip.antiAlias,
      decoration: _cardDecoration(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Image.asset(
              image,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),
          // Vùng text 163 x 58, text 143 x 16
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: kDark,
                    height: 16 / 14,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  subtitle,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 13,
                    color: kGray,
                    height: 16 / 13,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ---------- 7. Contact: 342 x 192, mỗi dòng 340 x 62 ----------
class _ContactCard extends StatelessWidget {
  const _ContactCard();

  @override
  Widget build(BuildContext context) {
    const line = Divider(height: 1, thickness: 1, color: kLight);
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 1),
      decoration: _cardDecoration(20),
      child: const Column(
        children: [
          _ContactRow(Icons.alternate_email, 'Contact Information', bold: true),
          line,
          _ContactRow(Icons.email, 'alex.rivers@email.com'),
          line,
          _ContactRow(Icons.phone, '+81 (90) 1234-5678'),
        ],
      ),
    );
  }
}

class _ContactRow extends StatelessWidget {
  const _ContactRow(this.icon, this.text, {this.bold = false});
  final IconData icon;
  final String text;
  final bool bold;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 62,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Row(
          children: [
            // Icon box 34 x 34, icon 20
            Container(
              width: 34,
              height: 34,
              decoration: BoxDecoration(
                color: kLight,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(icon, size: 20, color: const Color(0xFF475569)),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Text(
                text,
                style: TextStyle(
                  fontSize: 14,
                  height: 17 / 14,
                  fontWeight: bold ? FontWeight.bold : FontWeight.normal,
                  color: bold ? kDark : kText,
                ),
              ),
            ),
            const SizedBox(
              width: 20,
              height: 20,
              child: Icon(Icons.chevron_right, size: 20, color: kGray),
            ),
          ],
        ),
      ),
    );
  }
}

BoxDecoration _cardDecoration(double radius) => BoxDecoration(
  color: Colors.white,
  borderRadius: BorderRadius.circular(radius),
  border: Border.all(color: kLight),
  boxShadow: const [
    BoxShadow(color: Color(0x0D0F172A), blurRadius: 12, offset: Offset(0, 4)),
  ],
);
