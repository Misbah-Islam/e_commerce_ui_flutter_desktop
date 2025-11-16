import 'package:e_commerce_ui_flutter/provider/shopify_provider.dart';
import 'package:e_commerce_ui_flutter/view/screen2.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class FirstRow extends StatelessWidget {
  final Size s;
  const FirstRow({super.key, required this.s});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        SizedBox(width: 10),
        Padding(
          padding: const EdgeInsets.all(15),
          
          child: InkWell(
            onTap: () {},
            child: CircleAvatar(
              radius: 28,
              backgroundImage: NetworkImage("https://sp.yimg.com/ib/th/id/OIP.oH6teLduuI6nTAm_44FLBAHaHa?pid=Api&w=148&h=148&c=7&rs=1"),
            ),
          ),
        ),
        SizedBox(width: 25),
        InkWell(onTap: () {}, child: Icon(Icons.menu,size: 25,)),
        SizedBox(width: 10),
        Text(
          "Categories",
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),

        SizedBox(width: s.width > 1205 ? s.width * 0.045 : s.width * 0.01),

        Container(
          height: s.width > 1280 ? s.height * 0.075 : s.height * 0.07,
          width: s.width * 0.58,
          child: Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(25),
            ),
            child: Focus(
              child: Builder(
                builder: (context) {
                  final hasFocus = Focus.of(context).hasFocus;
                  return Stack(
                    children: [
                      // Container for inner shadow + purple border on focus
                      Container(
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(25),
                          border: Border.all(
                            color: hasFocus ? Colors.black : Colors.black,
                            width: hasFocus ? 2 : 0.5,
                          ),
                          boxShadow: hasFocus
                              ? [
                                  BoxShadow(
                                    color: Colors.blue.shade900.withOpacity(
                                      0.1,
                                    ),
                                    offset: Offset(0, 0),
                                    blurRadius: 3,
                                    spreadRadius: -5,
                                  ),
                                ]
                              : [
                                  BoxShadow(
                                    color: Colors.black.withOpacity(0.2),
                                    offset: Offset(0, 0),
                                    blurRadius: 3,
                                    spreadRadius: -6,
                                  ),
                                ],
                        ),
                      ),
                      // TextField
                      TextField(
                        cursorColor: Colors.black54,
                        decoration: InputDecoration(
                          hintText: "Search for anything",
                          hintStyle: TextStyle(
                            color: Colors.black54,
                            fontSize: 16,
                          ),
                          contentPadding: EdgeInsets.symmetric(
                            horizontal: 20,
                            vertical: 12,
                          ),
                          filled: true,
                          fillColor: Colors.transparent,
                          hoverColor: Colors.transparent,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(25),
                            borderSide: BorderSide.none,
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(25),
                            borderSide: BorderSide.none,
                          ),

                          prefixIcon: hasFocus
                              ? Icon(Icons.search, color: Colors.black54)
                              : null,

                          suffixIcon: Padding(
                            padding: const EdgeInsets.only(right: 5),
                            child: Container(
                              height: 0.05,
                              width: 48,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.only(
                                  topRight: Radius.circular(20),
                                  bottomRight: Radius.circular(20),
                                  topLeft: Radius.circular(20),
                                  bottomLeft: Radius.circular(20),
                                ),
                                color:Color(0xff3F226A),
                              ),
                              child: Icon(
                                Icons.search,
                                size: 28,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  );
                },
              ),
            ),
          ),
        ),

        SizedBox(width: s.width * 0.02),
        s.width < 1280 ? SizedBox(width: 8) : SizedBox(width: 12),
        InkWell(
          onTap: () {},
          child: Text(
            "Sign in",
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
        ),
        s.width < 1280 ? SizedBox(width: 15) : SizedBox(width: 20),
        InkWell(onTap: () {}, child: Icon(Icons.favorite_border_outlined, size: 25,)),
        s.width < 1280 ? SizedBox(width: 15) : SizedBox(width: 20),
        InkWell(onTap: () {}, child: Icon(Icons.card_giftcard_sharp, size: 25,)),
        s.width < 1280 ? SizedBox(width: 15) : SizedBox(width: 20),
        
        Consumer<ShopifyProvider>(
          builder: (context, cart, child) => Stack(
            children: [
              InkWell(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => Screen2()),
                  );
                },
                child: Icon(Icons.shopping_cart_outlined, size: 34),
              ),
              if (cart.count > 0)
                Positioned(
                  right: 0,
                  top: 0,
                  child: CircleAvatar(
                    radius: 9,
                    backgroundColor: Colors.red,
                    child: Text(
                      cart.count.toString(),
                      style: TextStyle(color: Colors.white, fontSize: 11),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }
}
