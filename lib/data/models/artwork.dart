class Artwork {
  final int id;
  final String title;
  final String description;
  final String imageUrl;
  Artwork({
    required this.id,
    required this.title,
    required this.description,
    required this.imageUrl,
  });
  factory Artwork.fromJson(Map<String, dynamic> json) {
    return Artwork(
      id: json['id'],
      title: json['titulo'],
      description: json['descricao'],
      imageUrl: json['imagem'],
    );
  }
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'titulo': title,
      'descricao': description,
      'imagem': imageUrl,
    };
  }

  // Precisamos disso para comparar talks
  @override
  bool operator ==(Object other) {
    return other is Artwork && other.id == id;
  }

  @override
  int get hashCode => id.hashCode;
}
