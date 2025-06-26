import 'dart:convert';

BlockchainCurrencyModel blockchainCurrencyModelFromJson(String str) =>
    BlockchainCurrencyModel.fromJson(json.decode(str));

String blockchainCurrencyModelToJson(BlockchainCurrencyModel data) => json.encode(data.toJson());


class BlockchainCurrencyModel {
  final int id;
  final String name;
  final String slug;
  final String? explorer;

  BlockchainCurrencyModel({
    required this.id,
    required this.name,
    required this.slug,
    this.explorer,
  });

  factory BlockchainCurrencyModel.fromJson(Map<String, dynamic> json) {
    return BlockchainCurrencyModel(
      id: json['id'],
      name: json['name'],
      slug: json['slug'],
      explorer: json['explorer'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'slug': slug,
      'explorer': explorer,
    };
  }
}
