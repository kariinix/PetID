class BreedModel {
  final String id;
  final String type;
  final String nameUa;
  final String? modelLabel;
  final int order;

  final String? descriptionUa;
  final String? descriptionFullUa;
  final String? imageUrl;
  final String? externalUrl;

  const BreedModel({
    required this.id,
    required this.type,
    required this.nameUa,
    required this.order,
    this.modelLabel,
    this.descriptionUa,
    this.descriptionFullUa,
    this.imageUrl,
    this.externalUrl,
  });

  factory BreedModel.fromFirestore(
      String id,
      Map<String, dynamic> data,
      ) {
    return BreedModel(
      id: id,
      type: data['type'] as String? ?? '',
      nameUa: data['nameUa'] as String? ?? '',
      modelLabel: data['modelLabel'] as String?,
      order: (data['order'] as num?)?.toInt() ?? 0,
      descriptionUa: data['descriptionUa'] as String?,
      descriptionFullUa: data['descriptionFullUa'] as String?,
      imageUrl: data['imageUrl'] as String?,
      externalUrl: data['externalUrl'] as String?,
    );
  }

  Map<String, dynamic> toFirestore() {
    return {
      'type': type,
      'nameUa': nameUa,
      'modelLabel': modelLabel,
      'order': order,
      'descriptionUa': descriptionUa,
      'descriptionFullUa': descriptionFullUa,
      'imageUrl': imageUrl,
      'externalUrl': externalUrl,
    };
  }
}
