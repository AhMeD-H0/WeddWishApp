import 'package:flutter/material.dart';


class ProfilePage extends StatelessWidget {
  // final List<Map<String, String>> wishlistItems1 = [
  //   {"image": "assets/images/Elegant Lace Embroidered Flare Sleeve Sheer Formal….jpg", "title": "Wedding dress"},
  //   {"image": "assets/images/Nature-Inspired Leaf Edges Diamond Engagement Ring….jpg", "title": "Gold Ring"},
  //   {"image": "assets/images/Design the perfect media space with these basement….jpg", "title": "Home furniture"},
  //   {"image": "assets/images/★ Business Casual Nice Men Watches ★ Casual blue….jpg", "title": "Luxury watch"},
  //   {"image": "assets/images/57a73b6e-4d3a-4992-a47b-d48ddf2c4c46.jpg", "title": "Honeymoon trip"},
  //   {"image": "assets/images/TCL launches its largest 115-inch QD Mini LED TV….jpg", "title": "Smart TV"},
  // ];

  final List<Map<String, dynamic>> wishlistItems = [
    {
      "image":
          "assets/images/Elegant Lace Embroidered Flare Sleeve Sheer Formal….jpg",
      "title": "Wedding dress",
      "price": 20000,
      "donated": 5000,
      "donors": [
        {"name": "Ahmed", "amount": 2000},
        {"name": "Sara", "amount": 1500},
        {"name": "Omar", "amount": 1000},
      ],
    },
    {
      "image":
          "assets/images/Nature-Inspired Leaf Edges Diamond Engagement Ring….jpg",
      "title": "Gold Ring",
      "price": 10000,
      "donated": 8000,
      "donors": [
        {"name": "Ahmed", "amount": 2000},
        {"name": "Sara", "amount": 1500},
        {"name": "Omar", "amount": 1000},
      ],
    },
    {
      "image":
          "assets/images/Design the perfect media space with these basement….jpg",
      "title": "Home furniture",
      "price": 40000,
      "donated": 12000,
      "donors": [
        {"name": "Ahmed", "amount": 2000},
        {"name": "Sara", "amount": 1500},
        {"name": "Omar", "amount": 1000},
      ],
    },
    {
      "image":
          "assets/images/★ Business Casual Nice Men Watches ★ Casual blue….jpg",
      "title": "Luxury watch",
      "price": 15000,
      "donated": 3000,
      "donors": [
        {"name": "Ahmed", "amount": 2000},
        {"name": "Sara", "amount": 1500},
        {"name": "Omar", "amount": 1000},
      ],
    },
    {
      "image": "assets/images/57a73b6e-4d3a-4992-a47b-d48ddf2c4c46.jpg",
      "title": "Honeymoon trip",
      "price": 50000,
      "donated": 40000,
      "donors": [
        {"name": "Ahmed", "amount": 2000},
        {"name": "Sara", "amount": 1500},
        {"name": "Omar", "amount": 1000},
      ],
    },
    {
      "image":
          "assets/images/TCL launches its largest 115-inch QD Mini LED TV….jpg",
      "title": "Smart TV",
      "price": 25000,
      "donated": 0,
      // "donors": [
      //   {"name": "Ahmed", "amount": 2000},
      //   {"name": "Sara", "amount": 1500},
      //   {"name": "Omar", "amount": 1000},
      // ],
    },
  ];

 ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Profile")),
      body: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(height: 20),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15.0),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "👤 User Name",
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 10),
                        Text("INFO", style: TextStyle(color: Colors.grey[700])),
                        SizedBox(height: 15),

                        Card(
                          elevation: 3,
                          shadowColor: Colors.grey,
                          child: ListTile(
                            leading: Icon(Icons.phone, color: Colors.teal),
                            title: Text("Insta pay Number"),
                            subtitle: Text("+20128948378"),
                            dense: true,
                            visualDensity: VisualDensity(vertical: -2),
                          ),
                        ),
                        SizedBox(height: 10),
                        Card(
                          elevation: 3,
                          shadowColor: Colors.grey,
                          child: ListTile(
                            leading: Icon(Icons.email, color: Colors.teal),
                            title: Text("Email"),
                            subtitle: Text("abc@gmail.com"),
                            dense: true,
                            visualDensity: VisualDensity(vertical: -2),
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(width: 20),
                  CircleAvatar(
                    radius: 55,
                    backgroundImage: AssetImage(
                      "assets/images/667f7e10-b71d-46d9-995e-9d0b2ff99cce.jpg",
                    ),
                  ),
                ],
              ),
            ),

            SizedBox(height: 30),

            Text(
              "My Wishlist",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 10),

            // progress container
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8.0),
              child: GridView.builder(
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                itemCount: wishlistItems.length,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 10,
                  mainAxisSpacing: 10,
                  childAspectRatio: 0.6,
                ),
                itemBuilder: (context, index) {
                  final item = wishlistItems[index];
                  double progress = (item["donated"] / item["price"]).clamp(
                    0.0,
                    1.0,
                  );

                  return GestureDetector(
                    onLongPress: () {
                      showDialog(
                        context: context,
                        builder: (context) {
                          final donors = item["donors"] ?? [];
                          return AlertDialog(
                            title: Text("Donors for ${item["title"]}"),
                            content: donors.isEmpty
                                ? Text("No donors yet.")
                                : Column(
                                    mainAxisSize: MainAxisSize.min,
                                    children: donors.map<Widget>((donor) {
                                      return ListTile(
                                        leading: Icon(
                                          Icons.person,
                                          color: Colors.teal,
                                        ),
                                        title: Text(donor["name"]),
                                        trailing: Text(
                                          "${donor["amount"]} EGP",
                                          style: TextStyle(
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                      );
                                    }).toList(),
                                  ),
                            actions: [
                              TextButton(
                                onPressed: () => Navigator.pop(context),
                                child: Text("Close"),
                              ),
                            ],
                          );
                        },
                      );
                    },

                    child: Card(
                      elevation: 4,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(6.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            Expanded(
                              child: Stack(
                                children: [
                                  ClipRRect(
                                    borderRadius: BorderRadius.circular(10),
                                    child: Image.asset(
                                      item["image"],
                                      fit: BoxFit.cover,
                                      width: double.infinity,
                                      height: double.infinity,
                                    ),
                                  ),
                                  PopupMenuButton<String>(
                                    icon: Icon(
                                      Icons.more_vert,
                                      color:  const Color.fromARGB(255, 100, 255, 203),
                                    ),
                                    onSelected: (value) {
                                      if (value == 'share') {
                                        print("Share ${item["title"]}");
                                      } else if (value == 'edit') {
                                        print("Edit ${item["title"]}");
                                      } else if (value == 'delete') {
                                        print("Delete ${item["title"]}");
                                      }
                                    },
                                    itemBuilder: (context) => [
                                      PopupMenuItem(
                                        value: 'share',
                                        child: Row(
                                          children: [
                                            Icon(
                                              Icons.share,
                                              color: Colors.teal,
                                            ),
                                            SizedBox(width: 10),
                                            Text("Share"),
                                          ],
                                        ),
                                      ),
                                      PopupMenuItem(
                                        value: 'edit',
                                        child: Row(
                                          children: [
                                            Icon(
                                              Icons.edit,
                                              color: Colors.orange,
                                            ),
                                            SizedBox(width: 10),
                                            Text("Edit"),
                                          ],
                                        ),
                                      ),
                                      PopupMenuItem(
                                        value: 'delete',
                                        child: Row(
                                          children: [
                                            Icon(
                                              Icons.delete,
                                              color: Colors.red,
                                            ),
                                            SizedBox(width: 10),
                                            Text("Delete"),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                            SizedBox(height: 8),

                            Text(
                              item["title"],
                              style: TextStyle(
                                fontWeight: FontWeight.w600,
                                fontSize: 14,
                              ),
                              overflow: TextOverflow.ellipsis,
                            ),
                            SizedBox(height: 6),

                            // ✅ السعر داخل Container أسطواني
                            Container(
                              height: 20,
                              decoration: BoxDecoration(
                                color: Colors.grey[300],
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Stack(
                                children: [
                                  // اللون اللي بيزيد حسب نسبة التبرع
                                  LayoutBuilder(
                                    builder: (context, constraints) {
                                      return Container(
                                        width: constraints.maxWidth * progress,
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(
                                            20,
                                          ),
                                          gradient: LinearGradient(
                                            colors: [
                                              Colors.teal,
                                              Colors.greenAccent,
                                            ],
                                          ),
                                        ),
                                      );
                                    },
                                  ),
                                  Center(
                                    child: Text(
                                      "${item["donated"]} / ${item["price"]} EGP",
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 11,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            SizedBox(height: 6),

                            // 🔘 زرار التبرع
                            ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.teal,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                // padding: EdgeInsets.symmetric(vertical: 1,horizontal: 10),
                              ),
                              onPressed: () {
                                showModalBottomSheet(
                                  context: context,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.vertical(
                                      top: Radius.circular(25),
                                    ),
                                  ),
                                  builder: (context) {
                                    return Container(
                                      padding: EdgeInsets.all(20),
                                      height: 250,
                                      child: SingleChildScrollView(
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Center(
                                              child: Container(
                                                width: 40,
                                                height: 4,
                                                decoration: BoxDecoration(
                                                  color: Colors.grey[400],
                                                  borderRadius:
                                                      BorderRadius.circular(10),
                                                ),
                                              ),
                                            ),
                                            SizedBox(height: 20),
                                            Center(
                                              child: Text(
                                                "Donate via ...",
                                                style: TextStyle(
                                                  fontSize: 18,
                                                  fontWeight: FontWeight.bold,
                                                ),
                                              ),
                                            ),
                                            SizedBox(height: 20),
                                            ListTile(
                                              leading: Icon(
                                                Icons.account_balance_wallet,
                                                color: Colors.teal,
                                              ),
                                              title: Text("InstaPay number"),
                                              subtitle: Text("+20128948378"),
                                            ),
                                            SizedBox(height: 10),
                                            ListTile(
                                              leading: Icon(
                                                Icons.account_balance_wallet,
                                                color: Colors.teal,
                                              ),
                                              title: Text(
                                                "vodafon cash number",
                                              ),
                                              subtitle: Text("+20128948378"),
                                            ),
                                            SizedBox(height: 10),
                                            ListTile(
                                              leading: Icon(
                                                Icons.account_balance_wallet,
                                                color: Colors.teal,
                                              ),
                                              title: Text("fawry"),
                                              subtitle: Text("+20128948378"),
                                            ),
                                            SizedBox(height: 10),
                                            Center(
                                              child: ElevatedButton.icon(
                                                onPressed: () {
                                                  Navigator.pop(context);
                                                },
                                                icon: Icon(
                                                  Icons.close,
                                                  color: Colors.white,
                                                ),
                                                label: Text(
                                                  "Close",
                                                  style: TextStyle(
                                                    color: Colors.white,
                                                  ),
                                                ),
                                                style: ElevatedButton.styleFrom(
                                                  backgroundColor:
                                                      const Color.fromARGB(
                                                        255,
                                                        0,
                                                        0,
                                                        0,
                                                      ),
                                                  shape: RoundedRectangleBorder(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                          15,
                                                        ),
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    );
                                  },
                                );
                              },
                              child: Text(
                                "Donate",
                                style: TextStyle(color: Colors.white),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),

            SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
