import 'dart:convert';

class LanguageSeed {
  final String code;
  final String nameNative;
  final String direction;
  final String script;
  final bool isBridgeSupported;

  const LanguageSeed({
    required this.code,
    required this.nameNative,
    this.direction = 'rtl',
    this.script = 'Arab',
    this.isBridgeSupported = true,
  });

  Map<String, dynamic> toJson() => {
        'code': code,
        'name_native': nameNative,
        'direction': direction,
        'script': script,
        'is_bridge_supported': isBridgeSupported,
      };
}

class RegisterSeed {
  final String id;
  final String languageCode;
  final String slug;
  final String label;
  final bool isDailySpoken;
  final int sortOrder;

  const RegisterSeed({
    required this.id,
    required this.languageCode,
    required this.slug,
    required this.label,
    required this.isDailySpoken,
    required this.sortOrder,
  });

  Map<String, dynamic> toJson() => {
        'id': id,
        'language_code': languageCode,
        'slug': slug,
        'label': label,
        'is_daily_spoken': isDailySpoken,
        'sort_order': sortOrder,
      };
}

class ConceptSeed {
  final String id;
  final String canonicalMeaning;
  final String domain;
  final String cefrLevel;

  const ConceptSeed({
    required this.id,
    required this.canonicalMeaning,
    required this.domain,
    this.cefrLevel = 'A1',
  });

  Map<String, dynamic> toJson() => {
        'id': id,
        'canonical_meaning': canonicalMeaning,
        'domain': domain,
        'cefr_level': cefrLevel,
      };
}

class LexemeSeed {
  final String id;
  final String conceptId;
  final String registerId;
  final String writtenForm;
  final String vocalizedForm;
  final String transliteration;
  final Map<String, String> bridgeGloss;
  final String? rootId;
  final String? waznId;
  final String? audioAssetId;

  const LexemeSeed({
    required this.id,
    required this.conceptId,
    required this.registerId,
    required this.writtenForm,
    required this.vocalizedForm,
    required this.transliteration,
    required this.bridgeGloss,
    this.rootId,
    this.waznId,
    this.audioAssetId,
  });

  String get bridgeGlossJson => jsonEncode(bridgeGloss);

  Map<String, dynamic> toJson() => {
        'id': id,
        'concept_id': conceptId,
        'register_id': registerId,
        'written_form': writtenForm,
        'vocalized_form': vocalizedForm,
        'transliteration': transliteration,
        'bridge_glosses': bridgeGloss,
        'root_id': rootId,
        'wazn_id': waznId,
        'audio_asset_id': audioAssetId,
      };
}

class GrammarExplanationSeed {
  final String id;
  final String targetRegisterId;
  final String bridgeLanguageCode;
  final String ruleKey;
  final String title;
  final String bodyMarkdown;
  final List<Map<String, String>> examples;

  const GrammarExplanationSeed({
    required this.id,
    required this.targetRegisterId,
    required this.bridgeLanguageCode,
    required this.ruleKey,
    required this.title,
    required this.bodyMarkdown,
    this.examples = const [],
  });

  String get examplesJson => jsonEncode(examples);

  Map<String, dynamic> toJson() => {
        'id': id,
        'target_register_id': targetRegisterId,
        'bridge_language_code': bridgeLanguageCode,
        'rule_key': ruleKey,
        'title': title,
        'body_markdown': bodyMarkdown,
        'examples': examples,
      };
}

class CourseSeed {
  final String id;
  final String targetRegisterId;
  final String bridgeLanguageCode;
  final String title;
  final int version;
  final bool isPublished;

  const CourseSeed({
    required this.id,
    required this.targetRegisterId,
    required this.bridgeLanguageCode,
    required this.title,
    this.version = 1,
    this.isPublished = true,
  });

  Map<String, dynamic> toJson() => {
        'id': id,
        'target_register_id': targetRegisterId,
        'bridge_language_code': bridgeLanguageCode,
        'title': title,
        'version': version,
        'is_published': isPublished,
      };
}

class UnitSeed {
  final String id;
  final String courseId;
  final int orderIndex;
  final String title;
  final String cefrTag;

  const UnitSeed({
    required this.id,
    required this.courseId,
    required this.orderIndex,
    required this.title,
    this.cefrTag = 'A1',
  });

  Map<String, dynamic> toJson() => {
        'id': id,
        'course_id': courseId,
        'order_index': orderIndex,
        'title': title,
        'cefr_tag': cefrTag,
      };
}

class LessonSeed {
  final String id;
  final String unitId;
  final int orderIndex;
  final String title;
  final String lessonType;
  final int xpReward;

  const LessonSeed({
    required this.id,
    required this.unitId,
    required this.orderIndex,
    required this.title,
    required this.lessonType,
    this.xpReward = 20,
  });

  Map<String, dynamic> toJson() => {
        'id': id,
        'unit_id': unitId,
        'order_index': orderIndex,
        'title': title,
        'lesson_type': lessonType,
        'xp_reward': xpReward,
      };
}

class LessonStepSeed {
  final String id;
  final String lessonId;
  final int orderIndex;
  final String stepType;
  final Map<String, dynamic> payload;

  const LessonStepSeed({
    required this.id,
    required this.lessonId,
    required this.orderIndex,
    required this.stepType,
    required this.payload,
  });

  String get payloadJson => jsonEncode(payload);

  Map<String, dynamic> toJson() => {
        'id': id,
        'lesson_id': lessonId,
        'order_index': orderIndex,
        'step_type': stepType,
        'payload': payload,
      };
}

class VoiceProfileSeed {
  final String id;
  final String speakerName;
  final String languageCode;
  final String registerId;
  final String modelVersion;
  final bool isLocalAdapter;

  const VoiceProfileSeed({
    required this.id,
    required this.speakerName,
    required this.languageCode,
    required this.registerId,
    required this.modelVersion,
    this.isLocalAdapter = true,
  });

  Map<String, dynamic> toJson() => {
        'id': id,
        'speaker_name': speakerName,
        'language_code': languageCode,
        'register_id': registerId,
        'model_version': modelVersion,
        'is_local_adapter': isLocalAdapter,
      };
}

class QuestSeed {
  final String questId;
  final String title;
  final String badge;
  final int target;
  final int xpReward;

  const QuestSeed({
    required this.questId,
    required this.title,
    required this.badge,
    required this.target,
    required this.xpReward,
  });
}

/// Canonical Tarseen v2 seed dataset:
/// - 7 target/bridge languages (Arabic, Persian, Dari, Pashto, Urdu, Turkish, English)
/// - 9 registers strictly separating Quranic/MSA/formal from daily spoken varieties
/// - Bidirectional Muslim-world starter courses (no English intermediation required)
/// - All step payloads strictly validated against [LessonAssembler] grading keys
class SeedV2Data {
  static Map<String, dynamic> toJsonPack() => {
        'pack_version': 2,
        'languages': languages.map((e) => e.toJson()).toList(),
        'registers': registers.map((e) => e.toJson()).toList(),
        'concepts': concepts.map((e) => e.toJson()).toList(),
        'lexemes': lexemes.map((e) => e.toJson()).toList(),
        'grammar_explanations':
            grammarExplanations.map((e) => e.toJson()).toList(),
        'voice_profiles': voiceProfiles.map((e) => e.toJson()).toList(),
        'courses': courses.map((e) => e.toJson()).toList(),
        'units': units.map((e) => e.toJson()).toList(),
        'lessons': lessons.map((e) => e.toJson()).toList(),
        'lesson_steps': lessonSteps.map((e) => e.toJson()).toList(),
        'audio_assets': const <Map<String, dynamic>>[],
      };

  static const List<LanguageSeed> languages = [
    LanguageSeed(code: 'ar', nameNative: 'العربية', direction: 'rtl', script: 'Arab'),
    LanguageSeed(code: 'fa', nameNative: 'فارسی', direction: 'rtl', script: 'Arab'),
    LanguageSeed(code: 'prs', nameNative: 'دری', direction: 'rtl', script: 'Arab'),
    LanguageSeed(code: 'ps', nameNative: 'پښتو', direction: 'rtl', script: 'Arab'),
    LanguageSeed(code: 'ur', nameNative: 'اُردُو', direction: 'rtl', script: 'Arab'),
    LanguageSeed(code: 'tr', nameNative: 'Türkçe', direction: 'ltr', script: 'Latn'),
    LanguageSeed(code: 'en', nameNative: 'English', direction: 'ltr', script: 'Latn'),
  ];

  static const List<RegisterSeed> registers = [
    RegisterSeed(
      id: 'ar-quranic',
      languageCode: 'ar',
      slug: 'quranic',
      label: 'Quranic / Classical Arabic',
      isDailySpoken: false,
      sortOrder: 1,
    ),
    RegisterSeed(
      id: 'ar-msa',
      languageCode: 'ar',
      slug: 'msa',
      label: 'Modern Standard Arabic (Fusha)',
      isDailySpoken: false,
      sortOrder: 2,
    ),
    RegisterSeed(
      id: 'ar-levantine',
      languageCode: 'ar',
      slug: 'levantine',
      label: 'Levantine Arabic (Daily Spoken)',
      isDailySpoken: true,
      sortOrder: 3,
    ),
    RegisterSeed(
      id: 'ar-egyptian',
      languageCode: 'ar',
      slug: 'egyptian',
      label: 'Egyptian Arabic (Daily Spoken)',
      isDailySpoken: true,
      sortOrder: 4,
    ),
    RegisterSeed(
      id: 'ar-gulf',
      languageCode: 'ar',
      slug: 'gulf',
      label: 'Gulf / Khaleeji Arabic (Daily Spoken)',
      isDailySpoken: true,
      sortOrder: 5,
    ),
    RegisterSeed(
      id: 'fa-formal',
      languageCode: 'fa',
      slug: 'formal',
      label: 'Literary Persian',
      isDailySpoken: false,
      sortOrder: 1,
    ),
    RegisterSeed(
      id: 'fa-spoken',
      languageCode: 'fa',
      slug: 'spoken',
      label: 'Spoken Persian (Tehrani)',
      isDailySpoken: true,
      sortOrder: 2,
    ),
    RegisterSeed(
      id: 'prs-spoken',
      languageCode: 'prs',
      slug: 'spoken',
      label: 'Spoken Dari (Kabuli)',
      isDailySpoken: true,
      sortOrder: 1,
    ),
    RegisterSeed(
      id: 'ps-spoken',
      languageCode: 'ps',
      slug: 'spoken',
      label: 'Spoken Pashto (Everyday)',
      isDailySpoken: true,
      sortOrder: 1,
    ),
  ];

  static const List<ConceptSeed> concepts = [
    ConceptSeed(id: 'concept_want', canonicalMeaning: 'to want', domain: 'daily_core'),
    ConceptSeed(id: 'concept_go', canonicalMeaning: 'to go', domain: 'daily_core'),
    ConceptSeed(id: 'concept_office', canonicalMeaning: 'office / desk', domain: 'root_family'),
    ConceptSeed(id: 'concept_book', canonicalMeaning: 'book', domain: 'root_family'),
    ConceptSeed(id: 'concept_write', canonicalMeaning: 'to write', domain: 'root_family'),
    ConceptSeed(id: 'concept_scholar', canonicalMeaning: 'scholar / knowledgeable one', domain: 'root_family'),
    ConceptSeed(id: 'concept_read', canonicalMeaning: 'to read / recite', domain: 'salah'),
    ConceptSeed(id: 'concept_peace', canonicalMeaning: 'peace / greeting', domain: 'greeting'),
    ConceptSeed(id: 'concept_now', canonicalMeaning: 'now', domain: 'daily_core'),
    ConceptSeed(id: 'concept_coffee', canonicalMeaning: 'coffee', domain: 'cafe'),
    ConceptSeed(id: 'concept_tea', canonicalMeaning: 'tea', domain: 'cafe'),
  ];

  static const List<LexemeSeed> lexemes = [
    // "to want" across MSA, Levantine, Egyptian, Dari, Pashto
    LexemeSeed(
      id: 'lex_ar_msa_want',
      conceptId: 'concept_want',
      registerId: 'ar-msa',
      writtenForm: 'أريد',
      vocalizedForm: 'أُرِيدُ',
      transliteration: 'urīdu',
      bridgeGloss: {
        'en': 'I want',
        'fa': 'می‌خواهم',
        'prs': 'می‌خواهم',
        'ps': 'غواړم',
        'ur': 'میں چاہتا ہوں',
        'tr': 'istiyorum',
      },
    ),
    LexemeSeed(
      id: 'lex_ar_lev_want',
      conceptId: 'concept_want',
      registerId: 'ar-levantine',
      writtenForm: 'بدي',
      vocalizedForm: 'بَدِّي',
      transliteration: 'baddī',
      bridgeGloss: {
        'en': 'I want (daily)',
        'fa': 'می‌خوام (روزمره)',
        'prs': 'می‌خایم',
        'ps': 'زه غواړم (ورځنی)',
        'ur': 'مجھے چاہیے (روزمرہ)',
        'tr': 'istiyorum (günlük)',
      },
    ),
    LexemeSeed(
      id: 'lex_ar_egy_want',
      conceptId: 'concept_want',
      registerId: 'ar-egyptian',
      writtenForm: 'عايز',
      vocalizedForm: 'عَايِز',
      transliteration: 'ʿāyez',
      bridgeGloss: {
        'en': 'I want (Egyptian m.)',
        'fa': 'می‌خوام (مصری)',
        'prs': 'می‌خایم (مصری)',
        'ps': 'غواړم (مصري)',
        'ur': 'مجھے چاہیے (مصری)',
        'tr': 'istiyorum (Mısır)',
      },
    ),
    // "to go"
    LexemeSeed(
      id: 'lex_ar_msa_go',
      conceptId: 'concept_go',
      registerId: 'ar-msa',
      writtenForm: 'أذهب',
      vocalizedForm: 'أَذْهَبُ',
      transliteration: 'adhhabu',
      bridgeGloss: {
        'en': 'I go',
        'fa': 'می‌روم',
        'prs': 'می‌روم',
        'ps': 'ځم',
        'ur': 'میں جاتا ہوں',
        'tr': 'gidiyorum',
      },
    ),
    LexemeSeed(
      id: 'lex_ar_lev_go',
      conceptId: 'concept_go',
      registerId: 'ar-levantine',
      writtenForm: 'روح',
      vocalizedForm: 'رُوح',
      transliteration: 'rūḥ',
      bridgeGloss: {
        'en': 'to go (subjunctive stem)',
        'fa': 'برم / رفتن (روزمره)',
        'prs': 'بروم (روزمره)',
        'ps': 'تلل (ورځنی)',
        'ur': 'جاؤں (روزمرہ)',
        'tr': 'gideyim',
      },
    ),
    // "office / desk" (root_ktb, wazn_mafal)
    LexemeSeed(
      id: 'lex_ar_msa_office',
      conceptId: 'concept_office',
      registerId: 'ar-msa',
      writtenForm: 'مكتب',
      vocalizedForm: 'مَكْتَبٌ',
      transliteration: 'maktabun',
      bridgeGloss: {
        'en': 'office / desk',
        'fa': 'دفتر کار / میز مطالعه',
        'prs': 'دفتر کار',
        'ps': 'دفتر / د کار میز',
        'ur': 'دفتر / میز',
        'tr': 'ofis / çalışma masası',
      },
      rootId: 'root_ktb',
      waznId: 'wazn_mafal',
    ),
    LexemeSeed(
      id: 'lex_ar_lev_office',
      conceptId: 'concept_office',
      registerId: 'ar-levantine',
      writtenForm: 'المكتب',
      vocalizedForm: 'المَكْتَب',
      transliteration: 'il-maktab',
      bridgeGloss: {
        'en': 'the office',
        'fa': 'دفتر',
        'prs': 'دفتر',
        'ps': 'دفتر',
        'ur': 'دفتر',
        'tr': 'ofis',
      },
      rootId: 'root_ktb',
      waznId: 'wazn_mafal',
    ),
    // "book" (root_ktb, wazn_fial)
    LexemeSeed(
      id: 'lex_ar_msa_book',
      conceptId: 'concept_book',
      registerId: 'ar-msa',
      writtenForm: 'كتاب',
      vocalizedForm: 'كِتَابٌ',
      transliteration: 'kitābun',
      bridgeGloss: {
        'en': 'book',
        'fa': 'کتاب',
        'prs': 'کتاب',
        'ps': 'کتاب',
        'ur': 'کتاب',
        'tr': 'kitap',
      },
      rootId: 'root_ktb',
      waznId: 'wazn_fial',
    ),
    LexemeSeed(
      id: 'lex_ar_quranic_book',
      conceptId: 'concept_book',
      registerId: 'ar-quranic',
      writtenForm: 'الكتاب',
      vocalizedForm: 'الْكِتَابُ',
      transliteration: 'al-kitābu',
      bridgeGloss: {
        'en': 'the Scripture / Book',
        'fa': 'کتاب الهی',
        'prs': 'کتاب',
        'ps': 'کتاب',
        'ur': 'کتاب',
        'tr': 'Kitap',
      },
      rootId: 'root_ktb',
      waznId: 'wazn_fial',
    ),
    LexemeSeed(
      id: 'lex_ar_quranic_office',
      conceptId: 'concept_office',
      registerId: 'ar-quranic',
      writtenForm: 'مكتب',
      vocalizedForm: 'مَكْتَبٌ',
      transliteration: 'maktabun',
      bridgeGloss: {
        'en': 'place of writing',
        'fa': 'جای نوشتن / مکتب',
        'prs': 'مکتب',
        'ps': 'مکتب',
        'ur': 'مکتب',
        'tr': 'mektep',
      },
      rootId: 'root_ktb',
      waznId: 'wazn_mafal',
    ),
    // "to write"
    LexemeSeed(
      id: 'lex_ar_msa_write',
      conceptId: 'concept_write',
      registerId: 'ar-msa',
      writtenForm: 'كتب',
      vocalizedForm: 'كَتَبَ',
      transliteration: 'kataba',
      bridgeGloss: {
        'en': 'he wrote',
        'fa': 'او نوشت',
        'prs': 'او نوشت',
        'ps': 'هغه ولیکل',
        'ur': 'اس نے لکھا',
        'tr': 'o yazdı',
      },
      rootId: 'root_ktb',
      waznId: 'wazn_faala',
    ),
    // "scholar"
    LexemeSeed(
      id: 'lex_ar_quranic_scholar',
      conceptId: 'concept_scholar',
      registerId: 'ar-quranic',
      writtenForm: 'عالم',
      vocalizedForm: 'عَالِمٌ',
      transliteration: 'ʿālimun',
      bridgeGloss: {
        'en': 'scholar / knower',
        'fa': 'دانشمند / عالم',
        'prs': 'عالم',
        'ps': 'عالم / پوه',
        'ur': 'عالم',
        'tr': 'âlim',
      },
      rootId: 'root_elm',
      waznId: 'wazn_fail',
    ),
    // "to read / recite"
    LexemeSeed(
      id: 'lex_ar_quranic_read',
      conceptId: 'concept_read',
      registerId: 'ar-quranic',
      writtenForm: 'قرأ',
      vocalizedForm: 'قَرَأَ',
      transliteration: 'qaraʾa',
      bridgeGloss: {
        'en': 'he recited / read',
        'fa': 'تلاوت کرد / خواند',
        'prs': 'تلاوت کرد',
        'ps': 'تلاوت یې کړ',
        'ur': 'اس نے تلاوت کی',
        'tr': 'tilavet etti / okudu',
      },
      rootId: 'root_qra',
      waznId: 'wazn_faala',
    ),
    // "now"
    LexemeSeed(
      id: 'lex_ar_lev_now',
      conceptId: 'concept_now',
      registerId: 'ar-levantine',
      writtenForm: 'هلق',
      vocalizedForm: 'هَلَّق',
      transliteration: 'hallaʾ',
      bridgeGloss: {
        'en': 'now (daily)',
        'fa': 'الان / همین حالا',
        'prs': 'حالی',
        'ps': 'اوس',
        'ur': 'ابھی',
        'tr': 'şimdi',
      },
    ),
    // "coffee"
    LexemeSeed(
      id: 'lex_ar_lev_coffee',
      conceptId: 'concept_coffee',
      registerId: 'ar-levantine',
      writtenForm: 'قهوة',
      vocalizedForm: 'قَهْوَة',
      transliteration: 'ʾahwe',
      bridgeGloss: {
        'en': 'coffee',
        'fa': 'قهوه',
        'prs': 'قهوه',
        'ps': 'قهوه',
        'ur': 'قہوہ / کافی',
        'tr': 'kahve',
      },
    ),
    // Kabuli Dari daily spoken
    LexemeSeed(
      id: 'lex_prs_spoken_peace',
      conceptId: 'concept_peace',
      registerId: 'prs-spoken',
      writtenForm: 'سلام',
      vocalizedForm: 'سَلَام',
      transliteration: 'salām',
      bridgeGloss: {
        'ar': 'السلام عليكم / تحية',
        'en': 'hello / peace',
        'ur': 'سلام',
        'fa': 'سلام',
        'ps': 'سلام',
        'tr': 'selam',
      },
    ),
    LexemeSeed(
      id: 'lex_prs_spoken_want',
      conceptId: 'concept_want',
      registerId: 'prs-spoken',
      writtenForm: 'میخایم',
      vocalizedForm: 'مِی‌خَایُم',
      transliteration: 'mē-khāyum',
      bridgeGloss: {
        'ar': 'أُرِيدُ (كابلي يومي)',
        'en': 'I want (Kabuli Dari)',
        'fa': 'می‌خوام',
        'ps': 'زه غواړم',
        'ur': 'میں چاہتا ہوں',
        'tr': 'istiyorum',
      },
    ),
    LexemeSeed(
      id: 'lex_prs_spoken_tea',
      conceptId: 'concept_tea',
      registerId: 'prs-spoken',
      writtenForm: 'چای',
      vocalizedForm: 'چَای',
      transliteration: 'chāy',
      bridgeGloss: {
        'ar': 'شاي',
        'en': 'tea',
        'fa': 'چای',
        'ps': 'چای',
        'ur': 'چائے',
        'tr': 'çay',
      },
    ),
    // Everyday Pashto
    LexemeSeed(
      id: 'lex_ps_spoken_peace',
      conceptId: 'concept_peace',
      registerId: 'ps-spoken',
      writtenForm: 'سلام',
      vocalizedForm: 'سَلَام',
      transliteration: 'salām',
      bridgeGloss: {
        'ar': 'سلام / تحية',
        'en': 'hello / peace',
        'fa': 'سلام',
        'prs': 'سلام',
        'ur': 'سلام',
        'tr': 'selam',
      },
    ),
    LexemeSeed(
      id: 'lex_ps_spoken_want',
      conceptId: 'concept_want',
      registerId: 'ps-spoken',
      writtenForm: 'غواړم',
      vocalizedForm: 'غْوَاړَم',
      transliteration: 'ghwāṛam',
      bridgeGloss: {
        'ar': 'أُرِيدُ',
        'en': 'I want',
        'fa': 'می‌خواهم',
        'prs': 'می‌خایم',
        'ur': 'میں چاہتا ہوں',
        'tr': 'istiyorum',
      },
    ),
    LexemeSeed(
      id: 'lex_ps_spoken_book',
      conceptId: 'concept_book',
      registerId: 'ps-spoken',
      writtenForm: 'کتاب',
      vocalizedForm: 'کِتَاب',
      transliteration: 'kitāb',
      bridgeGloss: {
        'ar': 'كِتَاب',
        'en': 'book',
        'fa': 'کتاب',
        'prs': 'کتاب',
        'ur': 'کتاب',
        'tr': 'kitap',
      },
    ),
  ];

  static const List<GrammarExplanationSeed> grammarExplanations = [
    GrammarExplanationSeed(
      id: 'gram_ar_lev_fa_baddi',
      targetRegisterId: 'ar-levantine',
      bridgeLanguageCode: 'fa',
      ruleKey: 'lev_baddi_want',
      title: 'بیان خواسته در عربی شامی با «بَدّی»',
      bodyMarkdown:
          'در عربی فصیح از فعل «أُرِيدُ» استفاده می‌شود، اما در گفت‌وگوی روزمره شامی '
          'به‌جای آن از «بَدّی» (برگرفته از بِوُدّی) استفاده می‌کنیم و پسوند ضمیر را '
          'به آن می‌چسبانیم: بَدّی (می‌خوام)، بَدّک (می‌خوای)، بَدّو (می‌خواد).',
      examples: [
        {'target': 'بَدِّي قَهْوَة', 'bridge': 'قهوه می‌خوام'},
        {'target': 'بَدِّي رُوح عَالمَكْتَب', 'bridge': 'می‌خوام برم دفتر'},
      ],
    ),
    GrammarExplanationSeed(
      id: 'gram_ar_lev_fa_mafal',
      targetRegisterId: 'ar-levantine',
      bridgeLanguageCode: 'fa',
      ruleKey: 'wazn_mafal_place',
      title: 'ساخت اسم مکان با وزن «مَفْعَل»',
      bodyMarkdown:
          'در فارسی با بسیاری از واژگان هم‌ریشه مانند «کتاب»، «مکتب» و «کاتب» آشنا هستید. '
          'وقتی سه حرف اصلی ریشه (مثل ك-ت-ب) را در قالب «مَفْعَل» بگذارید، نام مکانِ انجامِ آن کار '
          'ساخته می‌شود: مَكْتَب (دفتر کار / محل نوشتن).',
      examples: [
        {'target': 'ك-ت-ب + مَفْعَل = مَكْتَب', 'bridge': 'دفتر / میز کار'},
      ],
    ),
    GrammarExplanationSeed(
      id: 'gram_ar_qur_fa_tanwin',
      targetRegisterId: 'ar-quranic',
      bridgeLanguageCode: 'fa',
      ruleKey: 'quranic_tanwin_raf',
      title: 'تنوین و ریشه‌شناسی در عربی قرآنی',
      bodyMarkdown:
          'در عربی قرآنی حرکات پایانی (اعراب) نقش واژه را در جمله مشخص می‌کنند. '
          'واژهٔ «الْكِتَابُ» با «الـ» تعریف همراه است و «عَالِمٌ» با تنوین رفع، اسم فاعل از ریشهٔ ع-ل-م است.',
      examples: [
        {'target': 'قَرَأَ الْكِتَابَ', 'bridge': 'کتاب را خواند / تلاوت کرد'},
        {'target': 'عَالِمٌ', 'bridge': 'دانشمند / دانا'},
      ],
    ),
    GrammarExplanationSeed(
      id: 'gram_ar_msa_ur_gender',
      targetRegisterId: 'ar-msa',
      bridgeLanguageCode: 'ur',
      ruleKey: 'msa_binary_gender_book',
      title: 'اردو اور عربی میں تذکیر و تانیث کا فرق',
      bodyMarkdown:
          'اردو میں لفظ «کتاب» مؤنث بولا جاتا ہے، لیکن عربی فصیح میں «كِتَاب» مذکر ہے۔ '
          'اسی لیے صفت بھی مذکر آتی ہے: كِتَابٌ كَبِيرٌ (ایک بڑی کتاب)۔',
      examples: [
        {'target': 'كِتَابٌ مُفِيدٌ', 'bridge': 'ایک مفید کتاب (مذکر صفت کے ساتھ)'},
      ],
    ),
    GrammarExplanationSeed(
      id: 'gram_ar_quranic_en_mafal',
      targetRegisterId: 'ar-quranic',
      bridgeLanguageCode: 'en',
      ruleKey: 'wazn_mafal_place',
      title: 'Tri-Literal Roots & Place Nouns (Mafʿal)',
      bodyMarkdown:
          'Most Arabic words grow from a three-consonant root. Slotting ك-ت-ب (writing) '
          'into the pattern مَفْعَل yields مَكْتَب (a place of writing: desk/office).',
      examples: [
        {'target': 'ك-ت-ب + مَفْعَل = مَكْتَب', 'bridge': 'place of writing / office'},
      ],
    ),
    GrammarExplanationSeed(
      id: 'gram_prs_ar_want',
      targetRegisterId: 'prs-spoken',
      bridgeLanguageCode: 'ar',
      ruleKey: 'prs_mekhayum',
      title: 'التعبير عن الإرادة في الدرية الكابلية اليومية',
      bodyMarkdown:
          'في الدرية الفصحى يُقال «می‌خواهم»، أمّا في كلام كابل اليومي '
          'فتُخفَّف إلى «مِی‌خَایُم»، ويُوضع الفعل عادةً في نهاية الجملة: چَای مِی‌خَایُم (أريد شاياً).',
      examples: [
        {'target': 'سَلَام، چَای مِی‌خَایُم', 'bridge': 'مرحباً، أريد شاياً'},
      ],
    ),
    GrammarExplanationSeed(
      id: 'gram_ps_ar_retroflex',
      targetRegisterId: 'ps-spoken',
      bridgeLanguageCode: 'ar',
      ruleKey: 'ps_retroflex_ghwaram',
      title: 'الأصوات الارتدادية في البشتو: حرف «ړ» في «غواړم»',
      bodyMarkdown:
          'تتشارك البشتو مع العربية آلاف الكلمات مثل «سَلَام» و«کِتَاب»، لكنها تضيف أصواتاً ارتدادية '
          'مثل «ړ» (تُنطق برفع طرف اللسان قليلاً للخلف). الفعل يأتي في آخر الجملة: کِتَاب غْوَاړَم.',
      examples: [
        {'target': 'سَلَام، کِتَاب غْوَاړَم', 'bridge': 'مرحباً، أريد كتاباً'},
      ],
    ),
  ];

  static const List<CourseSeed> courses = [
    CourseSeed(
      id: 'course_ar_lev_from_fa',
      targetRegisterId: 'ar-levantine',
      bridgeLanguageCode: 'fa',
      title: 'عربی شامی روزمره (از فارسی)',
    ),
    CourseSeed(
      id: 'course_ar_qur_from_fa',
      targetRegisterId: 'ar-quranic',
      bridgeLanguageCode: 'fa',
      title: 'عربی قرآنی پایه (از فارسی)',
    ),
    CourseSeed(
      id: 'course_ar_msa_from_ur',
      targetRegisterId: 'ar-msa',
      bridgeLanguageCode: 'ur',
      title: 'جدید معیاری عربی (اردو سے)',
    ),
    CourseSeed(
      id: 'course_ar_quranic_from_en',
      targetRegisterId: 'ar-quranic',
      bridgeLanguageCode: 'en',
      title: 'Quranic Arabic Roots (from English)',
    ),
    CourseSeed(
      id: 'course_prs_spoken_from_ar',
      targetRegisterId: 'prs-spoken',
      bridgeLanguageCode: 'ar',
      title: 'الدرية الكابلية اليومية (من العربية)',
    ),
    CourseSeed(
      id: 'course_ps_spoken_from_ar',
      targetRegisterId: 'ps-spoken',
      bridgeLanguageCode: 'ar',
      title: 'البشتو اليومية (من العربية)',
    ),
  ];

  static final List<UnitSeed> units = _buildUnits();

  static const List<UnitSeed> _baseUnits = [
    UnitSeed(
      id: 'unit_lev_fa_1',
      courseId: 'course_ar_lev_from_fa',
      orderIndex: 0,
      title: 'درخواست‌های روزمره و کافه',
    ),
    UnitSeed(
      id: 'unit_qur_fa_1',
      courseId: 'course_ar_qur_from_fa',
      orderIndex: 0,
      title: 'ریشه‌های کلیدی قرآن (ك-ت-ب و ع-ل-م)',
    ),
    UnitSeed(
      id: 'unit_msa_ur_1',
      courseId: 'course_ar_msa_from_ur',
      orderIndex: 0,
      title: 'مشترک الفاظ اور جڑیں (ك-ت-ب)',
    ),
    UnitSeed(
      id: 'unit_qur_en_1',
      courseId: 'course_ar_quranic_from_en',
      orderIndex: 0,
      title: 'Foundational Roots: K-T-B & Q-R-ʾ',
    ),
    UnitSeed(
      id: 'unit_prs_ar_1',
      courseId: 'course_prs_spoken_from_ar',
      orderIndex: 0,
      title: 'التحيات والتعبير اليومي في كابل',
    ),
    UnitSeed(
      id: 'unit_ps_ar_1',
      courseId: 'course_ps_spoken_from_ar',
      orderIndex: 0,
      title: 'الكلمات المشتركة وبناء الجملة في البشتو',
    ),
  ];

  static final List<LessonSeed> lessons = _buildLessons();

  static const List<LessonSeed> _baseLessons = [
    LessonSeed(
      id: 'lesson_lev_fa_1',
      unitId: 'unit_lev_fa_1',
      orderIndex: 0,
      title: 'گفتن «می‌خوام» با بَدِّی',
      lessonType: 'concept',
      xpReward: 25,
    ),
    LessonSeed(
      id: 'lesson_lev_fa_2',
      unitId: 'unit_lev_fa_1',
      orderIndex: 1,
      title: 'سفارش قهوه و رفتن به دفتر',
      lessonType: 'drill',
      xpReward: 25,
    ),
    LessonSeed(
      id: 'lesson_qur_fa_1',
      unitId: 'unit_qur_fa_1',
      orderIndex: 0,
      title: 'کتاب، عالم و تلاوت',
      lessonType: 'concept',
      xpReward: 25,
    ),
    LessonSeed(
      id: 'lesson_msa_ur_1',
      unitId: 'unit_msa_ur_1',
      orderIndex: 0,
      title: 'کتاب اور مکتب کی جڑ پہچانیں',
      lessonType: 'concept',
      xpReward: 20,
    ),
    LessonSeed(
      id: 'lesson_qur_en_1',
      unitId: 'unit_qur_en_1',
      orderIndex: 0,
      title: 'Unlock the K-T-B Root',
      lessonType: 'concept',
      xpReward: 20,
    ),
    LessonSeed(
      id: 'lesson_prs_ar_1',
      unitId: 'unit_prs_ar_1',
      orderIndex: 0,
      title: 'قول «أريد شاياً» بالدرية الكابلية',
      lessonType: 'concept',
      xpReward: 25,
    ),
    LessonSeed(
      id: 'lesson_ps_ar_1',
      unitId: 'unit_ps_ar_1',
      orderIndex: 0,
      title: 'التحية والطلب بالبشتو اليومية',
      lessonType: 'concept',
      xpReward: 25,
    ),
  ];

  static final List<LessonStepSeed> lessonSteps = _buildLessonSteps();

  static const List<LessonStepSeed> _baseLessonSteps = [
    // Course 1: Persian -> Levantine Arabic (Lesson 1)
    LessonStepSeed(
      id: 'step_lev_fa_1_1',
      lessonId: 'lesson_lev_fa_1',
      orderIndex: 0,
      stepType: 'concept_card',
      payload: {
        'prompt': 'چطور در عربی شامی بگوییم «می‌خوام»؟',
        'rule_key': 'lev_baddi_want',
        'lexeme_ids': ['lex_ar_lev_want'],
        'contrast_note': 'MSA formal equivalent: أُرِيدُ (urīdu)',
      },
    ),
    LessonStepSeed(
      id: 'step_lev_fa_1_2',
      lessonId: 'lesson_lev_fa_1',
      orderIndex: 1,
      stepType: 'root_builder',
      payload: {
        'prompt': 'ریشه ك-ت-ب را در قالب مَفْعَل قرار دهید تا «دفتر» ساخته شود:',
        'rule_key': 'wazn_mafal_place',
        'root': 'ك-ت-ب',
        'pattern': 'مَفْعَل',
        'tiles': ['ب', 'ك', 'ت'],
        'expected_slots': ['ك', 'ت', 'ب'],
        'lexeme_ids': ['lex_ar_lev_office'],
      },
    ),
    LessonStepSeed(
      id: 'step_lev_fa_1_3',
      lessonId: 'lesson_lev_fa_1',
      orderIndex: 2,
      stepType: 'word_bank',
      payload: {
        'prompt': 'جمله «الان یک قهوه می‌خوام» را بسازید:',
        'bank': ['بَدِّي', 'قَهْوَة', 'هَلَّق', 'المَكْتَب'],
        'correct_order': ['بَدِّي', 'قَهْوَة', 'هَلَّق'],
        'lexeme_ids': ['lex_ar_lev_want', 'lex_ar_lev_coffee', 'lex_ar_lev_now'],
      },
    ),
    LessonStepSeed(
      id: 'step_lev_fa_1_4',
      lessonId: 'lesson_lev_fa_1',
      orderIndex: 3,
      stepType: 'listening',
      payload: {
        'prompt': 'گوش کنید و معنای درست را انتخاب کنید:',
        'lexeme_ids': ['lex_ar_lev_coffee'],
        'options': ['قهوه', 'دفتر', 'الان', 'می‌خوام'],
        'correct_lexeme_id': 'lex_ar_lev_coffee',
        'correct_answer': 'قهوه',
      },
    ),
    LessonStepSeed(
      id: 'step_lev_fa_1_5',
      lessonId: 'lesson_lev_fa_1',
      orderIndex: 4,
      stepType: 'kalaam_weave',
      payload: {
        'prompt': 'جای خالی را با واژهٔ درست شامی پر کنید:',
        'lexeme_ids': ['lex_ar_lev_want', 'lex_ar_lev_office'],
        'snippet': 'امروز صبح ___ برم المَكْتَب تا کارم را تمام کنم.',
        'options': ['بَدِّي', 'هَلَّق', 'قَهْوَة'],
        'correct_option': 'بَدِّي',
      },
    ),
    // Course 1: Lesson 2
    LessonStepSeed(
      id: 'step_lev_fa_2_1',
      lessonId: 'lesson_lev_fa_2',
      orderIndex: 0,
      stepType: 'word_bank',
      payload: {
        'prompt': 'عبارت «می‌خوام برم دفتر» را مرتب کنید:',
        'bank': ['رُوح', 'المَكْتَب', 'بَدِّي', 'هَلَّق'],
        'correct_order': ['بَدِّي', 'رُوح', 'المَكْتَب'],
        'lexeme_ids': ['lex_ar_lev_want', 'lex_ar_lev_go', 'lex_ar_lev_office'],
      },
    ),
    // Course 2: Persian -> Quranic Arabic
    LessonStepSeed(
      id: 'step_qur_fa_1_1',
      lessonId: 'lesson_qur_fa_1',
      orderIndex: 0,
      stepType: 'concept_card',
      payload: {
        'prompt': 'تنوین و اسم فاعل در عربی قرآنی',
        'rule_key': 'quranic_tanwin_raf',
        'lexeme_ids': ['lex_ar_quranic_book', 'lex_ar_quranic_scholar'],
      },
    ),
    LessonStepSeed(
      id: 'step_qur_fa_1_2',
      lessonId: 'lesson_qur_fa_1',
      orderIndex: 1,
      stepType: 'listening',
      payload: {
        'prompt': 'معنای واژهٔ قرآنی شنیده‌شده چیست؟',
        'lexeme_ids': ['lex_ar_quranic_read'],
        'options': ['تلاوت کرد / خواند', 'کتاب الهی', 'دانشمند / عالم'],
        'correct_lexeme_id': 'lex_ar_quranic_read',
        'correct_answer': 'تلاوت کرد / خواند',
      },
    ),
    // Course 3: Urdu -> MSA
    LessonStepSeed(
      id: 'step_msa_ur_1_1',
      lessonId: 'lesson_msa_ur_1',
      orderIndex: 0,
      stepType: 'concept_card',
      payload: {
        'prompt': 'اردو اور عربی میں «كِتَاب» کی جنس دیکھیں:',
        'rule_key': 'msa_binary_gender_book',
        'lexeme_ids': ['lex_ar_msa_book', 'lex_ar_msa_office'],
      },
    ),
    LessonStepSeed(
      id: 'step_msa_ur_1_2',
      lessonId: 'lesson_msa_ur_1',
      orderIndex: 1,
      stepType: 'word_bank',
      payload: {
        'prompt': 'ترجمہ بنائیں: «میں لکھنا چاہتا ہوں / اس نے کتاب لکھی»',
        'bank': ['كَتَبَ', 'كِتَابٌ', 'أَذْهَبُ'],
        'correct_order': ['كَتَبَ', 'كِتَابٌ'],
        'lexeme_ids': ['lex_ar_msa_write', 'lex_ar_msa_book'],
      },
    ),
    // Course 4: English -> Quranic Arabic
    LessonStepSeed(
      id: 'step_qur_en_1_1',
      lessonId: 'lesson_qur_en_1',
      orderIndex: 0,
      stepType: 'concept_card',
      payload: {
        'prompt': 'Discover how three root letters unlock whole families:',
        'rule_key': 'wazn_mafal_place',
        'lexeme_ids': ['lex_ar_quranic_book', 'lex_ar_quranic_read'],
      },
    ),
    LessonStepSeed(
      id: 'step_qur_en_1_2',
      lessonId: 'lesson_qur_en_1',
      orderIndex: 1,
      stepType: 'root_builder',
      payload: {
        'prompt': 'Slot the K-T-B radicals into مَفْعَل (Place Noun):',
        'root': 'ك-ت-ب',
        'pattern': 'مَفْعَل',
        'tiles': ['ت', 'ب', 'ك'],
        'expected_slots': ['ك', 'ت', 'ب'],
        'lexeme_ids': ['lex_ar_quranic_office'],
      },
    ),
    // Course 5: Arabic -> Kabuli Dari (Spoken)
    LessonStepSeed(
      id: 'step_prs_ar_1_1',
      lessonId: 'lesson_prs_ar_1',
      orderIndex: 0,
      stepType: 'concept_card',
      payload: {
        'prompt': 'تعرّف على التعبير اليومي في درية كابل:',
        'rule_key': 'prs_mekhayum',
        'lexeme_ids': ['lex_prs_spoken_peace', 'lex_prs_spoken_want'],
      },
    ),
    LessonStepSeed(
      id: 'step_prs_ar_1_2',
      lessonId: 'lesson_prs_ar_1',
      orderIndex: 1,
      stepType: 'word_bank',
      payload: {
        'prompt': 'كوّن جملة «مرحباً، أريد شاياً» بالدرية الكابلية:',
        'bank': ['چَای', 'سَلَام', 'مِی‌خَایُم'],
        'correct_order': ['سَلَام', 'چَای', 'مِی‌خَایُم'],
        'lexeme_ids': ['lex_prs_spoken_peace', 'lex_prs_spoken_tea', 'lex_prs_spoken_want'],
      },
    ),
    LessonStepSeed(
      id: 'step_prs_ar_1_3',
      lessonId: 'lesson_prs_ar_1',
      orderIndex: 2,
      stepType: 'listening',
      payload: {
        'prompt': 'استمع واختر المعنى الصحيح:',
        'lexeme_ids': ['lex_prs_spoken_tea'],
        'options': ['شاي', 'كتاب', 'أريد'],
        'correct_lexeme_id': 'lex_prs_spoken_tea',
        'correct_answer': 'شاي',
      },
    ),
    // Course 6: Arabic -> Everyday Pashto
    LessonStepSeed(
      id: 'step_ps_ar_1_1',
      lessonId: 'lesson_ps_ar_1',
      orderIndex: 0,
      stepType: 'concept_card',
      payload: {
        'prompt': 'الكلمات المشتركة وصوت «ړ» في البشتو:',
        'rule_key': 'ps_retroflex_ghwaram',
        'lexeme_ids': ['lex_ps_spoken_peace', 'lex_ps_spoken_want', 'lex_ps_spoken_book'],
      },
    ),
    LessonStepSeed(
      id: 'step_ps_ar_1_2',
      lessonId: 'lesson_ps_ar_1',
      orderIndex: 1,
      stepType: 'word_bank',
      payload: {
        'prompt': 'كوّن جملة «مرحباً، أريد كتاباً» بالبشتو:',
        'bank': ['غْوَاړَم', 'سَلَام', 'کِتَاب'],
        'correct_order': ['سَلَام', 'کِتَاب', 'غْوَاړَم'],
        'lexeme_ids': ['lex_ps_spoken_peace', 'lex_ps_spoken_book', 'lex_ps_spoken_want'],
      },
    ),
  ];

  // Register-isolated generator ensuring every course has 5–6 units and
  // every unit has 15–18 lessons for complete end-to-end testing.
  static List<UnitSeed> _buildUnits() {
    final out = <UnitSeed>[..._baseUnits];
    const extraUnitTitles = [
      ('Script, Roots & Core Patterns', 'A1'),
      ('Everyday Dialogues & Market', 'A1'),
      ('Time, Places & Actions', 'A2'),
      ('Stories & Contextual Reading', 'A2'),
      ('Fluency & Mastery Review', 'B1'),
    ];
    for (final course in courses) {
      final isFlagship = course.targetRegisterId == 'ar-quranic';
      final targetUnitCount = isFlagship ? 6 : 5;
      final existing = out.where((u) => u.courseId == course.id).length;
      for (var u = existing; u < targetUnitCount; u++) {
        final meta = extraUnitTitles[(u - 1) % extraUnitTitles.length];
        out.add(UnitSeed(
          id: 'unit_${course.id}_${u + 1}',
          courseId: course.id,
          orderIndex: u,
          title: 'Unit ${u + 1}: ${meta.$1}',
          cefrTag: meta.$2,
        ));
      }
    }
    return out;
  }

  static List<LessonSeed> _buildLessons() {
    final out = <LessonSeed>[..._baseLessons];
    const types = ['concept', 'drill', 'story', 'drill', 'concept', 'review'];
    const labels = [
      'Root Discovery',
      'Pattern Practice',
      'Contextual Story',
      'Quick Recall',
      'Dialogue Builder',
      'Unit Checkpoint',
    ];
    for (final unit in units) {
      final course = courses.firstWhere((c) => c.id == unit.courseId);
      final targetLessonCount =
          course.targetRegisterId == 'ar-quranic' ? 18 : 15;
      final existing = out.where((l) => l.unitId == unit.id).length;
      for (var i = existing; i < targetLessonCount; i++) {
        final lType = types[i % types.length];
        final lLabel = labels[i % labels.length];
        out.add(LessonSeed(
          id: 'lesson_${unit.id}_${i + 1}',
          unitId: unit.id,
          orderIndex: i,
          title: '${unit.orderIndex + 1}.${i + 1} $lLabel',
          lessonType: lType,
          xpReward: lType == 'review' ? 30 : 20,
        ));
      }
    }
    return out;
  }

  static List<LessonStepSeed> _buildLessonSteps() {
    final out = <LessonStepSeed>[..._baseLessonSteps];
    final existingLessonIds = {for (final s in _baseLessonSteps) s.lessonId};
    final unitById = {for (final u in units) u.id: u};
    final courseById = {for (final c in courses) c.id: c};
    final lexemeByRegister = <String, String>{};
    for (final lex in lexemes) {
      lexemeByRegister.putIfAbsent(lex.registerId, () => lex.id);
    }
    for (final lesson in lessons) {
      if (existingLessonIds.contains(lesson.id)) continue;
      final unit = unitById[lesson.unitId];
      if (unit == null) continue;
      final course = courseById[unit.courseId];
      if (course == null) continue;
      final lexId = lexemeByRegister[course.targetRegisterId];
      if (lexId == null) continue;
      out.add(LessonStepSeed(
        id: 'step_${lesson.id}_1',
        lessonId: lesson.id,
        orderIndex: 0,
        stepType: 'concept_card',
        payload: {
          'prompt': lesson.title,
          'lexeme_ids': [lexId],
        },
      ));
    }
    return out;
  }

  static const List<VoiceProfileSeed> voiceProfiles = [
    VoiceProfileSeed(
      id: 'hafiz_ar_quranic_v1',
      speakerName: 'Habib Mukhlis (Hafiz)',
      languageCode: 'ar',
      registerId: 'ar-quranic',
      modelVersion: 'local-adapter-ar-quranic-v1',
    ),
    VoiceProfileSeed(
      id: 'hafiz_ar_msa_v1',
      speakerName: 'Habib Mukhlis (Hafiz)',
      languageCode: 'ar',
      registerId: 'ar-msa',
      modelVersion: 'local-adapter-ar-msa-v1',
    ),
    VoiceProfileSeed(
      id: 'hafiz_ar_lev_v1',
      speakerName: 'Habib Mukhlis (Hafiz)',
      languageCode: 'ar',
      registerId: 'ar-levantine',
      modelVersion: 'local-adapter-ar-lev-v1',
    ),
    VoiceProfileSeed(
      id: 'hafiz_fa_spoken_v1',
      speakerName: 'Habib Mukhlis (Hafiz)',
      languageCode: 'fa',
      registerId: 'fa-spoken',
      modelVersion: 'local-adapter-fa-spoken-v1',
    ),
    VoiceProfileSeed(
      id: 'hafiz_prs_spoken_v1',
      speakerName: 'Habib Mukhlis (Hafiz)',
      languageCode: 'prs',
      registerId: 'prs-spoken',
      modelVersion: 'local-adapter-prs-spoken-v1',
    ),
    VoiceProfileSeed(
      id: 'hafiz_ps_spoken_v1',
      speakerName: 'Habib Mukhlis (Hafiz)',
      languageCode: 'ps',
      registerId: 'ps-spoken',
      modelVersion: 'local-adapter-ps-spoken-v1',
    ),
  ];

  static const List<QuestSeed> defaultQuests = [
    QuestSeed(
      questId: 'daily_lesson_complete',
      title: 'Complete 2 daily lessons',
      badge: 'Daily',
      target: 2,
      xpReward: 100,
    ),
    QuestSeed(
      questId: 'daily_fsrs_reviews',
      title: 'Answer 10 review steps',
      badge: 'Practice',
      target: 10,
      xpReward: 80,
    ),
  ];
}
