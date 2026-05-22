class SpellModel {
  final int index;
  final String spell;
  final String use;
  final String image;

  SpellModel({
    required this.index,
    required this.spell,
    required this.use,
    required this.image,
  });

  factory SpellModel.fromJson(Map<String, dynamic> j) => SpellModel(
        index: j['index'] ?? 0,
        spell: j['spell'] ?? '',
        use: j['use'] ?? '',
        image: j['image'] ?? '',
      );

  Map<String, dynamic> toJson() =>
      {'index': index, 'spell': spell, 'use': use, 'image': image};
}
