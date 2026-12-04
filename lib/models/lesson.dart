abstract class Lesson {
  String get title;
  String get context;
  List<String> get lines;
  String generatePrompt();
}

mixin ScenarioPrompt {
  String buildPrompt(String title, String context) =>
      'Role-play $title. Your role: $context. Ask one question per turn.';
}

class Scenario with ScenarioPrompt implements Lesson {
  @override
  final String title, context;
  final String emoji, description;
  final String language;
  final Map<String, String> meanings;
  @override
  final List<String> lines;
  final List<String> words;
  const Scenario(this.title, this.context, this.emoji, this.description,
      this.lines, this.words,
      {this.language = "English", this.meanings = const {}});
  @override
  String generatePrompt() =>
      buildPrompt(title, context) + " Target language: $language.";
}

const scenarios = <Scenario>[
  Scenario('At a café', 'friendly barista', '☕',
      'Order a drink and ask for the bill.', [
    'Hello! What would you like to drink?',
    'Would you like milk?',
    'Anything else?',
    'Thank you! Here is your bill.'
  ], [
    'coffee',
    'milk',
    'bill'
  ]),
  Scenario('At the airport', 'airport check-in agent', '✈️',
      'Check in and find your gate.', [
    'Hello! May I see your passport?',
    'Do you have a bag?',
    'Would you like a window seat?',
    'Your gate is number five. Have a nice trip!'
  ], [
    'passport',
    'bag',
    'gate'
  ]),
  Scenario('Business meeting', 'colleague', '💼',
      'Introduce yourself and share ideas.', [
    'Hello! What is your name?',
    'What do you do?',
    'What is your idea for our project?',
    'Thank you for your idea.'
  ], [
    'meeting',
    'project',
    'idea'
  ]),
  Scenario('Shopping', 'shop assistant', '🛍️', 'Ask about prices and sizes.', [
    'Hello! Can I help you?',
    'What size do you need?',
    'Would you like to pay by card?',
    'Thank you for shopping with us!'
  ], [
    'price',
    'size',
    'card'
  ]),
  Scenario(
      "Restaurant", "waiter", "🍽️", "Order a meal and ask for the menu.", [
    "May I take your order?",
    "Would you like a starter?",
    "What would you like to drink?",
    "Enjoy your meal!"
  ], [
    "menu",
    "meal",
    "water"
  ]),
  Scenario("Hotel", "receptionist", "🏨", "Check in and ask about your room.", [
    "Do you have a reservation?",
    "What is your name?",
    "Would you like breakfast?",
    "Here is your room key."
  ], [
    "reservation",
    "room",
    "key"
  ]),
  Scenario("Doctor visit", "doctor", "🏥",
      "Describe symptoms in a practice conversation.", [
    "How are you feeling?",
    "When did it start?",
    "Do you have a fever?",
    "Thank you for explaining."
  ], [
    "pain",
    "fever",
    "appointment"
  ]),
  Scenario(
      "Education", "classmate", "🎓", "Talk about classes and study plans.", [
    "What do you study?",
    "Which class do you like?",
    "When is your exam?",
    "Good luck with your studies!"
  ], [
    "class",
    "exam",
    "book"
  ]),
  Scenario("Asking directions", "local resident", "🧭",
      "Find your way around town.", [
    "Where would you like to go?",
    "Are you walking?",
    "Do you have a map?",
    "Go straight and turn left."
  ], [
    "map",
    "street",
    "left"
  ]),
  Scenario(
      "Daily conversation", "friend", "💬", "Make small talk with a friend.", [
    "How was your day?",
    "What do you like to do?",
    "Are you free this weekend?",
    "It was nice talking to you!"
  ], [
    "friend",
    "weekend",
    "hobby"
  ]),
];
const translations = {
  "menu": "قائمة",
  "meal": "وجبة",
  "water": "ماء",
  "reservation": "حجز",
  "room": "غرفة",
  "key": "مفتاح",
  "pain": "ألم",
  "fever": "حمى",
  "appointment": "موعد",
  "class": "درس",
  "exam": "امتحان",
  "book": "كتاب",
  "map": "خريطة",
  "street": "شارع",
  "left": "يسار",
  "friend": "صديق",
  "weekend": "عطلة الأسبوع",
  "hobby": "هواية",
  'coffee': 'قهوة',
  'milk': 'حليب',
  'bill': 'فاتورة',
  'passport': 'جواز سفر',
  'bag': 'حقيبة',
  'gate': 'بوابة',
  'meeting': 'اجتماع',
  'project': 'مشروع',
  'idea': 'فكرة',
  'price': 'سعر',
  'size': 'مقاس',
  'card': 'بطاقة'
};
