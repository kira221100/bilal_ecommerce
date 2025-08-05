import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../models/category.dart';
import '../models/subcategory.dart';
import '../models/product.dart';
import '../services/api_service.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<Category> categories = [];
  Category? selectedCategory;
  SubCategory? selectedSubCategory;
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    loadData();
  }

  Future<void> loadData() async {
    try {
      final fetchedCategories = await ApiService.fetchCategories();
      print("categories: $fetchedCategories");
      setState(() {
        categories = fetchedCategories;
        if (categories.isNotEmpty) {
          selectedCategory = categories.first;
          if (selectedCategory!.subCategory.isNotEmpty) {
            selectedSubCategory = selectedCategory!.subCategory.first;
          }
        }
        isLoading = false;
      });
    } catch (e) {
      setState(() {
        isLoading = false;
      });
    }
  }

  void selectCategory(Category category) {
    setState(() {
      selectedCategory = category;
      if (category.subCategory.isNotEmpty) {
        selectedSubCategory = category.subCategory.first;
      } else {
        selectedSubCategory = null;
      }
    });
  }

  void selectSubCategory(SubCategory subCategory) {
    setState(() {
      selectedSubCategory = subCategory;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: isLoading
            ? const Center(child: CircularProgressIndicator())
            : Column(
                children: [
                  _buildHeader(),
                  Divider(color: Colors.grey[300]),
                  _buildCategories(),
                  Divider(color: Colors.grey[300]),
                  _buildSubCategories(),
                  _buildProducts(),
                  _buildFreeShipping(),
                ],
              ),
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            decoration: BoxDecoration(
              color: Color(0xffF0F6F8),
              borderRadius: BorderRadius.circular(4),
            ),
            child: IconButton(
              onPressed: () {},
              icon: Image.asset(
                'assets/burger_menu_icon.png',
                width: 24,
                height: 24,
              ),
            ),
          ),
          Expanded(
            child:  Image.asset(
              'assets/Logo.png',
              width: MediaQuery.sizeOf(context).width*0.1,
              height: MediaQuery.sizeOf(context).height*0.04,
            ),
          ),
          Container(
            decoration: BoxDecoration(
              color: Color(0xffF0F6F8),
              borderRadius: BorderRadius.circular(4),
            ),
            child: IconButton(
              onPressed: () {},
              icon: Image.asset(
                'assets/search_icon.png',
                width: 24,
                height: 24,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCategories() {
    return Container(
      height: 50,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: categories.length,
        itemBuilder: (context, index) {
          final category = categories[index];
          final isSelected = selectedCategory?.id == category.id;

          return Padding(
            padding: const EdgeInsets.only(right: 8,top: 8,left: 8),
            child: GestureDetector(
              onTap: () => selectCategory(category),
              child: Badge(
                alignment:Alignment.topRight ,
                offset: Offset(-4, -4),
                backgroundColor: Color(0xffFFFFFF),
                label: Container(
                  padding: const EdgeInsets.all(4),
                  decoration: BoxDecoration(
                    border: isSelected
                        ? Border.all(color: Color(0xffB9202B), width: 2)
                        : Border.all(color: Color(0xffD9E4E8), width: 2),
                    shape: BoxShape.circle,
                  ),
                  child: Text(
                    '${category.totalQuantity}',
                    style: TextStyle(
                      fontSize: 8,
                      color: isSelected ? Color(0xff000000) : Color(0xff98A6AB),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 8,
                  ),
                  decoration: BoxDecoration(
                    // color: isSelected ? Colors.red : Colors.grey[200],
                    borderRadius: BorderRadius.circular(8),
                    border: isSelected
                        ? Border.all(color: Color(0xffB9202B), width: 2)
                        : Border.all(color: Color(0xffD9E4E8), width: 2),
                  ),
                  child: Text(
                    category.name,
                    style: TextStyle(
                      color: isSelected ? Color(0xff000000) : Color(0xff89999F),
                      fontWeight: FontWeight.w500,
                    ),
                  ),

                  // Stack(
                  //   children: [
                  //     Text(
                  //       category.name,
                  //       style: TextStyle(
                  //         color: isSelected ? Color(0xff000000) : Color(0xff89999F),
                  //         fontWeight: FontWeight.w500,
                  //       ),
                  //     ),
                  //     Positioned(
                  //       top: -8,
                  //       right: -8,
                  //       child: Container(
                  //         padding: const EdgeInsets.all(4),
                  //         decoration: BoxDecoration(
                  //           color: isSelected ? Colors.white : Colors.grey,
                  //           shape: BoxShape.circle,
                  //         ),
                  //         child: Text(
                  //           '${category.totalQuantity}',
                  //           style: TextStyle(
                  //             fontSize: 8,
                  //             color: isSelected ? Colors.red : Colors.white,
                  //             fontWeight: FontWeight.bold,
                  //           ),
                  //         ),
                  //       ),
                  //     ),
                  //   ],
                  // ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildSubCategories() {
    if (selectedCategory == null) return const SizedBox.shrink();

    return Container(
      height: MediaQuery.sizeOf(context).height*0.1,
      padding: const EdgeInsets.only(right: 8,top: 8,left: 8),
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: selectedCategory!.subCategory.length,
        itemBuilder: (context, index) {
          final subCategory = selectedCategory!.subCategory[index];
          final isSelected = selectedSubCategory?.id == subCategory.id;

          return Padding(
            padding: const EdgeInsets.only(right: 16),
            child: GestureDetector(
              onTap: () => selectSubCategory(subCategory),
              child: Badge(
                alignment: Alignment.topRight,
                offset: const Offset(-4, -4),
                backgroundColor: Colors.white,
                label: Container(

                  padding: const EdgeInsets.all(4),
                  decoration: BoxDecoration(

                    border: isSelected
                        ? Border.all(color: const Color(0xffB9202B), width: 2)
                        : Border.all(color: const Color(0xffD9E4E8), width: 2),
                    shape: BoxShape.circle,
                  ),
                  child: Text(
                    '${subCategory.totalQuantity}',
                    style: TextStyle(
                      fontSize: 8,
                      color: isSelected ? const Color(0xff000000) : const Color(0xff98A6AB),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                child: Column(
                  children: [
                    Container(
                      width: 60,
                      height: 60,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: isSelected
                            ? Border.all(color: Color(0xffB9202B), width: 2)
                            : null,
                      ),
                      child: ClipOval(
                        child: CachedNetworkImage(
                          imageUrl: subCategory.image,
                          fit: BoxFit.cover,
                          placeholder: (context, url) => Container(
                            color: Colors.grey[300],
                            child: const Icon(
                              Icons.image,
                              color: Colors.grey,
                            ),
                          ),
                          errorWidget: (context, url, error) => Container(
                            color: Colors.grey[300],
                            child: const Icon(
                              Icons.error,
                              color: Colors.grey,
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      subCategory.name,
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                        color: isSelected ? Colors.red : Colors.black,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildProducts() {
    if (selectedSubCategory == null) return const SizedBox.shrink();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.baseline,
            textBaseline: TextBaseline.alphabetic,
            children: [
              const Text(
                'Products',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
              const SizedBox(width: 4),
              Text(
                '(${selectedSubCategory!.name})',
                style: const TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.w500,
                  color: Colors.red,
                ),
              ),
            ],
          ),
        ),
        SizedBox(
          height: 280,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemCount: selectedSubCategory!.products.length,
            itemBuilder: (context, index) {
              final product = selectedSubCategory!.products[index];
              final hasDiscount =
                  product.discountPercentage != null &&
                  product.discountPercentage! > 0;

              return Container(
                width: 160,
                margin: const EdgeInsets.only(right: 16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(8),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withOpacity(0.1),
                      spreadRadius: 1,
                      blurRadius: 4,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Stack(
                      children: [
                        ClipRRect(
                          borderRadius: const BorderRadius.vertical(
                            top: Radius.circular(8),
                          ),
                          child: CachedNetworkImage(
                            imageUrl: product.image,
                            height: 120,
                            width: double.infinity,
                            fit: BoxFit.cover,
                            placeholder: (context, url) => Container(
                              height: 120,
                              color: Colors.grey[300],
                              child: const Icon(
                                Icons.image,
                                color: Colors.grey,
                              ),
                            ),
                            errorWidget: (context, url, error) => Container(
                              height: 120,
                              color: Colors.grey[300],
                              child: const Icon(
                                Icons.error,
                                color: Colors.grey,
                              ),
                            ),
                          ),
                        ),
                        if (hasDiscount)
                          Positioned(
                            top: 8,
                            left: 8,
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 6,
                                vertical: 2,
                              ),
                              decoration: BoxDecoration(
                                color: Colors.green,
                                borderRadius: BorderRadius.circular(4),
                              ),
                              child: Text(
                                '-${product.discountPercentage!.toStringAsFixed(1)}%',
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 10,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                      ],
                    ),
                    Padding(
                      padding: const EdgeInsets.all(12),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Category',
                            style: TextStyle(fontSize: 12, color: Colors.black),
                          ),
                          const SizedBox(height: 4),
                          Row(
                            children: [
                              if (hasDiscount)
                                Text(
                                  '\$${product.price.toStringAsFixed(2)}',
                                  style: const TextStyle(
                                    fontSize: 12,
                                    color: Colors.grey,
                                    decoration: TextDecoration.lineThrough,
                                  ),
                                ),
                              if (hasDiscount) const SizedBox(width: 4),
                              Text(
                                '\$${product.discountedPrice.toStringAsFixed(2)}',
                                style: const TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.black,
                                ),
                              ),
                            ],
                          ),
                          if (!product.status)
                            Container(
                              margin: const EdgeInsets.only(top: 4),
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8,
                                vertical: 2,
                              ),
                              decoration: BoxDecoration(
                                color: Colors.yellow,
                                borderRadius: BorderRadius.circular(4),
                              ),
                              child: const Text(
                                'sold out',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 10,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                        ],
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildFreeShipping() {
    return Container(
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF18A2B8),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Container(
            decoration: BoxDecoration(
              color: Color(0xffF0F6F8),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Image.asset(
              'assets/delivery-man-riding.png',
              width: MediaQuery.sizeOf(context).width*0.175,
              height: MediaQuery.sizeOf(context).height*0.075,
            ),
          ),

          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: const [
              Text(
                'Free Shipping Over \$0',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                'Free returns and exchange',
                style: TextStyle(color: Colors.white, fontSize: 12),
              ),
            ],
          ),
          Container(
            // padding: EdgeInsets.all(8),
            // decoration: BoxDecoration(
            //
            //   color: Color(0xffB8202A),
            //   borderRadius: BorderRadius.circular(30),
            // ),
            child: Image.asset(
              'assets/phone-call.png',
              width: MediaQuery.sizeOf(context).width*0.15,
              height: MediaQuery.sizeOf(context).height*0.05,
            ),
          ),
        ],
      ),
    );
  }
}
