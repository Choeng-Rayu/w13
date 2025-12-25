import 'package:flutter/material.dart';
import '../../data/mock_grocery_repository.dart';
import '../../models/grocery.dart';
import 'grocery_form.dart';
import './tabs/groceries.dart';
import './tabs/search.dart';

class GroceryList extends StatefulWidget {
  const GroceryList({super.key});
  final 

  @override
  State<GroceryList> createState() => _GroceryListState();
}
enum GroceriesSelection {GroceriesTab, GroceriesSearch}

class _GroceryListState extends State<GroceryList> {
    GroceriesTab _currentTab = GroceriesSelection.GroceriesTab;

  void onCreate() async {
    // Navigate to the form screen using the Navigator push
    Grocery? newGrocery = await Navigator.push<Grocery>(
      context,
      MaterialPageRoute(builder: (context) => const GroceryForm()),
    );
    if (newGrocery != null) {
      setState(() {
        dummyGroceryItems.add(newGrocery);
      });
    }
  }

  
  @override
  Widget build(BuildContext context) {
    Widget content = const Center(child: Text('No items added yet.'));

    if (dummyGroceryItems.isNotEmpty) {
      //  Display groceries with an Item builder and  LIst Tile
      content = ListView.builder(
        itemCount: dummyGroceryItems.length,
        itemBuilder: (context, index) =>
            GroceryTile(grocery: dummyGroceryItems[index]),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Your Groceries'),
        actions: [IconButton(onPressed: onCreate, icon: const Icon(Icons.add))],
      ),
      // body: content,
      body: IndexedStack(
        index: _currentTab.index,
        children: [
          GroceriesSearch(groceriesId: GroceriesSearch(groceriesId: groceriesId)),
          GroceriesTab(groceriesList: const GroceryList(content)),
          // ClassroomAssigments(classroomId: widget.classroomId),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        selectedItemColor: Theme.of(context).colorScheme.primary,
        currentIndex: _currentTab.index,
        onTap: (index) {
          setState(() {
            _currentTab = GroceriesTab(groceriesList: groceriesList).values[index];
          });
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.local_grocery_store),
            label: 'Groceries',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.search), 
            label: 'Search'),
          
        ],
      ),
    );
  }
}

class GroceryTile extends StatelessWidget {
  const GroceryTile({super.key, required this.grocery});

  final Grocery grocery;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Container(width: 15, height: 15, color: grocery.category.color),
      title: Text(grocery.name),
      trailing: Text(grocery.quantity.toString()),
    );
  }
}
