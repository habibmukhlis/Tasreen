import 'dart:convert';

class RootSeed {
  final String id;
  final String rootLetters;
  final Map<String, String> coreMeanings;
  final int frequencyRank;

  const RootSeed({
    required this.id,
    required this.rootLetters,
    required this.coreMeanings,
    required this.frequencyRank,
  });

  String get coreMeaningJson => jsonEncode(coreMeanings);
}

class PatternSeed {
  final String id;
  final String patternNameArabic;
  final String transliteration;
  final String patternType;
  final String slotTemplate;
  final Map<String, String> semanticFunctions;

  const PatternSeed({
    required this.id,
    required this.patternNameArabic,
    required this.transliteration,
    required this.patternType,
    required this.slotTemplate,
    required this.semanticFunctions,
  });

  String get semanticFunctionJson => jsonEncode(semanticFunctions);
}

class VocabSeed {
  final String id;
  final String rootId;
  final String? patternId;
  final String arabicVocalized;
  final String arabicUnvocalized;
  final String transliteration;
  final Map<String, String> translations;
  final Map<String, Map<String, dynamic>> cognates;
  final String audioAssetPath;

  const VocabSeed({
    required this.id,
    required this.rootId,
    this.patternId,
    required this.arabicVocalized,
    required this.arabicUnvocalized,
    required this.transliteration,
    required this.translations,
    required this.cognates,
    required this.audioAssetPath,
  });

  String get translationsJson => jsonEncode(translations);
  String get cognateFlagsJson => jsonEncode(cognates);
}

class StoryTokenSeed {
  final String? vocabId;
  final String surfaceAr;
  final Map<String, String> surfaceBridge;

  const StoryTokenSeed({
    this.vocabId,
    required this.surfaceAr,
    required this.surfaceBridge,
  });

  Map<String, dynamic> toJson() => {
    'vocab_id': vocabId,
    'surface_ar': surfaceAr,
    'surface_bridge': surfaceBridge,
  };
}

class StorySeed {
  final String id;
  final Map<String, String> titles;
  final int difficultyLevel;
  final List<StoryTokenSeed> tokens;

  const StorySeed({
    required this.id,
    required this.titles,
    required this.difficultyLevel,
    required this.tokens,
  });

  String get titleJson => jsonEncode(titles);
  String get contentTokensJson => jsonEncode(tokens.map((t) => t.toJson()).toList());
}

class UserProgressSeed {
  final String userId;
  final String selectedBridgeLanguage;
  final int dailyStreak;
  final String lastActiveDate;
  final int streakFreezeCount;
  final int totalXp;
  final int scriptProficiencyLevel;

  const UserProgressSeed({
    required this.userId,
    required this.selectedBridgeLanguage,
    required this.dailyStreak,
    required this.lastActiveDate,
    required this.streakFreezeCount,
    required this.totalXp,
    required this.scriptProficiencyLevel,
  });
}

/// Seed dataset containing Top 10 Arabic Roots, 50 derived vocabulary items,
/// morphological Awzan templates, verified 5-language cognates (EN, UR, FA, PS, TR),
/// and initial Kalaam story with structured tokens.
class SeedData {
  static const List<RootSeed> roots = [
    // 1. K-T-B
    RootSeed(
      id: 'root_ktb',
      rootLetters: 'ك-ت-ب',
      coreMeanings: {
        'en': 'Writing, inscribing, binding books',
        'ur': 'لکھنا، کتابت کرنا',
        'fa': 'نوشتن، نگاشتن',
        'ps': 'لیکل، ثبتول',
        'tr': 'Yazmak, kaydetmek',
      },
      frequencyRank: 1,
    ),
    // 2. ʿ-L-M
    RootSeed(
      id: 'root_elm',
      rootLetters: 'ع-ل-م',
      coreMeanings: {
        'en': 'Knowing, science, knowledge, marks',
        'ur': 'جاننا، علم حاصل کرنا',
        'fa': 'دانستن، آگاهی یافتن',
        'ps': 'پوهیدل، زده کړه کول',
        'tr': 'Bilmek, öğrenmek, ilim',
      },
      frequencyRank: 2,
    ),
    // 3. Ḥ-K-M
    RootSeed(
      id: 'root_hkm',
      rootLetters: 'ح-ك-م',
      coreMeanings: {
        'en': 'Judging, governing, wisdom, decree',
        'ur': 'حکمرانی کرنا، فیصلہ کرنا، دانائی',
        'fa': 'حکم کردن، داوری، فرزانگی',
        'ps': 'حکم کول، قضاوت، حکمت',
        'tr': 'Hükmetmek, yargılamak, bilgelik',
      },
      frequencyRank: 3,
    ),
    // 4. D-R-S
    RootSeed(
      id: 'root_drs',
      rootLetters: 'د-ر-س',
      coreMeanings: {
        'en': 'Studying, learning, schooling, lessons',
        'ur': 'پڑھنا، سبق حاصل کرنا، تدریس',
        'fa': 'درس خواندن، آموختن',
        'ps': 'لوستل، زده کول',
        'tr': 'Ders çalışmak, öğrenim görmek',
      },
      frequencyRank: 4,
    ),
    // 5. S-L-M
    RootSeed(
      id: 'root_slm',
      rootLetters: 'س-ل-م',
      coreMeanings: {
        'en': 'Peace, safety, soundness, submitting',
        'ur': 'سلامتی، امن، سونپنا',
        'fa': 'سلامت، آرامش، تسلیم شدن',
        'ps': 'سلامتي، امن، تسلیمیدل',
        'tr': 'Barış, esenlik, güvende olmak',
      },
      frequencyRank: 5,
    ),
    // 6. F-K-R
    RootSeed(
      id: 'root_fkr',
      rootLetters: 'ف-ك-ر',
      coreMeanings: {
        'en': 'Thinking, meditating, contemplating',
        'ur': 'سوچنا، غور و فکر کرنا',
        'fa': 'اندیشیدن، تامل کردن',
        'ps': 'فکر کول، اندیښنه',
        'tr': 'Düşünmek, fikir yürütmek',
      },
      frequencyRank: 6,
    ),
    // 7. ʿ-M-L
    RootSeed(
      id: 'root_aml',
      rootLetters: 'ع-م-ل',
      coreMeanings: {
        'en': 'Working, acting, making, doing',
        'ur': 'کام کرنا، عمل کرنا، بنانا',
        'fa': 'کار کردن، عمل نمودن',
        'ps': 'کار کول، عمل کول',
        'tr': 'Çalışmak, amel etmek, yapmak',
      },
      frequencyRank: 7,
    ),
    // 8. Q-R-ʾ
    RootSeed(
      id: 'root_qra',
      rootLetters: 'ق-ر-أ',
      coreMeanings: {
        'en': 'Reading, reciting, compiling, proclaiming',
        'ur': 'پڑھنا، تلاوت کرنا',
        'fa': 'خواندن، قرائت کردن',
        'ps': 'لوستل، تلاوت کول',
        'tr': 'Okumak, tilavet etmek',
      },
      frequencyRank: 8,
    ),
    // 9. Kh-B-R
    RootSeed(
      id: 'root_khbr',
      rootLetters: 'خ-ب-ر',
      coreMeanings: {
        'en': 'Knowing, notifying, informing, testing',
        'ur': 'خبر حاصل کرنا، آگاہ ہونا',
        'fa': 'آگاه شدن، خبر یافتن',
        'ps': 'خبریدل، معلومات ترلاسه کول',
        'tr': 'Haber almak, bilgili olmak',
      },
      frequencyRank: 9,
    ),
    // 10. Ṣ-Ḥ-F
    RootSeed(
      id: 'root_shf',
      rootLetters: 'ص-ح-ف',
      coreMeanings: {
        'en': 'Spreading out leaves, scriptures, writing pages',
        'ur': 'اوراق لکھنا، صحیفہ بنانا',
        'fa': 'برگ نگاشتن، نگارش صحیفه',
        'ps': 'پاڼې لیکل، صحیفه',
        'tr': 'Sayfa açmak, basmak, yazmak',
      },
      frequencyRank: 10,
    ),
  ];

  static const List<PatternSeed> patterns = [
    PatternSeed(
      id: 'wazn_faala',
      patternNameArabic: 'فَعَلَ',
      transliteration: 'Faʿala',
      patternType: 'form_i_past_verb',
      slotTemplate: '[R1]َ[R2]َ[R3]َ',
      semanticFunctions: {
        'en': 'Base Form I Past Verb',
        'ur': 'فعل ماضی معروف ثلاثی مجرد',
        'fa': 'فعل گذشته ساده',
        'ps': 'تېر مهال فعل',
        'tr': 'Sülasi mücerred mazi fiil',
      },
    ),
    PatternSeed(
      id: 'wazn_fail',
      patternNameArabic: 'فَاعِل',
      transliteration: 'Fāʿil',
      patternType: 'active_participle',
      slotTemplate: '[R1]َا[R2]ِ[R3]',
      semanticFunctions: {
        'en': 'Active Participle (Doer of the action)',
        'ur': 'اسم فاعل',
        'fa': 'صفت فاعلی',
        'ps': 'فاعل نوم',
        'tr': 'İsm-i fail (yapan / eden)',
      },
    ),
    PatternSeed(
      id: 'wazn_maful',
      patternNameArabic: 'مَفْعُول',
      transliteration: 'Mafʿūl',
      patternType: 'passive_participle',
      slotTemplate: 'مَـ[R1]ْـ[R2]ُو[R3]',
      semanticFunctions: {
        'en': 'Passive Participle (Receiver of the action)',
        'ur': 'اسم مفعول',
        'fa': 'صفت مفعولی',
        'ps': 'مفعول نوم',
        'tr': 'İsm-i meful (yapılan / maruz kalan)',
      },
    ),
    PatternSeed(
      id: 'wazn_mafal',
      patternNameArabic: 'مَفْعَل',
      transliteration: 'Mafʿal',
      patternType: 'noun_of_place_or_time',
      slotTemplate: 'مَـ[R1]ْـ[R2]َـ[R3]',
      semanticFunctions: {
        'en': 'Noun of Place or Time',
        'ur': 'اسم ظرف مکان یا زمان',
        'fa': 'اسم مکان یا زمان',
        'ps': 'د ځای یا وخت نوم',
        'tr': 'İsm-i mekân veya zaman',
      },
    ),
    PatternSeed(
      id: 'wazn_mafalah',
      patternNameArabic: 'مَفْعَلَة',
      transliteration: 'Mafʿalah',
      patternType: 'place_of_abundance',
      slotTemplate: 'مَـ[R1]ْـ[R2]َـ[R3]َة',
      semanticFunctions: {
        'en': 'Place of Abundance or Institutional Location',
        'ur': 'اسم ظرف مکان برائے کثرت',
        'fa': 'اسم مکان با پسوند کثرت',
        'ps': 'د ډیرښت ځای',
        'tr': 'Çokluk veya kurumsal mekân ismi',
      },
    ),
    PatternSeed(
      id: 'wazn_fial',
      patternNameArabic: 'فِعَال',
      transliteration: 'Fiʿāl',
      patternType: 'nominal_instrument_or_concrete',
      slotTemplate: '[R1]ِـ[R2]َـا[R3]',
      semanticFunctions: {
        'en': 'Concrete Noun or Device Instrument',
        'ur': 'اسم جامد یا آلہ',
        'fa': 'اسم عین یا ابزار',
        'ps': 'جامد یا وسیله نوم',
        'tr': 'Somut isim veya alet',
      },
    ),
    PatternSeed(
      id: 'wazn_fail_attribute',
      patternNameArabic: 'فَعِيل',
      transliteration: 'Faʿīl',
      patternType: 'assimilated_adjective_intensive',
      slotTemplate: '[R1]َـ[R2]ِـيـ[R3]',
      semanticFunctions: {
        'en': 'Permanent Attribute or Intensive Description',
        'ur': 'صفت مشبہ یا مبالغہ',
        'fa': 'صفت مشبهه',
        'ps': 'تلپاتې صفت',
        'tr': 'Sıfat-ı müşebbehe (sürekli nitelik)',
      },
    ),
    PatternSeed(
      id: 'wazn_tafil',
      patternNameArabic: 'تَفْعِيل',
      transliteration: 'Tafʿīl',
      patternType: 'form_ii_verbal_noun',
      slotTemplate: 'تَـ[R1]ْـ[R2]ِـيـ[R3]',
      semanticFunctions: {
        'en': 'Form II Verbal Noun (Intensive / Causative Action)',
        'ur': 'مصدر باب تفعیل',
        'fa': 'مصدر باب تفعیل',
        'ps': 'د تفعیل باب مصدر',
        'tr': "Tef'il babı masdarı",
      },
    ),
  ];

  static const List<VocabSeed> vocabulary = [
    // ROOT 1: K-T-B (5 words)
    VocabSeed(
      id: 'vocab_ktb_1',
      rootId: 'root_ktb',
      patternId: 'wazn_faala',
      arabicVocalized: 'كَتَبَ',
      arabicUnvocalized: 'كتب',
      transliteration: 'Kataba',
      translations: {
        'en': 'He wrote',
        'ur': 'اس نے لکھا',
        'fa': 'او نوشت',
        'ps': 'هغه ولیکل',
        'tr': 'O yazdı',
      },
      cognates: {
        'ur': {'is_cognate': false, 'word': 'لکھا', 'note': 'Root K-T-B known via derivatives'},
        'fa': {'is_cognate': false, 'word': 'نوشت', 'note': 'Root K-T-B known via derivatives'},
        'ps': {'is_cognate': false, 'word': 'ولیکل', 'note': 'Root K-T-B known via derivatives'},
        'tr': {'is_cognate': false, 'word': 'yazdı', 'note': 'Root K-T-B known via derivatives'},
        'en': {'is_cognate': false, 'word': 'wrote'},
      },
      audioAssetPath: 'assets/audio/vocab/kataba.opus',
    ),
    VocabSeed(
      id: 'vocab_ktb_2',
      rootId: 'root_ktb',
      patternId: 'wazn_fail',
      arabicVocalized: 'كَاتِب',
      arabicUnvocalized: 'كاتب',
      transliteration: 'Kātib',
      translations: {
        'en': 'Writer / Author / Clerk',
        'ur': 'لکھنے والا / کاتب / مصنف',
        'fa': 'نویسنده / کاتب / نگارنده',
        'ps': 'لیکوال / کاتب',
        'tr': 'Yazar / Kâtip / Yazman',
      },
      cognates: {
        'ur': {'is_cognate': true, 'word': 'کاتب', 'note': 'Direct cognate: scribe, copyist'},
        'fa': {'is_cognate': true, 'word': 'کاتب', 'note': 'Direct loanword: calligrapher, writer'},
        'ps': {'is_cognate': true, 'word': 'کاتب', 'note': 'Direct loanword: administrative scribe'},
        'tr': {'is_cognate': true, 'word': 'kâtip', 'note': 'Direct Ottoman loanword: clerk, scribe'},
        'en': {'is_cognate': false, 'word': 'writer', 'note': 'Literary loanword Katib in Middle Eastern history'},
      },
      audioAssetPath: 'assets/audio/vocab/katib.opus',
    ),
    VocabSeed(
      id: 'vocab_ktb_3',
      rootId: 'root_ktb',
      patternId: 'wazn_maful',
      arabicVocalized: 'مَكْتُوب',
      arabicUnvocalized: 'مكتوب',
      transliteration: 'Maktūb',
      translations: {
        'en': 'Written / Letter / Destiny',
        'ur': 'لکھا ہوا / خط / نصیب',
        'fa': 'نوشته شده / نامه / سرنوشت',
        'ps': 'لیکل شوی / مکتوب / لیک',
        'tr': 'Yazılı / Mektup / Yazgı',
      },
      cognates: {
        'ur': {'is_cognate': true, 'word': 'مکتوب', 'note': 'Literary word for epistolary letter or fate'},
        'fa': {'is_cognate': true, 'word': 'مکتوب', 'note': 'Written epistle or document'},
        'ps': {'is_cognate': true, 'word': 'مکتوب', 'note': 'Official letter / dispatch'},
        'tr': {'is_cognate': true, 'word': 'mektup', 'note': 'Everyday standard Turkish word for mail letter'},
        'en': {'is_cognate': true, 'word': 'maktub', 'note': 'Widely known through world literature as "it is written / destiny"'},
      },
      audioAssetPath: 'assets/audio/vocab/maktub.opus',
    ),
    VocabSeed(
      id: 'vocab_ktb_4',
      rootId: 'root_ktb',
      patternId: 'wazn_mafal',
      arabicVocalized: 'مَكْتَب',
      arabicUnvocalized: 'مكتب',
      transliteration: 'Maktab',
      translations: {
        'en': 'Office / Study Desk',
        'ur': 'دفتر / پڑھنے کی میز / مدرسہ',
        'fa': 'دفتر کار / میز مطالعه / مکتب فکری',
        'ps': 'دفتر / د کار میز / ښوونځی',
        'tr': 'Ofis / Çalışma Masası / Mektep',
      },
      cognates: {
        'ur': {'is_cognate': true, 'word': 'مکتب', 'note': 'Primary school or school of thought'},
        'fa': {'is_cognate': true, 'word': 'مکتب', 'note': 'School of thought or traditional academy'},
        'ps': {'is_cognate': true, 'word': 'مکتب', 'note': 'Standard Pashto term for school'},
        'tr': {'is_cognate': true, 'word': 'mektep', 'note': 'Historical and literary word for school'},
        'en': {'is_cognate': false, 'word': 'office / desk'},
      },
      audioAssetPath: 'assets/audio/vocab/maktab.opus',
    ),
    VocabSeed(
      id: 'vocab_ktb_5',
      rootId: 'root_ktb',
      patternId: 'wazn_fial',
      arabicVocalized: 'كِتَاب',
      arabicUnvocalized: 'كتاب',
      transliteration: 'Kitāb',
      translations: {
        'en': 'Book',
        'ur': 'کتاب',
        'fa': 'کتاب',
        'ps': 'کتاب',
        'tr': 'Kitap',
      },
      cognates: {
        'ur': {'is_cognate': true, 'word': 'کتاب', 'note': '100% direct lexical cognate'},
        'fa': {'is_cognate': true, 'word': 'کتاب', 'note': '100% direct lexical cognate'},
        'ps': {'is_cognate': true, 'word': 'کتاب', 'note': '100% direct lexical cognate'},
        'tr': {'is_cognate': true, 'word': 'kitap', 'note': 'Direct borrowing with terminal devoicing b->p'},
        'en': {'is_cognate': false, 'word': 'book', 'note': 'Recognized in Islamic studies contexts'},
      },
      audioAssetPath: 'assets/audio/vocab/kitab.opus',
    ),

    // ROOT 2: ʿ-L-M (5 words)
    VocabSeed(
      id: 'vocab_elm_1',
      rootId: 'root_elm',
      patternId: 'wazn_faala',
      arabicVocalized: 'عَلِمَ',
      arabicUnvocalized: 'علم',
      transliteration: 'ʿAlima',
      translations: {
        'en': 'He knew / learned',
        'ur': 'اس نے جانا / معلوم کیا',
        'fa': 'او دانست / آگاه شد',
        'ps': 'هغه پوه شو / خبر شو',
        'tr': 'O bildi / öğrendi',
      },
      cognates: {
        'ur': {'is_cognate': false, 'word': 'جانا'},
        'fa': {'is_cognate': false, 'word': 'دانست'},
        'ps': {'is_cognate': false, 'word': 'پوه شو'},
        'tr': {'is_cognate': false, 'word': 'bildi'},
        'en': {'is_cognate': false, 'word': 'knew'},
      },
      audioAssetPath: 'assets/audio/vocab/alima.opus',
    ),
    VocabSeed(
      id: 'vocab_elm_2',
      rootId: 'root_elm',
      patternId: 'wazn_fail',
      arabicVocalized: 'عَالِم',
      arabicUnvocalized: 'عالم',
      transliteration: 'ʿĀlim',
      translations: {
        'en': 'Scholar / Scientist',
        'ur': 'عالم / دانشمند',
        'fa': 'عالم / دانشمند',
        'ps': 'عالم / پوه',
        'tr': 'Âlim / Bilgin',
      },
      cognates: {
        'ur': {'is_cognate': true, 'word': 'عالم', 'note': 'Direct cognate: religious or secular scholar'},
        'fa': {'is_cognate': true, 'word': 'عالم', 'note': 'Direct cognate: knowledgeable person'},
        'ps': {'is_cognate': true, 'word': 'عالم', 'note': 'Direct cognate: religious scholar / erudite'},
        'tr': {'is_cognate': true, 'word': 'âlim', 'note': 'Direct loanword with circumflex on long a'},
        'en': {'is_cognate': true, 'word': 'alim', 'note': 'Used in academic and Islamic contexts (pl. Ulama)'},
      },
      audioAssetPath: 'assets/audio/vocab/alim.opus',
    ),
    VocabSeed(
      id: 'vocab_elm_3',
      rootId: 'root_elm',
      patternId: 'wazn_fial',
      arabicVocalized: 'عِلْم',
      arabicUnvocalized: 'علم',
      transliteration: 'ʿIlm',
      translations: {
        'en': 'Knowledge / Science',
        'ur': 'علم / دانائی',
        'fa': 'علم / دانش',
        'ps': 'علم / پوهه',
        'tr': 'İlim / Bilim',
      },
      cognates: {
        'ur': {'is_cognate': true, 'word': 'علم', 'note': '100% direct lexical cognate for science / learning'},
        'fa': {'is_cognate': true, 'word': 'علم', 'note': 'Direct cognate for science / knowledge'},
        'ps': {'is_cognate': true, 'word': 'علم', 'note': 'Direct cognate: knowledge and schooling'},
        'tr': {'is_cognate': true, 'word': 'ilim', 'note': 'Classical Turkish for branch of science or religious knowledge'},
        'en': {'is_cognate': false, 'word': 'knowledge / science'},
      },
      audioAssetPath: 'assets/audio/vocab/ilm.opus',
    ),
    VocabSeed(
      id: 'vocab_elm_4',
      rootId: 'root_elm',
      patternId: 'wazn_maful',
      arabicVocalized: 'مَعْلُوم',
      arabicUnvocalized: 'معلوم',
      transliteration: 'Maʿlūm',
      translations: {
        'en': 'Known / Evident / Definite',
        'ur': 'معلوم / جانا پہچانا',
        'fa': 'معلوم / آشکار / دانسته',
        'ps': 'معلوم / ښکاره',
        'tr': 'Malum / Bilinen / Belli',
      },
      cognates: {
        'ur': {'is_cognate': true, 'word': 'معلوم', 'note': 'Daily phrase: mujhe maloom hai (I know)'},
        'fa': {'is_cognate': true, 'word': 'معلوم', 'note': 'Daily expression: ma\'lum ast (it is clear)'},
        'ps': {'is_cognate': true, 'word': 'معلوم', 'note': 'Everyday word for clear / evident'},
        'tr': {'is_cognate': true, 'word': 'malum', 'note': 'Daily colloquial expression: malumunuz (as you know)'},
        'en': {'is_cognate': false, 'word': 'known'},
      },
      audioAssetPath: 'assets/audio/vocab/malum.opus',
    ),
    VocabSeed(
      id: 'vocab_elm_5',
      rootId: 'root_elm',
      patternId: 'wazn_tafil',
      arabicVocalized: 'تَعْلِيم',
      arabicUnvocalized: 'تعليم',
      transliteration: 'Taʿlīm',
      translations: {
        'en': 'Education / Instruction',
        'ur': 'تعلیم / تربیت',
        'fa': 'آموزش / تعلیم',
        'ps': 'ښوونه / تعلیم',
        'tr': 'Talim / Eğitim',
      },
      cognates: {
        'ur': {'is_cognate': true, 'word': 'تعلیم', 'note': 'Primary modern word for education'},
        'fa': {'is_cognate': true, 'word': 'تعلیم', 'note': 'Used in paired compound ta\'lim-o-tarbiyat'},
        'ps': {'is_cognate': true, 'word': 'تعلیم', 'note': 'Direct loanword for school education'},
        'tr': {'is_cognate': true, 'word': 'talim', 'note': 'Military drill or practical instruction'},
        'en': {'is_cognate': false, 'word': 'education'},
      },
      audioAssetPath: 'assets/audio/vocab/talim.opus',
    ),

    // ROOT 3: Ḥ-K-M (5 words)
    VocabSeed(
      id: 'vocab_hkm_1',
      rootId: 'root_hkm',
      patternId: 'wazn_faala',
      arabicVocalized: 'حَكَمَ',
      arabicUnvocalized: 'حكم',
      transliteration: 'Ḥakama',
      translations: {
        'en': 'He judged / ruled',
        'ur': 'اس نے فیصلہ کیا / حکومت کی',
        'fa': 'او حکم کرد / فرمانروایی نمود',
        'ps': 'هغه پرېکړه وکړه / حکم وکړ',
        'tr': 'O hükmetti / karar verdi',
      },
      cognates: {
        'ur': {'is_cognate': false, 'word': 'حکم کیا'},
        'fa': {'is_cognate': false, 'word': 'داوری کرد'},
        'ps': {'is_cognate': false, 'word': 'حکم وکړ'},
        'tr': {'is_cognate': false, 'word': 'hükmetti'},
        'en': {'is_cognate': false, 'word': 'ruled'},
      },
      audioAssetPath: 'assets/audio/vocab/hakama.opus',
    ),
    VocabSeed(
      id: 'vocab_hkm_2',
      rootId: 'root_hkm',
      patternId: 'wazn_fail',
      arabicVocalized: 'حَاكِم',
      arabicUnvocalized: 'حاكم',
      transliteration: 'Ḥākim',
      translations: {
        'en': 'Ruler / Governor / Magistrate',
        'ur': 'حاکم / حکمران',
        'fa': 'حاکم / فرمانروا',
        'ps': 'حاکم / واکمن',
        'tr': 'Hâkim / Yargıç',
      },
      cognates: {
        'ur': {'is_cognate': true, 'word': 'حاکم', 'note': 'Direct cognate: governor or ruler'},
        'fa': {'is_cognate': true, 'word': 'حاکم', 'note': 'Direct cognate: governor'},
        'ps': {'is_cognate': true, 'word': 'حاکم', 'note': 'District commissioner / ruler'},
        'tr': {'is_cognate': true, 'word': 'hâkim', 'note': 'Primary modern Turkish word for judge (in court)'},
        'en': {'is_cognate': false, 'word': 'ruler / judge'},
      },
      audioAssetPath: 'assets/audio/vocab/hakim.opus',
    ),
    VocabSeed(
      id: 'vocab_hkm_3',
      rootId: 'root_hkm',
      patternId: 'wazn_fail_attribute',
      arabicVocalized: 'حَكِيم',
      arabicUnvocalized: 'حكيم',
      transliteration: 'Ḥakīm',
      translations: {
        'en': 'Wise / Physician / Philosopher',
        'ur': 'حکیم / دانا / معالج',
        'fa': 'حکیم / فرزانه / پزشک سنتی',
        'ps': 'حکیم / هوښیار / طبیب',
        'tr': 'Hekim / Bilge / Tabip',
      },
      cognates: {
        'ur': {'is_cognate': true, 'word': 'حکیم', 'note': 'Physician in Unani herbal medicine or sage'},
        'fa': {'is_cognate': true, 'word': 'حکیم', 'note': 'Philosopher or sage (e.g. Hakim Ferdowsi)'},
        'ps': {'is_cognate': true, 'word': 'حکیم', 'note': 'Traditional doctor or philosopher'},
        'tr': {'is_cognate': true, 'word': 'hekim', 'note': 'Standard formal Turkish word for medical doctor'},
        'en': {'is_cognate': false, 'word': 'wise / doctor'},
      },
      audioAssetPath: 'assets/audio/vocab/hakeem.opus',
    ),
    VocabSeed(
      id: 'vocab_hkm_4',
      rootId: 'root_hkm',
      patternId: 'wazn_mafalah',
      arabicVocalized: 'مَحْكَمَة',
      arabicUnvocalized: 'محكمة',
      transliteration: 'Maḥkamah',
      translations: {
        'en': 'Courthouse / Tribunal',
        'ur': 'عدالت / محکمہ',
        'fa': 'دادگاه / محکمه',
        'ps': 'محکمه / عدالت',
        'tr': 'Mahkeme',
      },
      cognates: {
        'ur': {'is_cognate': true, 'word': 'محکمہ', 'note': 'In Urdu, shifted to government department'},
        'fa': {'is_cognate': true, 'word': 'محکمه', 'note': 'Courthouse (synonym of dadgah)'},
        'ps': {'is_cognate': true, 'word': 'محکمه', 'note': 'Standard Pashto legal term for court of law'},
        'tr': {'is_cognate': true, 'word': 'mahkeme', 'note': 'Universal modern Turkish term for law court'},
        'en': {'is_cognate': false, 'word': 'courthouse'},
      },
      audioAssetPath: 'assets/audio/vocab/mahkamah.opus',
    ),
    VocabSeed(
      id: 'vocab_hkm_5',
      rootId: 'root_hkm',
      patternId: 'wazn_fial',
      arabicVocalized: 'حِكْمَة',
      arabicUnvocalized: 'حكمة',
      transliteration: 'Ḥikmah',
      translations: {
        'en': 'Wisdom / Rationale',
        'ur': 'حکمت / دانائی',
        'fa': 'حکمت / فرزانگی',
        'ps': 'حکمت / هوښیارتیا',
        'tr': 'Hikmet / Bilgelik',
      },
      cognates: {
        'ur': {'is_cognate': true, 'word': 'حکمت', 'note': 'Direct cognate: wisdom or underlying rationale'},
        'fa': {'is_cognate': true, 'word': 'حکمت', 'note': 'Direct cognate: philosophy / wisdom'},
        'ps': {'is_cognate': true, 'word': 'حکمت', 'note': 'Direct cognate: wisdom'},
        'tr': {'is_cognate': true, 'word': 'hikmet', 'note': 'Direct loanword: profound wisdom or divine mystery'},
        'en': {'is_cognate': false, 'word': 'wisdom'},
      },
      audioAssetPath: 'assets/audio/vocab/hikmah.opus',
    ),

    // ROOT 4: D-R-S (5 words)
    VocabSeed(
      id: 'vocab_drs_1',
      rootId: 'root_drs',
      patternId: 'wazn_faala',
      arabicVocalized: 'دَرَسَ',
      arabicUnvocalized: 'درس',
      transliteration: 'Darasa',
      translations: {
        'en': 'He studied',
        'ur': 'اس نے پڑھا',
        'fa': 'او درس خواند',
        'ps': 'هغه زده کړه وکړه',
        'tr': 'O okudu / ders aldı',
      },
      cognates: {
        'ur': {'is_cognate': false, 'word': 'پڑھا'},
        'fa': {'is_cognate': false, 'word': 'درس خواند'},
        'ps': {'is_cognate': false, 'word': 'لوستل'},
        'tr': {'is_cognate': false, 'word': 'çalıştı'},
        'en': {'is_cognate': false, 'word': 'studied'},
      },
      audioAssetPath: 'assets/audio/vocab/darasa.opus',
    ),
    VocabSeed(
      id: 'vocab_drs_2',
      rootId: 'root_drs',
      patternId: 'wazn_fial',
      arabicVocalized: 'دَرْس',
      arabicUnvocalized: 'درس',
      transliteration: 'Dars',
      translations: {
        'en': 'Lesson / Lecture',
        'ur': 'سبق / درس',
        'fa': 'درس / آموزه',
        'ps': 'درس / لوست',
        'tr': 'Ders',
      },
      cognates: {
        'ur': {'is_cognate': true, 'word': 'درس', 'note': '100% direct cognate for formal lesson or lecture'},
        'fa': {'is_cognate': true, 'word': 'درس', 'note': '100% standard everyday Persian word for lesson'},
        'ps': {'is_cognate': true, 'word': 'درس', 'note': 'Standard Pashto word for school lesson'},
        'tr': {'is_cognate': true, 'word': 'ders', 'note': 'Universal Turkish word for course or classroom lesson'},
        'en': {'is_cognate': false, 'word': 'lesson'},
      },
      audioAssetPath: 'assets/audio/vocab/dars.opus',
    ),
    VocabSeed(
      id: 'vocab_drs_3',
      rootId: 'root_drs',
      patternId: 'wazn_mafalah',
      arabicVocalized: 'مَدْرَسَة',
      arabicUnvocalized: 'مدرسة',
      transliteration: 'Madrasah',
      translations: {
        'en': 'School / Academy',
        'ur': 'مدرسہ / اسکول',
        'fa': 'مدرسه / دبستان',
        'ps': 'مدرسه / ښوونځی',
        'tr': 'Medrese / Okul',
      },
      cognates: {
        'ur': {'is_cognate': true, 'word': 'مدرسہ', 'note': 'School or seminary'},
        'fa': {'is_cognate': true, 'word': 'مدرسه', 'note': 'Standard modern Persian word for any school'},
        'ps': {'is_cognate': true, 'word': 'مدرسه', 'note': 'Islamic school or academy'},
        'tr': {'is_cognate': true, 'word': 'medrese', 'note': 'Historical collegiate madrasa'},
        'en': {'is_cognate': true, 'word': 'madrasa', 'note': 'Recognized English dictionary loanword'},
      },
      audioAssetPath: 'assets/audio/vocab/madrasah.opus',
    ),
    VocabSeed(
      id: 'vocab_drs_4',
      rootId: 'root_drs',
      patternId: 'wazn_fail',
      arabicVocalized: 'مُدَرِّس',
      arabicUnvocalized: 'مدرس',
      transliteration: 'Mudarris',
      translations: {
        'en': 'Teacher / Lecturer',
        'ur': 'استاد / مدرس',
        'fa': 'مدرس / استاد',
        'ps': 'ښوونکی / مدرس',
        'tr': 'Müderris / Öğretmen',
      },
      cognates: {
        'ur': {'is_cognate': true, 'word': 'مدرس', 'note': 'Seminary teacher or educator'},
        'fa': {'is_cognate': true, 'word': 'مدرس', 'note': 'University lecturer or instructor'},
        'ps': {'is_cognate': true, 'word': 'مدرس', 'note': 'Instructor in a school'},
        'tr': {'is_cognate': true, 'word': 'müderris', 'note': 'Ottoman academic rank for university professor'},
        'en': {'is_cognate': false, 'word': 'teacher'},
      },
      audioAssetPath: 'assets/audio/vocab/mudarris.opus',
    ),
    VocabSeed(
      id: 'vocab_drs_5',
      rootId: 'root_drs',
      patternId: 'wazn_tafil',
      arabicVocalized: 'تَدْرِيس',
      arabicUnvocalized: 'تدريس',
      transliteration: 'Tadrīs',
      translations: {
        'en': 'Instruction / Teaching',
        'ur': 'پڑھانا / تدریس',
        'fa': 'تدریس / آموزش دادن',
        'ps': 'تدریس / ښوونه',
        'tr': 'Tedrisat / Öğretim',
      },
      cognates: {
        'ur': {'is_cognate': true, 'word': 'تدریس', 'note': 'Formal Urdu term for teaching profession'},
        'fa': {'is_cognate': true, 'word': 'تدریس', 'note': 'Formal term: heyeate tadris (teaching staff)'},
        'ps': {'is_cognate': true, 'word': 'تدریس', 'note': 'Academic pedagogy and teaching'},
        'tr': {'is_cognate': true, 'word': 'tedrisat', 'note': 'Institutional curriculum / pedagogy'},
        'en': {'is_cognate': false, 'word': 'teaching'},
      },
      audioAssetPath: 'assets/audio/vocab/tadris.opus',
    ),

    // ROOT 5: S-L-M (5 words)
    VocabSeed(
      id: 'vocab_slm_1',
      rootId: 'root_slm',
      patternId: 'wazn_fial',
      arabicVocalized: 'سَلَام',
      arabicUnvocalized: 'سلام',
      transliteration: 'Salām',
      translations: {
        'en': 'Peace / Greeting',
        'ur': 'امن / سلام',
        'fa': 'آرامش / سلام',
        'ps': 'امن / سلام',
        'tr': 'Barış / Selam',
      },
      cognates: {
        'ur': {'is_cognate': true, 'word': 'سلام', 'note': 'Universal greeting and peace'},
        'fa': {'is_cognate': true, 'word': 'سلام', 'note': 'Universal greeting (Salam)'},
        'ps': {'is_cognate': true, 'word': 'سلام', 'note': 'Universal greeting (Salam)'},
        'tr': {'is_cognate': true, 'word': 'selam', 'note': 'Universal greeting (Selam)'},
        'en': {'is_cognate': true, 'word': 'salam', 'note': 'Recognized greeting worldwide'},
      },
      audioAssetPath: 'assets/audio/vocab/salam.opus',
    ),
    VocabSeed(
      id: 'vocab_slm_2',
      rootId: 'root_slm',
      patternId: 'wazn_fail',
      arabicVocalized: 'مُسْلِم',
      arabicUnvocalized: 'مسلم',
      transliteration: 'Muslim',
      translations: {
        'en': 'Muslim / One who submits to peace',
        'ur': 'مسلمان / باوفا',
        'fa': 'مسلمان',
        'ps': 'مسلمان',
        'tr': 'Müslüman',
      },
      cognates: {
        'ur': {'is_cognate': true, 'word': 'مسلمان', 'note': 'Cognate via Persian plural suffix -an'},
        'fa': {'is_cognate': true, 'word': 'مسلمان', 'note': 'Cognate with suffix -an'},
        'ps': {'is_cognate': true, 'word': 'مسلمان', 'note': 'Direct cognate'},
        'tr': {'is_cognate': true, 'word': 'müslüman', 'note': 'Turkish loanword from Persian'},
        'en': {'is_cognate': true, 'word': 'Muslim', 'note': 'Worldwide religious denomination'},
      },
      audioAssetPath: 'assets/audio/vocab/muslim.opus',
    ),
    VocabSeed(
      id: 'vocab_slm_3',
      rootId: 'root_slm',
      patternId: 'wazn_fial',
      arabicVocalized: 'سَلَامَة',
      arabicUnvocalized: 'سلامة',
      transliteration: 'Salāmah',
      translations: {
        'en': 'Safety / Well-being',
        'ur': 'حفاظت / سلامتی',
        'fa': 'تندرستی / سلامت',
        'ps': 'خوندیوالی / سلامتي',
        'tr': 'Güvenlik / Selamet',
      },
      cognates: {
        'ur': {'is_cognate': true, 'word': 'سلامتی', 'note': 'Direct cognate for safety and protection'},
        'fa': {'is_cognate': true, 'word': 'سلامت', 'note': 'Everyday word for health / well-being'},
        'ps': {'is_cognate': true, 'word': 'سلامتي', 'note': 'Direct cognate for security'},
        'tr': {'is_cognate': true, 'word': 'selamet', 'note': 'Salvation, safety, safe deliverance'},
        'en': {'is_cognate': false, 'word': 'safety'},
      },
      audioAssetPath: 'assets/audio/vocab/salamah.opus',
    ),
    VocabSeed(
      id: 'vocab_slm_4',
      rootId: 'root_slm',
      patternId: 'wazn_faala',
      arabicVocalized: 'سَلَّمَ',
      arabicUnvocalized: 'سلم',
      transliteration: 'Sallama',
      translations: {
        'en': 'He handed over / greeted',
        'ur': 'اس نے سلام کیا / حوالے کیا',
        'fa': 'او درود فرستاد / تحویل داد',
        'ps': 'هغه سلام وکړ / وسپاره',
        'tr': 'O teslim etti / selam verdi',
      },
      cognates: {
        'ur': {'is_cognate': false, 'word': 'حوالے کیا'},
        'fa': {'is_cognate': false, 'word': 'تسلیم کرد'},
        'ps': {'is_cognate': false, 'word': 'وسپاره'},
        'tr': {'is_cognate': false, 'word': 'teslim etti'},
        'en': {'is_cognate': false, 'word': 'handed over'},
      },
      audioAssetPath: 'assets/audio/vocab/sallama.opus',
    ),
    VocabSeed(
      id: 'vocab_slm_5',
      rootId: 'root_slm',
      patternId: 'wazn_fail_attribute',
      arabicVocalized: 'سَلِيم',
      arabicUnvocalized: 'سليم',
      transliteration: 'Salīm',
      translations: {
        'en': 'Sound / Flawless / Safe',
        'ur': 'درست / سلیم الطبع / بے عیب',
        'fa': 'سالم / درستکار',
        'ps': 'روغ / سم / بې عیبه',
        'tr': 'Selim / Sağlam / Kusursuz',
      },
      cognates: {
        'ur': {'is_cognate': true, 'word': 'سلیم', 'note': 'Aql-e-Saleem (sound intellect)'},
        'fa': {'is_cognate': true, 'word': 'سلیم', 'note': 'Sound nature or clean character'},
        'ps': {'is_cognate': true, 'word': 'سلیم', 'note': 'Proper noun and sound mind'},
        'tr': {'is_cognate': true, 'word': 'selim', 'note': 'Benign / sound (e.g. aklıselim: common sense)'},
        'en': {'is_cognate': false, 'word': 'sound / whole'},
      },
      audioAssetPath: 'assets/audio/vocab/salim.opus',
    ),

    // ROOT 6: F-K-R (5 words)
    VocabSeed(
      id: 'vocab_fkr_1',
      rootId: 'root_fkr',
      patternId: 'wazn_faala',
      arabicVocalized: 'فَكَّرَ',
      arabicUnvocalized: 'فكر',
      transliteration: 'Fakkara',
      translations: {
        'en': 'He thought / pondered',
        'ur': 'اس نے سوچا / غور کیا',
        'fa': 'او اندیشید / فکر کرد',
        'ps': 'هغه فکر وکړ',
        'tr': 'O düşündü',
      },
      cognates: {
        'ur': {'is_cognate': false, 'word': 'سوچا'},
        'fa': {'is_cognate': false, 'word': 'اندیشید'},
        'ps': {'is_cognate': false, 'word': 'فکر وکړ'},
        'tr': {'is_cognate': false, 'word': 'düşündü'},
        'en': {'is_cognate': false, 'word': 'thought'},
      },
      audioAssetPath: 'assets/audio/vocab/fakkara.opus',
    ),
    VocabSeed(
      id: 'vocab_fkr_2',
      rootId: 'root_fkr',
      patternId: 'wazn_fial',
      arabicVocalized: 'فِكْر',
      arabicUnvocalized: 'فكر',
      transliteration: 'Fikr',
      translations: {
        'en': 'Thought / Ideology / Mind',
        'ur': 'سوچ / فکر / نظریہ',
        'fa': 'اندیشه / فکر / باور',
        'ps': 'فکر / اندیښنه',
        'tr': 'Fikir / Düşünce',
      },
      cognates: {
        'ur': {'is_cognate': true, 'word': 'فکر', 'note': 'Direct cognate: thought or anxiety/care'},
        'fa': {'is_cognate': true, 'word': 'فکر', 'note': 'Everyday word for thought/intellect'},
        'ps': {'is_cognate': true, 'word': 'فکر', 'note': 'Everyday word for thought'},
        'tr': {'is_cognate': true, 'word': 'fikir', 'note': 'Primary modern Turkish word for idea/thought'},
        'en': {'is_cognate': false, 'word': 'thought'},
      },
      audioAssetPath: 'assets/audio/vocab/fikr.opus',
    ),
    VocabSeed(
      id: 'vocab_fkr_3',
      rootId: 'root_fkr',
      patternId: 'wazn_fial',
      arabicVocalized: 'فِكْرَة',
      arabicUnvocalized: 'فكرة',
      transliteration: 'Fikrah',
      translations: {
        'en': 'Idea / Concept',
        'ur': 'تصور / خیال / نظریہ',
        'fa': 'ایده / نظریه / فکر',
        'ps': 'نظر / خیال / ایده',
        'tr': 'Fikir / Görüş',
      },
      cognates: {
        'ur': {'is_cognate': true, 'word': 'فکر', 'note': 'Root shared'},
        'fa': {'is_cognate': true, 'word': 'فکرت', 'note': 'Classical literary form fekrat'},
        'ps': {'is_cognate': true, 'word': 'فکر', 'note': 'Root shared'},
        'tr': {'is_cognate': true, 'word': 'fikir', 'note': 'Root shared with vowel harmony'},
        'en': {'is_cognate': false, 'word': 'idea'},
      },
      audioAssetPath: 'assets/audio/vocab/fikrah.opus',
    ),
    VocabSeed(
      id: 'vocab_fkr_4',
      rootId: 'root_fkr',
      patternId: 'wazn_fail',
      arabicVocalized: 'مُفَكِّر',
      arabicUnvocalized: 'مفكر',
      transliteration: 'Mufakkir',
      translations: {
        'en': 'Thinker / Intellectual',
        'ur': 'دانشور / مفکر',
        'fa': 'اندیشمند / متفکر',
        'ps': 'پوه / مفکر',
        'tr': 'Mütefekkir / Düşünür',
      },
      cognates: {
        'ur': {'is_cognate': true, 'word': 'مفکر', 'note': 'Title: Mufakkir-e-Islam'},
        'fa': {'is_cognate': true, 'word': 'متفکر', 'note': 'Cognate form V motafakker'},
        'ps': {'is_cognate': true, 'word': 'مفکر', 'note': 'Philosophical thinker'},
        'tr': {'is_cognate': true, 'word': 'mütefekkir', 'note': 'Ottoman/formal Turkish for intellectual'},
        'en': {'is_cognate': false, 'word': 'thinker'},
      },
      audioAssetPath: 'assets/audio/vocab/mufakkir.opus',
    ),
    VocabSeed(
      id: 'vocab_fkr_5',
      rootId: 'root_fkr',
      patternId: 'wazn_tafil',
      arabicVocalized: 'تَفَكُّر',
      arabicUnvocalized: 'تفكر',
      transliteration: 'Tafakkur',
      translations: {
        'en': 'Deep Contemplation / Meditation',
        'ur': 'گہری سوچ / تفکر',
        'fa': 'اندیشه ژرف / تفکر',
        'ps': 'ژور فکر / تفکر',
        'tr': 'Tefekkür / Derin Düşünce',
      },
      cognates: {
        'ur': {'is_cognate': true, 'word': 'تفکر', 'note': 'Direct cognate: spiritual contemplation'},
        'fa': {'is_cognate': true, 'word': 'تفکر', 'note': 'Standard formal word for contemplation'},
        'ps': {'is_cognate': true, 'word': 'تفکر', 'note': 'Cognate for meditation'},
        'tr': {'is_cognate': true, 'word': 'tefekkür', 'note': 'Direct loanword: spiritual/philosophical reflection'},
        'en': {'is_cognate': false, 'word': 'contemplation'},
      },
      audioAssetPath: 'assets/audio/vocab/tafakkur.opus',
    ),

    // ROOT 7: ʿ-M-L (5 words)
    VocabSeed(
      id: 'vocab_aml_1',
      rootId: 'root_aml',
      patternId: 'wazn_faala',
      arabicVocalized: 'عَمِلَ',
      arabicUnvocalized: 'عمل',
      transliteration: 'ʿAmila',
      translations: {
        'en': 'He worked / acted',
        'ur': 'اس نے کام کیا / عمل کیا',
        'fa': 'او کار کرد / عمل نمود',
        'ps': 'هغه کار وکړ / عمل وکړ',
        'tr': 'O çalıştı / amel etti',
      },
      cognates: {
        'ur': {'is_cognate': false, 'word': 'کام کیا'},
        'fa': {'is_cognate': false, 'word': 'عمل کرد'},
        'ps': {'is_cognate': false, 'word': 'عمل وکړ'},
        'tr': {'is_cognate': false, 'word': 'amel etti'},
        'en': {'is_cognate': false, 'word': 'worked'},
      },
      audioAssetPath: 'assets/audio/vocab/amila.opus',
    ),
    VocabSeed(
      id: 'vocab_aml_2',
      rootId: 'root_aml',
      patternId: 'wazn_fial',
      arabicVocalized: 'عَمَل',
      arabicUnvocalized: 'عمل',
      transliteration: 'ʿAmal',
      translations: {
        'en': 'Work / Action / Deed',
        'ur': 'کام / عمل / فعل',
        'fa': 'کار / عمل / کردار',
        'ps': 'کار / عمل',
        'tr': 'İş / Amel / Eylem',
      },
      cognates: {
        'ur': {'is_cognate': true, 'word': 'عمل', 'note': 'Everyday word for deed, operation, practice'},
        'fa': {'is_cognate': true, 'word': 'عمل', 'note': 'Action, surgery, or deed'},
        'ps': {'is_cognate': true, 'word': 'عمل', 'note': 'Practice or deed'},
        'tr': {'is_cognate': true, 'word': 'amel', 'note': 'Good deed in theology; also ameliyat (surgery)'},
        'en': {'is_cognate': false, 'word': 'deed'},
      },
      audioAssetPath: 'assets/audio/vocab/amal.opus',
    ),
    VocabSeed(
      id: 'vocab_aml_3',
      rootId: 'root_aml',
      patternId: 'wazn_fail',
      arabicVocalized: 'عَامِل',
      arabicUnvocalized: 'عامل',
      transliteration: 'ʿĀmil',
      translations: {
        'en': 'Worker / Factor / Agent',
        'ur': 'مزدور / عامل / محرک',
        'fa': 'کارگر / عامل / سبب',
        'ps': 'کارګر / لامل / عامل',
        'tr': 'İşçi / Âmil / Etken',
      },
      cognates: {
        'ur': {'is_cognate': true, 'word': 'عامل', 'note': 'Grammatical operator or influencing factor'},
        'fa': {'is_cognate': true, 'word': 'عامل', 'note': 'Primary modern word for cause or factor'},
        'ps': {'is_cognate': true, 'word': 'عامل', 'note': 'Influencing factor or actor'},
        'tr': {'is_cognate': true, 'word': 'âmil', 'note': 'Cause, motivating factor'},
        'en': {'is_cognate': false, 'word': 'factor'},
      },
      audioAssetPath: 'assets/audio/vocab/amil.opus',
    ),
    VocabSeed(
      id: 'vocab_aml_4',
      rootId: 'root_aml',
      patternId: 'wazn_mafal',
      arabicVocalized: 'مَعْمَل',
      arabicUnvocalized: 'معمل',
      transliteration: 'Maʿmal',
      translations: {
        'en': 'Laboratory / Workshop / Plant',
        'ur': 'کارخانہ / تجربہ گاہ',
        'fa': 'کارگاه / آزمایشگاه',
        'ps': 'کارځای / کارخونه',
        'tr': 'Atölye / Fabrika',
      },
      cognates: {
        'ur': {'is_cognate': true, 'word': 'معمل', 'note': 'Literary word for lab or distillery'},
        'fa': {'is_cognate': true, 'word': 'معمل', 'note': 'Historical workshop or lab'},
        'ps': {'is_cognate': false, 'word': 'کارځای'},
        'tr': {'is_cognate': true, 'word': 'mamul', 'note': 'Related passive: manufactured product'},
        'en': {'is_cognate': false, 'word': 'lab'},
      },
      audioAssetPath: 'assets/audio/vocab/mamal.opus',
    ),
    VocabSeed(
      id: 'vocab_aml_5',
      rootId: 'root_aml',
      patternId: 'wazn_fial',
      arabicVocalized: 'مُعَامَلَة',
      arabicUnvocalized: 'معاملة',
      transliteration: 'Muʿāmalah',
      translations: {
        'en': 'Transaction / Deal / Treatment',
        'ur': 'معاملہ / برتاؤ / سودا',
        'fa': 'معامله / داد و ستد / رفتار',
        'ps': 'معامله / راکړه ورکړه',
        'tr': 'Muamele / İşlem / Davranış',
      },
      cognates: {
        'ur': {'is_cognate': true, 'word': 'معاملہ', 'note': 'Everyday word for affair, matter, transaction'},
        'fa': {'is_cognate': true, 'word': 'معامله', 'note': 'Universal modern Persian word for financial trade or deal'},
        'ps': {'is_cognate': true, 'word': 'معامله', 'note': 'Universal word for deal or affair'},
        'tr': {'is_cognate': true, 'word': 'muamele', 'note': 'Interpersonal treatment or bureaucratic transaction'},
        'en': {'is_cognate': false, 'word': 'deal'},
      },
      audioAssetPath: 'assets/audio/vocab/muamalah.opus',
    ),

    // ROOT 8: Q-R-ʾ (5 words)
    VocabSeed(
      id: 'vocab_qra_1',
      rootId: 'root_qra',
      patternId: 'wazn_faala',
      arabicVocalized: 'قَرَأَ',
      arabicUnvocalized: 'قرأ',
      transliteration: 'Qaraʾa',
      translations: {
        'en': 'He read / recited',
        'ur': 'اس نے پڑھا / تلاوت کی',
        'fa': 'او خواند / تلاوت کرد',
        'ps': 'هغه ولوست / تلاوت یې کړ',
        'tr': 'O okudu / tilavet etti',
      },
      cognates: {
        'ur': {'is_cognate': false, 'word': 'پڑھا'},
        'fa': {'is_cognate': false, 'word': 'خواند'},
        'ps': {'is_cognate': false, 'word': 'ولوست'},
        'tr': {'is_cognate': false, 'word': 'okudu'},
        'en': {'is_cognate': false, 'word': 'read'},
      },
      audioAssetPath: 'assets/audio/vocab/qaraa.opus',
    ),
    VocabSeed(
      id: 'vocab_qra_2',
      rootId: 'root_qra',
      patternId: 'wazn_fail',
      arabicVocalized: 'قَارِئ',
      arabicUnvocalized: 'قارئ',
      transliteration: 'Qāriʾ',
      translations: {
        'en': 'Reader / Reciter',
        'ur': 'پڑھنے والا / قاری',
        'fa': 'خواننده / قاری قرآن',
        'ps': 'لوستونکی / قاري',
        'tr': 'Okuyucu / Kâri',
      },
      cognates: {
        'ur': {'is_cognate': true, 'word': 'قاری', 'note': 'Official Quran reciter'},
        'fa': {'is_cognate': true, 'word': 'قاری', 'note': 'Quran reciter'},
        'ps': {'is_cognate': true, 'word': 'قاري', 'note': 'Reciter'},
        'tr': {'is_cognate': true, 'word': 'kâri', 'note': 'Literary word for book reader or Quran reciter'},
        'en': {'is_cognate': true, 'word': 'qari', 'note': 'Islamic recitation term'},
      },
      audioAssetPath: 'assets/audio/vocab/qari.opus',
    ),
    VocabSeed(
      id: 'vocab_qra_3',
      rootId: 'root_qra',
      patternId: 'wazn_fial',
      arabicVocalized: 'قِرَاءَة',
      arabicUnvocalized: 'قراءة',
      transliteration: 'Qirāʾah',
      translations: {
        'en': 'Reading / Recitation Style',
        'ur': 'پڑھائی / قرأت',
        'fa': 'خواندن / قرائت',
        'ps': 'لوستل / قرائت',
        'tr': 'Okuma / Kıraat',
      },
      cognates: {
        'ur': {'is_cognate': true, 'word': 'قرأت', 'note': 'Canonical recitation discipline'},
        'fa': {'is_cognate': true, 'word': 'قرائت', 'note': 'Formal reading of documents or scripture'},
        'ps': {'is_cognate': true, 'word': 'قرائت', 'note': 'Reading'},
        'tr': {'is_cognate': true, 'word': 'kıraat', 'note': 'Style of reading, recital'},
        'en': {'is_cognate': false, 'word': 'reading'},
      },
      audioAssetPath: 'assets/audio/vocab/qiraah.opus',
    ),
    VocabSeed(
      id: 'vocab_qra_4',
      rootId: 'root_qra',
      patternId: 'wazn_fial',
      arabicVocalized: 'قُرْآن',
      arabicUnvocalized: 'قرآن',
      transliteration: 'Qurʾān',
      translations: {
        'en': 'The Quran / Sacred Recitation',
        'ur': 'قرآن مجید',
        'fa': 'قرآن کریم',
        'ps': 'قرآن شریف',
        'tr': "Kur'an-ı Kerim",
      },
      cognates: {
        'ur': {'is_cognate': true, 'word': 'قرآن', 'note': 'Direct cognate'},
        'fa': {'is_cognate': true, 'word': 'قرآن', 'note': 'Direct cognate'},
        'ps': {'is_cognate': true, 'word': 'قرآن', 'note': 'Direct cognate'},
        'tr': {'is_cognate': true, 'word': 'Kuran', 'note': 'Direct cognate'},
        'en': {'is_cognate': true, 'word': 'Quran', 'note': 'Worldwide proper noun'},
      },
      audioAssetPath: 'assets/audio/vocab/quran.opus',
    ),
    VocabSeed(
      id: 'vocab_qra_5',
      rootId: 'root_qra',
      patternId: 'wazn_maful',
      arabicVocalized: 'مَقْرُوء',
      arabicUnvocalized: 'مقروء',
      transliteration: 'Maqrūʾ',
      translations: {
        'en': 'Readable / Legible',
        'ur': 'پڑھا جانے والا / قابل فہم',
        'fa': 'خواندنی / قابل خواندن',
        'ps': 'لوستل کېدونکی',
        'tr': 'Okunaklı / Okunmuş',
      },
      cognates: {
        'ur': {'is_cognate': true, 'word': 'مقروء', 'note': 'Literary Urdu for legible text'},
        'fa': {'is_cognate': true, 'word': 'مقروء', 'note': 'Literary Persian for readable'},
        'ps': {'is_cognate': false, 'word': 'لوستل کېدونکی'},
        'tr': {'is_cognate': false, 'word': 'okunaklı'},
        'en': {'is_cognate': false, 'word': 'legible'},
      },
      audioAssetPath: 'assets/audio/vocab/maqru.opus',
    ),

    // ROOT 9: Kh-B-R (5 words)
    VocabSeed(
      id: 'vocab_khbr_1',
      rootId: 'root_khbr',
      patternId: 'wazn_fial',
      arabicVocalized: 'خَبَر',
      arabicUnvocalized: 'خبر',
      transliteration: 'Khabar',
      translations: {
        'en': 'News / Report / Item',
        'ur': 'اطلاع / خبر',
        'fa': 'آگاهی / خبر',
        'ps': 'معلومات / خبره',
        'tr': 'Haber / Bilgi',
      },
      cognates: {
        'ur': {'is_cognate': true, 'word': 'خبر', 'note': '100% everyday word for news'},
        'fa': {'is_cognate': true, 'word': 'خبر', 'note': '100% everyday word for news'},
        'ps': {'is_cognate': true, 'word': 'خبر', 'note': '100% everyday word for news/talk'},
        'tr': {'is_cognate': true, 'word': 'haber', 'note': 'Universal Turkish word for news broadcast/item'},
        'en': {'is_cognate': false, 'word': 'news'},
      },
      audioAssetPath: 'assets/audio/vocab/khabar.opus',
    ),
    VocabSeed(
      id: 'vocab_khbr_2',
      rootId: 'root_khbr',
      patternId: 'wazn_fail_attribute',
      arabicVocalized: 'خَبِير',
      arabicUnvocalized: 'خبير',
      transliteration: 'Khabīr',
      translations: {
        'en': 'Expert / Specialist / All-Aware',
        'ur': 'ماہر / باخبر / خبیر',
        'fa': 'کارشناس / آگاه / خبیر',
        'ps': 'ماهر / پوه / خبیر',
        'tr': 'Uzman / Bilirkişi / Haberdar',
      },
      cognates: {
        'ur': {'is_cognate': true, 'word': 'خبیر', 'note': 'Divine attribute: Al-Khabeer (All-Aware)'},
        'fa': {'is_cognate': true, 'word': 'خبره', 'note': 'Persian khobreh means specialist / expert'},
        'ps': {'is_cognate': true, 'word': 'باخبره', 'note': 'Well-informed person'},
        'tr': {'is_cognate': true, 'word': 'haberdar', 'note': 'Informed / cognizant'},
        'en': {'is_cognate': false, 'word': 'expert'},
      },
      audioAssetPath: 'assets/audio/vocab/khabir.opus',
    ),
    VocabSeed(
      id: 'vocab_khbr_3',
      rootId: 'root_khbr',
      patternId: 'wazn_fail',
      arabicVocalized: 'مُخْبِر',
      arabicUnvocalized: 'مخبر',
      transliteration: 'Mukhbir',
      translations: {
        'en': 'Informant / Reporter',
        'ur': 'جاسوس / مخبر',
        'fa': 'خبرنگار / مخبر',
        'ps': 'خبر ورکونکی / مخبر',
        'tr': 'Muhabir / Haberci',
      },
      cognates: {
        'ur': {'is_cognate': true, 'word': 'مخبر', 'note': 'Police informant or secret source'},
        'fa': {'is_cognate': true, 'word': 'مخبر', 'note': 'News reporter or informant'},
        'ps': {'is_cognate': true, 'word': 'مخبر', 'note': 'Informant'},
        'tr': {'is_cognate': true, 'word': 'muhabir', 'note': 'Standard Turkish for field reporter / journalist'},
        'en': {'is_cognate': false, 'word': 'reporter'},
      },
      audioAssetPath: 'assets/audio/vocab/mukhbir.opus',
    ),
    VocabSeed(
      id: 'vocab_khbr_4',
      rootId: 'root_khbr',
      patternId: 'wazn_fial',
      arabicVocalized: 'إِخْبَار',
      arabicUnvocalized: 'إخبار',
      transliteration: 'Ikhbār',
      translations: {
        'en': 'Notification / Briefing',
        'ur': 'اطلاع دینا / آگاہ کرنا',
        'fa': 'گزارش دادن / اعلام',
        'ps': 'خبر ورکول / اعلان',
        'tr': 'İhbar / Bildirme',
      },
      cognates: {
        'ur': {'is_cognate': true, 'word': 'اخباری', 'note': 'Pertaining to news (newspaper = akhbar)'},
        'fa': {'is_cognate': true, 'word': 'اخبار', 'note': 'Broken plural akhbar is standard for TV news'},
        'ps': {'is_cognate': true, 'word': 'اخبار', 'note': 'Newspaper'},
        'tr': {'is_cognate': true, 'word': 'ihbar', 'note': 'Tip-off, reporting an offense to police'},
        'en': {'is_cognate': false, 'word': 'briefing'},
      },
      audioAssetPath: 'assets/audio/vocab/ikhbar.opus',
    ),
    VocabSeed(
      id: 'vocab_khbr_5',
      rootId: 'root_khbr',
      patternId: 'wazn_fial',
      arabicVocalized: 'اِسْتِخْبَارَات',
      arabicUnvocalized: 'استخبارات',
      transliteration: 'Istikhbārāt',
      translations: {
        'en': 'Intelligence Agency / Inquiries',
        'ur': 'محکمہ سراغ رسانی / استخبارات',
        'fa': 'سازمان اطلاعات / استخبارات',
        'ps': 'استخبارات / استخباراتي اداره',
        'tr': 'İstihbarat / Bilgi Toplama',
      },
      cognates: {
        'ur': {'is_cognate': true, 'word': 'استخبارات', 'note': 'Formal diplomatic intelligence terminology'},
        'fa': {'is_cognate': true, 'word': 'استخبارات', 'note': 'Official state intelligence services'},
        'ps': {'is_cognate': true, 'word': 'استخبارات', 'note': 'Official term for national intelligence directorate'},
        'tr': {'is_cognate': true, 'word': 'istihbarat', 'note': 'Universal modern Turkish term for intelligence service'},
        'en': {'is_cognate': false, 'word': 'intelligence agency'},
      },
      audioAssetPath: 'assets/audio/vocab/istikhbarat.opus',
    ),

    // ROOT 10: Ṣ-Ḥ-F (5 words)
    VocabSeed(
      id: 'vocab_shf_1',
      rootId: 'root_shf',
      patternId: 'wazn_fial',
      arabicVocalized: 'صَحِيفَة',
      arabicUnvocalized: 'صحيفة',
      transliteration: 'Ṣaḥīfah',
      translations: {
        'en': 'Newspaper / Page / Journal',
        'ur': 'صحیفہ / اخبار کا صفحہ',
        'fa': 'روزنامه / برگ / صحیفه',
        'ps': 'ورځپاڼه / پاڼه / صحیفه',
        'tr': 'Gazete / Sayfa / Sahife',
      },
      cognates: {
        'ur': {'is_cognate': true, 'word': 'صحیفہ', 'note': 'Sacred leaf or written tract'},
        'fa': {'is_cognate': true, 'word': 'صحیفه', 'note': 'Historical book or treatise (e.g. Sahifeh Sajjadiyeh)'},
        'ps': {'is_cognate': true, 'word': 'صحیفه', 'note': 'Scripture or page'},
        'tr': {'is_cognate': true, 'word': 'sahife', 'note': 'Classical Turkish for page (modernized to sayfa)'},
        'en': {'is_cognate': false, 'word': 'journal'},
      },
      audioAssetPath: 'assets/audio/vocab/sahifah.opus',
    ),
    VocabSeed(
      id: 'vocab_shf_2',
      rootId: 'root_shf',
      patternId: 'wazn_fial',
      arabicVocalized: 'صُحُف',
      arabicUnvocalized: 'صحف',
      transliteration: 'Ṣuḥuf',
      translations: {
        'en': 'Scriptures / Leaves / Scrolls',
        'ur': 'آسمانی صحیفے / صحف',
        'fa': 'صحیفه‌ها / نوشته‌های کهن',
        'ps': 'صحیفې / صحف',
        'tr': 'Suhuf / Kutsal Sayfalar',
      },
      cognates: {
        'ur': {'is_cognate': true, 'word': 'صحف', 'note': 'Quranic cognate: Suhuf Ibrahim wa Musa'},
        'fa': {'is_cognate': true, 'word': 'صحف', 'note': 'Ancient revealed scrolls'},
        'ps': {'is_cognate': true, 'word': 'صحف', 'note': 'Scriptures'},
        'tr': {'is_cognate': true, 'word': 'suhuf', 'note': 'Theological pages revealed to prophets'},
        'en': {'is_cognate': false, 'word': 'scrolls'},
      },
      audioAssetPath: 'assets/audio/vocab/suhuf.opus',
    ),
    VocabSeed(
      id: 'vocab_shf_3',
      rootId: 'root_shf',
      patternId: 'wazn_fail',
      arabicVocalized: 'صَحَفِيّ',
      arabicUnvocalized: 'صحفي',
      transliteration: 'Ṣaḥafiyy',
      translations: {
        'en': 'Journalist / Press Reporter',
        'ur': 'صحافی / نامہ نگار',
        'fa': 'روزنامه‌نگار / خبرنگار',
        'ps': 'ژورنالیست / صحافي',
        'tr': 'Gazeteci / Muhabir',
      },
      cognates: {
        'ur': {'is_cognate': true, 'word': 'صحافی', 'note': 'Standard modern Urdu word for journalist'},
        'fa': {'is_cognate': true, 'word': 'صحاف', 'note': 'Bookbinder / publisher in Persian'},
        'ps': {'is_cognate': true, 'word': 'صحافي', 'note': 'Journalist'},
        'tr': {'is_cognate': true, 'word': 'sahaf', 'note': 'Second-hand antique bookseller'},
        'en': {'is_cognate': false, 'word': 'journalist'},
      },
      audioAssetPath: 'assets/audio/vocab/sahafiyy.opus',
    ),
    VocabSeed(
      id: 'vocab_shf_4',
      rootId: 'root_shf',
      patternId: 'wazn_fial',
      arabicVocalized: 'صِحَافَة',
      arabicUnvocalized: 'صحافة',
      transliteration: 'Ṣiḥāfah',
      translations: {
        'en': 'Journalism / The Press',
        'ur': 'صحافت / اخباری شعبہ',
        'fa': 'روزنامه‌نگاری / مطبوعات',
        'ps': 'ژورنالیزم / صحافت',
        'tr': 'Basın / Gazetecilik',
      },
      cognates: {
        'ur': {'is_cognate': true, 'word': 'صحافت', 'note': 'Standard modern Urdu word for journalism'},
        'fa': {'is_cognate': true, 'word': 'صحافت', 'note': 'Craft of bookbinding and journalism'},
        'ps': {'is_cognate': true, 'word': 'صحافت', 'note': 'Field of journalism'},
        'tr': {'is_cognate': false, 'word': 'gazetecilik'},
        'en': {'is_cognate': false, 'word': 'journalism'},
      },
      audioAssetPath: 'assets/audio/vocab/sihafah.opus',
    ),
    VocabSeed(
      id: 'vocab_shf_5',
      rootId: 'root_shf',
      patternId: 'wazn_faala',
      arabicVocalized: 'صَحَّفَ',
      arabicUnvocalized: 'صحف',
      transliteration: 'Ṣaḥḥafa',
      translations: {
        'en': 'He misread or misprinted a text',
        'ur': 'اس نے تحریر میں غلطی کی / تصحیف کی',
        'fa': 'او در نگارش دچار لغزش شد / تصحیف کرد',
        'ps': 'هغه په لیکنه کې تېروتنه وکړه',
        'tr': 'O metinde tashif yaptı / yanlış aktardı',
      },
      cognates: {
        'ur': {'is_cognate': true, 'word': 'تصحیف', 'note': 'Linguistic error of mistaking dot placements'},
        'fa': {'is_cognate': true, 'word': 'تصحیف', 'note': 'Critical manuscript correction term'},
        'ps': {'is_cognate': true, 'word': 'تصحیف', 'note': 'Copyist manuscript error'},
        'tr': {'is_cognate': true, 'word': 'tashif', 'note': 'Philological term for orthographic misreading'},
        'en': {'is_cognate': false, 'word': 'misprinted'},
      },
      audioAssetPath: 'assets/audio/vocab/sahhafa.opus',
    ),
  ];

  // Graded Stories (Level 1, Level 2, Level 3)
  static const StorySeed sampleStory = StorySeed(
    id: 'story_library_visit_1',
    titles: {
      'en': 'The Scholar in Baghdad',
      'ur': 'بغداد میں عالم',
      'fa': 'دانشمند در بغداد',
      'ps': 'په بغداد کې عالم',
      'tr': "Bağdat'taki Âlim",
    },
    difficultyLevel: 1,
    tokens: [
      StoryTokenSeed(
        vocabId: null,
        surfaceAr: 'أَمْسِ، ',
        surfaceBridge: {
          'en': 'Yesterday, ',
          'ur': 'کل، ',
          'fa': 'دیروز، ',
          'ps': 'پرون، ',
          'tr': 'Dün, ',
        },
      ),
      StoryTokenSeed(
        vocabId: 'vocab_elm_2', // alim
        surfaceAr: 'العَالِمُ',
        surfaceBridge: {
          'en': 'the scholar',
          'ur': 'عالم',
          'fa': 'دانشمند',
          'ps': 'عالم',
          'tr': 'âlim',
        },
      ),
      StoryTokenSeed(
        vocabId: null,
        surfaceAr: ' ذَهَبَ إِلَى ',
        surfaceBridge: {
          'en': ' went to ',
          'ur': ' تشریف لے گئے ',
          'fa': ' رفت به ',
          'ps': ' لاړ ',
          'tr': ' gitti ',
        },
      ),
      StoryTokenSeed(
        vocabId: 'vocab_ktb_4', // maktab
        surfaceAr: 'المَكْتَبِ',
        surfaceBridge: {
          'en': 'the office',
          'ur': 'دفتر',
          'fa': 'دفتر',
          'ps': 'دفتر ته',
          'tr': 'ofise',
        },
      ),
      StoryTokenSeed(
        vocabId: null,
        surfaceAr: ' لِيَقْرَأَ ',
        surfaceBridge: {
          'en': ' to read ',
          'ur': ' پڑھنے کے لیے ',
          'fa': ' تا بخواند ',
          'ps': ' ترڅو ولولي ',
          'tr': ' okumak için ',
        },
      ),
      StoryTokenSeed(
        vocabId: 'vocab_ktb_5', // kitab
        surfaceAr: 'كِتَابًا',
        surfaceBridge: {
          'en': 'a book',
          'ur': 'ایک کتاب',
          'fa': 'یک کتاب',
          'ps': 'یو کتاب',
          'tr': 'bir kitap',
        },
      ),
      StoryTokenSeed(
        vocabId: null,
        surfaceAr: ' عَنْ ',
        surfaceBridge: {
          'en': ' about ',
          'ur': ' کے متعلق ',
          'fa': ' درباره ',
          'ps': ' په اړه ',
          'tr': ' hakkında ',
        },
      ),
      StoryTokenSeed(
        vocabId: 'vocab_elm_3', // ilm
        surfaceAr: 'العِلْمِ',
        surfaceBridge: {
          'en': 'science',
          'ur': 'علم',
          'fa': 'دانش',
          'ps': 'علم',
          'tr': 'ilim',
        },
      ),
      StoryTokenSeed(
        vocabId: null,
        surfaceAr: ' وَ',
        surfaceBridge: {
          'en': ' and ',
          'ur': ' اور ',
          'fa': ' و ',
          'ps': ' او ',
          'tr': ' ve ',
        },
      ),
      StoryTokenSeed(
        vocabId: 'vocab_hkm_5', // hikmah
        surfaceAr: 'الحِكْمَةِ.',
        surfaceBridge: {
          'en': 'wisdom.',
          'ur': 'حکمت۔',
          'fa': 'حکمت.',
          'ps': 'حکمت.',
          'tr': 'hikmet.',
        },
      ),
    ],
  );

  static const StorySeed level2Story = StorySeed(
    id: 'story_wisdom_knowledge_2',
    titles: {
      'en': 'Wisdom & Knowledge',
      'ur': 'حکمت اور علم',
      'fa': 'حکمت و دانش',
      'ps': 'حکمت او پوهه',
      'tr': 'Hikmet ve İlim',
    },
    difficultyLevel: 2,
    tokens: [
      StoryTokenSeed(
        vocabId: null,
        surfaceAr: 'فِي ',
        surfaceBridge: {
          'en': 'In ',
          'ur': 'میں ',
          'fa': 'در ',
          'ps': 'په ',
          'tr': 'İçinde ',
        },
      ),
      StoryTokenSeed(
        vocabId: 'vocab_drs_3', // madrasah
        surfaceAr: 'المَدْرَسَةِ، ',
        surfaceBridge: {
          'en': 'the school, ',
          'ur': 'مدرسہ، ',
          'fa': 'مدرسه، ',
          'ps': 'ښوونځي، ',
          'tr': 'okulda, ',
        },
      ),
      StoryTokenSeed(
        vocabId: 'vocab_fkr_4', // mufakkir
        surfaceAr: 'المُفَكِّرُ',
        surfaceBridge: {
          'en': 'the thinker',
          'ur': 'مفکر',
          'fa': 'اندیشمند',
          'ps': 'فکر کوونکی',
          'tr': 'düşünür',
        },
      ),
      StoryTokenSeed(
        vocabId: null,
        surfaceAr: ' تَأَمَّلَ فِي ',
        surfaceBridge: {
          'en': ' reflected upon ',
          'ur': ' نے غور کیا ',
          'fa': ' تامل کرد درباره ',
          'ps': ' فکر وکړ په ',
          'tr': ' üzerine düşündü ',
        },
      ),
      StoryTokenSeed(
        vocabId: 'vocab_hkm_5', // hikmah
        surfaceAr: 'الحِكْمَةِ',
        surfaceBridge: {
          'en': 'wisdom',
          'ur': 'حکمت',
          'fa': 'فرزانگی',
          'ps': 'حکمت',
          'tr': 'hikmet',
        },
      ),
      StoryTokenSeed(
        vocabId: null,
        surfaceAr: ' وَقَالَ: ',
        surfaceBridge: {
          'en': ' and said: ',
          'ur': ' اور فرمایا: ',
          'fa': ' و گفت: ',
          'ps': ' او وویل: ',
          'tr': ' ve dedi ki: ',
        },
      ),
      StoryTokenSeed(
        vocabId: 'vocab_aml_2', // amal
        surfaceAr: 'العَمَلُ',
        surfaceBridge: {
          'en': 'Action',
          'ur': 'عمل',
          'fa': 'کردار',
          'ps': 'عمل',
          'tr': 'Eylem',
        },
      ),
      StoryTokenSeed(
        vocabId: null,
        surfaceAr: ' مَعَ ',
        surfaceBridge: {
          'en': ' with ',
          'ur': ' کے ساتھ ',
          'fa': ' همراه با ',
          'ps': ' سره ',
          'tr': ' ile ',
        },
      ),
      StoryTokenSeed(
        vocabId: 'vocab_elm_3', // ilm
        surfaceAr: 'العِلْمِ',
        surfaceBridge: {
          'en': 'knowledge',
          'ur': 'علم',
          'fa': 'دانش',
          'ps': 'پوهه',
          'tr': 'ilim',
        },
      ),
      StoryTokenSeed(
        vocabId: null,
        surfaceAr: ' خَيْرٌ لِـ',
        surfaceBridge: {
          'en': ' is noble for ',
          'ur': ' افضل ہے ',
          'fa': ' نیکو است برای ',
          'ps': ' غوره ده د ',
          'tr': ' hayırlıdır ',
        },
      ),
      StoryTokenSeed(
        vocabId: 'vocab_hkm_2', // hakim
        surfaceAr: 'الحَاكِمِ.',
        surfaceBridge: {
          'en': 'the ruler.',
          'ur': 'حاکم کے لیے۔',
          'fa': 'حاکم.',
          'ps': 'حاکم لپاره.',
          'tr': 'yönetici için.',
        },
      ),
    ],
  );

  static const StorySeed level3Story = StorySeed(
    id: 'story_reading_circle_3',
    titles: {
      'en': 'The Reading Circle',
      'ur': 'حلقۂ قرأت',
      'fa': 'حلقه قرائت',
      'ps': 'د لوستلو حلقه',
      'tr': 'Okuma Halkası',
    },
    difficultyLevel: 3,
    tokens: [
      StoryTokenSeed(
        vocabId: 'vocab_qra_2', // qari
        surfaceAr: 'القَارِئُ',
        surfaceBridge: {
          'en': 'The reciter',
          'ur': 'قاری',
          'fa': 'خواننده',
          'ps': 'قاري',
          'tr': 'Kâri',
        },
      ),
      StoryTokenSeed(
        vocabId: null,
        surfaceAr: ' فَتَحَ ',
        surfaceBridge: {
          'en': ' opened ',
          'ur': ' نے کھولی ',
          'fa': ' گشود ',
          'ps': ' پرانیست ',
          'tr': ' açtı ',
        },
      ),
      StoryTokenSeed(
        vocabId: 'vocab_shf_1', // sahifah
        surfaceAr: 'الصَّحِيفَةَ',
        surfaceBridge: {
          'en': 'the manuscript page',
          'ur': 'صحیفہ',
          'fa': 'برگ دست‌نوشته',
          'ps': 'پاڼه',
          'tr': 'yazma sayfayı',
        },
      ),
      StoryTokenSeed(
        vocabId: null,
        surfaceAr: ' وَقَرَأَ ',
        surfaceBridge: {
          'en': ' and read ',
          'ur': ' اور پڑھا ',
          'fa': ' و خواند ',
          'ps': ' او ولوست ',
          'tr': ' ve okudu ',
        },
      ),
      StoryTokenSeed(
        vocabId: 'vocab_khbr_1', // khabar
        surfaceAr: 'خَبَرَ',
        surfaceBridge: {
          'en': 'the report of',
          'ur': 'خبر',
          'fa': 'خبرِ',
          'ps': 'خبر د',
          'tr': 'haberini',
        },
      ),
      StoryTokenSeed(
        vocabId: 'vocab_slm_4', // salam
        surfaceAr: 'السَّلَامِ',
        surfaceBridge: {
          'en': 'peace',
          'ur': 'سلامتی کی',
          'fa': 'صلح',
          'ps': 'سولې',
          'tr': 'barışın',
        },
      ),
      StoryTokenSeed(
        vocabId: null,
        surfaceAr: ' إِلَى ',
        surfaceBridge: {
          'en': ' to ',
          'ur': ' کو ',
          'fa': ' به ',
          'ps': ' ته ',
          'tr': ' için ',
        },
      ),
      StoryTokenSeed(
        vocabId: 'vocab_khbr_2', // khabir
        surfaceAr: 'الخَبِيرِ،',
        surfaceBridge: {
          'en': 'the expert,',
          'ur': 'ماہر کو،',
          'fa': 'کارشناس،',
          'ps': 'ماهر ته،',
          'tr': 'uzmana,',
        },
      ),
      StoryTokenSeed(
        vocabId: null,
        surfaceAr: ' فَكَانَ كُلُّ حَرْفٍ ',
        surfaceBridge: {
          'en': ' and every letter was ',
          'ur': ' پس ہر حرف تھا ',
          'fa': ' پس هر نویسه بود ',
          'ps': ' نو هر توری و ',
          'tr': ' ve her harf ',
        },
      ),
      StoryTokenSeed(
        vocabId: 'vocab_qra_5', // maqru
        surfaceAr: 'مَقْرُوءًا.',
        surfaceBridge: {
          'en': 'legible.',
          'ur': 'پڑھا جانے والا / واضح۔',
          'fa': 'خوانا.',
          'ps': 'لوستل کېدونکی.',
          'tr': 'okunaklı idi.',
        },
      ),
    ],
  );

  static const List<StorySeed> stories = [
    sampleStory,
    level2Story,
    level3Story,
  ];

  static const UserProgressSeed defaultUser = UserProgressSeed(
    userId: 'local_default_user',
    selectedBridgeLanguage: 'ur',
    dailyStreak: 14,
    lastActiveDate: '2026-10-26',
    streakFreezeCount: 2,
    totalXp: 1240,
    scriptProficiencyLevel: 1,
  );
}
