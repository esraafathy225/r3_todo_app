class TaskModel {

  final String title;
  final String subtitle;
  final DateTime? date;
  bool isChecked;
  final int? id;


  TaskModel({required this.title ,
   this.date ,
    this.subtitle = '' , this.isChecked = false, this.id});

  // Convert a TaskModel into a Map.
  Map<String, dynamic> toMap() {
    return {
      'title': title,
      'subtitle': subtitle,
      'date': date?.toIso8601String(),
      'isChecked': isChecked ? 1 : 0,
    };
  }

  // Convert a Map into a TaskModel
  factory TaskModel.fromMap(Map<String, dynamic> map) {
    return TaskModel(
      title: map['title'],
      subtitle: map['subtitle'],
      date: DateTime.parse(map['date']),
      isChecked: map['isChecked'] == 1,
    );
  }

}