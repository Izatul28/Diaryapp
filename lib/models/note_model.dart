class Note {
  final String id;
  final String title;
  final String content;
  final String date;
  final String mood; // Tambah ini

  Note({
    required this.id, 
    required this.title, 
    required this.content, 
    required this.date,
    required this.mood, // Tambah ini
  });

  Note copyWith({String? title, String? content, String? mood}) {
    return Note(
      id: id,
      title: title ?? this.title,
      content: content ?? this.content,
      date: date,
      mood: mood ?? this.mood,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'content': content,
      'date': date,
      'mood': mood, // Tambah ini
    };
  }

  factory Note.fromMap(Map<String, dynamic> map) {
    return Note(
      id: map['id'] ?? '',
      title: map['title'] ?? '',
      content: map['content'] ?? '',
      date: map['date'] ?? '',
      mood: map['mood'] ?? '😊', // Default mood
    );
  }
}