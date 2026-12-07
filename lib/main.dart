import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

void main() {
  SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
    statusBarColor: Colors.transparent,
    statusBarIconBrightness: Brightness.light,
  ));
  runApp(const BinayaApp());
}

class BinayaTheme {
  static const bgDeep = Color(0xFF0E121A);
  static const bgSlate = Color(0xFF151B26);
  static const glassCard = Color(0xCC1B2230);
  static const glassTile = Color(0xB31E2636);
  static const amber = Color(0xFFF59E0B);
  static const amberBright = Color(0xFFFBBF24);
  static const amberSoft = Color(0x2EF59E0B);
  static const cyanBlueprint = Color(0xFF38BDF8);
  static const teal = Color(0xFF14B8A6);
  static const copper = Color(0xFFF97316);
  static const darkInk = Color(0xFF0D1017);
  static const textPrimary = Color(0xFFF8FAFC);
  static const textSecondary = Color(0xFF94A3B8);
  static const borderGlass = Color(0x33F59E0B);
  static const borderSubtle = Color(0x22FFFFFF);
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
        scaffoldBackgroundColor: BinayaTheme.bgDeep,
        colorScheme: const ColorScheme.dark(
          primary: BinayaTheme.amber,
          secondary: BinayaTheme.teal,
          surface: BinayaTheme.glassCard,
        ),
        useMaterial3: true,
      ),
      builder: (context, child) => Directionality(
        textDirection: TextDirection.rtl,
        child: child ?? const SizedBox.shrink(),
      ),
      home: const BinayaAuthScreen(),
    );
  }
}

class GlassPanel extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry? padding;
  final BorderRadius borderRadius;
  final Color color;
  final Color borderColor;
  final double blurSigma;

  const GlassPanel({
    super.key,
    required this.child,
    this.padding,
    this.borderRadius = const BorderRadius.all(Radius.circular(20)),
    this.color = BinayaTheme.glassCard,
    this.borderColor = BinayaTheme.borderGlass,
    this.blurSigma = 12,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: borderRadius,
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: blurSigma, sigmaY: blurSigma),
        child: Container(
          padding: padding,
          decoration: BoxDecoration(
            color: color,
            borderRadius: borderRadius,
            border: Border.all(color: borderColor, width: 1.1),
          ),
          child: child,
        ),
      ),
    );
  }
}

class BinayaAuthScreen extends StatefulWidget {
  const BinayaAuthScreen({super.key});

  @override
  State<BinayaAuthScreen> createState() => _BinayaAuthScreenState();
}

class _BinayaAuthScreenState extends State<BinayaAuthScreen> {
  String selectedRole = 'مشتري / صاحب بناء';
  final phoneCtrl = TextEditingController();

  @override
  void dispose() {
    phoneCtrl.dispose();
    super.dispose();
  }

  void _openApp({String? via}) {
    final p = phoneCtrl.text.trim();
    final info = via ?? (p.isEmpty ? '0770 123 4567' : p);
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => BinayaHomeShell(roleLabel: selectedRole, accountInfo: info),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isBuyer = selectedRole == 'مشتري / صاحب بناء';
    return Scaffold(
      backgroundColor: BinayaTheme.bgDeep,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(22),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 18),
              Center(
                child: Container(
                  width: 88,
                  height: 88,
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [BinayaTheme.amberBright, BinayaTheme.amber],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(24),
                    boxShadow: [
                      BoxShadow(
                        color: BinayaTheme.amber.withValues(alpha: 0.3),
                        blurRadius: 24,
                        offset: const Offset(0, 8),
                      ),
                    ],
                  ),
                  child: const Icon(Icons.apartment_rounded, size: 46, color: BinayaTheme.darkInk),
                ),
              ),
              const SizedBox(height: 16),
              const Text(
                'بناية',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 34,
                  fontWeight: FontWeight.w900,
                  color: BinayaTheme.amber,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'السوق الإنشائي الأول لربط المشاريع والمقاولين\nبأفضل مذاخر وموردي مواد البناء في البصرة والعراق',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 14, height: 1.5, color: BinayaTheme.textSecondary),
              ),
              const SizedBox(height: 24),
              Row(
                children: [
                  Expanded(
                    child: GestureDetector(
                      onTap: () => setState(() => selectedRole = 'مشتري / صاحب بناء'),
                      child: GlassPanel(
                        padding: const EdgeInsets.all(14),
                        borderRadius: BorderRadius.circular(18),
                        color: isBuyer ? BinayaTheme.amberSoft : BinayaTheme.glassTile,
                        borderColor: isBuyer ? BinayaTheme.amber : BinayaTheme.borderSubtle,
                        child: Column(
                          children: [
                            Icon(
                              Icons.engineering_rounded,
                              color: isBuyer ? BinayaTheme.amber : Colors.white70,
                              size: 28,
                            ),
                            const SizedBox(height: 8),
                            Text(
                              'مشتري / صاحب بناء',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w800,
                                color: isBuyer ? BinayaTheme.amber : Colors.white,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: GestureDetector(
                      onTap: () => setState(() => selectedRole = 'تاجر / مذخر مواد'),
                      child: GlassPanel(
                        padding: const EdgeInsets.all(14),
                        borderRadius: BorderRadius.circular(18),
                        color: !isBuyer ? BinayaTheme.amberSoft : BinayaTheme.glassTile,
                        borderColor: !isBuyer ? BinayaTheme.amber : BinayaTheme.borderSubtle,
                        child: Column(
                          children: [
                            Icon(
                              Icons.storefront_rounded,
                              color: !isBuyer ? BinayaTheme.amber : Colors.white70,
                              size: 28,
                            ),
                            const SizedBox(height: 8),
                            Text(
                              'تاجر / مذخر مواد',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w800,
                                color: !isBuyer ? BinayaTheme.amber : Colors.white,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              GlassPanel(
                padding: const EdgeInsets.all(18),
                borderRadius: BorderRadius.circular(22),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    SizedBox(
                      height: 52,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.white,
                          foregroundColor: BinayaTheme.darkInk,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                        ),
                        onPressed: () => _openApp(via: 'Google'),
                        child: const Text(
                          'G   الدخول السريع باستخدام Google',
                          style: TextStyle(fontSize: 15, fontWeight: FontWeight.w800),
                        ),
                      ),
                    ),
                    const SizedBox(height: 14),
                    Container(
                      height: 52,
                      padding: const EdgeInsets.symmetric(horizontal: 14),
                      decoration: BoxDecoration(
                        color: BinayaTheme.bgDeep.withValues(alpha: 0.75),
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(color: BinayaTheme.amber.withValues(alpha: 0.45)),
                      ),
                      child: Row(
                        children: [
                          const Text(
                            '964+',
                            style: TextStyle(
                              color: BinayaTheme.amber,
                              fontWeight: FontWeight.w900,
                              fontSize: 15,
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: TextField(
                              controller: phoneCtrl,
                              keyboardType: TextInputType.phone,
                              style: const TextStyle(color: Colors.white),
                              decoration: const InputDecoration(
                                hintText: '0770 123 4567',
                                hintStyle: TextStyle(color: Colors.white30),
                                border: InputBorder.none,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 14),
                    SizedBox(
                      height: 52,
                      child: FilledButton(
                        style: FilledButton.styleFrom(
                          backgroundColor: BinayaTheme.amber,
                          foregroundColor: BinayaTheme.darkInk,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                        ),
                        onPressed: () => _openApp(),
                        child: const Text(
                          'دخول إلى السوق الإنشائي ←',
                          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w900),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class BinayaHomeShell extends StatefulWidget {
  final String roleLabel;
  final String accountInfo;

  const BinayaHomeShell({
    super.key,
    required this.roleLabel,
    required this.accountInfo,
  });

  @override
  State<BinayaHomeShell> createState() => _BinayaHomeShellState();
}

class _BinayaHomeShellState extends State<BinayaHomeShell> {
  int navIndex = 0;
  String selectedCat = 'الكل';
  String selectedDistrict = 'البصرة';
  String query = '';
  final searchCtrl = TextEditingController();
  final Set<int> favorites = {0};

  final districts = ['البصرة', 'الزبير', 'العشار', 'المعقل'];

  final categories = [
    {'label': 'الكل', 'icon': Icons.grid_view_rounded},
    {'label': 'الأسمنت', 'icon': Icons.inventory_2_rounded},
    {'label': 'الحديد', 'icon': Icons.construction_rounded},
    {'label': 'الأبواب', 'icon': Icons.door_front_door_rounded},
  ];

final List<Map<String, dynamic>> products = [
    {
      'title': 'طابوق أحمر مثقب درجة أولى',
      'merchant': 'معمل الخليج',
      'district': 'البصرة',
      'unit': 'ألف طابوقة',
      'price': '185,000 د.ع',
      'badge': 'متاح',
      'badgeColor': BinayaTheme.copper,
      'category': 'الأسمنت',
      'phone': '0770 441 8820',
      'icon': Icons.grid_on_rounded,
    },
    {
      'title': 'أسمنت عراقي ممتاز مقاوم',
      'merchant': 'شركة الوطنية',
      'district': 'الزبير',
      'unit': 'كيس 50 كغم',
      'price': '8,500 د.ع',
      'badge': 'مميز',
      'badgeColor': BinayaTheme.amber,
      'category': 'الأسمنت',
      'phone': '0780 912 3304',
      'icon': Icons.inventory_2_rounded,
    },
    {
      'title': 'حديد تسليح 16 ملم',
      'merchant': 'شركة الرافدين',
      'district': 'المعقل',
      'unit': 'طن متري',
      'price': '',
      'badge': 'متاح فوراً',
      'badgeColor': BinayaTheme.teal,
      'category': 'الحديد',
      'phone': '0771 605 1190',
      'icon': Icons.construction_rounded,
    },
    {
      'title': 'أبواب خارجية حديد ثقيل',
      'merchant': 'معرض البصرة للأبواب',
      'district': 'العشار',
      'unit': 'قطعة كاملة',
      'price': '',
      'badge': 'متاح',
      'badgeColor': BinayaTheme.amber,
      'category': 'الأبواب',
      'phone': '0772 310 7745',
      'icon': Icons.door_front_door_rounded,
    },
  ];

  @override
  void dispose() {
    searchCtrl.dispose();
    super.dispose();
  }

  IconData _iconForCat(String c) {
    if (c == 'الأسمنت') return Icons.inventory_2_rounded;
    if (c == 'الحديد') return Icons.construction_rounded;
    return Icons.door_front_door_rounded;
  }

  void _openAddListingSheet() {
    final titleC = TextEditingController();
    final merchantC = TextEditingController();
    final unitC = TextEditingController();
    final priceC = TextEditingController();
    final phoneC = TextEditingController(text: '0770 123 4567');
    String cat = 'الأسمنت';
    String dist = selectedDistrict;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: BinayaTheme.bgSlate,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setM) => Padding(
          padding: EdgeInsets.fromLTRB(
            18,
            16,
            18,
            MediaQuery.of(ctx).viewInsets.bottom + 20,
          ),
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const Text(
                  'إضافة مادة أو إعلان جديد',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 19,
                    fontWeight: FontWeight.w900,
                    color: BinayaTheme.amber,
                  ),
                ),
                const SizedBox(height: 14),
                Row(
                  children: [
                    Expanded(
                      child: DropdownButtonFormField<String>(
                        value: cat,
                        dropdownColor: BinayaTheme.bgDeep,
                        style: const TextStyle(color: Colors.white),
                        decoration: _fieldDeco('القسم'),
                        items: const ['الأسمنت', 'الحديد', 'الأبواب']
                            .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                            .toList(),
                        onChanged: (v) {
                          if (v != null) setM(() => cat = v);
                        },
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: DropdownButtonFormField<String>(
                        value: dist,
                        dropdownColor: BinayaTheme.bgDeep,
                        style: const TextStyle(color: Colors.white),
                        decoration: _fieldDeco('المنطقة في البصرة'),
                        items: districts
                            .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                            .toList(),
                        onChanged: (v) {
                          if (v != null) setM(() => dist = v);
                        },
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: titleC,
                  style: const TextStyle(color: Colors.white),
                  decoration: _fieldDeco('اسم المادة'),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: merchantC,
                  style: const TextStyle(color: Colors.white),
                  decoration: _fieldDeco('اسم المذخر أو الشركة'),
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: unitC,
                        style: const TextStyle(color: Colors.white),
                        decoration: _fieldDeco('الوحدة'),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: TextField(
                        controller: phoneC,
                        keyboardType: TextInputType.phone,
                        style: const TextStyle(color: Colors.white),
                        decoration: _fieldDeco('رقم الهاتف'),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: priceC,
                  style: const TextStyle(color: Colors.white),
                  decoration: _fieldDeco('السعر (اختياري — يُترك فارغاً ليكون عند التواصل)'),
                ),
                const SizedBox(height: 16),
                SizedBox(
                  height: 50,
                  child: FilledButton(
                    style: FilledButton.styleFrom(
                      backgroundColor: BinayaTheme.amber,
                      foregroundColor: BinayaTheme.darkInk,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                    ),
                    onPressed: () {
                      final t = titleC.text.trim();
                      if (t.isEmpty) return;
                      setState(() {
                        products.insert(0, {
                          'title': t,
                          'merchant': merchantC.text.trim().isEmpty
                              ? 'مذخر بناية'
                              : merchantC.text.trim(),
                          'district': dist,
                          'unit': unitC.text.trim().isEmpty ? 'حسب الطلب' : unitC.text.trim(),
                          'price': priceC.text.trim(),
                          'badge': 'جديد',
                          'badgeColor': BinayaTheme.amber,
                          'category': cat,
                          'phone': phoneC.text.trim().isEmpty ? '0770 123 4567' : phoneC.text.trim(),
                          'icon': _iconForCat(cat),
                        });
                      });
                      Navigator.pop(ctx);
                    },
                    child: const Text(
                      'نشر المادة الآن',
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.w900),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  InputDecoration _fieldDeco(String label) {
    return InputDecoration(
      labelText: label,
      labelStyle: const TextStyle(color: BinayaTheme.textSecondary, fontSize: 12.5),
      filled: true,
      fillColor: BinayaTheme.bgDeep,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: Colors.white12),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: Colors.white12),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isMerchant = widget.roleLabel.contains('تاجر');
    final filtered = products.where((p) {
      final catOk = selectedCat == 'الكل' || p['category'] == selectedCat;
      final q = query.trim();
      final qOk = q.isEmpty ||
          (p['title'] as String).contains(q) ||
          (p['merchant'] as String).contains(q) ||
          (p['district'] as String).contains(q);
      return catOk && qOk;
    }).toList();

    return Scaffold(
      backgroundColor: BinayaTheme.bgDeep,
      floatingActionButton: isMerchant
          ? FloatingActionButton.extended(
              backgroundColor: BinayaTheme.amber,
              foregroundColor: BinayaTheme.darkInk,
              onPressed: _openAddListingSheet,
              icon: const Icon(Icons.add_rounded),
              label: const Text('إضافة مادة', style: TextStyle(fontWeight: FontWeight.w900)),
            )
          : null,
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: navIndex,
        onTap: (i) => setState(() => navIndex = i),
        backgroundColor: BinayaTheme.bgSlate,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: BinayaTheme.amber,
        unselectedItemColor: BinayaTheme.textSecondary,
        selectedLabelStyle: const TextStyle(fontWeight: FontWeight.w800, fontSize: 12),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home_rounded), label: 'الرئيسية'),
          BottomNavigationBarItem(icon: Icon(Icons.access_time_rounded), label: 'طلباتي'),
          BottomNavigationBarItem(icon: Icon(Icons.headset_mic_rounded), label: 'الدعم'),
          BottomNavigationBarItem(icon: Icon(Icons.person_rounded), label: 'حسابي'),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 90),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  GlassPanel(
                    padding: const EdgeInsets.all(10),
                    borderRadius: BorderRadius.circular(14),
                    child: const Icon(Icons.menu_rounded, color: BinayaTheme.amber, size: 22),
                  ),
                  Column(
                    children: [
                      const Text(
                        'بناية',
                        style: TextStyle(
                          fontSize: 26,
                          fontWeight: FontWeight.w900,
                          color: BinayaTheme.amber,
                        ),
                      ),
                      Text(
                        '${widget.roleLabel} • $selectedDistrict',
                        style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: BinayaTheme.textSecondary,
                        ),
                      ),
                    ],
                  ),
                  Stack(
                    clipBehavior: Clip.none,
                    children: [
                      GlassPanel(
                        padding: const EdgeInsets.all(10),
                        borderRadius: BorderRadius.circular(14),
                        child: const Icon(Icons.notifications_rounded, color: Colors.white, size: 22),
                      ),
                      Positioned(
                        top: -3,
                        right: -3,
                        child: Container(
                          padding: const EdgeInsets.all(5),
                          decoration: const BoxDecoration(
                            color: BinayaTheme.teal,
                            shape: BoxShape.circle,
                          ),
                          child: const Text(
                            '3',
                            style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: Colors.white),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 14),
              GlassPanel(
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 2),
                borderRadius: BorderRadius.circular(22),
                child: TextField(
                  controller: searchCtrl,
                  onChanged: (v) => setState(() => query = v),
                  style: const TextStyle(color: Colors.white, fontSize: 14),
                  decoration: const InputDecoration(
                    icon: Icon(Icons.search_rounded, color: BinayaTheme.amber, size: 22),
                    hintText: 'ابحث عن مادة أو مذخر في البصرة...',
                    hintStyle: TextStyle(color: BinayaTheme.textSecondary, fontSize: 13.5),
                    border: InputBorder.none,
                  ),
                ),
              ),
              const SizedBox(height: 10),
              SizedBox(
                height: 36,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: districts.length,
                  separatorBuilder: (_, __) => const SizedBox(width: 8),
                  itemBuilder: (ctx, i) {
                    final d = districts[i];
                    final active = selectedDistrict == d;
                    return GestureDetector(
                      onTap: () => setState(() => selectedDistrict = d),
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12),
                        decoration: BoxDecoration(
                          color: active ? BinayaTheme.amberSoft : BinayaTheme.glassTile,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: active ? BinayaTheme.amber : BinayaTheme.borderSubtle,
                          ),
                        ),
                        child: Row(
                          children: [
                            Icon(
                              Icons.location_on_rounded,
                              size: 15,
                              color: active ? BinayaTheme.amber : BinayaTheme.cyanBlueprint,
                            ),
                            const SizedBox(width: 4),
                            Text(
                              d,
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w800,
                                color: active ? BinayaTheme.amber : BinayaTheme.textPrimary,
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(height: 14),
              Row(
                children: categories.map((c) {
                  final label = c['label'] as String;
                  final active = selectedCat == label;
                  return Expanded(
                    child: GestureDetector(
                      onTap: () => setState(() => selectedCat = label),
                      child: Container(
                        margin: const EdgeInsets.symmetric(horizontal: 4),
                        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 4),
                        decoration: BoxDecoration(
                          color: active ? BinayaTheme.amber : BinayaTheme.glassTile,
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(
                            color: active ? BinayaTheme.amberBright : BinayaTheme.borderGlass,
                          ),
                        ),
                        child: Column(
                          children: [
                            Icon(
                              c['icon'] as IconData,
                              size: 26,
                              color: active ? BinayaTheme.darkInk : BinayaTheme.amber,
                            ),
                            const SizedBox(height: 6),
                            Text(
                              label,
                              style: TextStyle(
                                fontSize: 12.5,
                                fontWeight: FontWeight.w800,
                                color: active ? BinayaTheme.darkInk : BinayaTheme.textPrimary,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                }).toList(),
              ),
              const SizedBox(height: 14),
              GlassPanel(
                padding: const EdgeInsets.all(18),
                borderRadius: BorderRadius.circular(20),
                color: const Color(0xCC1E283B),
                child: Row(
                  children: [
                    Expanded(
                      flex: 3,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'كل ما تحتاجه\nلبناء بيتك',
                            style: TextStyle(
                              fontSize: 22,
                              height: 1.25,
                              fontWeight: FontWeight.w900,
                              color: BinayaTheme.amber,
                            ),
                          ),
                          const SizedBox(height: 6),
                          const Text(
                            'جودة عالية .. وأسعار مناسبة',
                            style: TextStyle(fontSize: 12.5, color: BinayaTheme.textPrimary),
                          ),
                          const SizedBox(height: 12),
                          FilledButton.icon(
                            style: FilledButton.styleFrom(
                              backgroundColor: BinayaTheme.amber,
                              foregroundColor: BinayaTheme.darkInk,
                              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(16),
                              ),
                            ),
                            onPressed: () => setState(() => selectedCat = 'الكل'),
                            icon: const Icon(Icons.chevron_left_rounded, size: 18),
                            label: const Text(
                              'تصفح الآن',
                              style: TextStyle(fontWeight: FontWeight.w900, fontSize: 13),
                            ),
                          ),
                        ],
                      ),
                    ),
                    Expanded(
                      flex: 2,
                      child: Container(
                        height: 112,
                        decoration: BoxDecoration(
                          color: BinayaTheme.amberSoft,
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(color: BinayaTheme.cyanBlueprint.withValues(alpha: 0.35)),
                        ),
                        child: const Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.architecture_rounded, size: 48, color: BinayaTheme.amber),
                            SizedBox(height: 4),
                            Text(
                              'توريد مباشر',
                              style: TextStyle(
                                fontSize: 11.5,
                                fontWeight: FontWeight.w800,
                                color: BinayaTheme.amberBright,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 18),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Row(
                    children: [
                      Icon(Icons.local_fire_department_rounded, color: BinayaTheme.copper, size: 22),
                      SizedBox(width: 6),
                      Text(
                        'الأكثر طلباً',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w900,
                          color: BinayaTheme.textPrimary,
                        ),
                      ),
                    ],
                  ),
                  TextButton(
                    onPressed: () => setState(() => selectedCat = 'الكل'),
                    child: const Text(
                      'عرض الكل ‹',
                      style: TextStyle(color: BinayaTheme.amber, fontWeight: FontWeight.w800),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              ...List.generate(filtered.length, (idx) {
                final item = filtered[idx];
                final priceStr = (item['price'] as String).trim();
                final hasPrice = priceStr.isNotEmpty;
                final isFav = favorites.contains(idx);

                return Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: GlassPanel(
                    padding: const EdgeInsets.all(14),
                    borderRadius: BorderRadius.circular(18),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Container(
                              width: 56,
                              height: 56,
                              decoration: BoxDecoration(
                                color: BinayaTheme.bgDeep.withValues(alpha: 0.8),
                                borderRadius: BorderRadius.circular(14),
                                border: Border.all(color: BinayaTheme.amber.withValues(alpha: 0.45)),
                              ),
                              child: Icon(
                                item['icon'] as IconData,
                                color: BinayaTheme.amber,
                                size: 30,
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    children: [
                                      Container(
                                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                                        decoration: BoxDecoration(
                                          color: (item['badgeColor'] as Color).withValues(alpha: 0.2),
                                          borderRadius: BorderRadius.circular(6),
                                        ),
                                        child: Text(
                                          item['badge'] as String,
                                          style: TextStyle(
                                            fontSize: 10.5,
                                            fontWeight: FontWeight.w800,
                                            color: item['badgeColor'] as Color,
                                          ),
                                        ),
                                      ),
                                      const SizedBox(width: 6),
                                      Container(
                                        padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
                                        decoration: BoxDecoration(
                                          color: BinayaTheme.teal.withValues(alpha: 0.18),
                                          borderRadius: BorderRadius.circular(6),
                                        ),
                                        child: const Row(
                                          mainAxisSize: MainAxisSize.min,
                                          children: [
                                            Icon(Icons.verified_rounded, size: 11, color: BinayaTheme.teal),
                                            SizedBox(width: 3),
                                            Text(
                                              'مورد موثق',
                                              style: TextStyle(
                                                fontSize: 10,
                                                fontWeight: FontWeight.w700,
                                                color: BinayaTheme.teal,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 6),
                                  Text(
                                    item['title'] as String,
                                    style: const TextStyle(
                                      fontSize: 15.5,
                                      fontWeight: FontWeight.w900,
                                      color: BinayaTheme.textPrimary,
                                    ),
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    '${item['merchant']} • ${item['district']} • ${item['unit']}',
                                    style: const TextStyle(
                                      fontSize: 12,
                                      color: BinayaTheme.textSecondary,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            IconButton(
                              onPressed: () {
                                setState(() {
                                  if (isFav) {
                                    favorites.remove(idx);
                                  } else {
                                    favorites.add(idx);
                                  }
                                });
                              },
                              icon: Icon(
                                isFav ? Icons.favorite_rounded : Icons.favorite_border_rounded,
                                color: isFav ? BinayaTheme.amber : BinayaTheme.textSecondary,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 10),
                        Row(
                          children: [
                            Expanded(
                              child: Container(
                                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                                decoration: BoxDecoration(
                                  color: BinayaTheme.bgDeep.withValues(alpha: 0.75),
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: Text(
                                  hasPrice ? 'السعر: $priceStr' : 'السعر: عند التواصل',
                                  style: TextStyle(
                                    fontSize: 12.5,
                                    fontWeight: FontWeight.w800,
                                    color: hasPrice ? BinayaTheme.amber : BinayaTheme.textSecondary,
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(width: 10),
                            SizedBox(
                              height: 40,
                              child: FilledButton.icon(
                                style: FilledButton.styleFrom(
                                  backgroundColor: BinayaTheme.amber,
                                  foregroundColor: BinayaTheme.darkInk,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                ),
                                onPressed: () {
                                  Clipboard.setData(ClipboardData(text: item['phone'] as String));
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      content: Text(
                                        'اتصال مع ${item['merchant']} — تم نسخ الرقم: ${item['phone']}',
                                      ),
                                    ),
                                  );
                                },
                                icon: const Icon(Icons.call_rounded, size: 16),
                                label: const Text(
                                  'اتصال مباشر',
                                  style: TextStyle(fontSize: 13, fontWeight: FontWeight.w900),
                                ),
                              ),
                            ),
                          ],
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
    );
  }
}