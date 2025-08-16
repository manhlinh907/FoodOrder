import 'package:flutter/material.dart';
import 'package:untitled/data/final_list_menu.dart';
import 'package:untitled/home_screen/search_with_results/search_menu.dart';
import 'package:untitled/home_screen/search_with_results/product_details_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;

  final List<String> _categories = [
    "All",
    "Ăn vặt",
    "Bún",
    "Nui, miến, Mì",
    "Canh",
    "Cơm",
    "Trà",
    "Món Thêm",
  ];

  final controller = TextEditingController();

  final TextEditingController _controller = TextEditingController();

  void _goToSearchMenu(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) =>
            SearchMenu(
              query: "",
              items: MenuItems,
            ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.surface,
      body: SafeArea(
        child: Padding(padding: EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(padding: EdgeInsets.only(top:20),
                child:Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children:[
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "good Morning",
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                        SizedBox(height: 4),
                        Text(
                          "dear",
                          style: Theme.of(context).textTheme.titleLarge,
                        )
                      ]
                    ),
                    Container(
                      decoration: BoxDecoration(
                        color: Theme.of(context).colorScheme.surface,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      padding: EdgeInsets.all(8),
                      child: Icon(
                        Icons.notifications,
                        color: Colors.orange,
                        size: 28,
                      )
                    )
                  ]
                ),
              ),
            Container(
              margin: EdgeInsets.symmetric(vertical: 24),
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.surface,
                borderRadius: BorderRadius.circular(16),
              ),
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                  children: [
                    Expanded(
                      child: TextField(
                        readOnly: true,
                        onTap: () => _goToSearchMenu(context),
                        controller: _controller,
                        decoration: InputDecoration(
                          prefixIcon: Icon(Icons.search),
                          hintText: "Bạn đang thèm gì nào?",
                          border: InputBorder.none,
                          hintStyle: Theme.of(context).textTheme.bodyMedium,
                           contentPadding: EdgeInsets.symmetric(vertical: 16),
                        ),
                        style: Theme.of(context).textTheme.bodyLarge,
                      )
                    ),
                    Container(
                      padding: EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: Colors.orange,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Icon(Icons.tune, color: Colors.white, size: 20),
                    )
                  ]
              )
            ),
            Container(
              height: 140,
              padding: EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [Color(0xFFBB8760), Color(0xFF7D5A44)],
                ),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          padding: EdgeInsets.symmetric(
                            vertical: 6,
                            horizontal: 12,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.2),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            "PROMO",
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 12,
                            )
                          )
                        ),
                        SizedBox(height: 12),
                        Text(
                          "Get 20% off on your first order",
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        )
                      ],
                    )
                  ),
                  Image.asset(
                    "assets/logo.jpg",
                    width: 100,
                    height: 100,
                    fit: BoxFit.cover,
                  ),
                ]
              )
            ),
            Padding(padding: EdgeInsets.only(top:24, bottom:16),
            child: SizedBox(
              height: 40,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: _categories.length,
                itemBuilder: (context, index){
                  return GestureDetector(
                    onTap: (){
                      setState((){
                        _selectedIndex = index;
                      });
                    },
                    child: Container(
                      margin: EdgeInsets.only(right:12),
                      padding: EdgeInsets.symmetric(horizontal: 20),
                      decoration: BoxDecoration(
                        color: _selectedIndex==index
                            ? Theme.of(context).colorScheme.primary
                            :  Theme.of(context).colorScheme.surface,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Center(
                        child: Text(
                          _categories[index],
                          style: TextStyle(
                            color:
                              _selectedIndex == index
                                ? Colors.white : Color(0xFFBB8760),
                            fontSize: 16,
                            fontWeight:
                              _selectedIndex == index
                              ? FontWeight.bold : FontWeight.normal,
                          )
                        )
                      ),
                    )
                  );
                },
              )
            )
            ),
            Expanded(child: ListView.builder(
                physics: BouncingScrollPhysics(),
                itemCount: MenuItems.length,
                itemBuilder: (context, index) {
                  final coffee = MenuItems[index];
                  if (_selectedIndex != 0 && coffee['category'] != _categories[_selectedIndex]) {
                    return SizedBox.shrink();
                  }
                  return GestureDetector(
                    onTap: (){
                      Navigator.push(context, MaterialPageRoute(builder: (context)=> ProductDetailsScreen(menu: coffee)));
                    },
                    child: Container(
                      margin: EdgeInsets.only(bottom: 16),
                      decoration: BoxDecoration(
                        color: Theme.of(context).colorScheme.surface,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Row(
                        children: [
                          Container(
                            height: 100,
                            width: 100,
                            padding: EdgeInsets.all(8),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(16),
                              child: Image.asset(
                                coffee['image'],
                                fit: BoxFit.contain,
                              )
                            )
                          ),
                          Expanded(child: Padding(padding: EdgeInsets.all(12),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                coffee['name'],
                                style: Theme.of(context).textTheme.titleLarge!,
                              ),
                              SizedBox(height: 4),
                              Text(
                                coffee['description'],
                                style: Theme.of(context).textTheme.bodyMedium,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                              ),
                              SizedBox(height: 8),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    "\$${coffee['price'].toStringAsFixed(2)}",
                                    style: Theme.of(context).textTheme.headlineLarge!.copyWith(fontSize: 20, fontWeight: FontWeight.bold),
                                  ),
                                  Row(
                                    children:[
                                      Icon(
                                        Icons.star,
                                        color: Colors.amber,
                                        size: 16,
                                      ),
                                      SizedBox(width: 4),
                                      Text(
                                        coffee['rating'].toString(),
                                        style: Theme.of(context).textTheme.bodyMedium,
                                      )
                                    ]
                                  )
                                ]
                              )
                            ]
                          )
                          ))
                        ]
                      )
                    )
                  );
                }
            ))
          ],
        ),
        ),
      ),
    );
  }
}