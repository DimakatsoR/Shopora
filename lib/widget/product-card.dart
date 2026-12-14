import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shopora/ProductDetail.dart';
import 'package:shopora/model/product.dart';


class ProductCard extends StatefulWidget {
  final Product product;

  const ProductCard({
    super.key,
    required this.product,
  });

  @override
  State<ProductCard> createState() => _ProductCardState();
}

class _ProductCardState extends State<ProductCard> {
  bool isFavorite = false;

  @override
  Widget build(BuildContext context) {
    final product = widget.product;

    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => ProductDetailPage(product: product),
          ),
        );
      },
      child: Container(
        height: 400,
        width: 500,
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          color: Colors.white,
          border: Border.all(color: Colors.grey.shade300),
          boxShadow: const [
            BoxShadow(
              blurRadius: 6,
              color: Colors.black12,
            )
          ],
        ),
       child: 
       
Column(
  crossAxisAlignment: CrossAxisAlignment.start,
  children: [

    // TOP ROW
    Align(
      alignment: Alignment.centerRight,
      child: IconButton(
        padding: EdgeInsets.zero,
        constraints: const BoxConstraints(),
        visualDensity: VisualDensity.compact,
        onPressed: () {
          setState(() {
            isFavorite = !isFavorite;
          });
        },
        icon: Icon(
          isFavorite ? Icons.favorite : Icons.favorite_border,
          color: isFavorite ? Colors.red : Colors.grey,
          size: 22,
        ),
      ),
    ),

    // IMAGE
    Expanded(
      child: Center(
        child: Image.asset(
          product.thumbnail,
          fit: BoxFit.contain,
        ),
      ),
    ),

    const SizedBox(height: 4),

    // NAME
    Text(
      product.name,
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
      style: GoogleFonts.poppins(
        fontSize: 13,
        fontWeight: FontWeight.w600,
      ),
    ),

    const SizedBox(height: 2),

    // DESCRIPTION
    Text(
      product.description,
      maxLines: 2,
      overflow: TextOverflow.ellipsis,
      style: GoogleFonts.poppins(
        fontSize: 10,
        color: Colors.grey,
      ),
    ),

    const SizedBox(height: 4),

    // PRICE
    Text(
      'R${product.price.toStringAsFixed(2)}',
      style: GoogleFonts.poppins(
        fontSize: 15,
        fontWeight: FontWeight.w700,
      ),
    ),
  ],
)

      ),
    );
  }
}