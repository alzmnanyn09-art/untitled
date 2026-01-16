
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'app/core/controllers/language_controller.dart';

class ProductsScreen extends StatelessWidget {
  final LanguageController langController = Get.find();

  final List<Map<String, dynamic>> products = [
    {
      'id': 1,
      'name': {'ar': 'طماطم', 'en': 'Tomatoes'},
      'price': 5.0,
      'image': '🍅',
      'category': {'ar': 'خضروات', 'en': 'Vegetables'},
      'description': {'ar': 'طماطم طازجة من المزرعة', 'en': 'Fresh farm tomatoes'}
    },
    {
      'id': 2,
      'name': {'ar': 'تفاح', 'en': 'Apples'},
      'price': 8.0,
      'image': '🍎',
      'category': {'ar': 'فواكه', 'en': 'Fruits'},
      'description': {'ar': 'تفاح أحمر طازج', 'en': 'Fresh red apples'}
    },
    {
      'id': 3,
      'name': {'ar': 'جزر', 'en': 'Carrots'},
      'price': 4.0,
      'image': '🥕',
      'category': {'ar': 'خضروات', 'en': 'Vegetables'},
      'description': {'ar': 'جزر عضوي طازج', 'en': 'Fresh organic carrots'}
    },
    {
      'id': 4,
      'name': {'ar': 'موز', 'en': 'Bananas'},
      'price': 6.0,
      'image': '🍌',
      'category': {'ar': 'فواكه', 'en': 'Fruits'},
      'description': {'ar': 'موز أصفر ناضج', 'en': 'Ripe yellow bananas'}
    },
    {
      'id': 5,
      'name': {'ar': 'خس', 'en': 'Lettuce'},
      'price': 3.0,
      'image': '🥬',
      'category': {'ar': 'خضروات', 'en': 'Vegetables'},
      'description': {'ar': 'خس طازج مقرمش', 'en': 'Fresh crispy lettuce'}
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Obx(() => Scaffold(
      appBar: AppBar(
        title: Text(langController.productsTitle.value),
        centerTitle: true,
        backgroundColor: Colors.green,
      ),
      body: ListView.builder(
        itemCount: products.length,
        itemBuilder: (context, index) {
          final product = products[index];
          return Card(
            margin: EdgeInsets.all(10),
            elevation: 3,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15),
            ),
            child: ListTile(
              contentPadding: EdgeInsets.all(15),
              leading: Container(
                width: 50,
                height: 50,
                decoration: BoxDecoration(
                  color: Colors.green[50],
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Center(
                  child: Text(
                    product['image'],
                    style: TextStyle(fontSize: 30),
                  ),
                ),
              ),
              title: Text(
                langController.isArabic.value
                    ? product['name']['ar']
                    : product['name']['en'],
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                ),
              ),
              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 5),
                  Text(
                    '${langController.price.value} ${product['price']} ${langController.isArabic.value ? 'ريال' : 'SAR'}',
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.green[700],
                    ),
                  ),
                ],
              ),
              trailing: Chip(
                label: Text(
                  langController.isArabic.value
                      ? product['category']['ar']
                      : product['category']['en'],
                  style: TextStyle(color: Colors.white),
                ),
                backgroundColor: Colors.green,
              ),
              onTap: () {
                Get.to(
                      () => ProductDetailScreen(product: product),
                  transition: Transition.rightToLeft,
                );
              },
            ),
          );
        },
      ),
    ));
  }
}

class ProductDetailScreen extends StatelessWidget {
  final Map<String, dynamic> product;
  final LanguageController langController = Get.find();

  ProductDetailScreen({required this.product});

  @override
  Widget build(BuildContext context) {
    return Obx(() => Scaffold(
      appBar: AppBar(
        title: Text(langController.details.value),
        backgroundColor: Colors.green,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            Container(
              height: 200,
              decoration: BoxDecoration(
                color: Colors.green[50],
                borderRadius: BorderRadius.circular(20),
              ),
              child: Center(
                child: Text(
                  product['image'],
                  style: TextStyle(fontSize: 100),
                ),
              ),
            ),

            SizedBox(height: 30),

            Card(
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      langController.isArabic.value
                          ? product['name']['ar']
                          : product['name']['en'],
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        color: Colors.green[800],
                      ),
                    ),

                    SizedBox(height: 20),

                    Row(
                      children: [
                        Icon(Icons.monetization_on, color: Colors.green),
                        SizedBox(width: 10),
                        Text(
                          '${langController.price.value}: ',
                          style: TextStyle(fontSize: 18),
                        ),
                        Text(
                          '${product['price']} ${langController.isArabic.value ? 'ريال' : 'SAR'}',
                          style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                            color: Colors.green[700],
                          ),
                        ),
                      ],
                    ),

                    SizedBox(height: 15),

                    Row(
                      children: [
                        Icon(Icons.category, color: Colors.green),
                        SizedBox(width: 10),
                        Text(
                          langController.isArabic.value ? 'القسم: ' : 'Category: ',
                          style: TextStyle(fontSize: 18),
                        ),
                        Chip(
                          label: Text(
                            langController.isArabic.value
                                ? product['category']['ar']
                                : product['category']['en'],
                            style: TextStyle(color: Colors.white),
                          ),
                          backgroundColor: Colors.green,
                        ),
                      ],
                    ),

                    SizedBox(height: 20),

                    Text(
                      langController.isArabic.value ? 'الوصف:' : 'Description:',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    SizedBox(height: 10),
                    Text(
                      langController.isArabic.value
                          ? product['description']['ar']
                          : product['description']['en'],
                      style: TextStyle(fontSize: 16, color: Colors.grey[700]),
                    ),
                  ],
                ),
              ),
            ),

            SizedBox(height: 30),

            Container(
              width: double.infinity,
              height: 55,
              child: ElevatedButton.icon(
                onPressed: () {
                  Get.back();
                  Get.snackbar(
                    langController.isArabic.value ? 'تمت الإضافة' : 'Added',
                    langController.isArabic.value
                        ? 'تمت إضافة المنتج إلى السلة'
                        : 'Product added to cart',
                    snackPosition: SnackPosition.BOTTOM,
                    backgroundColor: Colors.green,
                    colorText: Colors.white,
                  );
                },
                icon: Icon(Icons.shopping_cart_checkout),
                label: Text(
                  langController.isArabic.value
                      ? 'أضف إلى السلة'
                      : 'Add to Cart',
                  style: TextStyle(fontSize: 18),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    ));
  }
}