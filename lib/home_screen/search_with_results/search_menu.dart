import 'package:flutter/material.dart';
import 'package:untitled/data/final_list_menu.dart';
import 'package:untitled/home_screen/search_with_results/product_details_screen.dart';

class SearchMenu extends StatefulWidget {
  final String query;
  final List<Map<String, dynamic>> items;

  SearchMenu({required this.query, required this.items});

  @override
  _SearchMenuState createState() => _SearchMenuState();
}

class _SearchMenuState extends State<SearchMenu> {
  late List<Map<String, dynamic>> filteredItems;
  final TextEditingController _controller = TextEditingController();

  @override
  void initState() {
    super.initState();
    _controller.text = widget.query;
    filteredItems = widget.items;
  }

  void _search(String query) {
    setState(() {
      filteredItems = widget.items.where((item) =>
          item['name'].toLowerCase().contains(query.toLowerCase())
      ).toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: SizedBox(
          height: 50,
          child:TextField(
            controller: _controller,
            autofocus: true,
            decoration: InputDecoration(
              hintText: "Nhập tên món...",
              border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: BorderSide(
                    width: 3,
                  )
              ),
            ),
            onChanged: _search,
          ),
        )
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: filteredItems.length,
              itemBuilder: (context, index) {
                final item = filteredItems[index];
                final coffee = MenuItems[index];
                return ListTile(
                  leading: Image.asset(item['image'], width: 50, height: 50),
                  title: Text(item['name']),
                  subtitle: Text('${item['price']} VNĐ'),
                  onTap: (){
                    Navigator.push(context, MaterialPageRoute(builder: (context)=> ProductDetailsScreen(menu: coffee)));
                  }
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
