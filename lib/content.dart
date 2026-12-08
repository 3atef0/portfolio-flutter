// All page copy, English and Arabic, mirroring the live HTML build.
class T {
  final String en;
  final String ar;
  const T(this.en, this.ar);
  String call(String lang) => lang == 'ar' ? ar : en;
}

class C {
  // nav
  static const navAbout = T('About', 'نبذة');
  static const navWork = T('Work', 'المشاريع');
  static const navStack = T('Stack', 'المهارات');
  static const navJourney = T('Journey', 'المسار');
  static const navContact = T('Contact', 'تواصل');
  static const navHire = T('Hire me', 'كلّمني');
  static const brand = 'Ahmed Atef';

  // hero
  static const status = T('Available for work', 'متاح للعمل');
  static const city = T('Cairo, Egypt', 'القاهرة، مصر');
  static const heroName = 'Ahmed Atef\nBasha';
  static const role = T('Flutter developer', 'مطوّر Flutter');
  static const lede = T(
      'I build mobile apps end to end, from the interface and state management to Firebase and REST APIs.',
      'أبني التطبيقات من أول الشاشة لآخرها: الواجهة وإدارة الحالة، وFirebase و REST APIs.');
  static const ctaWork = T('See the work', 'شوف الشغل');
  static const ctaContact = T('Get in touch', 'تواصل معايا');
  static const heroNote = T('Six apps shipped. Every line of code my own.',
      'ستة تطبيقات كاملة، وكل سطر كود من كتابتي.');
  static const portraitTag =
      T('6 apps · GitHub open source', '6 تطبيقات · مفتوحة على GitHub');

  // stats
  static const stat1 = T('Complete apps built', 'تطبيقات كاملة');
  static const stat2 = T('Practical hours, NTI', 'ساعة تدريب عملي، NTI');
  static const stat3 = T('B.Sc. graduate, Zagazig', 'بكالوريوس 2024، الزقازيق');
  static const stat4 = T('Building Flutter apps', 'شغّال على Flutter');
  static const stat4Value = T('1.5 yrs', 'سنة ونص');

  // about
  static const aboutKicker = T('About', 'نبذة');
  static const aboutTitle = T('Self-taught, shipped, still learning.',
      'اتعلمت بنفسي، وبنيت، ولسه بتعلم.');
  static const aboutP1 = T(
      "I'm Ahmed Atef Basha, a 2024 graduate of the Faculty of Computers and Informatics at Zagazig University. After graduating I taught myself Flutter and built six complete apps: an e-commerce store, a chat app, a news reader, a quiz, a BMI calculator and a dice game.",
      'أنا أحمد عاطف باشا، خريج كلية الحاسبات والمعلومات بجامعة الزقازيق دفعة 2024. بعد التخرج اتعلمت Flutter وبنيت ستة تطبيقات كاملة: متجر إلكتروني، ومحادثة، وقارئ أخبار، واختبارات، وحاسبة كتلة الجسم، ولعبة نرد.');
  static const aboutP2 = T(
      'All of them are open source on GitHub, and all of them work from the first screen to the last. I also finished the cross-platform mobile development track at the National Telecommunication Institute: 90 practical hours, where I worked with Cubit and Provider state management properly for the first time.',
      'كلها مفتوحة الكود على GitHub، وكلها شغالة من أول شاشة لآخرها. وأتممت مسار تطوير تطبيقات الموبايل عبر المنصات في المعهد القومي للاتصالات: 90 ساعة تدريب عملي، وهناك اشتغلت على إدارة الحالة بـ Cubit وProvider بشكل منظم.');
  static const aboutP3 = T(
      "What I'm looking for now: a junior Flutter role inside a real team. Code review, someone else's codebase, and an app real people use, break, and need fixed.",
      'اللي بدور عليه دلوقتي: شغل junior Flutter جوه فريق حقيقي. مراجعة كود، وكود مش من كتابتي، وتطبيق ناس بتستخدمه فعلًا وبيتعطل فأصلحه.');
  static const cardKicker = T('Right now', 'دلوقتي');
  static const kLooking = T('Looking for', 'بدور على');
  static const vLooking = T('Junior Flutter role, or freelance work',
      'فرصة junior Flutter أو شغل فريلانس');
  static const kBased = T('Based in', 'ساكن في');
  static const vBased = T('Cairo, Egypt · GMT+2', 'القاهرة، مصر · GMT+2');
  static const kLangs = T('Languages', 'اللغات');
  static const vLangs = T('Arabic (native) · English (intermediate)',
      'العربية (الأم) · الإنجليزية (متوسط)');
  static const kState = T('State management', 'إدارة الحالة');
  static const vState = T('BLoC, Cubit, Provider', 'BLoC و Cubit و Provider');

  // work
  static const workKicker = T('Selected work', 'المشاريع');
  static const workTitle = T('Six apps, built end to end.',
      'ستة تطبيقات، بنيتها كاملة بنفسي.');
  static const workSub = T(
      'Each one is mine from the first screen to the last. The code is open on GitHub.',
      'كل واحد منهم من كتابتي من أول شاشة لآخرها. والكود مفتوح على GitHub.');
  static const more = T('More on GitHub', 'كمان على GitHub');

  static const p1Title = T('E-Commerce App', 'تطبيق متجر إلكتروني');
  static const p1Body = T(
      'Product browsing, cart management and a complete shopping flow, with Firebase authentication, real-time data and a responsive UI.',
      'تصفح المنتجات، وإدارة السلة، وإتمام عملية الشراء، مع تسجيل دخول بـ Firebase وبيانات في الوقت الفعلي وواجهة متجاوبة.');
  static const p2Title = T('Chat App', 'تطبيق محادثة');
  static const p2Body = T(
      'Real-time chat on Cloud Firestore, with message storage and instant updates across devices.',
      'محادثة في الوقت الفعلي على Cloud Firestore، مع تخزين الرسائل وتحديثها لحظيًا على كل الأجهزة.');
  static const p3Title = T('Arabic News App', 'تطبيق أخبار');
  static const p3Body = T(
      'A news reader pulling from a REST API with Dio and http, including error handling and API testing in Postman.',
      'قارئ أخبار يسحب البيانات من REST API باستخدام Dio و http، مع معالجة الأخطاء واختبار الواجهة على Postman.');
  static const p4Title = T('Quiz App', 'تطبيق اختبارات');
  static const p4Body = T(
      'A multiple-choice quiz with question navigation, score tracking and progress handling, stored locally with Hive.',
      'اختبار متعدد الخيارات مع التنقل بين الأسئلة وحساب النتيجة ومتابعة التقدم، وتخزين محلي باستخدام Hive.');
  static const p5Title = T('BMI Calculator', 'حاسبة كتلة الجسم');
  static const p5Body = T(
      'Takes user input and returns a result instantly, built to practise input handling, calculations and UI work.',
      'تطبيق بياخد بيانات المستخدم ويعرض النتيجة فورًا، بُني للتدريب على المدخلات والحسابات وبناء الواجهة.');
  static const p6Title = T('Dice App', 'تطبيق النرد');
  static const p6Body = T(
      'A small interactive app built around random number generation and a UI that updates on every roll.',
      'تطبيق تفاعلي صغير بيعتمد على توليد أرقام عشوائية وتحديث الواجهة مع كل رمية.');

  // stack
  static const stackKicker = T('Stack', 'المهارات');
  static const stackTitle = T('What I work with.', 'اللي بشتغل بيه.');
  static const s1 = T('Flutter & Dart', 'Flutter و Dart');
  static const s2 = T('State management', 'إدارة الحالة');
  static const s3 = T('Data & APIs', 'البيانات والـ APIs');
  static const s4 = T('Tools', 'الأدوات');
  static const responsiveUi = T('Responsive UI', 'واجهات متجاوبة');

  // journey
  static const journeyKicker = T('Journey', 'المسار');
  static const journeyTitle = T('How I learned to build.', 'إزاي اتعلمت أبني.');
  static const j1Date = T('2024 — now', '2024 — الآن');
  static const j1Title = T('Self-taught Flutter developer', 'مطوّر Flutter — تعلم ذاتي');
  static const j1Org = T('Six apps published on GitHub', 'ستة تطبيقات منشورة على GitHub');
  static const j1Body = T(
      'Built and shipped six complete Flutter apps on my own, from UI and state management to Firebase and REST API integration.',
      'بنيت وخلّصت ستة تطبيقات Flutter كاملة بنفسي، من الواجهة وإدارة الحالة لحد Firebase وربط الـ REST APIs.');
  static const j2Date = T('3 mo.', '3 شهور');
  static const j2Title = T('Cross-Platform Mobile Development',
      'تطوير تطبيقات الموبايل عبر المنصات');
  static const j2Org = T('National Telecommunication Institute (NTI) · 90 practical hours',
      'المعهد القومي للاتصالات (NTI) · 90 ساعة تدريب عملي');
  static const j2Body = T(
      'Structured state management with Cubit and Provider, and hands-on Flutter project work through the whole track.',
      'إدارة حالة منظمة باستخدام Cubit وProvider، وشغل عملي على مشاريع Flutter طول المسار.');
  static const j3Date = '2024';
  static const j3Title = T('B.Sc. in Information Technology', 'بكالوريوس تكنولوجيا المعلومات');
  static const j3Org = T('Faculty of Computers and Informatics, Zagazig University',
      'كلية الحاسبات والمعلومات، جامعة الزقازيق');
  static const j3Body = T('Graduated with a grade of Good.', 'اتخرجت بتقدير جيد.');
  static const courses = T('Courses', 'دورات');

  // contact
  static const contactKicker = T('Contact', 'تواصل');
  static const contactTitle = T("Let's build something.", 'نبني حاجة سوا.');
  static const contactLead = T(
      "Open to junior Flutter roles and freelance work. Email is the fastest way to reach me, and I'm on the phone during working hours.",
      'أرحب بالوظائف والعمل الحر. الإيميل أسرع طريقة للوصول إليّ، وأنا متاح على التليفون في أوقات العمل.');
  static const lPhone = T('Phone', 'التليفون');
  static const lLocation = T('Location', 'الموقع');
  static const email = 'ahmedatefbashaa@gmail.com';
  static const phone = '0103 233 9451';
  static const linkedin = 'ahmed-atef-basha';
  static const github = '3atef0';

  // footer
  static const footerLeft = '© 2026 Ahmed Atef Basha';
  static const footerRight = T('Built by hand. Flutter · Dart · no template.',
      'مبني بإيدي. Flutter · Dart · من غير تمبلت.');
}

class Project {
  final String num;
  final T title;
  final T body;
  final List<String> tags;
  final String image;
  final String url;
  const Project(this.num, this.title, this.body, this.tags, this.image, this.url);
}

const projects = <Project>[
  Project('01', C.p1Title, C.p1Body, ['Flutter', 'BLoC', 'Firebase Auth', 'Firestore'],
      'assets/img/ecommerce.png', 'https://github.com/3atef0/e_commerce_app'),
  Project('02', C.p2Title, C.p2Body, ['Flutter', 'Firebase Auth', 'Cloud Firestore'],
      'assets/img/chat.png', 'https://github.com/3atef0/chat_app'),
  Project('03', C.p3Title, C.p3Body, ['Flutter', 'Dio', 'REST API', 'Postman'],
      'assets/img/news.png', 'https://github.com/3atef0/news_app'),
  Project('04', C.p4Title, C.p4Body, ['Flutter', 'Hive', 'Cubit'],
      'assets/img/quiz.png', 'https://github.com/3atef0/quiz_app'),
  Project('05', C.p5Title, C.p5Body, ['Flutter', 'Dart'],
      'assets/img/bmi.png', 'https://github.com/3atef0/bmi_calculator'),
  Project('06', C.p6Title, C.p6Body, ['Flutter', 'Dart'],
      'assets/img/dice.png', 'https://github.com/3atef0/dice_abb'),
];

class StackBlock {
  final T title;
  final List<String> tags;
  const StackBlock(this.title, this.tags);
}

const stackBlocks = <StackBlock>[
  StackBlock(C.s1, ['Flutter', 'Dart', 'OOP']),
  StackBlock(C.s2, ['BLoC', 'Cubit', 'Provider']),
  StackBlock(C.s3, [
    'Firebase Auth', 'Cloud Firestore', 'Hive', 'REST APIs', 'Dio', 'http',
    'Postman', 'shared_preferences'
  ]),
  StackBlock(C.s4, ['Git', 'GitHub', 'Android Studio']),
];

class JourneyStep {
  final T date;
  final T title;
  final T org;
  final T body;
  const JourneyStep(this.date, this.title, this.org, this.body);
}

const journey = <JourneyStep>[
  JourneyStep(C.j1Date, C.j1Title, C.j1Org, C.j1Body),
  JourneyStep(C.j2Date, C.j2Title, C.j2Org, C.j2Body),
  JourneyStep(const T('2024', '2024'), C.j3Title, C.j3Org, C.j3Body),
];
