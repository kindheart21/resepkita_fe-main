import 'package:flutter/material.dart';
import 'package:resepkita_fe/feature/user/data/models/search_model.dart';

class SearchPage extends StatefulWidget {
  final String initialQuery;

  final Function(int)? onNavigate; 
  
  const SearchPage({super.key, this.initialQuery = "", this.onNavigate});

  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  static const Color primaryGreen = Color(0xFF90A477);
  static const Color bottomNavBarColor = Color(0xFFE3D0C2); 

  late TextEditingController _searchController;
  late List<String> _history;

  final SearchHistoryManager _historyManager = SearchHistoryManager();

  @override
  void initState() {
    super.initState();
    _searchController = TextEditingController(text: widget.initialQuery);

    _history = _historyManager.history; 
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _onBack() {
    if (_searchController.text.trim().isNotEmpty) {
      _historyManager.addQuery(_searchController.text);
    }
    
    Navigator.pop(context, _searchController.text);
  }

  void _removeItem(String item) {
    setState(() {
      _historyManager.removeQuery(item);
      _history = _historyManager.history;
    });
  }
  
  void _onBottomNavItemTapped(int index) {
    widget.onNavigate?.call(index);
    
    Navigator.pop(context); 
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: primaryGreen, 

      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        backgroundColor: Colors.white,
        shape: const CircleBorder(),
        elevation: 4,
        child: const Icon(Icons.add, color: Colors.black, size: 30),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,

      bottomNavigationBar: _buildBottomNavBar(), 
      
      body: Column(
        children: [
          _buildSearchBar(context),
          Expanded(
            child: Container(
              color: primaryGreen, 
              child: ListView(
                padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 10),
                children: [
                  ..._history.map((item) => _buildHistoryItem(item)).toList(),
                  const SizedBox(height: 30),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSearchBar(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(
        top: MediaQuery.of(context).padding.top + 5,
        left: 10,
        right: 10,
        bottom: 15,
      ),
      color: primaryGreen,
      child: Row(
        children: [
          IconButton(
            icon: const Icon(Icons.arrow_back, color: Colors.black),
            onPressed: _onBack,
          ),
          Expanded(
            child: Container(
              height: 40,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
              ),
              child: TextField(
                controller: _searchController,
                autofocus: true,
                decoration: const InputDecoration(
                  prefixIcon: Icon(Icons.search, color: Colors.grey),
                  hintText: "Soto Ayam", 
                  hintStyle: TextStyle(color: Colors.grey),
                  border: InputBorder.none,
                  contentPadding: EdgeInsets.symmetric(vertical: 8),
                ),
                onSubmitted: (query) {
                  if (query.isNotEmpty) {
                    _historyManager.addQuery(query);
                  }

                  _onBack(); 
                },
              ),
            ),
          ),
          IconButton(
            icon: const Icon(Icons.more_vert, color: Colors.black),
            onPressed: () {},
          ),
        ],
      ),
    );
  }

  Widget _buildHistoryItem(String item) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        children: [
          const Icon(Icons.history, color: Colors.black),
          const SizedBox(width: 15),
          Expanded(
            child: Text(item, style: const TextStyle(fontSize: 16)),
          ),
          IconButton(
            icon: const Icon(Icons.cancel_outlined, color: Colors.black),
            onPressed: () => _removeItem(item),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomNavBar() {
    return Container(
      decoration: const BoxDecoration(
        color: bottomNavBarColor,
        border: Border(top: BorderSide(color: Colors.black12, width: 0.5)),
      ),
      child: BottomNavigationBar(
        onTap: _onBottomNavItemTapped,
        backgroundColor: Colors.transparent, 
        elevation: 0,
        selectedItemColor: Colors.black, 
        unselectedItemColor: Colors.grey[600],
        currentIndex: 0, 
        showUnselectedLabels: true, 
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Cari'),
          BottomNavigationBarItem(icon: Icon(Icons.bookmark_border), label: 'Koleksi Resep'),
        ],
      ),
    );
  }
}
