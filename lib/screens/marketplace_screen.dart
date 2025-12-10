import 'package:flutter/material.dart';

class MarketplaceScreen extends StatefulWidget {
  const MarketplaceScreen({super.key});

  @override
  _MarketplaceScreenState createState() => _MarketplaceScreenState();
}

class _MarketplaceScreenState extends State<MarketplaceScreen> {
  bool isBuyer = true; // true for buyer, false for seller

  final _formKey = GlobalKey<FormState>();
  String title = '';
  double price = 0.0;
  String type = 'product';
  String sellerInfo = '';
  String imagePath = '';

  String selectedCategory = 'All';
  String sortBy = 'price'; // price, title
  bool ascending = true;
  String searchQuery = '';

  static const List<Map<String, dynamic>> items = [
    {'title': 'Tutoring - 1 hr', 'price': 15, 'type': 'service', 'category': 'Education', 'image': 'assets/images/books.jpg', 'location': 'Online', 'company': 'EduTutors'},
    {'title': 'Braids - Basic', 'price': 5, 'type': 'service', 'category': 'Beauty', 'image': 'assets/images/nails.jpg', 'location': 'Harare', 'company': 'BeautyBraids'},
    {'title': 'Second-hand Phone', 'price': 55, 'type': 'product', 'category': 'Gadgets', 'image': 'assets/images/phone.jpg', 'location': 'Bulawayo', 'company': 'GadgetResale'},
    {'title': 'Airtime Bundle', 'price': 10, 'type': 'product', 'category': 'Telecom', 'image': 'assets/images/phone.jpg', 'location': 'Nationwide', 'company': 'Econet'},
    {'title': 'Econet 1GB Data Bundle', 'price': 2, 'type': 'product', 'category': 'Telecom', 'image': 'assets/images/phone.jpg', 'location': 'Nationwide', 'company': 'Econet'},
    {'title': 'Econet 5GB Data Bundle', 'price': 5, 'type': 'product', 'category': 'Telecom', 'image': 'assets/images/phone.jpg', 'location': 'Nationwide', 'company': 'Econet'},
    {'title': 'Econet 10GB Data Bundle', 'price': 10, 'type': 'product', 'category': 'Telecom', 'image': 'assets/images/phone.jpg', 'location': 'Nationwide', 'company': 'Econet'},
    {'title': 'Econet 20GB Data Bundle', 'price': 15, 'type': 'product', 'category': 'Telecom', 'image': 'assets/images/phone.jpg', 'location': 'Nationwide', 'company': 'Econet'},
    {'title': 'Econet Unlimited WhatsApp', 'price': 1, 'type': 'product', 'category': 'Telecom', 'image': 'assets/images/phone.jpg', 'location': 'Nationwide', 'company': 'Econet'},
    {'title': 'Graphic Design Logo', 'price': 25, 'type': 'service', 'category': 'Design', 'image': 'assets/images/design.jpg', 'location': 'Online', 'company': 'DesignHub'},
    {'title': 'Used Laptop', 'price': 150, 'type': 'product', 'category': 'Gadgets', 'image': 'assets/images/phone.jpg', 'location': 'Harare', 'company': 'TechResale'},
    {'title': 'Car Wash Service', 'price': 8, 'type': 'service', 'category': 'Automotive', 'image': 'assets/images/design.jpg', 'location': 'Mutare', 'company': 'AutoClean'},
    {'title': 'Handmade Jewelry', 'price': 20, 'type': 'product', 'category': 'Fashion', 'image': 'assets/images/nails.jpg', 'location': 'Victoria Falls', 'company': 'CraftJewels'},
    {'title': 'Plumbing Repair', 'price': 30, 'type': 'service', 'category': 'Home Repairs', 'image': 'assets/images/design.jpg', 'location': 'Gweru', 'company': 'FixItPlumb'},
    {'title': 'Vintage Books', 'price': 12, 'type': 'product', 'category': 'Books', 'image': 'assets/images/books.jpg', 'location': 'Bulawayo', 'company': 'BookWorm'},
    {'title': 'Old Books Collection', 'price': 8, 'type': 'product', 'category': 'Books', 'image': 'assets/images/oldbooks.jpg', 'location': 'Harare', 'company': 'BookWorm'},
    {'title': 'Photography Session', 'price': 50, 'type': 'service', 'category': 'Photography', 'image': 'assets/images/design.jpg', 'location': 'Harare', 'company': 'SnapShots'},
    {'title': 'Shooters for Sale', 'price': 80, 'type': 'product', 'category': 'Sports', 'image': 'assets/images/shooters.jpg', 'location': 'Masvingo', 'company': 'BikeSale'},
    {'title': 'Haircut Service', 'price': 7, 'type': 'service', 'category': 'Beauty', 'image': 'assets/images/men_hair.jpg', 'location': 'Chitungwiza', 'company': 'StyleCuts'},
    {'title': 'Sneakers', 'price': 40, 'type': 'product', 'category': 'Fashion', 'image': 'assets/images/snickers.jpg', 'location': 'Harare', 'company': 'ShoeHub'},
    {'title': 'Hoodies', 'price': 25, 'type': 'product', 'category': 'Fashion', 'image': 'assets/images/hoodies.jpg', 'location': 'Harare', 'company': 'FashionHub'},
    {'title': 'T-Shirts', 'price': 15, 'type': 'product', 'category': 'Fashion', 'image': 'assets/images/tshirts.jpg', 'location': 'Bulawayo', 'company': 'FashionHub'},
    {'title': 'Groceries Delivery', 'price': 15, 'type': 'service', 'category': 'Delivery', 'image': 'assets/images/samosa.jpg', 'location': 'Nationwide', 'company': 'QuickDeliver'},
    {'title': 'Kids Haircut', 'price': 5, 'type': 'service', 'category': 'Hairstyles - Kids', 'image': 'assets/images/men_hair.jpg', 'location': 'Harare', 'company': 'TinyCuts'},
    {'title': 'Men\'s Haircut', 'price': 8, 'type': 'service', 'category': 'Hairstyles - Men', 'image': 'assets/images/men_hair.jpg', 'location': 'Bulawayo', 'company': 'ManStyle'},
    {'title': 'Men\'s Haircut', 'price': 8, 'type': 'service', 'category': 'Hairstyles - Men', 'image': 'assets/images/mens_hairs.jpg', 'location': 'Harare', 'company': 'ManStyle'},
    {'title': 'Women\'s Haircut', 'price': 10, 'type': 'service', 'category': 'Hairstyles - Women', 'image': 'assets/images/women_hair.jpg', 'location': 'Mutare', 'company': 'LadyLocks'},
    {'title': 'Women\'s Haircut', 'price': 10, 'type': 'service', 'category': 'Hairstyles - Women', 'image': 'assets/images/women_hairs.jpg', 'location': 'Chitungwiza', 'company': 'LadyLocks'},
    {'title': 'Samosa Delivery', 'price': 12, 'type': 'service', 'category': 'Food', 'image': 'assets/images/samosa.jpg', 'location': 'Harare', 'company': 'FoodPal'},
    {'title': 'Nail Art Service', 'price': 20, 'type': 'service', 'category': 'Beauty', 'image': 'assets/images/nails.jpg', 'location': 'Online', 'company': 'NailCare'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      appBar: AppBar(
        title: Text('HiveMarket'),
      ),
      body: SafeArea(
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(
                  onPressed: () => setState(() => isBuyer = true),
                  child: Text('Buyer'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: isBuyer ? Colors.blue : Colors.grey,
                  ),
                ),
                SizedBox(width: 16),
                ElevatedButton(
                  onPressed: () => setState(() => isBuyer = false),
                  child: Text('Seller'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: !isBuyer ? Colors.blue : Colors.grey,
                  ),
                ),
              ],
            ),
            SizedBox(height: 16),
            Expanded(
              child: isBuyer ? _buildBuyerView() : _buildSellerView(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBuyerView() {
    List<Map<String, dynamic>> filteredItems = items.where((it) {
      bool categoryMatch = selectedCategory == 'All' || it['category'] == selectedCategory;
      bool searchMatch = searchQuery.isEmpty || it['title'].toLowerCase().contains(searchQuery.toLowerCase());
      return categoryMatch && searchMatch;
    }).toList();

    filteredItems.sort((a, b) {
      if (sortBy == 'price') {
        return ascending ? (a['price'] as int).compareTo(b['price'] as int) : (b['price'] as int).compareTo(a['price'] as int);
      } else {
        return ascending ? (a['title'] as String).compareTo(b['title'] as String) : (b['title'] as String).compareTo(a['title'] as String);
      }
    });

    return Column(
      children: [
        Padding(
          padding: EdgeInsets.all(12),
          child: TextField(
            decoration: InputDecoration(
              hintText: 'Search items...',
              prefixIcon: Icon(Icons.search),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(25),
              ),
              filled: true,
              fillColor: Colors.grey[100],
            ),
            onChanged: (value) => setState(() => searchQuery = value),
          ),
        ),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 12),
          child: Row(
            children: [
              Expanded(
                child: Container(
                  padding: EdgeInsets.symmetric(horizontal: 12),
                  decoration: BoxDecoration(
                    color: Colors.blue,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: DropdownButton<String>(
                    value: selectedCategory,
                    dropdownColor: Colors.blue[50],
                    style: TextStyle(color: Colors.white),
                    underline: SizedBox(),
                    items: ['All', 'Education', 'Beauty', 'Gadgets', 'Telecom', 'Design', 'Automotive', 'Fashion', 'Home Repairs', 'Books', 'Photography', 'Sports', 'Delivery', 'Hairstyles - Kids', 'Hairstyles - Men', 'Hairstyles - Women', 'Food', 'Health'].map((String value) {
                      return DropdownMenuItem<String>(
                        value: value,
                        child: Text(value, style: TextStyle(color: Colors.black)),
                      );
                    }).toList(),
                    onChanged: (value) => setState(() => selectedCategory = value!),
                  ),
                ),
              ),
              SizedBox(width: 16),
              ElevatedButton(
                onPressed: () => setState(() => sortBy = 'price'),
                child: Text('Price'),
                style: ElevatedButton.styleFrom(shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20))),
              ),
              SizedBox(width: 8),
              ElevatedButton(
                onPressed: () => setState(() => ascending = !ascending),
                child: Text(ascending ? '↑' : '↓'),
                style: ElevatedButton.styleFrom(shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20))),
              ),
            ],
          ),
        ),
        Expanded(
          child: GridView.builder(
            padding: EdgeInsets.all(12),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: 0.68,
            ),
            itemCount: filteredItems.length,
            itemBuilder: (context, index) {
              final it = filteredItems[index];
              final itemPrice = it['price'];
              final itemCompany = it['company'];
              final itemLocation = it['location'];

              return Card(
                elevation: 2,
                child: Padding(
                  padding: EdgeInsets.all(8),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      AspectRatio(
                        aspectRatio: 1,
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(12),
                          child: Image.asset(
                            it['image'],
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stackTrace) {
                              return Container(
                                color: Colors.grey[200],
                                child: Icon(Icons.image, size: 50, color: Colors.grey[400]),
                              );
                            },
                          ),
                        ),
                      ),
                      SizedBox(height: 8),
                      Text(it['title'], textAlign: TextAlign.center, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12), maxLines: 2, overflow: TextOverflow.ellipsis),
                      Text('\$$itemPrice', style: TextStyle(color: Colors.green, fontSize: 14, fontWeight: FontWeight.bold)),
                      Text('$itemCompany', style: TextStyle(fontSize: 9, color: Colors.grey)),
                      Text('$itemLocation', style: TextStyle(fontSize: 9, color: Colors.grey)),
                      SizedBox(height: 6),
                      SizedBox(
                        height: 30,
                        child: ElevatedButton(
                          onPressed: () {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(content: Text('Paying \$$itemPrice with Ecocash')),
                            );
                          },
                          child: Text('Buy', style: TextStyle(fontSize: 11)),
                          style: ElevatedButton.styleFrom(
                            padding: EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildSellerView() {
    return LayoutBuilder(
      builder: (context, constraints) {
        return SingleChildScrollView(
          padding: EdgeInsets.all(16),
          child: ConstrainedBox(
            constraints: BoxConstraints(minHeight: constraints.maxHeight),
            child: Form(
              key: _formKey,
              child: Column(
                children: [
                  TextFormField(
                    decoration: InputDecoration(labelText: 'Title'),
                    onChanged: (value) => title = value,
                    validator: (value) => value!.isEmpty ? 'Enter title' : null,
                  ),
                  TextFormField(
                    decoration: InputDecoration(labelText: 'Price'),
                    keyboardType: TextInputType.number,
                    onChanged: (value) => price = double.tryParse(value) ?? 0.0,
                    validator: (value) => value!.isEmpty ? 'Enter price' : null,
                  ),
                  DropdownButtonFormField<String>(
                    initialValue: type,
                    items: ['product', 'service'].map((String value) {
                      return DropdownMenuItem<String>(
                        value: value,
                        child: Text(value),
                      );
                    }).toList(),
                    onChanged: (value) => setState(() => type = value!),
                    decoration: InputDecoration(labelText: 'Type'),
                  ),
                  TextFormField(
                    decoration: InputDecoration(labelText: 'Seller Info for Payment'),
                    onChanged: (value) => sellerInfo = value,
                    validator: (value) => value!.isEmpty ? 'Enter seller info' : null,
                  ),
                  TextFormField(
                    decoration: InputDecoration(labelText: 'Image Path (e.g., assets/images/item.jpg)'),
                    onChanged: (value) => imagePath = value,
                    validator: (value) => value!.isEmpty ? 'Enter image path' : null,
                  ),
                  SizedBox(height: 20),
                  ElevatedButton(
                    onPressed: () {
                      if (_formKey.currentState!.validate()) {
                        // Add item logic here
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text('Item uploaded: $title')),
                        );
                      }
                    },
                    child: Text('Upload Item'),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
