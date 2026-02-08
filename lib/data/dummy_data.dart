// lib/data/dummy_data.dart

class MCQQuestion {
  final String question;
  final List<String> options;
  final int correctIndex;

  const MCQQuestion({
    required this.question,
    required this.options,
    required this.correctIndex,
  });
}

final Map<String, List<MCQQuestion>> examQuestionsBySubject = {
  "English": [
    MCQQuestion(
      question: "Choose the correct sentence.",
      options: ["He go to school.", "He goes to school.", "He going to school.", "He gone to school."],
      correctIndex: 1,
    ),
    MCQQuestion(
      question: "Which is a noun?",
      options: ["Run", "Beautiful", "Happiness", "Quickly"],
      correctIndex: 2,
    ),
    MCQQuestion(
      question: "Select the correct past tense of 'write'.",
      options: ["Writed", "Wrote", "Written", "Writing"],
      correctIndex: 1,
    ),
    MCQQuestion(
      question: "Choose the correct article: ___ apple",
      options: ["a", "an", "the", "no article"],
      correctIndex: 1,
    ),
    MCQQuestion(
      question: "Which is a synonym of 'happy'?",
      options: ["Sad", "Angry", "Joyful", "Weak"],
      correctIndex: 2,
    ),
    MCQQuestion(
      question: "Identify the verb in the sentence: 'She reads daily.'",
      options: ["She", "reads", "daily", "the"],
      correctIndex: 1,
    ),
    MCQQuestion(
      question: "Which punctuation ends a question?",
      options: [".", "!", "?", ","],
      correctIndex: 2,
    ),
    MCQQuestion(
      question: "Choose the correct plural form of 'child'.",
      options: ["childs", "childes", "children", "childrens"],
      correctIndex: 2,
    ),
    MCQQuestion(
      question: "Which one is an adjective?",
      options: ["Slow", "Slowly", "Slowness", "Slowed"],
      correctIndex: 0,
    ),
    MCQQuestion(
      question: "Choose the correct sentence.",
      options: ["I has a pen.", "I have a pen.", "I having a pen.", "I had have a pen."],
      correctIndex: 1,
    ),
  ],

  "Nepali": [
    MCQQuestion(
      question: "‘विद्यालय’ शब्दको अर्थ के हो?",
      options: ["घर", "स्कुल", "बजार", "अस्पताल"],
      correctIndex: 1,
    ),
    MCQQuestion(
      question: "‘सुन्दर’ शब्द कुन प्रकारको शब्द हो?",
      options: ["संज्ञा", "विशेषण", "क्रिया", "सर्वनाम"],
      correctIndex: 1,
    ),
    MCQQuestion(
      question: "‘म’ कुन सर्वनाम हो?",
      options: ["दर्शक", "पुरुषवाचक", "निश्चयवाचक", "सम्बन्धवाचक"],
      correctIndex: 1,
    ),
    MCQQuestion(
      question: "‘खानु’ कुन वर्गको शब्द हो?",
      options: ["क्रिया", "संज्ञा", "विशेषण", "अव्यय"],
      correctIndex: 0,
    ),
    MCQQuestion(
      question: "‘आमा’ कुन प्रकारको संज्ञा हो?",
      options: ["व्यक्तिवाचक", "जातिवाचक", "भाववाचक", "द्रव्यवाचक"],
      correctIndex: 1,
    ),
    MCQQuestion(
      question: "‘नेपाल’ कुन संज्ञा हो?",
      options: ["व्यक्तिवाचक", "जातिवाचक", "भाववाचक", "समूहवाचक"],
      correctIndex: 0,
    ),
    MCQQuestion(
      question: "‘छ’ कुन काललाई जनाउँछ?",
      options: ["भूत", "वर्तमान", "भविष्य", "सबै"],
      correctIndex: 1,
    ),
    MCQQuestion(
      question: "‘मिठो’ शब्दको विलोम के हो?",
      options: ["कडा", "तिको", "पातलो", "धेरै"],
      correctIndex: 1,
    ),
    MCQQuestion(
      question: "‘धेरै’ शब्दको पर्यायवाची के हो?",
      options: ["थोरै", "अधिक", "कम", "सानो"],
      correctIndex: 1,
    ),
    MCQQuestion(
      question: "‘किताब’ शब्दको बहुवचन के हो?",
      options: ["किताबहरू", "किताबहरु", "किताबहरुहरु", "किताबनी"],
      correctIndex: 0,
    ),
  ],

  "Mathematics": [
    MCQQuestion(
      question: "2 + 8 = ?",
      options: ["8", "9", "10", "12"],
      correctIndex: 2,
    ),
    MCQQuestion(
      question: "15 - 7 = ?",
      options: ["6", "7", "8", "9"],
      correctIndex: 2,
    ),
    MCQQuestion(
      question: "5 × 4 = ?",
      options: ["9", "10", "20", "25"],
      correctIndex: 2,
    ),
    MCQQuestion(
      question: "36 ÷ 6 = ?",
      options: ["5", "6", "7", "8"],
      correctIndex: 1,
    ),
    MCQQuestion(
      question: "What is the value of x: x + 3 = 10",
      options: ["5", "6", "7", "8"],
      correctIndex: 2,
    ),
    MCQQuestion(
      question: "Which is an even number?",
      options: ["11", "13", "15", "18"],
      correctIndex: 3,
    ),
    MCQQuestion(
      question: "Perimeter of a square = ?",
      options: ["4 × side", "2 × side", "side²", "side ÷ 4"],
      correctIndex: 0,
    ),
    MCQQuestion(
      question: "Area of a rectangle = ?",
      options: ["length + breadth", "length × breadth", "2(length + breadth)", "length ÷ breadth"],
      correctIndex: 1,
    ),
    MCQQuestion(
      question: "What is 25% of 200?",
      options: ["25", "50", "75", "100"],
      correctIndex: 1,
    ),
    MCQQuestion(
      question: "Which is a prime number?",
      options: ["4", "6", "9", "11"],
      correctIndex: 3,
    ),
  ],

  "Science": [
    MCQQuestion(
      question: "Which organ pumps blood in the human body?",
      options: ["Lungs", "Heart", "Kidney", "Brain"],
      correctIndex: 1,
    ),
    MCQQuestion(
      question: "Water boils at ___ °C.",
      options: ["0", "50", "100", "150"],
      correctIndex: 2,
    ),
    MCQQuestion(
      question: "Plants make food using which process?",
      options: ["Respiration", "Photosynthesis", "Digestion", "Evaporation"],
      correctIndex: 1,
    ),
    MCQQuestion(
      question: "Which gas is essential for breathing?",
      options: ["Nitrogen", "Oxygen", "Carbon dioxide", "Hydrogen"],
      correctIndex: 1,
    ),
    MCQQuestion(
      question: "Which is a renewable energy source?",
      options: ["Coal", "Petrol", "Solar", "Natural gas"],
      correctIndex: 2,
    ),
    MCQQuestion(
      question: "The Earth revolves around the ____.",
      options: ["Moon", "Mars", "Sun", "Jupiter"],
      correctIndex: 2,
    ),
    MCQQuestion(
      question: "Which vitamin is produced in skin by sunlight?",
      options: ["Vitamin A", "Vitamin B", "Vitamin C", "Vitamin D"],
      correctIndex: 3,
    ),
    MCQQuestion(
      question: "Which state of matter has fixed shape?",
      options: ["Solid", "Liquid", "Gas", "Plasma"],
      correctIndex: 0,
    ),
    MCQQuestion(
      question: "Force is measured in ____.",
      options: ["Joule", "Newton", "Watt", "Meter"],
      correctIndex: 1,
    ),
    MCQQuestion(
      question: "Which part of plant absorbs water?",
      options: ["Leaf", "Stem", "Root", "Flower"],
      correctIndex: 2,
    ),
  ],

  "Social Studies": [
    MCQQuestion(
      question: "Which is the capital of Nepal?",
      options: ["Pokhara", "Kathmandu", "Lalitpur", "Biratnagar"],
      correctIndex: 1,
    ),
    MCQQuestion(
      question: "A group of people living together is called a ____.",
      options: ["Community", "Planet", "River", "Forest"],
      correctIndex: 0,
    ),
    MCQQuestion(
      question: "Democracy means rule by the ____.",
      options: ["King", "People", "Army", "Rich"],
      correctIndex: 1,
    ),
    MCQQuestion(
      question: "The national flag of Nepal has ____ shapes.",
      options: ["one", "two", "three", "four"],
      correctIndex: 1,
    ),
    MCQQuestion(
      question: "The Himalayas are located in the ____ of Nepal.",
      options: ["North", "South", "East", "West"],
      correctIndex: 0,
    ),
    MCQQuestion(
      question: "A person who teaches students is a ____.",
      options: ["Doctor", "Teacher", "Farmer", "Driver"],
      correctIndex: 1,
    ),
    MCQQuestion(
      question: "A map shows ____.",
      options: ["Stories", "Places", "Songs", "Food"],
      correctIndex: 1,
    ),
    MCQQuestion(
      question: "The Terai region is mainly ____.",
      options: ["Mountains", "Plains", "Desert", "Ocean"],
      correctIndex: 1,
    ),
    MCQQuestion(
      question: "Voting is a ____ in a democracy.",
      options: ["Right", "Punishment", "Disease", "Game"],
      correctIndex: 0,
    ),
    MCQQuestion(
      question: "Rules in a country are made by the ____.",
      options: ["Legislature", "River", "Forest", "School"],
      correctIndex: 0,
    ),
  ],

  "Health, Population": [
    MCQQuestion(
      question: "Washing hands helps prevent ____.",
      options: ["Rain", "Diseases", "Sunlight", "Noise"],
      correctIndex: 1,
    ),
    MCQQuestion(
      question: "A balanced diet includes ____.",
      options: ["Only rice", "Only meat", "Different food groups", "Only sweets"],
      correctIndex: 2,
    ),
    MCQQuestion(
      question: "Which is good for health?",
      options: ["Smoking", "Exercise", "No sleep", "Junk food daily"],
      correctIndex: 1,
    ),
    MCQQuestion(
      question: "Drinking clean water prevents ____.",
      options: ["Infection", "Typhoid/Diarrhea", "Hunger", "Cold air"],
      correctIndex: 1,
    ),
    MCQQuestion(
      question: "Population means ____.",
      options: ["Number of cars", "Number of people", "Number of houses", "Number of schools"],
      correctIndex: 1,
    ),
    MCQQuestion(
      question: "Which is a communicable disease?",
      options: ["Diabetes", "Cancer", "Flu", "Asthma"],
      correctIndex: 2,
    ),
    MCQQuestion(
      question: "A vaccine helps ____.",
      options: ["Spread disease", "Prevent disease", "Increase fever", "Stop eating"],
      correctIndex: 1,
    ),
    MCQQuestion(
      question: "Mental health is about ____.",
      options: ["Only muscles", "Mind and emotions", "Only bones", "Only skin"],
      correctIndex: 1,
    ),
    MCQQuestion(
      question: "First aid is given ____.",
      options: ["After a week", "Immediately", "Never", "Only in school"],
      correctIndex: 1,
    ),
    MCQQuestion(
      question: "Which is a healthy habit?",
      options: ["Brushing teeth", "Skipping meals", "No water", "Too much sugar"],
      correctIndex: 0,
    ),
  ],

  "Moral Education": [
    MCQQuestion(
      question: "Being honest means ____.",
      options: ["Lying", "Telling truth", "Stealing", "Cheating"],
      correctIndex: 1,
    ),
    MCQQuestion(
      question: "Respecting elders is a ____.",
      options: ["Bad habit", "Good value", "Crime", "Joke"],
      correctIndex: 1,
    ),
    MCQQuestion(
      question: "Helping others shows ____.",
      options: ["Kindness", "Anger", "Pride", "Fear"],
      correctIndex: 0,
    ),
    MCQQuestion(
      question: "Sharing is ____.",
      options: ["Caring", "Fighting", "Hurting", "Ignoring"],
      correctIndex: 0,
    ),
    MCQQuestion(
      question: "Discipline means ____.",
      options: ["Following rules", "Breaking rules", "Being late", "Being rude"],
      correctIndex: 0,
    ),
    MCQQuestion(
      question: "Good manners include saying ____.",
      options: ["Please", "Thank you", "Sorry", "All of these"],
      correctIndex: 3,
    ),
    MCQQuestion(
      question: "Being punctual means ____.",
      options: ["On time", "Always late", "Never coming", "Sleeping"],
      correctIndex: 0,
    ),
    MCQQuestion(
      question: "Teamwork means ____.",
      options: ["Working alone", "Working together", "Fighting", "Ignoring"],
      correctIndex: 1,
    ),
    MCQQuestion(
      question: "Taking responsibility means ____.",
      options: ["Blaming others", "Owning your actions", "Running away", "Hiding"],
      correctIndex: 1,
    ),
    MCQQuestion(
      question: "Respect for others builds ____.",
      options: ["Conflict", "Trust", "Hate", "Fear"],
      correctIndex: 1,
    ),
  ],

  "Computer Science": [
    MCQQuestion(
      question: "CPU stands for ____.",
      options: ["Central Processing Unit", "Computer Power Unit", "Control Program Unit", "Central Print Unit"],
      correctIndex: 0,
    ),
    MCQQuestion(
      question: "Which is an input device?",
      options: ["Monitor", "Printer", "Keyboard", "Speaker"],
      correctIndex: 2,
    ),
    MCQQuestion(
      question: "Which is used to browse the internet?",
      options: ["Browser", "Calculator", "Paint", "Camera"],
      correctIndex: 0,
    ),
    MCQQuestion(
      question: "RAM is ____ memory.",
      options: ["Permanent", "Temporary", "Paper", "Plastic"],
      correctIndex: 1,
    ),
    MCQQuestion(
      question: "Which one is an output device?",
      options: ["Mouse", "Keyboard", "Monitor", "Scanner"],
      correctIndex: 2,
    ),
    MCQQuestion(
      question: "A file with '.pdf' extension is a ____.",
      options: ["Video", "Document", "Song", "Game"],
      correctIndex: 1,
    ),
    MCQQuestion(
      question: "Which is an operating system?",
      options: ["Windows", "Google", "YouTube", "Chrome"],
      correctIndex: 0,
    ),
    MCQQuestion(
      question: "Internet is a network of ____.",
      options: ["Books", "Computers", "Shoes", "Tables"],
      correctIndex: 1,
    ),
    MCQQuestion(
      question: "Which is safer?",
      options: ["Sharing password", "Strong password", "No password", "Same password everywhere"],
      correctIndex: 1,
    ),
    MCQQuestion(
      question: "Keyboard shortcut to copy is ____.",
      options: ["Ctrl + C", "Ctrl + V", "Ctrl + X", "Ctrl + Z"],
      correctIndex: 0,
    ),
  ],
};
