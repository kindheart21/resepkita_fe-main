import 'dart:collection';

class PopularIngredient {
  final String name;
  final String imageUrl;
  PopularIngredient({required this.name, required this.imageUrl});
}

class LatestRecipe {
  final String name;
  final String time;
  final String imageUrl;
  LatestRecipe({required this.name, required this.time, required this.imageUrl});
}

class LastViewedRecipe {
  final String name;
  final String time;
  final String imageUrl;

  LastViewedRecipe({required this.name, required this.time, required this.imageUrl});
}

class UserRecipe {
  final String name;
  final String imageUrl;

  UserRecipe(this.name, this.imageUrl);
}


final List<PopularIngredient> popularIngredients = [
  PopularIngredient(name: "Ayam", imageUrl: 'gambar/ayam_kecap.jpg'),
  PopularIngredient(name: "Jengkol", imageUrl: 'gambar/jengkol.jpg'),
  PopularIngredient(name: "Jamur", imageUrl: 'gambar/jamur.jpg'),
  PopularIngredient(name: "Kangkung", imageUrl: 'gambar/kangkung.jpg'),
  PopularIngredient(name: "Telur", imageUrl: 'gambar/telur.jpg'),
  PopularIngredient(name: "Mie", imageUrl: 'gambar/mie.jpg'),
  PopularIngredient(name: "Tempe", imageUrl: 'gambar/tempe_orek.jpg'),
  PopularIngredient(name: "Nasi", imageUrl: 'gambar/nasi_goreng.jpg'),
];

final List<LatestRecipe> latestRecipes = [
  LatestRecipe(name: "Seblak", time: "Hari ini", imageUrl: 'gambar/baso_aci.jpg'),
  LatestRecipe(name: "Serabi", time: "Hari ini", imageUrl: 'gambar/serabi.jpg'),
  LatestRecipe(name: "Cireng Salju", time: "Hari ini", imageUrl: 'gambar/cireng.jpg'),
];

final List<LastViewedRecipe> lastViewedRecipes = [
  LastViewedRecipe(name: "Seblak", time: "Hari ini", imageUrl: 'gambar/baso_aci.jpg'),
  LastViewedRecipe(name: "Cireng Salju", time: "Hari ini", imageUrl: 'gambar/cireng.jpg'),
  LastViewedRecipe(name: "Serabi", time: "Hari ini", imageUrl: 'gambar/serabi.jpg'),
];


final List<UserRecipe> userRecipes = [
  UserRecipe("Cookies", 'gambar/cookies.jpg'),
];


class SearchHistoryManager {

  final LinkedHashSet<String> _history = LinkedHashSet<String>();
  final int maxHistorySize = 10; 

  SearchHistoryManager._internal() {
    _history.addAll(["Bolu pisang kukus", "Ayam Kecap", "Mie Ayam", "Telur"]); 
  }

  static final SearchHistoryManager _instance = SearchHistoryManager._internal();
  
  factory SearchHistoryManager() => _instance;

  List<String> get history => _history.toList().reversed.toList();

  void addQuery(String query) {
    if (query.trim().isEmpty) return;
    
    _history.remove(query);
    _history.add(query);
    
    if (_history.length > maxHistorySize) {
      _history.remove(_history.first);
    }
  }

  void removeQuery(String query) {
    _history.remove(query);
  }
}
