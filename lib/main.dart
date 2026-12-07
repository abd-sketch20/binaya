import 'dart:ui';
import 'package:flutter/material.dart';

void main() {
  runApp(const BinayaApp());
}

class BinayaApp extends StatelessWidget {
  const BinayaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'بناية',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF0A0E14),
        colorScheme: const ColorScheme.dark(
          primary: Color(0xFFD98A3C),
          secondary: Color(0xFF4BA3C7),
          surface: Color(0xFF131922),
        ),
        fontFamily: 'sans-serif',
      ),
      home: const BinayaHomeShell(),
    );
  }
}

class GlassCard extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry padding;
  final double radius;
  final double blur;
  final Color tintColor;
  final Color borderColor;

  const GlassCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(14),
    this.radius = 20,
    this.blur = 14,
    this.tintColor = const Color(0x26FFFFFF),
    this.borderColor = const Color(0x33FFFFFF),
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(radius),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: blur, sigmaY: blur),
        child: Container(
          padding: padding,
          decoration: BoxDecoration(
            color: tintColor,
            borderRadius: BorderRadius.circular(radius),
            border: Border.all(color: borderColor, width: 1),
            boxShadow: const [
              BoxShadow(
                color: Color(0x40000000),
                blurRadius: 18,
                offset: Offset(0, 8),
              ),
            ],
          ),
          child: child,
        ),
      ),
    );
  }
}

class MaterialPhoto extends StatelessWidget {
  final String imageUrl;
  final String fallbackLabel;
  final double height;
  final double? width;

  const MaterialPhoto({
    super.key,
    required this.imageUrl,
    required this.fallbackLabel,
    this.height = 110,
    this.width,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(14),
      child: SizedBox(
        height: height,
        width: width ?? double.infinity,
        child: Image.network(
          imageUrl,
          fit: BoxFit.cover,
          loadingBuilder: (context, child, progress) {
            if (progress == null) return child;
            return Container(
              color: const Color(0xFF171F2B),
              alignment: Alignment.center,
              child: const SizedBox(
                width: 22,
                height: 22,
                child: CircularProgressIndicator(strokeWidth: 2),
              ),
            );
          },
          errorBuilder: (context, error, stackTrace) {
            return Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [Color(0xFF232C3B), Color(0xFF141A23)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              alignment: Alignment.center,
              padding: const EdgeInsets.all(8),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.photo_outlined, size: 22, color: Color(0xFFD98A3C)),
                  const SizedBox(height: 4),
                  Text(
                    fallbackLabel,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    textAlign: TextAlign.center,
                    style: const TextStyle(fontSize: 11, color: Colors.white70),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}

class BinayaHomeShell extends StatefulWidget {
  const BinayaHomeShell({super.key});

  @override
  State<BinayaHomeShell> createState() => _BinayaHomeShellState();
}

class _BinayaHomeShellState extends State<BinayaHomeShell> {
  String selectedDistrict = 'البصرة';
  String selectedCategory = 'الكل';
  String searchQuery = '';
  final Set<int> favorites = {0};

  final List<String> districts = ['البصرة', 'الزبير', 'العشار', 'المعقل'];

  final List> categories = [
    {
      'label': 'الكل',
      'image': 'https://images.unsplash.com/photo-1504307651254-35680f356dfd?auto=format&fit=crop&w=400&q=70',
    },
    {
      'label': 'الأسمنت',
      'image': 'https://images.unsplash.com/photo-1518709268805-4e9042af9f23?auto=format&fit=crop&w=400&q=70',
    },
    {
      'label': 'الحديد',
      'image': 'https://images.unsplash.com/photo-1565008447742-97f6f38c985c?auto=format&fit=crop&w=400&q=70',
    },
    {
      'label': 'الأبواب',
      'image': 'https://images.unsplash.com/photo-1506377295352-e3154d43ea9e?auto=format&fit=crop&w=400&q=70',
    },
  ];

  final List> products = [
    {
      'title': 'طابوق أحمر مثقب درجة أولى',
      'merchant': 'معمل الخليج',
      'district': 'البصرة',
      'unit': 'ألف طابوقة',
      'price': '185,000 د.ع',
      'category': 'الأسمنت',
      'phone': '0770 441 8820',
      'image': 'https://images.unsplash.com/photo-1590079084426-29b1c6d0d5a3?auto=format&fit=crop&w=800&q=75',
    },
    {
      'title': 'أسمنت عراقي ممتاز مقاوم',
      'merchant': 'الشركة الوطنية',
      'district': 'الزبير',
      'unit': 'كيس 50 كغم',
      'price': '',
      'category': 'الأسمنت',
      'phone': '0780 912 3340',
      'image': 'https://images.unsplash.com/photo-1589939705384-5185137a7f0f?auto=format&fit=crop&w=800&q=75',
    },
    {
      'title': 'حديد تسليح قياس 16 ملم',
      'merchant': 'مذخر الفيحاء',
      'district': 'العشار',
      'unit': 'طن واحد',
      'price': '920,000 د.ع',
      'category': 'الحديد',
      'phone': '0771 605 1192',
      'image': 'https://images.unsplash.com/photo-1517646287270-a5a9ca602e5c?auto=format&fit=crop&w=800&q=75',
    },
    {
      'title': 'أبواب خشبية ومعدنية خارجية',
      'merchant': 'ورشة الكرمة',
      'district': 'المعقل',
      'unit': 'للقطعة',
      'price': '',
      'category': 'الأبواب',
      'phone': '0782 204 7761',
      'image': 'https://images.unsplash.com/photo-1513694203232-719a280e022f?auto=format&fit=crop&w=800&q=75',
    },
  ];

  List> get filteredProducts {
    return products.where((item) {
      final matchesCat = selectedCategory == 'الكل' || item['category'] == selectedCategory;
      final q = searchQuery.trim().toLowerCase();
      final matchesSearch = q.isEmpty ||
          item['title'].toString().toLowerCase().contains(q) ||
          item['merchant'].toString().toLowerCase().contains(q) ||
          item['district'].toString().toLowerCase().contains(q);
      return matchesCat && matchesSearch;
    }).toList();
  }

  void _showContactSheet(Map<String, dynamic> item) {
    showModalBottomSheet(
      context: context,
      backgroundColor: const Color(0xFF121822),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (ctx) {
        final priceText = item['price'].toString().trim();
        return Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                item['title'].toString(),
                style: const TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 6),
              Text(
                '${item['merchant']} • ${item['district']} • ${item['unit']}',
                style: const TextStyle(color: Colors.white70, fontSize: 13),
              ),
              const SizedBox(height: 10),
              Text(
                priceText.isEmpty ? 'السعر: عند التواصل المباشر' : 'السعر المعلن: $priceText',
                style: const TextStyle(color: Color(0xFFE7A45B), fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: ElevatedButton.icon(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFFD98A3C),
                        foregroundColor: const Color(0xFF0A0E14),
                        padding: const EdgeInsets.symmetric(vertical: 12),
                      ),
                      onPressed: () {
                        Navigator.pop(ctx);
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text('جاري الاتصال بالرقم ${item['phone']}')),
                        );
                      },
                      icon: const Icon(Icons.call),
                      label: Text('اتصال (${item['phone']})'),
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final items = filteredProducts;

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        body: Container(
          decoration: const BoxDecoration(
            gradient: RadialGradient(
              center: Alignment(0.7, -0.7),
              radius: 1.3,
              colors: [
                Color(0xFF281D14),
                Color(0xFF0D131C),
                Color(0xFF080B10),
              ],
            ),
          ),
          child: SafeArea(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(16, 14, 16, 28),
              children: [
                GlassCard(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                  radius: 22,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'بناية',
                            style: TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFFE7A45B),
                            ),
                          ),
                          Text(
                            'مواد البناء في $selectedDistrict',
                            style: const TextStyle(fontSize: 12, color: Colors.white70),
                          ),
                        ],
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                        decoration: BoxDecoration(
                          color: const Color(0x29FFFFFF),
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(color: const Color(0x33FFFFFF)),
                        ),
                        child: Text(
                          '${items.length} عرض',
                          style: const TextStyle(fontSize: 12, color: Colors.white),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 14),
                GlassCard(
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 4),
                  radius: 18,
                  child: TextField(
                    onChanged: (val) => setState(() => searchQuery = val),
                    decoration: const InputDecoration(
                      hintText: 'ابحث عن طابوق، أسمنت، حديد، أو تاجر...',
                      border: InputBorder.none,
                      icon: Icon(Icons.search, color: Color(0xFFE7A45B)),
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                SizedBox(
                  height: 38,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    itemCount: districts.length,
                    separatorBuilder: (_, __) => const SizedBox(width: 8),
                    itemBuilder: (context, index) {
                      final d = districts[index];
                      final active = selectedDistrict == d;
                      return GestureDetector(
                        onTap: () => setState(() => selectedDistrict = d),
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 14),
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            color: active ? const Color(0x40D98A3C) : const Color(0x1CFFFFFF),
                            borderRadius: BorderRadius.circular(14),
                            border: Border.all(
                              color: active ? const Color(0xFFD98A3C) : const Color(0x29FFFFFF),
                            ),
                          ),
                          child: Text(
                            d,
                            style: TextStyle(
                              fontSize: 13,
                              fontWeight: active ? FontWeight.bold : FontWeight.normal,
                              color: active ? const Color(0xFFF3B774) : Colors.white70,
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
                const SizedBox(height: 16),
                GlassCard(
                  padding: const EdgeInsets.all(14),
                  radius: 24,
                  tintColor: const Color(0x22FFFFFF),
                  child: Row(
                    children: [
                      SizedBox(
                        width: 112,
                        child: MaterialPhoto(
                          imageUrl:
                              'https://images.unsplash.com/photo-1541888946425-d81bb19240f5?auto=format&fit=crop&w=600&q=75',
                          fallbackLabel: 'مواد البناء',
                          height: 104,
                        ),
                      ),
                      const SizedBox(width: 14),
                      const Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'توريد مباشر للمشاريع والمنازل',
                              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                            ),
                            SizedBox(height: 6),
                            Text(
                              'تصفح خامات حقيقية وتواصل مع الموردين مباشرة في البصرة وأقضيتها.',
                              style: TextStyle(fontSize: 12.5, color: Colors.white70, height: 1.4),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                SizedBox(
                  height: 98,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    itemCount: categories.length,
                    separatorBuilder: (_, __) => const SizedBox(width: 10),
                    itemBuilder: (context, index) {
                      final cat = categories[index];
                      final label = cat['label']!;
                      final selected = selectedCategory == label;
                      return GestureDetector(
                        onTap: () => setState(() => selectedCategory = label),
                        child: Container(
                          width: 106,
                          padding: const EdgeInsets.all(6),
                          decoration: BoxDecoration(
                            color: selected ? const Color(0x36D98A3C) : const Color(0x1CFFFFFF),
                            borderRadius: BorderRadius.circular(18),
                            border: Border.all(
                              color: selected ? const Color(0xFFD98A3C) : const Color(0x29FFFFFF),
                            ),
                          ),
                          child: Column(
                            children: [
                              Expanded(
                                child: MaterialPhoto(
                                  imageUrl: cat['image']!,
                                  fallbackLabel: label,
                                  height: 58,
                                ),
                              ),
                              const SizedBox(height: 6),
                              Text(
                                label,
                                style: TextStyle(
                                  fontSize: 12.5,
                                  fontWeight: selected ? FontWeight.bold : FontWeight.w500,
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
                const SizedBox(height: 18),
                ...List.generate(items.length, (index) {
                  final item = items[index];
                  final isFav = favorites.contains(index);
                  final price = item['price'].toString().trim();

                  return Padding(
                    padding: const EdgeInsets.only(bottom: 14),
                    child: GlassCard(
                      padding: const EdgeInsets.all(12),
                      radius: 22,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Stack(
                            children: [
                              MaterialPhoto(
                                imageUrl: item['image'].toString(),
                                fallbackLabel: item['title'].toString(),
                                height: 155,
                              ),
                              Positioned(
                                top: 10,
                                left: 10,
                                child: GestureDetector(
                                  onTap: () {
                                    setState(() {
                                      if (isFav) {
                                        favorites.remove(index);
                                      } else {
                                        favorites.add(index);
                                      }
                                    });
                                  },
                                  child: Container(
                                    padding: const EdgeInsets.all(8),
                                    decoration: BoxDecoration(
                                      color: const Color(0x880A0E14),
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    child: Icon(
                                      isFav ? Icons.favorite : Icons.favorite_border,
                                      size: 18,
                                      color: isFav ? const Color(0xFFE7A45B) : Colors.white,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 10),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Expanded(
                                child: Text(
                                  item['title'].toString(),
                                  style: const TextStyle(fontSize: 15.5, fontWeight: FontWeight.bold),
                                ),
                              ),
                              const SizedBox(width: 8),
                              Text(
                                price.isEmpty ? 'حسب الاتفاق' : price,
                                style: const TextStyle(
                                  fontSize: 13.5,
                                  fontWeight: FontWeight.bold,
                                  color: Color(0xFFE7A45B),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 4),
                          Text(
                            '${item['merchant']} • ${item['district']} • ${item['unit']}',
                            style: const TextStyle(fontSize: 12.5, color: Colors.white70),
                          ),
                          const SizedBox(height: 12),
                          SizedBox(
                            width: double.infinity,
                            child: ElevatedButton.icon(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: const Color(0x33D98A3C),
                                foregroundColor: const Color(0xFFF3B774),
                                elevation: 0,
                                side: const BorderSide(color: Color(0x66D98A3C)),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(14),
                                ),
                                padding: const EdgeInsets.symmetric(vertical: 10),
                              ),
                              onPressed: () => _showContactSheet(item),
                              icon: const Icon(Icons.phone_in_talk, size: 18),
                              label: const Text('اتصال مباشر'),
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                }),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
