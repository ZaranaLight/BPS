class SupportChatModel {
  String? id;
  String? type;
  DateTime? createdAt;
  String? content;
  Sender? sender;

  SupportChatModel({
    this.id,
    this.type,
    this.createdAt,
    this.content,
    this.sender,
  });

  SupportChatModel copyWith({
    String? id,
    String? type,
    DateTime? createdAt,
    String? content,
    Sender? sender,
  }) =>
      SupportChatModel(
        id: id ?? this.id,
        type: type ?? this.type,
        createdAt: createdAt ?? this.createdAt,
        content: content ?? this.content,
        sender: sender ?? this.sender,
      );

  factory SupportChatModel.fromJson(Map<String, dynamic> json) => SupportChatModel(
    id: json["id"],
    type: json["type"],
    createdAt: json["created_at"] == null
        ? null
        : DateTime.parse(json["created_at"]),
    content: json["content"],
    sender: json["sender"] == null ? null : Sender.fromJson(json["sender"]),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "type": type,
    "created_at": createdAt?.toIso8601String(),
    "content": content,
    "sender": sender?.toJson(),
  };
}

class Sender {
  String? name;
  String? id;
  String? profilePicture;

  Sender({
    this.name,
    this.id,
    this.profilePicture,
  });

  Sender copyWith({
    String? name,
    String? id,
    String? profilePicture,
  }) =>
      Sender(
        name: name ?? this.name,
        id: id ?? this.id,
        profilePicture: profilePicture ?? this.profilePicture,
      );

  factory Sender.fromJson(Map<String, dynamic> json) => Sender(
    name: json["name"],
    id: json["id"],
    profilePicture: json["profile_picture"],
  );

  Map<String, dynamic> toJson() => {
    "name": name,
    "id": id,
    "profile_picture": profilePicture,
  };

  bool get isMyMsg => name == "Me";
}

List<SupportChatModel> getDummyJamList() {
  return [
    ...List.generate(
      10,
          (index) => SupportChatModel(
        id: DateTime(2000, 1, index + 1).millisecondsSinceEpoch.toString(),
        createdAt: DateTime.now(),
        type: "text",
        content:
        "Great! Now, what about the theme for the event? $index $index $index $index $index $index $index $index ",
        sender: Sender(
          id: "1",
          name: "Raj",
          profilePicture:
          "https://thumbor.forbes.com/thumbor/fit-in/1290x/https://www.forbes.com/advisor/wp-content/uploads/2022/08/free_online_class.jpeg.jpg",
        ),
      ),
    ),
    SupportChatModel(
      id: DateTime(2000, 2).millisecondsSinceEpoch.toString(),
      createdAt: DateTime.now(),
      type: "text",
      content: "June 15th sounds good to me. Aditi, what do you think?",
      sender: Sender(
        id: "2",
        name: "Me",
        profilePicture:
        "https://imgv3.fotor.com/images/slider-image/Female-portrait-picture-enhanced-with-better-clarity-and-higher-quality-using-Fotors-free-online-AI-photo-enhancer.jpg",
      ),
    ),
    SupportChatModel(
      id: DateTime(2000, 3).millisecondsSinceEpoch.toString(),
      createdAt: DateTime.now(),
      type: "alert",
      content: DateTime.now().toString(),
    ),
    SupportChatModel(
      id: DateTime(2000, 4).millisecondsSinceEpoch.toString(),
      createdAt: DateTime.now().add(const Duration(days: -1)),
      type: "text",
      content:
      "Great! Now, what about the theme for the event? Should we go for something formal or casual?",
      sender: Sender(
        id: "1",
        name: "Raj",
        profilePicture:
        "https://thumbor.forbes.com/thumbor/fit-in/1290x/https://www.forbes.com/advisor/wp-content/uploads/2022/08/free_online_class.jpeg.jpg",
      ),
    ),
    SupportChatModel(
      id: DateTime(2000, 6).millisecondsSinceEpoch.toString(),
      createdAt: DateTime.now().add(const Duration(days: -1)),
      type: "alert",
      content: DateTime.now().add(const Duration(days: -1)).toString(),
    ),
  ];
}
