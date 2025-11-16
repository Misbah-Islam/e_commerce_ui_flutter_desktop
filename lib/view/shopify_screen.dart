import 'package:e_commerce_ui_flutter/components/first_row.dart';
import 'package:e_commerce_ui_flutter/provider/product_data.dart';
import 'package:e_commerce_ui_flutter/provider/shopify_provider.dart';
import 'package:e_commerce_ui_flutter/view/screen2.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class ShopifyScreen extends StatelessWidget {
  const ShopifyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    Size s = MediaQuery.of(context).size;
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Column(
          children: [
            FirstRow(s: s),
            SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              spacing: 35,
              children: [
                Text(
                  "Gifts",
                  style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
                ),
                Text(
                  "Shop Local",
                  style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
                ),
                Text(
                  "Housewarming Gifts",
                  style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
                ),
                Text(
                  "Home Favourites",
                  style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
                ),
                Text(
                  "Fashion Finds",
                  style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
                ),
                Text(
                  "Registry",
                  style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
                ),
              ],
            ),
            SizedBox(height: 5),
            Divider(),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 30),
              child: Column(
                children: [
                  Row(
                    
                    children: [
                      Text(
                        "All Categories /",
                        style: TextStyle(fontSize: 14, color: Colors.black54),
                      ),
                      Text(" Clothing"),
                    ],
                  ),
                  SizedBox(height: 25),
                  Row(
                    
                    spacing: 8,
                    children: [
                      Chip(
                        avatar: Icon(
                          Icons.tune_outlined,
                          color: Colors.black,
                          size: 18,
                        ),
                        label: Text("Filters"),
                        shape: StadiumBorder(
                          side: BorderSide(color: Colors.black, width: 0.5),
                        ),
                        backgroundColor: Colors.white,
                      ),
                      // Filled black chip
                      Chip(
                        label: Text(
                          "Vintage",
                          style: TextStyle(color: Colors.white),
                        ),
                        backgroundColor: Colors.black,
                        shape: StadiumBorder(),
                        deleteIcon: Icon(
                          Icons.close,
                          size: 18,
                          color: Colors.white,
                        ),
                        onDeleted: () {},
                      ),
                      
                      Chip(
                        label: Text(
                          "On Sale",
                          style: TextStyle(color: Colors.white),
                        ),
                        backgroundColor: Colors.black,
                        shape: StadiumBorder(),
                        deleteIcon: Icon(
                          Icons.close,
                          size: 18,
                          color: Colors.white,
                        ),
                        onDeleted: () {},
                      
                      ),
                    ],
                  ),
                  SizedBox(height: 20),
                  GridView.builder(
                    itemCount: productdata.length,
                    shrinkWrap: true,
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 4,
                      crossAxisSpacing: 15,
                      mainAxisSpacing: 25,
                      childAspectRatio: s.width > 1310?0.95:0.8
                      
                    ),
                    itemBuilder: (context, index) {
                      final product = productdata[index]; // Map item
                      final provider = Provider.of<ShopifyProvider>(context);
                     
                      final isAdded = provider.items.any(
                        (i) => i['title'] == product['title'],
                      );
                  
                      return Container(
                        decoration: BoxDecoration(
                          color: Colors.white,
                          // border: Border.all(color: Color(0xff3F226A)),
                          borderRadius: BorderRadius.circular(20),
                          boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.3),
                           offset: const Offset(4, 4),
                          blurRadius: 6,
                            ),
                           BoxShadow(
                            color: Colors.white.withOpacity(0.8),
                             offset: const Offset(-4, -4),
                           blurRadius: 6,
                           ),
                          ],
                        ),
                        child: Column(
                          children: [
                            Container(
                              height: 190,
                              width: double.infinity,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(12),
                                image: DecorationImage(
                                  image: NetworkImage(product["thumbnail"]),
                                  fit: BoxFit.contain,
                                ),
                              ),
                            ),
                            SizedBox(height: 8),
                            Text(
                              product["title"],
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 15,
                              ),
                            ),
                            SizedBox(height: 8),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  "Brand: ${product["brand"]}",
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: Colors.black,
                                  ),
                                ),
                                SizedBox(width: 30),
                                Text(
                                  "${product["price"]} \$",
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: Colors.black54,
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(height: 12),
                            GestureDetector(
                              onTap: () {
                                provider.addOrRemove(product);
                              },
                              child: Material(
                                elevation: 3,
                                borderRadius: BorderRadius.circular(20),
                                child: Container(
                                  padding: EdgeInsets.symmetric(
                                    horizontal: 12,
                                    vertical: 8,
                                  ),
                                  decoration: BoxDecoration(
                                    border: Border.all(color: Colors.black),
                                    borderRadius: BorderRadius.circular(20),
                                    color: isAdded
                                        ? Colors.black
                                        : Colors.white,
                                  ),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Icon(
                                        isAdded
                                            ? Icons.remove_shopping_cart
                                            : Icons.add_shopping_cart,
                                        color: isAdded
                                            ? Colors.white
                                            : Colors.black,
                                      ),
                                      SizedBox(width: 6),
                                      Text(
                                        isAdded
                                            ? "Remove from Cart"
                                            : "Add to Cart",
                                        style: TextStyle(
                                          color: isAdded
                                              ? Colors.white
                                              : Colors.black,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
