class Exam {
  final String id;
  final String courseName;
  final DateTime dateTime;
  final String location;
  final String? notes;

  Exam({
    required this.id,
    required this.courseName,
    required this.dateTime,
    required this.location,
    this.notes,
  });


  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'courseName': courseName,
      'dateTime': dateTime.toIso8601String(),
      'location': location,
      'notes': notes,
    };
  }


  factory Exam.fromJson(Map<String, dynamic> json) {
    return Exam(
      id: json['id'] as String,
      courseName: json['courseName'] as String,
      dateTime: DateTime.parse(json['dateTime'] as String),
      location: json['location'] as String,
      notes: json['notes'] as String?,
    );
  }


  Exam copyWith({
    String? id,
    String? courseName,
    DateTime? dateTime,
    String? location,
    String? notes,
  }) {
    return Exam(
      id: id ?? this.id,
      courseName: courseName ?? this.courseName,
      dateTime: dateTime ?? this.dateTime,
      location: location ?? this.location,
      notes: notes ?? this.notes,
    );
  }


  bool get isUpcoming => dateTime.isAfter(DateTime.now());

  
  bool get isToday {
    final now = DateTime.now();
    return dateTime.year == now.year &&
        dateTime.month == now.month &&
        dateTime.day == now.day;
  }

 
  int get daysUntil {
    final now = DateTime.now();
    final difference = dateTime.difference(now);
    return difference.inDays;
  }
}