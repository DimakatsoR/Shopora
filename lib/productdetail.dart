import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lucide_flutter/lucide_flutter.dart';
import 'package:shopora/model/cart-item.dart';
import 'package:shopora/model/cart.dart';

import 'package:shopora/model/product.dart';

class ProductDetailPage extends StatefulWidget {
  final Product product;



  const ProductDetailPage({
    super.key,
    required this.product,
  });

  @override
  State<ProductDetailPage> createState() => _ProductDetailPageState();
}

class _ProductDetailPageState extends State<ProductDetailPage> {
  final Cart cart = Cart();
  int quantity = 1;
    String? selectedSize;
    List<String> get sizes {
      return widget.product.variants
          .map((v) => v.size)
          .toSet()
          .toList();
    }

    String? selectedColor;

    List<String> get colors {
      return widget.product.variants
          .where((v) => selectedSize == null || v.size == selectedSize)
          .map((v) => v.color)
          .toSet()
          .toList();
    }


  void increment() {
    setState(() {
      quantity++;
    });
  }

  void decrement() {
    setState(() {
      if (quantity >1) {
        quantity--;
      }
    });
  }

  void addToCart() {

  final variant = selectedVariant;

  if (variant == null) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text("Please select size and color"),
      ),
    );
    return;
  }

  cart.addItem(
    CartItem(
      productId: widget.product.id,
      variantId: variant.id,
      name: widget.product.name,
      size: variant.size,
      color: variant.color,
      price: variant.price ?? widget.product.price,
      imageUrl: variant.imageUrl ?? widget.product.thumbnail,
      quantity: quantity,
    ),
  );

  ScaffoldMessenger.of(context).showSnackBar(
    const SnackBar(
      content: Text("Added to cart"),
      duration: Duration(seconds: 1),
    ),
  );
  }

  Color getColor(String color) {
    switch (color.toLowerCase()) {
      case 'black':
        return Colors.black;
      case 'white':
        return Colors.white;
      case 'blue':
        return Colors.blue;
      case 'red':
        return Colors.red;
      case 'green':
        return Colors.green;
      case 'yellow':
        return Colors.yellow;
      default:
        return Colors.grey;
    }
  }

  ProductVariant? get selectedVariant {
  if (selectedSize == null || selectedColor == null) return null;

  return widget.product.variants.firstWhere(
    (v) => v.size == selectedSize && v.color == selectedColor,
    orElse: () => widget.product.variants.first,
  );
}


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.transparent,
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.favorite_border),
          ),
        ],
      ),

      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: SizedBox(
            height: 56,
            child: ElevatedButton(
              onPressed: addToCart,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.black,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
              child: const Text(
                'Add to Cart',
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.white,
                ),
              ),
            ),
          ),
        ),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Image.asset(
                widget.product.thumbnail,
                height: 300,
              ),
            ),

            const SizedBox(height: 20),

            Text(
              widget.product.name,
              style: GoogleFonts.poppins(
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            Row(
              mainAxisAlignment:
                  MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'R${widget.product.price.toStringAsFixed(2)}',
                  style: GoogleFonts.poppins(
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                SizedBox(
                  width: 160,
                  height: 50,

                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      SizedBox(
                        width: 34,
                        height: 34,
                        child: OutlinedButton(
                        onPressed: decrement,
                        style: OutlinedButton.styleFrom(
                          backgroundColor: Colors.black,
                          padding: EdgeInsets.zero,
                          side: BorderSide.none,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(18)
                          )
                         
                        ),
                        child: Icon(
                          LucideIcons.minus,
                          color: Colors.white,
                          size: 16,
                        ),
                      ),
                      ),
                      

                      Text(
                        quantity.toString(),
                        style: GoogleFonts.poppins(
                                  fontSize: 22,
        fontWeight: FontWeight.w300,
        color: Colors.black,
                        ),
                      ),
                     SizedBox(
                        width: 34,
                        height: 34,
                        child: OutlinedButton(
                        onPressed: increment,
                        style: OutlinedButton.styleFrom(
                          backgroundColor: Colors.black,
                          padding: EdgeInsets.zero,
                          side: BorderSide.none,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(18)
                          )
                         
                        ),
                        child: Icon(
                          LucideIcons.plus,
                          color: Colors.white,
                          size: 16,
                        ),
                      ),
                      ),
                    ],
                  ),
                ),
              ],
            ),

            const SizedBox(height: 10),

            Text(widget.product.description, 
            style: GoogleFonts.poppins(
              fontSize: 14,
              fontWeight: FontWeight.w400
            ),),

            const SizedBox(height: 10),
            Text("Select Size", style: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.w500)),
            const SizedBox(height: 10,),
            Wrap(
              spacing: 10,
              children: sizes.map((size) {
                final isSelected = selectedSize == size;

                return GestureDetector(
                  onTap: (){
                    setState(() {
                      selectedSize = size;
                      selectedColor = null;
                    });
                  },
                  child: Container(
                    width: 45,
                    height: 45,
                    decoration: BoxDecoration(
                      color: isSelected? Colors.black : Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      border:  Border.all(
                        color: isSelected ? Colors.black : Colors.grey.shade300,
                        width: 1,
                      ),
                      boxShadow: [
                        if (isSelected) 
                          BoxShadow(blurRadius: 6, color: Colors.black26),
                        
                      ]
                    ),
                    child: Center(
  child: Text(
    size,
    style: GoogleFonts.poppins(
      color: isSelected ? Colors.white : Colors.black,
      fontWeight: FontWeight.w600,
    ),
  ),
),
                  ),
                );
              }).toList()
            ),
            const SizedBox(height: 20,),
              Text("Select Color", style: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.w500)),
          Wrap(
            spacing: 10,
            children: colors.map((color){
              final isSelected = selectedColor == color;

              return GestureDetector(
                onTap: () {
                  setState(() {
                    selectedColor = color;
                    
                  });
                },
                child: AnimatedContainer(duration: Duration(milliseconds: 200),
                width: isSelected ? 38 : 32,
                height: isSelected ? 38 : 32,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: getColor(color),
                  border: Border.all(color: isSelected ? Colors.black : Colors.grey.shade300, width:  isSelected ? 3:1, ),
                  boxShadow: [
                    if (isSelected)
                      const BoxShadow(
                        color: Colors.black26,
                        blurRadius:  6
                      )
                  ]
                ),
                
                ),
              );
            }).toList(),

          )
          ],
        ),
      ),
    );
  }
}

