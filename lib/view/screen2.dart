import 'package:e_commerce_ui_flutter/provider/shopify_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class Screen2 extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    var provider = Provider.of<ShopifyProvider>(context);
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        toolbarHeight: 60,
        leading: IconButton(
          icon: Icon(
            Icons.arrow_back_ios_new,
            color: Colors.white,
          ), // custom icon
          onPressed: () => Navigator.pop(context),
        ),
        title: Text('Cart Items', style: TextStyle(color: Colors.white)),
        backgroundColor: Color(0xff3F226A),
      ),
      body: provider.items.isEmpty
          ? Center(
              child: Text(
                "No items in cart",
                style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
              ),
            )
          : ListView.builder(
              itemCount: provider.items.length,
              itemBuilder: (context, index) {
                final item = provider.items[index]; // Map item
                return Row(
                  spacing: 20,
                  children: [
                    Image.network(item["thumbnail"], height: 200),

                    Expanded(
                      child: Column(
                        // mainAxisAlignment: MainAxisAlignment.start,
                        spacing: 10,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            item["title"],
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(item["description"]),
                          Row(
                            spacing: 20,
                            children: [
                              Text(
                                item["brand"],
                                style: TextStyle(fontWeight: FontWeight.bold),
                              ),
                              Text(
                                "${item["price"]} \$",
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: Colors.black54,
                                ),
                              ),
                              InkWell(
                                onTap: () {
                                  provider.addOrRemove(
                                    item,
                                  ); // remove from map list
                                },
                                child: Container(
                                  padding: EdgeInsets.symmetric(
                                    horizontal: 10,
                                    vertical: 7,
                                  ),
                                  decoration: BoxDecoration(
                                    border: Border.all(color: Colors.white),
                                    borderRadius: BorderRadius.circular(20),
                                    color: Colors.black,
                                  ),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Icon(
                                        Icons.remove_shopping_cart,

                                        color: Colors.white,
                                      ),
                                      SizedBox(width: 6),
                                      Text(
                                        "Remove from Cart",

                                        style: TextStyle(color: Colors.white),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                );
                // ListTile(
                //   leading: Image.network(
                //     item["thumbnail"],
                //     width: 300,
                //     height: 300,
                //     fit: BoxFit.cover,
                //   ),
                //   title: Text(item["title"]),
                //   trailing: IconButton(
                //     icon: Icon(Icons.remove_circle_outline),
                //     onPressed: () {
                //       provider.addOrRemove(item); // remove from map list
                //     },
                //   ),
                // );
              },
            ),
    );
  }
}
