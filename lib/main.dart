import 'package:flutter/material.dart';

void main() {
  runApp(const DecAuraApp());
}

class DecAuraApp extends StatelessWidget {
  const DecAuraApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'DecAura Decor',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFFd4af37), // gold
          brightness: Brightness.dark,
        ),
        fontFamily: 'Roboto',
      ),
      home: const HomePage(),
    );
  }
}

/// Simple breakpoint helper (mobile / tablet / desktop) [web:2][web:5]
class Responsive {
  static bool isMobile(BuildContext context) =>
      MediaQuery.of(context).size.width < 700;

  static bool isTablet(BuildContext context) =>
      MediaQuery.of(context).size.width >= 700 &&
      MediaQuery.of(context).size.width < 1100;

  static bool isDesktop(BuildContext context) =>
      MediaQuery.of(context).size.width >= 1100;
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final isMobile = Responsive.isMobile(context);

    return Scaffold(
      backgroundColor: const Color(0xFF050608),
      body: SingleChildScrollView(
        child: Column(
          children: [
            _TopNavBar(),
            _HeroSection(),
            _AboutSection(),
            _ProductsSection(),
            _GallerySection(),
            _ContactSection(),
            const SizedBox(height: 24),
          ],
        ),
      ),
      drawer: isMobile ? const _MobileDrawer() : null,
    );
  }
}

class _TopNavBar extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final isMobile = Responsive.isMobile(context);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
      decoration: BoxDecoration(
        color: const Color(0xFF050608).withOpacity(0.95),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.45),
            blurRadius: 16,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Row(
        children: [
          // Logo + Brand
          Row(
            children: [
              Container(
                width: 36,
                height: 36,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: LinearGradient(
                    colors: [Color(0xFFd4af37), Color(0xFFf6e27a)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
                child: const Center(
                  child: Icon(Icons.chair_alt_rounded, color: Colors.black),
                ),
              ),
              const SizedBox(width: 10),
              const Text(
                'DecAura Decor',
                style: TextStyle(
                  fontSize: 20,
                  letterSpacing: 1.2,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const Spacer(),
          if (!isMobile)
            Row(
              mainAxisSize: MainAxisSize.min,
              children: const [
                _NavButton(label: 'About'),
                _NavButton(label: 'Products'),
                _NavButton(label: 'Gallery'),
                _NavButton(label: 'Contact'),
              ],
            )
          else
            Builder(
              builder: (context) {
                return IconButton(
                  icon: const Icon(Icons.menu_rounded),
                  onPressed: () => Scaffold.of(context).openDrawer(),
                );
              },
            ),
        ],
      ),
    );
  }
}

class _NavButton extends StatelessWidget {
  final String label;

  const _NavButton({required this.label});

  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: () {
        // Optional: add scroll-to-section logic using ScrollController or scrollable_positioned_list
      },
      child: Text(
        label,
        style: const TextStyle(fontWeight: FontWeight.w500, letterSpacing: 1.1),
      ),
    );
  }
}

class _MobileDrawer extends StatelessWidget {
  const _MobileDrawer();

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: const Color(0xFF101218),
      child: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: const [
            ListTile(title: Text('About')),
            ListTile(title: Text('Products')),
            ListTile(title: Text('Gallery')),
            ListTile(title: Text('Contact')),
          ],
        ),
      ),
    );
  }
}

class _HeroSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final isMobile = Responsive.isMobile(context);

    return Container(
      height: isMobile ? 520 : 620,
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 24 : 80,
        vertical: isMobile ? 32 : 40,
      ),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFF040406), Color(0xFF171924)],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Left text
          Expanded(
            flex: 3,
            child: Column(
              crossAxisAlignment: isMobile
                  ? CrossAxisAlignment.center
                  : CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'Metal Art\nThat Speaks Style',
                  textAlign: isMobile ? TextAlign.center : TextAlign.left,
                  style: TextStyle(
                    fontSize: isMobile ? 32 : width * 0.035,
                    fontWeight: FontWeight.w800,
                    height: 1.1,
                    letterSpacing: 1.5,
                  ),
                ),
                const SizedBox(height: 18),
                Text(
                  'Bold, minimal, timeless metal decor crafted to elevate\n'
                  'modern living spaces with strength and elegance.',
                  textAlign: isMobile ? TextAlign.center : TextAlign.left,
                  style: TextStyle(
                    fontSize: isMobile ? 14 : 16,
                    color: Colors.white.withOpacity(0.78),
                    height: 1.4,
                  ),
                ),
                const SizedBox(height: 26),
                Wrap(
                  spacing: 16,
                  runSpacing: 12,
                  children: [
                    FilledButton.icon(
                      onPressed: () {},
                      style: FilledButton.styleFrom(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 24,
                          vertical: 14,
                        ),
                        backgroundColor: const Color(0xFFd4af37),
                        foregroundColor: Colors.black,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(999),
                        ),
                      ),
                      icon: const Icon(Icons.grid_view_rounded),
                      label: const Text('View Collection'),
                    ),
                    OutlinedButton.icon(
                      onPressed: () {},
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 22,
                          vertical: 14,
                        ),
                        side: BorderSide(color: Colors.white.withOpacity(0.5)),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(999),
                        ),
                      ),
                      icon: const Icon(Icons.play_arrow_rounded),
                      label: const Text('Explore Gallery'),
                    ),
                  ],
                ),
                const SizedBox(height: 24),
                Wrap(
                  spacing: 18,
                  runSpacing: 8,
                  children: const [
                    _HeroChip(text: 'Handcrafted metal decor'),
                    _HeroChip(text: 'Indoor & outdoor ready'),
                    _HeroChip(text: 'Rust-resistant finishes'),
                  ],
                ),
              ],
            ),
          ),
          if (!isMobile) const SizedBox(width: 40),
          // Right mockup image / composition
          if (!isMobile) const Expanded(flex: 2, child: _HeroMockup()),
        ],
      ),
    );
  }
}

class _HeroChip extends StatelessWidget {
  final String text;
  const _HeroChip({required this.text});

  @override
  Widget build(BuildContext context) {
    return Chip(
      backgroundColor: Colors.white.withOpacity(0.06),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(999),
        side: BorderSide(color: Colors.white.withOpacity(0.12)),
      ),
      label: Text(text, style: const TextStyle(fontSize: 12)),
    );
  }
}

class _HeroMockup extends StatelessWidget {
  const _HeroMockup();

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.centerRight,
      child: Container(
        width: 360,
        height: 420,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(32),
          gradient: const LinearGradient(
            colors: [Color(0xFF1f222f), Color(0xFF101218)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.65),
              blurRadius: 30,
              offset: const Offset(0, 18),
            ),
          ],
        ),
        padding: const EdgeInsets.all(20),
        child: Stack(
          children: [
            Align(
              alignment: Alignment.topLeft,
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 8,
                ),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.05),
                  borderRadius: BorderRadius.circular(999),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: const [
                    Icon(
                      Icons.verified_rounded,
                      size: 16,
                      color: Color(0xFFd4af37),
                    ),
                    SizedBox(width: 6),
                    Text('DecAura Exclusive', style: TextStyle(fontSize: 11)),
                  ],
                ),
              ),
            ),
            Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(
                    Icons.home_outlined,
                    size: 96,
                    color: Color(0xFFd4af37),
                  ),
                  const SizedBox(height: 18),
                  Text(
                    'Where Metal\nMeets Elegance',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 20,
                      height: 1.3,
                      fontWeight: FontWeight.w700,
                      color: Colors.white.withOpacity(0.95),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'Planter stands, light frames,\nwall decor & shelves.',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 13,
                      color: Colors.white.withOpacity(0.7),
                    ),
                  ),
                ],
              ),
            ),
            Align(
              alignment: Alignment.bottomCenter,
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 10,
                ),
                decoration: BoxDecoration(
                  color: Colors.black.withOpacity(0.35),
                  borderRadius: BorderRadius.circular(999),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: const [
                    Icon(Icons.circle, size: 9, color: Colors.white24),
                    Icon(Icons.circle, size: 9, color: Colors.white24),
                    Icon(Icons.circle, size: 9, color: Colors.white),
                    Icon(Icons.circle, size: 9, color: Colors.white24),
                    Icon(Icons.circle, size: 9, color: Colors.white24),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _AboutSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final isMobile = Responsive.isMobile(context);

    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 24 : 80,
        vertical: 56,
      ),
      color: const Color(0xFF050608),
      child: Column(
        crossAxisAlignment: isMobile
            ? CrossAxisAlignment.center
            : CrossAxisAlignment.start,
        children: [
          _SectionHeading(
            eyebrow: 'About DecAura',
            title: 'Design Meets Metal.',
          ),
          const SizedBox(height: 18),
          Text(
            'DecAura crafts timeless metal home decor that balances design with durability, '
            'from elegant light frames and planter stands to intricate wall decor and refined shelves.',
            textAlign: isMobile ? TextAlign.center : TextAlign.left,
            style: TextStyle(
              fontSize: 15,
              height: 1.5,
              color: Colors.white.withOpacity(0.78),
            ),
          ),
          const SizedBox(height: 24),
          Wrap(
            spacing: 24,
            runSpacing: 16,
            children: const [
              _AboutPill(
                icon: Icons.construction_rounded,
                title: 'Handcrafted',
                text:
                    'Each piece is built with precision, strong welds, and fine detailing.',
              ),
              _AboutPill(
                icon: Icons.water_drop_rounded,
                title: 'Rust-Resistant',
                text:
                    'Powder-coated finishes designed for long life, indoors and outdoors.',
              ),
              _AboutPill(
                icon: Icons.chair_outlined,
                title: 'Modern Aesthetic',
                text:
                    'Bold, minimal silhouettes that complement contemporary spaces.',
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _SectionHeading extends StatelessWidget {
  final String eyebrow;
  final String title;

  const _SectionHeading({required this.eyebrow, required this.title});

  @override
  Widget build(BuildContext context) {
    final isMobile = Responsive.isMobile(context);
    return Column(
      crossAxisAlignment: isMobile
          ? CrossAxisAlignment.center
          : CrossAxisAlignment.start,
      children: [
        Text(
          eyebrow.toUpperCase(),
          style: TextStyle(
            fontSize: 11,
            letterSpacing: 3,
            color: const Color(0xFFd4af37).withOpacity(0.9),
          ),
        ),
        const SizedBox(height: 8),
        Text(
          title,
          textAlign: isMobile ? TextAlign.center : TextAlign.left,
          style: const TextStyle(
            fontSize: 26,
            fontWeight: FontWeight.w700,
            letterSpacing: 1.1,
          ),
        ),
      ],
    );
  }
}

class _AboutPill extends StatelessWidget {
  final IconData icon;
  final String title;
  final String text;

  const _AboutPill({
    required this.icon,
    required this.title,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 260,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 34,
            height: 34,
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.06),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, size: 18, color: const Color(0xFFd4af37)),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  text,
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.white.withOpacity(0.7),
                    height: 1.3,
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

/// PRODUCT DATA FROM YOUR CATALOG [file:1]
class DecAuraProduct {
  final String name;
  final String subtitle;
  final String details;
  final String category;
  final IconData icon;

  const DecAuraProduct({
    required this.name,
    required this.subtitle,
    required this.details,
    required this.category,
    required this.icon,
  });
}

const _products = <DecAuraProduct>[
  DecAuraProduct(
    name: 'Modern Metal Planter Stand',
    subtitle: 'Bold. Minimal. Timeless.',
    details:
        'High‑grade powder‑coated iron / mild steel. Ideal for indoor & outdoor plant décor with up to 20 kg capacity.',
    category: 'Metal Decor Essentials',
    icon: Icons.yard_rounded,
  ),
  DecAuraProduct(
    name: 'Metal Light Frames',
    subtitle: 'Illuminate with industrial charm.',
    details:
        'Sleek geometric frames, powder‑coated iron with customizable colors and multiple mounting options.',
    category: 'Lighting',
    icon: Icons.lightbulb_outline_rounded,
  ),
  DecAuraProduct(
    name: 'Metal Pot Stands',
    subtitle: 'Strength and grace for your greens.',
    details:
        'Mild steel with anti‑rust coating, up to 25 kg capacity, designed for indoor and outdoor themes.',
    category: 'Plant Styling',
    icon: Icons.local_florist_rounded,
  ),
  DecAuraProduct(
    name: 'Metal Wall Decor',
    subtitle: 'Walls that whisper art.',
    details:
        'Iron sheets and rods with metallic finishes, lightweight, durable and ready to hang.',
    category: 'Wall Art',
    icon: Icons.bubble_chart_rounded,
  ),
  DecAuraProduct(
    name: 'Metal Planter Hangers',
    subtitle: 'Hang your greens elegantly.',
    details:
        'Weather‑resistant powder‑coated metal with hooks designed for small to medium planters.',
    category: 'Hangers',
    icon: Icons.looks_rounded,
  ),
  DecAuraProduct(
    name: 'Metal Wall Shelf',
    subtitle: 'Shelf Aura.',
    details:
        'Powder‑coated mild steel with invisible brackets, perfect for layered, floating wall displays.',
    category: 'Metal Wall Decor',
    icon: Icons.shelves,
  ),
];

class _ProductsSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final isMobile = Responsive.isMobile(context);
    final width = MediaQuery.of(context).size.width;

    // Responsive grid column count using MediaQuery. [web:8][web:14]
    int crossAxisCount;
    if (width >= 1200) {
      crossAxisCount = 3;
    } else if (width >= 800) {
      crossAxisCount = 2;
    } else {
      crossAxisCount = 1;
    }

    return Container(
      width: double.infinity,
      color: const Color(0xFF0a0b10),
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 20 : 80,
        vertical: 56,
      ),
      child: Column(
        crossAxisAlignment: isMobile
            ? CrossAxisAlignment.center
            : CrossAxisAlignment.start,
        children: [
          _SectionHeading(eyebrow: 'Products', title: 'Metal Decor Collection'),
          const SizedBox(height: 10),
          Text(
            'From planter stands to wall shelves, discover sculpted designs for modern spaces.',
            textAlign: isMobile ? TextAlign.center : TextAlign.left,
            style: TextStyle(
              fontSize: 14,
              color: Colors.white.withOpacity(0.7),
            ),
          ),
          const SizedBox(height: 28),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: _products.length,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: crossAxisCount,
              childAspectRatio: isMobile ? 1.1 : 1.4,
              crossAxisSpacing: 24,
              mainAxisSpacing: 24,
            ),
            itemBuilder: (context, index) {
              final product = _products[index];
              return _ProductCard(product: product);
            },
          ),
        ],
      ),
    );
  }
}

class _ProductCard extends StatelessWidget {
  final DecAuraProduct product;
  const _ProductCard({required this.product});

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(24),
          gradient: const LinearGradient(
            colors: [Color(0xFF181a24), Color(0xFF101218)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          border: Border.all(color: Colors.white.withOpacity(0.08)),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.5),
              blurRadius: 22,
              offset: const Offset(0, 16),
            ),
          ],
        ),
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Top row
            Row(
              children: [
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: const LinearGradient(
                      colors: [Color(0xFFd4af37), Color(0xFFf6e27a)],
                    ),
                  ),
                  child: Icon(product.icon, size: 22, color: Colors.black87),
                ),
                const Spacer(),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.06),
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(
                        Icons.category_rounded,
                        size: 14,
                        color: Colors.white70,
                      ),
                      const SizedBox(width: 6),
                      Text(
                        product.category,
                        style: const TextStyle(fontSize: 11),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Text(
              product.name,
              style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 6),
            Text(
              product.subtitle,
              style: TextStyle(
                fontSize: 13,
                color: Colors.white.withOpacity(0.7),
              ),
            ),
            const SizedBox(height: 10),
            Text(
              product.details,
              style: TextStyle(
                fontSize: 12,
                color: Colors.white.withOpacity(0.7),
                height: 1.4,
              ),
            ),
            const Spacer(),
            const SizedBox(height: 10),
            Row(
              children: [
                TextButton.icon(
                  onPressed: () {},
                  style: TextButton.styleFrom(
                    foregroundColor: const Color(0xFFd4af37),
                  ),
                  icon: const Icon(Icons.visibility_rounded, size: 18),
                  label: const Text('View details'),
                ),
                const Spacer(),
                IconButton(
                  onPressed: () {},
                  icon: const Icon(
                    Icons.favorite_border_rounded,
                    size: 20,
                    color: Colors.white70,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _GallerySection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final isMobile = Responsive.isMobile(context);

    return Container(
      width: double.infinity,
      color: const Color(0xFF050608),
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 20 : 80,
        vertical: 56,
      ),
      child: Column(
        crossAxisAlignment: isMobile
            ? CrossAxisAlignment.center
            : CrossAxisAlignment.start,
        children: [
          _SectionHeading(eyebrow: 'Gallery', title: 'Styled Metal Spaces'),
          const SizedBox(height: 14),
          Text(
            'Imagine DecAura in your living room, balcony, office, or studio.',
            textAlign: isMobile ? TextAlign.center : TextAlign.left,
            style: TextStyle(
              fontSize: 14,
              color: Colors.white.withOpacity(0.7),
            ),
          ),
          const SizedBox(height: 28),
          Wrap(
            spacing: 18,
            runSpacing: 18,
            children: List.generate(
              6,
              (index) => Container(
                width: isMobile ? 150 : 200,
                height: isMobile ? 120 : 140,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(18),
                  gradient: const LinearGradient(
                    colors: [Color(0xFF1e202a), Color(0xFF101218)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  border: Border.all(color: Colors.white.withOpacity(0.06)),
                ),
                child: Stack(
                  children: [
                    Center(
                      child: Icon(
                        index.isEven
                            ? Icons.chair_alt_rounded
                            : Icons.yard_rounded,
                        size: 42,
                        color: Colors.white.withOpacity(0.22),
                      ),
                    ),
                    Align(
                      alignment: Alignment.bottomLeft,
                      child: Padding(
                        padding: const EdgeInsets.all(10),
                        child: Text(
                          'Scene ${index + 1}',
                          style: const TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ContactSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final isMobile = Responsive.isMobile(context);

    return Container(
      width: double.infinity,
      color: const Color(0xFF0a0b10),
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 20 : 80,
        vertical: 56,
      ),
      child: Column(
        crossAxisAlignment: isMobile
            ? CrossAxisAlignment.center
            : CrossAxisAlignment.start,
        children: [
          _SectionHeading(eyebrow: 'Contact', title: 'Let’s Design With Metal'),
          const SizedBox(height: 18),
          Wrap(
            spacing: 32,
            runSpacing: 24,
            crossAxisAlignment: WrapCrossAlignment.start,
            children: [
              SizedBox(
                width: isMobile ? double.infinity : 320,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Ready to style your space with DecAura pieces? '
                      'Reach out for catalog enquiries, custom sizes, or bulk orders.',
                      style: TextStyle(
                        fontSize: 14,
                        height: 1.5,
                        color: Colors.white.withOpacity(0.78),
                      ),
                    ),
                    const SizedBox(height: 18),
                    _ContactRow(
                      icon: Icons.call_rounded,
                      label:
                          '+91 89511 17776 · +91 97443 74494\n+91 95261 78879 · +91 94478 33070',
                    ),
                    const SizedBox(height: 12),
                    const _ContactRow(
                      icon: Icons.location_on_outlined,
                      label: 'Tuvvur, Malappuram, Kerala',
                    ),
                  ],
                ),
              ),
              SizedBox(
                width: isMobile ? double.infinity : 340,
                child: Column(
                  children: [
                    TextField(decoration: _contactDecoration('Name')),
                    const SizedBox(height: 10),
                    TextField(decoration: _contactDecoration('Email / Phone')),
                    const SizedBox(height: 10),
                    TextField(
                      maxLines: 4,
                      decoration: _contactDecoration('Message or requirement'),
                    ),
                    const SizedBox(height: 14),
                    Align(
                      alignment: Alignment.centerRight,
                      child: FilledButton(
                        onPressed: () {},
                        style: FilledButton.styleFrom(
                          backgroundColor: const Color(0xFFd4af37),
                          foregroundColor: Colors.black,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 22,
                            vertical: 12,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(999),
                          ),
                        ),
                        child: const Text('Send enquiry'),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          Divider(color: Colors.white.withOpacity(0.08)),
          const SizedBox(height: 12),
          Center(
            child: Text(
              '© ${DateTime.now().year} DecAura Decor · Metal Art for Modern Spaces',
              style: TextStyle(
                fontSize: 11,
                color: Colors.white.withOpacity(0.6),
              ),
            ),
          ),
        ],
      ),
    );
  }

  InputDecoration _contactDecoration(String label) {
    return InputDecoration(
      labelText: label,
      filled: true,
      fillColor: Colors.white.withOpacity(0.03),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: BorderSide(color: Colors.white.withOpacity(0.16)),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: BorderSide(color: Colors.white.withOpacity(0.16)),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: Color(0xFFd4af37)),
      ),
      labelStyle: TextStyle(fontSize: 13, color: Colors.white.withOpacity(0.7)),
    );
  }
}

class _ContactRow extends StatelessWidget {
  final IconData icon;
  final String label;
  const _ContactRow({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, size: 18, color: const Color(0xFFd4af37)),
        const SizedBox(width: 10),
        Expanded(
          child: Text(
            label,
            style: TextStyle(
              fontSize: 13,
              height: 1.4,
              color: Colors.white.withOpacity(0.78),
            ),
          ),
        ),
      ],
    );
  }
}
