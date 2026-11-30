import 'package:flutter/material.dart';

class AppData {
  static String userName = "SHAHZAIB";
  static String selectedLang = "Spanish";
  static String langCode = "es";
  static int xp = 450;
  static int streak = 5;
  static int hearts = 5;
  static int unlockedLevel = 12;
  static int currentUnit = 0;
}

final List<Map<String, String>> languages = [
  {'name': 'Spanish', 'flag': '🇪🇸', 'code': 'es'},
  {'name': 'German', 'flag': '🇩🇪', 'code': 'de'},
  {'name': 'Urdu', 'flag': '🇵🇰', 'code': 'ur'},
  {'name': 'Italian', 'flag': '🇮🇹', 'code': 'it'},
  {'name': 'English', 'flag': '🇺🇸', 'code': 'en'},
];

final Map<int, Map<String, dynamic>> curriculum = {
  0: {
    'title': 'Alphabet & Sounds',
    'subtitle': 'A to Z Basics',
    'icon': Icons.abc,
    'color': const Color(0xFF58CC02),
    'words': [
      {'en': 'Hello', 'es': 'Hola', 'de': 'Hallo', 'ur': 'سلام', 'it': 'Ciao'},
      {
        'en': 'Goodbye',
        'es': 'Adiós',
        'de': 'Tschüss',
        'ur': 'اللہ حافظ',
        'it': 'Arrivederci',
      },
      {'en': 'A', 'es': 'A', 'de': 'A', 'ur': 'ا', 'it': 'A'},
      {'en': 'B', 'es': 'B', 'de': 'B', 'ur': 'ب', 'it': 'B'},
    ],
  },
  1: {
    'title': 'Numbers 1-100',
    'subtitle': 'Count like native',
    'icon': Icons.numbers,
    'color': const Color(0xFF1CB0F6),
    'words': [
      {'en': 'One', 'es': 'Uno', 'de': 'Eins', 'ur': 'ایک', 'it': 'Uno'},
      {'en': 'Two', 'es': 'Dos', 'de': 'Zwei', 'ur': 'دو', 'it': 'Due'},
      {'en': 'Three', 'es': 'Tres', 'de': 'Drei', 'ur': 'تین', 'it': 'Tre'},
      {
        'en': 'Four',
        'es': 'Cuatro',
        'de': 'Vier',
        'ur': 'چار',
        'it': 'Quattro',
      },
      {'en': 'Five', 'es': 'Cinco', 'de': 'Fünf', 'ur': 'پانچ', 'it': 'Cinque'},
      {'en': 'Ten', 'es': 'Diez', 'de': 'Zehn', 'ur': 'دس', 'it': 'Dieci'},
      {
        'en': 'Twenty',
        'es': 'Veinte',
        'de': 'Zwanzig',
        'ur': 'بیس',
        'it': 'Venti',
      },
      {
        'en': 'Hundred',
        'es': 'Cien',
        'de': 'Hundert',
        'ur': 'سو',
        'it': 'Cento',
      },
    ],
  },
  2: {
    'title': 'Greetings',
    'subtitle': 'Daily phrases',
    'icon': Icons.waving_hand,
    'color': const Color(0xFFCE82FF),
    'words': [
      {
        'en': 'Good Morning',
        'es': 'Buenos días',
        'de': 'Guten Morgen',
        'ur': 'صبح بخیر',
        'it': 'Buongiorno',
      },
      {
        'en': 'Thank You',
        'es': 'Gracias',
        'de': 'Danke',
        'ur': 'شکریہ',
        'it': 'Grazie',
      },
      {
        'en': 'Please',
        'es': 'Por favor',
        'de': 'Bitte',
        'ur': 'براہ کرم',
        'it': 'Per favore',
      },
      {
        'en': 'Sorry',
        'es': 'Lo siento',
        'de': 'Entschuldigung',
        'ur': 'معذرت',
        'it': 'Scusa',
      },
      {
        'en': 'How are you?',
        'es': '¿Cómo estás?',
        'de': 'Wie geht es dir?',
        'ur': 'کیسے ہو؟',
        'it': 'Come stai?',
      },
      {
        'en': 'I am fine',
        'es': 'Estoy bien',
        'de': 'Mir geht es gut',
        'ur': 'میں ٹھیک ہوں',
        'it': 'Sto bene',
      },
    ],
  },
  3: {
    'title': 'Family',
    'subtitle': 'Mother, Father',
    'icon': Icons.family_restroom,
    'color': const Color(0xFFFFC800),
    'words': [
      {
        'en': 'Mother',
        'es': 'Madre',
        'de': 'Mutter',
        'ur': 'امی',
        'it': 'Madre',
      },
      {
        'en': 'Father',
        'es': 'Padre',
        'de': 'Vater',
        'ur': 'ابو',
        'it': 'Padre',
      },
      {
        'en': 'Brother',
        'es': 'Hermano',
        'de': 'Bruder',
        'ur': 'بھائی',
        'it': 'Fratello',
      },
      {
        'en': 'Sister',
        'es': 'Hermana',
        'de': 'Schwester',
        'ur': 'بہن',
        'it': 'Sorella',
      },
      {
        'en': 'Friend',
        'es': 'Amigo',
        'de': 'Freund',
        'ur': 'دوست',
        'it': 'Amico',
      },
      {'en': 'Child', 'es': 'Niño', 'de': 'Kind', 'ur': 'بچہ', 'it': 'Bambino'},
    ],
  },
  4: {
    'title': 'Food',
    'subtitle': 'Order food',
    'icon': Icons.restaurant,
    'color': const Color(0xFFFF4B4B),
    'words': [
      {
        'en': 'Water',
        'es': 'Agua',
        'de': 'Wasser',
        'ur': 'پانی',
        'it': 'Acqua',
      },
      {'en': 'Bread', 'es': 'Pan', 'de': 'Brot', 'ur': 'روٹی', 'it': 'Pane'},
      {'en': 'Rice', 'es': 'Arroz', 'de': 'Reis', 'ur': 'چاول', 'it': 'Riso'},
      {
        'en': 'Chicken',
        'es': 'Pollo',
        'de': 'Hähnchen',
        'ur': 'مرغی',
        'it': 'Pollo',
      },
      {
        'en': 'I am hungry',
        'es': 'Tengo hambre',
        'de': 'Ich habe Hunger',
        'ur': 'مجھے بھوک ہے',
        'it': 'Ho fame',
      },
      {
        'en': 'Delicious',
        'es': 'Delicioso',
        'de': 'Lecker',
        'ur': 'مزیدار',
        'it': 'Delizioso',
      },
    ],
  },
  5: {
    'title': 'Colors & Time',
    'subtitle': 'Red, Monday',
    'icon': Icons.calendar_today,
    'color': const Color(0xFF58CC02),
    'words': [
      {'en': 'Red', 'es': 'Rojo', 'de': 'Rot', 'ur': 'سرخ', 'it': 'Rosso'},
      {'en': 'Blue', 'es': 'Azul', 'de': 'Blau', 'ur': 'نیلا', 'it': 'Blu'},
      {
        'en': 'Monday',
        'es': 'Lunes',
        'de': 'Montag',
        'ur': 'پیر',
        'it': 'Lunedì',
      },
      {'en': 'Today', 'es': 'Hoy', 'de': 'Heute', 'ur': 'آج', 'it': 'Oggi'},
      {
        'en': 'Tomorrow',
        'es': 'Mañana',
        'de': 'Morgen',
        'ur': 'کل',
        'it': 'Domani',
      },
    ],
  },
  6: {
    'title': 'Home & School',
    'subtitle': 'House, Book',
    'icon': Icons.home,
    'color': const Color(0xFF1CB0F6),
    'words': [
      {'en': 'House', 'es': 'Casa', 'de': 'Haus', 'ur': 'گھر', 'it': 'Casa'},
      {
        'en': 'School',
        'es': 'Escuela',
        'de': 'Schule',
        'ur': 'اسکول',
        'it': 'Scuola',
      },
      {'en': 'Book', 'es': 'Libro', 'de': 'Buch', 'ur': 'کتاب', 'it': 'Libro'},
      {
        'en': 'I go to school',
        'es': 'Voy a la escuela',
        'de': 'Ich gehe zur Schule',
        'ur': 'میں اسکول جاتا ہوں',
        'it': 'Vado a scuola',
      },
    ],
  },
  7: {
    'title': 'Shopping',
    'subtitle': 'How much?',
    'icon': Icons.shopping_bag,
    'color': const Color(0xFFCE82FF),
    'words': [
      {
        'en': 'How much?',
        'es': '¿Cuánto cuesta?',
        'de': 'Wie viel kostet das?',
        'ur': 'کتنے کا ہے؟',
        'it': 'Quanto costa?',
      },
      {
        'en': 'Money',
        'es': 'Dinero',
        'de': 'Geld',
        'ur': 'پیسے',
        'it': 'Soldi',
      },
      {
        'en': 'Cheap',
        'es': 'Barato',
        'de': 'Billig',
        'ur': 'سستا',
        'it': 'Economico',
      },
      {
        'en': 'Expensive',
        'es': 'Caro',
        'de': 'Teuer',
        'ur': 'مہنگا',
        'it': 'Caro',
      },
    ],
  },
  8: {
    'title': 'Travel',
    'subtitle': 'Where is station?',
    'icon': Icons.map,
    'color': const Color(0xFFFFC800),
    'words': [
      {
        'en': 'Where is station?',
        'es': '¿Dónde está la estación?',
        'de': 'Wo ist der Bahnhof?',
        'ur': 'اسٹیشن کہاں ہے؟',
        'it': 'Dov\'è la stazione?',
      },
      {
        'en': 'Left',
        'es': 'Izquierda',
        'de': 'Links',
        'ur': 'بائیں',
        'it': 'Sinistra',
      },
      {
        'en': 'Right',
        'es': 'Derecha',
        'de': 'Rechts',
        'ur': 'دائیں',
        'it': 'Destra',
      },
      {'en': 'Bus', 'es': 'Autobús', 'de': 'Bus', 'ur': 'بس', 'it': 'Autobus'},
    ],
  },
  9: {
    'title': 'Grammar Present',
    'subtitle': 'I am, You are',
    'icon': Icons.menu_book,
    'color': const Color(0xFF58CC02),
    'words': [
      {
        'en': 'I am',
        'es': 'Yo soy',
        'de': 'Ich bin',
        'ur': 'میں ہوں',
        'it': 'Io sono',
      },
      {
        'en': 'You are',
        'es': 'Tú eres',
        'de': 'Du bist',
        'ur': 'تم ہو',
        'it': 'Tu sei',
      },
      {
        'en': 'I eat',
        'es': 'Yo como',
        'de': 'Ich esse',
        'ur': 'میں کھاتا ہوں',
        'it': 'Io mangio',
      },
      {
        'en': 'I drink water',
        'es': 'Yo bebo agua',
        'de': 'Ich trinke Wasser',
        'ur': 'میں پانی پیتا ہوں',
        'it': 'Io bevo acqua',
      },
    ],
  },
  10: {
    'title': 'Past & Future',
    'subtitle': 'I went, I will go',
    'icon': Icons.history,
    'color': const Color(0xFFFF4B4B),
    'words': [
      {
        'en': 'I went',
        'es': 'Yo fui',
        'de': 'Ich ging',
        'ur': 'میں گیا',
        'it': 'Sono andato',
      },
      {
        'en': 'I will go',
        'es': 'Yo iré',
        'de': 'Ich werde gehen',
        'ur': 'میں جاؤں گا',
        'it': 'Andrò',
      },
      {
        'en': 'Yesterday',
        'es': 'Ayer',
        'de': 'Gestern',
        'ur': 'کل',
        'it': 'Ieri',
      },
    ],
  },
  11: {
    'title': 'Fluency Talk',
    'subtitle': 'Real conversations',
    'icon': Icons.chat,
    'color': const Color(0xFF1CB0F6),
    'words': [
      {
        'en': 'What is your name?',
        'es': '¿Cómo te llamas?',
        'de': 'Wie heißt du?',
        'ur': 'تمہارا نام کیا ہے؟',
        'it': 'Come ti chiami?',
      },
      {
        'en': 'My name is Shahzaib',
        'es': 'Me llamo Shahzaib',
        'de': 'Ich heiße Shahzaib',
        'ur': 'میرا نام شاہزیب ہے',
        'it': 'Mi chiamo Shahzaib',
      },
      {
        'en': 'Nice to meet you',
        'es': 'Encantado',
        'de': 'Freut mich',
        'ur': 'آپ سے مل کر خوشی ہوئی',
        'it': 'Piacere',
      },
      {
        'en': 'I love learning',
        'es': 'Me encanta aprender',
        'de': 'Ich liebe Lernen',
        'ur': 'مجھے سیکھنا پسند ہے',
        'it': 'Amo imparare',
      },
    ],
  },
};

List<Map<String, String>> get allWords {
  List<Map<String, String>> out = [];
  curriculum.forEach((_, unit) {
    for (var w in unit['words']) {
      out.add(Map<String, String>.from(w as Map));
    }
  });
  return out;
}

String getLocal(String en) {
  for (var w in allWords) {
    if (w['en'] == en) return w[AppData.langCode] ?? w['es']!;
  }
  return en;
}

List<Map<String, String>> getWordsForUnit(int unit) {
  return (curriculum[unit]!['words'] as List)
      .map((e) => Map<String, String>.from(e as Map))
      .toList();
}
