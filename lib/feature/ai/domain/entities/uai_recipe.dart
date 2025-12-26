class UaiRecipe {
  final String name;
  final String? imagePath;

  const UaiRecipe({required this.name, this.imagePath});

  UaiRecipe copyWith({String? name, String? imagePath}) {
    return UaiRecipe(
      name: name ?? this.name,
      imagePath: imagePath ?? this.imagePath,
    );
  }

  Map<String, dynamic> toJson() => {
        'name': name,
        'imagePath': imagePath,
      };

  factory UaiRecipe.fromJson(Map<String, dynamic> json) {
    return UaiRecipe(
      name: (json['name'] ?? '') as String,
      imagePath: json['imagePath'] as String?,
    );
  }
}
