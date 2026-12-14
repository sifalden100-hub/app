import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

void main() {
  runApp(const SultansSecretsApp());
}

// ==========================================
// 1. الموديل (Tip)
// ==========================================
class Tip {
  final String title;
  final String body;
  final String category;

  const Tip({
    required this.title,
    required this.body,
    required this.category,
  });
}

// ==========================================
// 2. بيانات النصائح (Tips Data)
// ==========================================
const List<Tip> allTips = [
  Tip(category: 'ساحة المعركة', title: 'ركّز على قصر تنين اللهب والأبراج فقط', body: 'النقاط تُحتسب فقط من المعارك داخل قصر تنين اللهب وأبراجه الأربعة. مهاجمة مدن اللاعبين مباشرة تُضعف العدو لكنها لا تضيف نقاطًا. وجّه جنودك نحو الأهداف ذات النقاط لتعظيم النتيجة.'),
  Tip(category: 'ساحة المعركة', title: 'لا تُهدر الطاقة في إحياء الجنود فورًا', body: 'عندما تُهزم كتيبة، تجنّب استخدام الطاقة لإحيائها مباشرة إلا في الحالات الحرجة. الطاقة مورد ثمين في المعارك الطويلة، واستنزافها مبكرًا يضعف قدرتك على الصمود.'),
  Tip(category: 'ساحة المعركة', title: 'الطرق القصيرة تعني أسبقية استراتيجية', body: 'الوصول إلى مبنى قبل العدو يمنحك أفضلية الدفاع أولًا. احسب مسارك مسبقًا واحتل المباني القريبة من قاعدتك قبل أن تتحرك كتيبة العدو. إدارة الوقت لا تقل أهمية عن قوة الجيش.'),
  Tip(category: 'ساحة المعركة', title: 'استخدم زر "التسريح" عند الحصار', body: 'إذا نفد جنودك ولا يوجد طريق للانسحاب من مبنى العدو، استخدم وظيفة التسريح (Dismiss) لإنقاذ ما تبقى من كتيبتك والعودة إلى المقر والاستعداد لجولة جديدة بدلًا من خسارتها كلها.'),
  Tip(category: 'ساحة المعركة', title: 'عيّن قائد فيلق من ذوي العقول الاستراتيجية', body: 'اختر أذكى عضو في تحالفك كقائد للفيلق. أثناء المعارك الحامية لا وقت لقراءة الرسائل، لذا جهّز قناة صوتية مسبقًا، واستخدم علامة التحالف (Alliance Label) لإبلاغ الحلفاء بخطوتك التالية.'),
  Tip(category: 'ساحة المعركة', title: 'وزّع قادة المباني (R4/R5)', body: 'تأكد من وجود عدد كافٍ من أعضاء R4/R5 في الساحة لتعيين قادة المباني بسرعة. يمكن للحاكم المتمركز في مبنى تعيين نفسه قائدًا، لكن كل حاكم يقود مبنى واحدًا فقط. استخدم الاختصار في أسفل يمين الشاشة لمتابعة حالة التعيينات.'),
  
  Tip(category: 'النقل والتكتيك', title: 'اختر موقع النقل وفقًا لقوتك', body: 'إذا كنت قويًا، انقل مدينتك إلى منطقة الحمم البركانية المحظورة لتأمين موقع قريب من قصر تنين اللهب والأبراج. إذا كنت أضعف، ابقَ في المناطق الحدودية حيث يمكنك تفعيل الدروع وتجنب القتال المبكر والحفاظ على جنودك.'),
  Tip(category: 'النقل والتكتيك', title: 'فترة التحضير (5 دقائق) لا تُهدرها', body: 'بعد فتح ساحة المعركة تبدأ 5 دقائق لا يمكنك فيها النقل أو الهجوم أو الاستطلاع. استغلها لتنسيق الأدوار مع التحالف وتجهيز الكتائب ومراجعة خطة السيطرة على الأبراج.'),
  Tip(category: 'النقل والتكتيك', title: 'أصلح المتراس فورًا داخل الساحة', body: 'داخل ساحة المعركة تزداد سرعة احتراق المتراس بشكل كبير. الإصلاح المتأخر قد يكلفك دفاعاتك بالكامل. اجعل الإصلاح أولوية دورية بين الهجمات.'),
  
  Tip(category: 'التحالفات', title: 'لا تواجه خصمًا أقوى منك وحدك', body: 'إذا كان الخصم أقوى، اطلب المساعدة من تحالفك فورًا دون تردد. في الاتحاد قوة، والمعارك الكبرى في اللعبة تُحسم بالتنسيق لا بالأرقام الفردية.'),
  Tip(category: 'التحالفات', title: 'علامة التحالف (Alliance Label) أداة تخطيط', body: 'استخدم علامة التحالف على الخريطة لإخبار حلفائك بوجهتك التالية. هذا يمنع التشتت ويجعل تحركات التحالف أكثر دقة وسرعة.'),
  Tip(category: 'التحالفات', title: 'التعيين المبكر لقادة المباني', body: 'في المعارك السريعة، التأخير في تعيين قائد مبنى قد يعني خسارته. وزّع الأدوار مسبقًا: من سيقود قصر تنين اللهب؟ من سيتولى كل برج؟ الاتفاق المسبق يوفّر ثواني حاسمة.'),
  
  Tip(category: 'إدارة الموارد', title: 'وازن بين ترقية المباني وتدريب الجنود', body: 'لا تصرف كل مواردك على المباني وتُهمل الجيش، ولا العكس. ابنِ اقتصادًا يغذي جيشًا، وجيشًا يحمي الاقتصاد. التوازن هو مفتاح النمو المستدام.'),
  Tip(category: 'إدارة الموارد', title: 'احمِ مواردك خارج أوقات اللعب', body: 'عندما تغادر اللعبة، تأكد من أن مواردك إما مستهلكة في الترقيات أو محمية بدرع أو داخل تحالف قوي. الموارد المكدسة دون حماية هدف سهل للنهب.'),
  Tip(category: 'إدارة الموارد', title: 'الجنود الجرحى: لا تتجاهل المستوصف', body: 'بعد المعركة، عالج الجرحى قبل أن تتجاوز سعة المستوصف. الجنود الذين يتجاوزون السعة يموتون نهائيًا، وخسارتهم لا تُعوَّض بسهولة.'),
  
  Tip(category: 'الجنرالات', title: 'اجمع الجنرالات التاريخيين وطوّرهم', body: 'الجنرالات أمثال صلاح الدين ويوليوس قيصر والإسكندر وجان دارك يمنحون مزايا قتالية كبيرة. ركّز على تطوير عدد قليل منهم بدلًا من جمع عدد كبير دون تطوير.'),
  Tip(category: 'الجنرالات', title: 'طابق الجنرال مع نوع القوات', body: 'كل جنرال يتفوق مع نوع معين من القوات (مشاة، فرسان، رماة). اختيار الجنرال المناسب للكتيبة يضاعف فعاليتها في المعركة.'),
  
  Tip(category: 'أحداث العرش', title: 'جهّز نفسك قبل دخول الساحة', body: 'قبل بدء الحدث، عالج جرحاك، واحمِ مواردك، واضبط تشكيلاتك، وجهّز تعزيزاتك. الدخول غير المجهز يعني خسارة الوقت والجنود في أول مواجهة.'),
  Tip(category: 'أحداث العرش', title: 'لا تضع كل جنودك في هجوم واحد', body: 'احتفظ دائمًا بكتيبة احتياطية كاملة للدفاع أو لتعويض أي خسارة مفاجئة. الهجوم بكل القوات يكشف قاعدتك ويجعل استعادة السيطرة صعبة.'),
  Tip(category: 'أحداث العرش', title: 'الاحتفاظ بالجنود أهم من الهجوم العشوائي', body: 'خسارة الجنود في هجمات غير محسوبة تُضعفك في الجولات التالية. هاجم فقط عندما تكون النقاط أو الموقع الاستراتيجي يستحقان التكلفة.'),
  
  Tip(category: 'نصائح عامة', title: 'اللعبة تُحسم بالتخطيط لا بالسرعة', body: 'تحدي السلاطين تعتمد على الذكاء والتخطيط. قبل أي هجوم، اسأل: ما هدفي؟ هل أملك القوات الكافية؟ هل حلفائي مستعدون؟ الهجوم العشوائي يستهلك مواردك دون عائد.'),
  Tip(category: 'نصائح عامة', title: 'راقب قوة الخصم قبل الهجوم', body: 'استخدم الاستطلاع لمعرفة قوة دفاعات العدو وتشكيل جنوده. المهاجمة بلا معلومات غالبًا تنتهي بخسارة فادحة.'),
  Tip(category: 'نصائح عامة', title: 'الوقت عامل حاسم في المعارك الجماعية', body: 'تنسيق التوقيت بين أعضاء التحالف يصنع الفارق. استخدام الدردشة الصوتية والعلامات يقلل الارتباك ويزيد فرص السيطرة على الأهداف.'),
];

// ==========================================
// 3. التطبيق الرئيسي (Main App)
// ==========================================
class SultansSecretsApp extends StatelessWidget {
  const SultansSecretsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'أسرار السلاطين',
      debugShowCheckedModeBanner: false,
      locale: const Locale('ar'),
      supportedLocales: const [Locale('ar'), Locale('en')],
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF8B5A2B),
          brightness: Brightness.light,
        ),
        fontFamily: 'Roboto',
        appBarTheme: const AppBarTheme(centerTitle: true),
      ),
      builder: (context, child) {
        return Directionality(
          textDirection: TextDirection.rtl,
          child: child!,
        );
      },
      home: const HomeScreen(),
    );
  }
}

// ==========================================
// 4. الشاشة الرئيسية (Home Screen)
// ==========================================
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String _query = '';

  List<String> get _categories => allTips.map((t) => t.category).toSet().toList();

  List<Tip> get _filtered {
    if (_query.trim().isEmpty) return allTips;
    final q = _query.trim();
    return allTips.where((t) =>
        t.title.contains(q) || t.body.contains(q) || t.category.contains(q)).toList();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final filtered = _filtered;
    final isSearching = _query.trim().isNotEmpty;

    return Scaffold(
      appBar: AppBar(
        title: const Text('أسرار السلاطين'),
        centerTitle: true,
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(60),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
            child: TextField(
              textInputAction: TextInputAction.search,
              onChanged: (v) => setState(() => _query = v),
              decoration: InputDecoration(
                hintText: 'ابحث عن نصيحة أو كلمة...',
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: theme.colorScheme.surfaceContainerHighest,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: BorderSide.none,
                ),
                contentPadding: const EdgeInsets.symmetric(vertical: 0),
              ),
            ),
          ),
        ),
      ),
      body: isSearching
          ? _buildSearchResults(filtered)
          : ListView(
              padding: const EdgeInsets.all(16),
              children: [
                _buildHeader(theme),
                const SizedBox(height: 16),
                ..._categories.map((c) => _buildCategoryCard(theme, c)),
              ],
            ),
    );
  }

  Widget _buildHeader(ThemeData theme) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [theme.colorScheme.primary, theme.colorScheme.primary.withOpacity(.75)],
          begin: Alignment.topRight,
          end: Alignment.bottomLeft,
        ),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(Icons.military_tech, color: Colors.white, size: 36),
          const SizedBox(height: 8),
          Text('استراتيجيات متقدمة', style: theme.textTheme.titleLarge?.copyWith(color: Colors.white, fontWeight: FontWeight.bold)),
          const SizedBox(height: 4),
          Text('نصائح وحيل مبنية على آليات اللعبة لتحقيق أفضل النتائج في ساحات المعركة.', style: theme.textTheme.bodyMedium?.copyWith(color: Colors.white.withOpacity(.9))),
        ],
      ),
    );
  }

  Widget _buildCategoryCard(ThemeData theme, String category) {
    final count = allTips.where((t) => t.category == category).length;
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      elevation: 0,
      color: theme.colorScheme.surfaceContainerLow,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        leading: CircleAvatar(
          backgroundColor: theme.colorScheme.primaryContainer,
          child: Icon(_iconFor(category), color: theme.colorScheme.onPrimaryContainer),
        ),
        title: Text(category, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text('$count نصيحة'),
        trailing: const Icon(Icons.chevron_left),
        onTap: () {
          Navigator.push(context, MaterialPageRoute(builder: (_) => CategoryScreen(category: category)));
        },
      ),
    );
  }

  Widget _buildSearchResults(List<Tip> filtered) {
    if (filtered.isEmpty) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.search_off, size: 64),
            const SizedBox(height: 12),
            Text('لا توجد نتائج مطابقة', style: Theme.of(context).textTheme.titleMedium),
          ],
        ),
      );
    }
    return ListView.separated(
      padding: const EdgeInsets.all(16),
      itemCount: filtered.length,
      separatorBuilder: (_, __) => const SizedBox(height: 10),
      itemBuilder: (_, i) => _TipTile(tip: filtered[i]),
    );
  }

  IconData _iconFor(String category) {
    switch (category) {
      case 'ساحة المعركة': return Icons.shield;
      case 'النقل والتكتيك': return Icons.map;
      case 'التحالفات': return Icons.handshake;
      case 'إدارة الموارد': return Icons.inventory_2;
      case 'الجنرالات': return Icons.person;
      case 'أحداث العرش': return Icons.emoji_events;
      default: return Icons.lightbulb;
    }
  }
}

class _TipTile extends StatelessWidget {
  final Tip tip;
  const _TipTile({required this.tip});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 0,
      color: Theme.of(context).colorScheme.surfaceContainerLow,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      child: ExpansionTile(
        title: Text(tip.title, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(tip.category),
        childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
        children: [
          Align(alignment: Alignment.centerRight, child: Text(tip.body, style: const TextStyle(height: 1.5))),
        ],
      ),
    );
  }
}

// ==========================================
// 5. شاشة التصنيفات (Category Screen)
// ==========================================
class CategoryScreen extends StatelessWidget {
  final String category;
  const CategoryScreen({super.key, required this.category});

  @override
  Widget build(BuildContext context) {
    final tips = allTips.where((t) => t.category == category).toList();
    return Scaffold(
      appBar: AppBar(title: Text(category), centerTitle: true),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: tips.length,
        separatorBuilder: (_, __) => const SizedBox(height: 10),
        itemBuilder: (_, i) {
          final tip = tips[i];
          return Card(
            elevation: 0,
            color: Theme.of(context).colorScheme.surfaceContainerLow,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
            child: ExpansionTile(
              title: Text(tip.title, style: const TextStyle(fontWeight: FontWeight.bold)),
              childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
              children: [
                Align(alignment: Alignment.centerRight, child: Text(tip.body, style: const TextStyle(height: 1.5))),
              ],
            ),
          );
        },
      ),
    );
  }
}
