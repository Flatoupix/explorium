import 'dart:convert';

import 'package:flutter/services.dart';

import '../../domain/pack/pack_models.dart';
import '../../domain/pack/pack_validator.dart';

class AssetPackRepository {
  AssetPackRepository({AssetBundle? bundle}) : _bundle = bundle ?? rootBundle;

  final AssetBundle _bundle;

  Future<PackDefinition> load(String assetPath) async {
    final source = await _bundle.loadString(assetPath);
    final json = jsonDecode(source)! as Map<String, dynamic>;
    final pack = PackDefinition.fromJson(json);
    const PackValidator().validate(pack);
    return pack;
  }
}
