import 'dart:convert';

class Recipe {
  final int id;
  final String name;
  final String category;
  final String description;
  final int minutes;
  final String difficulty; // Mudah, Sedang, Mahir
  final int servings;
  final int estimatedCost; // dalam Rupiah
  final bool isRiceCookerFriendly;
  final bool isQuickMeal;
  final List<String> ingredients;
  final List<String> rawIngredients; // kata kunci bahan dasar untuk pencocokan kulkas
  final List<String> steps;
  final String tips;
  final String emoji;
  final List<String> tags;

  const Recipe({
    required this.id,
    required this.name,
    required this.category,
    required this.description,
    required this.minutes,
    required this.difficulty,
    required this.servings,
    required this.estimatedCost,
    this.isRiceCookerFriendly = false,
    this.isQuickMeal = false,
    required this.ingredients,
    required this.rawIngredients,
    required this.steps,
    required this.tips,
    required this.emoji,
    required this.tags,
  });

  String get formattedCost {
    final s = estimatedCost.toString();
    final buffer = StringBuffer();
    int count = 0;
    for (int i = s.length - 1; i >= 0; i--) {
      buffer.write(s[i]);
      count++;
      if (count % 3 == 0 && i != 0) {
        buffer.write('.');
      }
    }
    return 'Rp ${buffer.toString().split('').reversed.join('')}';
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'category': category,
      'description': description,
      'minutes': minutes,
      'difficulty': difficulty,
      'servings': servings,
      'estimatedCost': estimatedCost,
      'isRiceCookerFriendly': isRiceCookerFriendly,
      'isQuickMeal': isQuickMeal,
      'ingredients': ingredients,
      'rawIngredients': rawIngredients,
      'steps': steps,
      'tips': tips,
      'emoji': emoji,
      'tags': tags,
    };
  }

  factory Recipe.fromMap(Map<String, dynamic> map) {
    return Recipe(
      id: map['id'] as int,
      name: map['name'] as String,
      category: map['category'] as String,
      description: map['description'] as String,
      minutes: map['minutes'] as int,
      difficulty: map['difficulty'] as String,
      servings: map['servings'] as int,
      estimatedCost: map['estimatedCost'] as int? ?? 10000,
      isRiceCookerFriendly: map['isRiceCookerFriendly'] as bool? ?? false,
      isQuickMeal: map['isQuickMeal'] as bool? ?? false,
      ingredients: List<String>.from(map['ingredients'] ?? []),
      rawIngredients: List<String>.from(map['rawIngredients'] ?? []),
      steps: List<String>.from(map['steps'] ?? []),
      tips: map['tips'] as String? ?? '',
      emoji: map['emoji'] as String? ?? '🍳',
      tags: List<String>.from(map['tags'] ?? []),
    );
  }

  String toJson() => json.encode(toMap());

  factory Recipe.fromJson(String source) =>
      Recipe.fromMap(json.decode(source) as Map<String, dynamic>);
}

class IngredientItem {
  final String id;
  final String name;
  final String category; // Pokok, Sayur, Bumbu, Protein
  final String emoji;

  const IngredientItem({
    required this.id,
    required this.name,
    required this.category,
    required this.emoji,
  });
}
