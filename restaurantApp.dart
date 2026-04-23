import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: HomeScreen());
  }
}

class HomeScreen extends StatelessWidget {
  final List<Map<String, String>> foods = [
    {
      "name": "Butter Chicken",
      "price": "₹300",
      "image": "https://images.unsplash.com/photo-1603894584373-5ac82b2ae398",
    },
    {
      "name": "Paneer Tikka",
      "price": "₹220",
      "image": "https://images.unsplash.com/photo-1601050690597-df0568f70950",
    },
    {
      "name": "Biryani",
      "price": "₹250",
      "image": "https://images.unsplash.com/photo-1633945274405-b6c8069047b0",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.orange[50],
      appBar: AppBar(
        title: Center(
          child: Text(
            "Desi Bites",
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
        ),
        backgroundColor: Colors.orange,
      ),
      body: Padding(
        padding: EdgeInsets.all(10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: Image.network(
                "https://images.unsplash.com/photo-1555396273-367ea4eb4db5",
                height: 180,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),

            SizedBox(height: 10),

            Text(
              "Desi Bites",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            Row(
              children: [
                Icon(Icons.star, color: Colors.amber),
                Text("4.3"),
              ],
            ),
            Text("Pune"),

            SizedBox(height: 10),

            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: foods.map((food) {
                  return Card(
                    margin: EdgeInsets.only(right: 10),
                    child: Container(
                      width: 150,
                      padding: EdgeInsets.all(8),
                      child: Column(
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(8),
                            child: Image.network(
                              food["image"]!,
                              height: 80,
                              width: double.infinity,
                              fit: BoxFit.cover,
                            ),
                          ),
                          SizedBox(height: 5),
                          Text(
                            food["name"]!,
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                          Text(food["price"]!),
                          SizedBox(height: 5),
                          ElevatedButton(
                            onPressed: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => DetailsScreen(
                                    name: food["name"]!,
                                    price: food["price"]!,
                                    image: food["image"]!,
                                  ),
                                ),
                              );
                            },
                            child: Text("View"),
                          ),
                        ],
                      ),
                    ),
                  );
                }).toList(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class DetailsScreen extends StatefulWidget {
  final String name;
  final String price;
  final String image;

  DetailsScreen({required this.name, required this.price, required this.image});

  @override
  _DetailsScreenState createState() => _DetailsScreenState();
}

class _DetailsScreenState extends State<DetailsScreen> {
  int qty = 1;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Food Details"),
        backgroundColor: Colors.orange,
      ),
      body: Padding(
        padding: EdgeInsets.all(15),
        child: Column(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: Image.network(
                widget.image,
                height: 200,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),

            SizedBox(height: 10),

            Text(
              widget.name,
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            Text(widget.price),

            SizedBox(height: 10),

            Text("Delicious Indian dish full of flavor."),

            SizedBox(height: 15),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                IconButton(
                  onPressed: () {
                    if (qty > 1) setState(() => qty--);
                  },
                  icon: Icon(Icons.remove),
                ),
                Text(qty.toString(), style: TextStyle(fontSize: 18)),
                IconButton(
                  onPressed: () {
                    setState(() => qty++);
                  },
                  icon: Icon(Icons.add),
                ),
              ],
            ),

            SizedBox(height: 15),

            ElevatedButton(onPressed: () {}, child: Text("Order Now")),

            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: Text("Go Back"),
            ),
          ],
        ),
      ),
    );
  }
}
