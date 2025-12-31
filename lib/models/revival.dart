class Revival {
  final int id;
  final String title;
  final String date;
  final String location;
  final String liveLink;

  Revival({
    required this.id,
    required this.title,
    required this.date,
    required this.location,
    required this.liveLink,
  });

  factory Revival.fromJson(Map<String, dynamic> json) {
    return Revival(
      id: json['id'],
      title: json['title'],
      date: json['date'],
      location: json['location'],
      liveLink: json['liveLink'],
    );
  }
}
