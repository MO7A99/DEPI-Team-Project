import 'lesson.dart';
const languages = {'English':'🇬🇧','French':'🇫🇷','German':'🇩🇪','Spanish':'🇪🇸','Arabic':'🇪🇬'};
const quizzes = {
'English': [['I ___ a student.','am','is','are'],['Yesterday she ___ to work.','go','went','goes'],['If I had known, I ___ helped.','will have','would have','would']],
'French': [['Je ___ étudiant.','suis','est','sommes'],['Hier, elle ___ au marché.','va','est allée','aller'],['Si je savais, je ___.','viens','viendrais','venu']],
'German': [['Ich ___ Student.','bin','ist','sind'],['Gestern ___ sie nach Hause.','geht','ging','gehen'],['Wenn ich Zeit hätte, ___ ich kommen.','werde','würde','war']],
'Spanish': [['Yo ___ estudiante.','soy','es','son'],['Ayer ella ___ al trabajo.','va','fue','ir'],['Si tuviera tiempo, ___.','voy','iría','ido']],
'Arabic': [['أنا ___ .','طالب','طالبةٌ هو','طلاب'],['أمس ___ إلى المدرسة.','يذهب غداً','ذهبت','سأذهب غداً'],['لو كنت أعلم ___ مبكراً.','سأصل غداً','لوصلت','يصلون']]
};
// Each topic has four scripted turns and three useful words in the chosen language.
const content = <String,List<List<String>>>{
'French': [
['Bonjour ! Que voulez-vous boire ?','Vous voulez du lait ?','Autre chose ?','Merci ! Voici votre addition.','café','lait','addition'],
['Bonjour ! Votre passeport, s’il vous plaît.','Vous avez un bagage ?','Vous voulez une place côté fenêtre ?','Votre porte est la numéro cinq. Bon voyage !','passeport','bagage','porte'],
['Bonjour ! Comment vous appelez-vous ?','Quel est votre métier ?','Quelle est votre idée pour ce projet ?','Merci pour votre idée.','réunion','projet','idée'],
['Bonjour ! Je peux vous aider ?','Quelle taille voulez-vous ?','Vous payez par carte ?','Merci pour votre visite !','prix','taille','carte'],
["Puis-je prendre votre commande ?", "Voulez-vous une entrée ?", "Que voulez-vous boire ?", "Bon appétit !", "menu", "repas", "eau"],
["Avez-vous une réservation ?", "Quel est votre nom ?", "Voulez-vous le petit déjeuner ?", "Voici votre clé.", "réservation", "chambre", "clé"],
["Comment vous sentez-vous ?", "Quand cela a-t-il commencé ?", "Avez-vous de la fièvre ?", "Merci pour ces précisions.", "douleur", "fièvre", "rendez-vous"],
["Qu’étudiez-vous ?", "Quel cours aimez-vous ?", "Quand est votre examen ?", "Bonne chance !", "cours", "examen", "livre"],
["Où voulez-vous aller ?", "Vous êtes à pied ?", "Avez-vous un plan ?", "Allez tout droit et tournez à gauche.", "plan", "rue", "gauche"],
["Comment était ta journée ?", "Qu’aimes-tu faire ?", "Es-tu libre ce week-end ?", "C’était sympa de parler avec toi !", "ami", "week-end", "loisir"]],
'German': [
['Hallo! Was möchten Sie trinken?','Möchten Sie Milch?','Sonst noch etwas?','Danke! Hier ist Ihre Rechnung.','Kaffee','Milch','Rechnung'],
['Guten Tag! Ihren Reisepass, bitte.','Haben Sie Gepäck?','Möchten Sie einen Fensterplatz?','Ihr Gate ist Nummer fünf. Gute Reise!','Reisepass','Gepäck','Gate'],
['Hallo! Wie heißen Sie?','Was machen Sie beruflich?','Was ist Ihre Idee für unser Projekt?','Danke für Ihre Idee.','Besprechung','Projekt','Idee'],
['Hallo! Kann ich Ihnen helfen?','Welche Größe brauchen Sie?','Möchten Sie mit Karte bezahlen?','Vielen Dank für Ihren Einkauf!','Preis','Größe','Karte'],
["Darf ich Ihre Bestellung aufnehmen?", "Möchten Sie eine Vorspeise?", "Was möchten Sie trinken?", "Guten Appetit!", "Speisekarte", "Mahlzeit", "Wasser"],
["Haben Sie eine Reservierung?", "Wie heißen Sie?", "Möchten Sie Frühstück?", "Hier ist Ihr Zimmerschlüssel.", "Reservierung", "Zimmer", "Schlüssel"],
["Wie fühlen Sie sich?", "Wann hat es angefangen?", "Haben Sie Fieber?", "Danke für die Erklärung.", "Schmerz", "Fieber", "Termin"],
["Was studieren Sie?", "Welchen Kurs mögen Sie?", "Wann ist Ihre Prüfung?", "Viel Erfolg!", "Kurs", "Prüfung", "Buch"],
["Wohin möchten Sie gehen?", "Sind Sie zu Fuß unterwegs?", "Haben Sie eine Karte?", "Gehen Sie geradeaus und dann links.", "Karte", "Straße", "links"],
["Wie war dein Tag?", "Was machst du gern?", "Hast du am Wochenende Zeit?", "Schön, mit dir zu reden!", "Freund", "Wochenende", "Hobby"]],
'Spanish': [
['¡Hola! ¿Qué desea beber?','¿Quiere leche?','¿Algo más?','¡Gracias! Aquí tiene la cuenta.','café','leche','cuenta'],
['¡Hola! Su pasaporte, por favor.','¿Tiene equipaje?','¿Quiere un asiento de ventana?','Su puerta es la número cinco. ¡Buen viaje!','pasaporte','equipaje','puerta'],
['¡Hola! ¿Cómo se llama?','¿A qué se dedica?','¿Cuál es su idea para el proyecto?','Gracias por su idea.','reunión','proyecto','idea'],
['¡Hola! ¿Puedo ayudarle?','¿Qué talla necesita?','¿Quiere pagar con tarjeta?','¡Gracias por su compra!','precio','talla','tarjeta'],
["¿Puedo tomar su pedido?", "¿Quiere una entrada?", "¿Qué quiere beber?", "¡Buen provecho!", "menú", "comida", "agua"],
["¿Tiene una reserva?", "¿Cómo se llama?", "¿Quiere desayuno?", "Aquí tiene su llave.", "reserva", "habitación", "llave"],
["¿Cómo se siente?", "¿Cuándo empezó?", "¿Tiene fiebre?", "Gracias por explicarlo.", "dolor", "fiebre", "cita"],
["¿Qué estudias?", "¿Qué clase te gusta?", "¿Cuándo es tu examen?", "¡Buena suerte!", "clase", "examen", "libro"],
["¿Adónde quiere ir?", "¿Va a pie?", "¿Tiene un mapa?", "Siga recto y gire a la izquierda.", "mapa", "calle", "izquierda"],
["¿Cómo fue tu día?", "¿Qué te gusta hacer?", "¿Estás libre este fin de semana?", "¡Fue un gusto hablar contigo!", "amigo", "fin de semana", "afición"]],
'Arabic': [
['مرحباً! ماذا تريد أن تشرب؟','هل تريد الحليب؟','هل تريد شيئاً آخر؟','شكراً! هذه فاتورتك.','قهوة','حليب','فاتورة'],
['مرحباً! جواز سفرك من فضلك.','هل لديك حقيبة؟','هل تريد مقعداً بجوار النافذة؟','بوابتك رقم خمسة. رحلة سعيدة!','جواز سفر','حقيبة','بوابة'],
['مرحباً! ما اسمك؟','ما عملك؟','ما فكرتك لهذا المشروع؟','شكراً على فكرتك.','اجتماع','مشروع','فكرة'],
['مرحباً! هل أستطيع مساعدتك؟','ما المقاس الذي تحتاجه؟','هل تريد الدفع بالبطاقة؟','شكراً لتسوقك معنا!','سعر','مقاس','بطاقة'],
["هل يمكنني أخذ طلبك؟", "هل تريد مقبلات؟", "ماذا تريد أن تشرب؟", "بالهناء والشفاء!", "قائمة", "وجبة", "ماء"],
["هل لديك حجز؟", "ما اسمك؟", "هل تريد الإفطار؟", "هذا مفتاح غرفتك.", "حجز", "غرفة", "مفتاح"],
["كيف تشعر؟", "متى بدأ ذلك؟", "هل لديك حمى؟", "شكراً على التوضيح.", "ألم", "حمى", "موعد"],
["ماذا تدرس؟", "أي مادة تحب؟", "متى امتحانك؟", "بالتوفيق!", "درس", "امتحان", "كتاب"],
["إلى أين تريد الذهاب؟", "هل ستذهب مشياً؟", "هل لديك خريطة؟", "سر للأمام ثم انعطف يساراً.", "خريطة", "شارع", "يسار"],
["كيف كان يومك؟", "ماذا تحب أن تفعل؟", "هل أنت متفرغ في عطلة الأسبوع؟", "سعدت بالحديث معك!", "صديق", "عطلة الأسبوع", "هواية"]]
};
Scenario localizedScenario(Scenario s,String language){
 if(language=='English'||!content.containsKey(language))return s;
 final index=scenarios.indexWhere((x)=>x.title==s.title);
 if(index<0)return s;
 final row=content[language]![index];
 return Scenario(s.title,s.context,s.emoji,s.description,row.take(4).toList(),row.skip(4).toList(),language:language,meanings:{for(int i=0;i<3;i++)row[i+4]:language=='Arabic'?s.words[i]:translations[s.words[i]]!});
}
