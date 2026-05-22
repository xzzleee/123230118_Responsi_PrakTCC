class HouseModel {
  final int index;
  final String house;
  final String emoji;
  final String animal;
  final String colors;   
  final String founder;
  final String hp;
  final String ghost;
  final String heads;    

  HouseModel({
    required this.index,
    required this.house,
    required this.emoji,
    required this.animal,
    required this.colors,
    required this.founder,
    required this.hp,
    required this.ghost,
    required this.heads,
  });

  factory HouseModel.fromJson(Map<String, dynamic> j) {
    // Helper: handle field yang bisa String ATAU List<dynamic>
    String parseField(dynamic val) {
      if (val == null) return '';
      if (val is List) return val.join(', ');
      return val.toString();
    }

    return HouseModel(
      index:   j['index'] ?? 0,
      house:   parseField(j['house']),
      emoji:   parseField(j['emoji']),
      animal:  parseField(j['animal']),
      colors:  parseField(j['colors']),
      founder: parseField(j['founder']),
      hp:      parseField(j['hp']),
      ghost:   parseField(j['ghost']),
      heads:   parseField(j['heads']),
    );
  }

  Map<String, dynamic> toJson() => {
    'index': index,
    'house': house,
    'emoji': emoji,
    'animal': animal,
    'colors': colors,
    'founder': founder,
    'hp': hp,
    'ghost': ghost,
    'heads': heads,
  };
}
