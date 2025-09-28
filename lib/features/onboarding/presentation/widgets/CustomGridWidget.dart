import 'package:flutter/material.dart';
import 'package:tasks/features/onboarding/domain/Entity/product_entity.dart';

import '../pages/product_details.dart';

class CustomGridWidget extends StatelessWidget {




  final List<ProductEntity> Products;

  //final void Function() onTap;


  const CustomGridWidget({super.key,
  required this.Products,
    //required this.onTap

  });

  @override
  Widget build(BuildContext context) {
    return


       Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        child: GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            mainAxisSpacing: 10,
            crossAxisSpacing: 10,
            childAspectRatio: 0.5,
          ),
          itemCount: Products.length,
          itemBuilder: (context, index) {
            final prod = Products[index];
            return InkWell(
              onTap: (){

                Navigator.push(context, MaterialPageRoute(builder: (_)=>ProductDetailsPage(detailsprod:prod,)));

              },

              child: _DiscountCard(

                imageUrl: prod.image,
                //discount: prod['discount'],
                title: prod.title,
                price: prod.price,
                //oldPrice: prod['oldPrice'],

              ),
            );
          },
        ),
      );

  }
}



class _DiscountCard extends StatelessWidget {
  final String imageUrl;
  final String? discount;
  final String title;
  final double price;
  final double? oldPrice;

  const _DiscountCard({
    required this.imageUrl,
     this.discount,
    required this.title,
    required this.price,
     this.oldPrice,
  });

  @override
  Widget build(BuildContext context) {
    return
       Container(

       // width: double.infinity,


        margin: EdgeInsets.only(bottom: 0),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 8,
              offset: Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Stack(
              clipBehavior: Clip.none,
              children: [
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(6
                    ),
                    child: Image.network(
                        imageUrl, width: 155, height: 178,),
                  ),
                ),
                Positioned(
                  top: 8,
                  right: -10,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 8, vertical: 2),
                    decoration: BoxDecoration(
                      color: const Color(0xFFFF3B30),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      //'-$discount',
                      '-20%',

                    style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 12,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.all(12.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  //title of product
                  Text(
                    maxLines: 4, // عرض 4 واحد كحد أقصى
                    overflow: TextOverflow.ellipsis, //تظهر ال ...

                    

                    title,
                    style: const TextStyle(
                        fontWeight: FontWeight.bold, fontSize: 15),
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [

                      //price of product

                      Text(
                        '\$${price.toStringAsFixed(2)}',
                        style: const TextStyle(
                            fontWeight: FontWeight.bold,

                            fontSize: 17, color: Color(0xFF2256F2)),
                      ),
                      const SizedBox(width: 8),

                      //discount of product

                      Text(
                        '\$${"20.00"}',
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          color: Colors.pinkAccent,
                          decoration: TextDecoration.lineThrough,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),

    );
  }
}
