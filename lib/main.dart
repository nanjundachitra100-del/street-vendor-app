import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'dart:ui';

void main() {
  runApp(const StreetVendorApp());
}

/// ==========================================
/// DYNAMIC GLOBAL STATE MANAGEMENT (Data Engine)
/// ==========================================
class AppState {
  static final AppState _instance = AppState._internal();
  factory AppState() => _instance;
  AppState._internal();

  String deliveryStatus = "None";
  String activeVendor = "";
  String activeItem = "";
  String activeCustomer = "Guest Customer";
  String destinationAddress = "Not Provided Yet";
  int activePrice = 0;

  List<Map<String, dynamic>> customVendorMenus = [
    {
      "vendor": "Ravi Dosa Stall",
      "address": "Opposite REVA University Main Gate, Kattigenahalli",
      "rating": "4.6",
      "items": [
        {
          "name": "Ghee Podi Masala Dosa",
          "price": 80,
          "desc": "Crispy golden dosa laced with aromatic spice mix",
          "image":
              "https://images.unsplash.com/photo-1668236543090-82eba5ee5976?w=400",
        },
        {
          "name": "Idli Sambar Combo",
          "price": 40,
          "desc": "2 soft steamed rice cakes served with hot lentil curry",
          "image":
              "https://images.unsplash.com/photo-1589301760014-d929f3979dbc?w=400",
        },
      ],
    },
    {
      "vendor": "Sai Ram Mumbai Chaat",
      "address": "Yelahanka New Town Commercial Street",
      "rating": "4.4",
      "items": [
        {
          "name": "Special Pani Puri",
          "price": 40,
          "desc": "6 crisp puris packed with tangy mint flavored water",
          "image":
              "https://images.unsplash.com/photo-1601050690597-df056fb49785?w=400",
        },
        {
          "name": "Cheese Pav Bhaji",
          "price": 90,
          "desc": "Thick mixed vegetable mash served with rich buttered buns",
          "image":
              "https://images.unsplash.com/photo-1626132647523-66f5bf380027?w=400",
        },
      ],
    },
  ];
}

final appState = AppState();

class StreetVendorApp extends StatelessWidget {
  const StreetVendorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Street Vendor Network',
      theme: ThemeData(
        useMaterial3: true,
        primaryColor: Colors.deepOrange,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.deepOrange,
          primary: Colors.deepOrange,
          secondary: Colors.amber,
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.deepOrange,
          foregroundColor: Colors.white,
          elevation: 4,
        ),
      ),
      home: const HomePage(),
    );
  }
}

/// ==========================================
/// FOOD THEMED BACKGROUND COMPONENT
/// ==========================================
class FoodBackgroundWrapper extends StatelessWidget {
  final Widget child;
  const FoodBackgroundWrapper({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // Background Food Collage Layer
        Container(
          decoration: const BoxDecoration(
            image: DecorationImage(
              image: NetworkImage(
                "https://images.unsplash.com/photo-1555939594-58d7cb561ad1?w=800",
              ),
              fit: BoxFit.cover,
            ),
          ),
        ),
        // Dark/Orange tint overlay to make content readable
        Container(color: Colors.black.withOpacity(0.65)),
        // Warm color glow
        Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.deepOrange.withOpacity(0.3), Colors.transparent],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ),
          ),
        ),
        // Screen Content
        SafeArea(child: child),
      ],
    );
  }
}

// ==========================================
// CENTRAL ROUTING PORTAL
// ==========================================
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: FoodBackgroundWrapper(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(24),
                child: BackdropFilter(
                  filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                  child: Container(
                    padding: const EdgeInsets.all(20),
                    color: Colors.white.withOpacity(0.15),
                    child: Column(
                      children: [
                        CircleAvatar(
                          radius: 50,
                          backgroundColor: Colors.amber.shade400,
                          child: const Icon(
                            Icons.restaurant_menu,
                            size: 55,
                            color: Colors.black87,
                          ),
                        ),
                        const SizedBox(height: 15),
                        const Text(
                          "ChowkDelivery",
                          style: TextStyle(
                            fontSize: 36,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                            letterSpacing: 1.2,
                          ),
                        ),
                        const Text(
                          "Delicious Street Food In Clicks",
                          style: TextStyle(
                            fontSize: 16,
                            color: Colors.white70,
                            fontStyle: FontStyle.italic,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 40),
              _buildPortalButton(
                context,
                "Customer Entry Window",
                Icons.person_pin,
                "Customer",
              ),
              const SizedBox(height: 16),
              _buildPortalButton(
                context,
                "Vendor Operations Terminal",
                Icons.storefront,
                "Vendor",
              ),
              const SizedBox(height: 16),
              _buildPortalButton(
                context,
                "Delivery Partner Dashboard",
                Icons.delivery_dining,
                "Delivery",
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPortalButton(
    BuildContext context,
    String label,
    IconData icon,
    String role,
  ) {
    return ElevatedButton.icon(
      icon: Icon(icon, size: 24),
      label: Text(label),
      style: ElevatedButton.styleFrom(
        minimumSize: const Size(double.infinity, 60),
        backgroundColor: Colors.deepOrange,
        foregroundColor: Colors.white,
        elevation: 5,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
        textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
      ),
      onPressed: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => LoginPage(role: role)),
        );
      },
    );
  }
}

// ==========================================
// SECURITY ACCESS SYSTEM
// ==========================================
class LoginPage extends StatefulWidget {
  final String role;
  const LoginPage({super.key, required this.role});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final TextEditingController nameController = TextEditingController();

  @override
  void dispose() {
    nameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("${widget.role} Verification")),
      body: FoodBackgroundWrapper(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24.0),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 15, sigmaY: 15),
                child: Container(
                  padding: const EdgeInsets.all(24),
                  color: Colors.white.withOpacity(0.9),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        "${widget.role} Login Portal",
                        style: const TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: Colors.deepOrange,
                        ),
                      ),
                      const SizedBox(height: 25),
                      TextField(
                        controller: nameController,
                        decoration: InputDecoration(
                          labelText: "Profile ID / Name",
                          hintText: widget.role == "Customer"
                              ? "e.g., Chitrashree"
                              : "Your Brand Hub",
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          prefixIcon: const Icon(Icons.account_circle),
                        ),
                      ),
                      const SizedBox(height: 25),
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          minimumSize: const Size(double.infinity, 55),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        onPressed: () {
                          String inputName = nameController.text.trim();
                          if (widget.role == "Customer") {
                            if (inputName.isNotEmpty)
                              appState.activeCustomer = inputName;
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => const CustomerPage(),
                              ),
                            );
                          } else if (widget.role == "Vendor") {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => const VendorPage(),
                              ),
                            );
                          } else {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => const DeliveryPage(),
                              ),
                            );
                          }
                        },
                        child: const Text(
                          "Access Portal",
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// ==========================================
// CUSTOMER APPLICATION INTERFACE
// ==========================================
class CustomerPage extends StatefulWidget {
  const CustomerPage({super.key});

  @override
  State<CustomerPage> createState() => _CustomerPageState();
}

class _CustomerPageState extends State<CustomerPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Welcome, ${appState.activeCustomer}")),
      body: FoodBackgroundWrapper(
        child: ListView.builder(
          itemCount: appState.customVendorMenus.length,
          itemBuilder: (context, idx) {
            final stall = appState.customVendorMenus[idx];
            return Card(
              margin: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
              elevation: 6,
              color: Colors.white.withOpacity(0.95),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              child: Padding(
                padding: const EdgeInsets.all(14.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          stall["vendor"],
                          style: const TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: Colors.deepOrange,
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.amber,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(
                            "⭐ ${stall["rating"]}",
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 13,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Row(
                      children: [
                        const Icon(
                          Icons.location_on,
                          size: 16,
                          color: Colors.grey,
                        ),
                        const SizedBox(width: 4),
                        Expanded(
                          child: Text(
                            stall["address"] ?? "No Registered Address",
                            style: const TextStyle(
                              fontSize: 13,
                              color: Colors.black87,
                              fontStyle: FontStyle.italic,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const Padding(
                      padding: EdgeInsets.only(top: 10),
                      child: Divider(),
                    ),
                    ...List.generate(stall["items"].length, (i) {
                      final item = stall["items"][i];
                      return Container(
                        margin: const EdgeInsets.symmetric(vertical: 8),
                        decoration: BoxDecoration(
                          color: Colors.orange.shade50.withOpacity(0.5),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: ListTile(
                          contentPadding: const EdgeInsets.all(8),
                          leading: ClipRRect(
                            borderRadius: BorderRadius.circular(10),
                            child: Image.network(
                              item["image"] ??
                                  "https://images.unsplash.com/photo-1498837167922-ddd27525d352?w=100",
                              width: 70,
                              height: 70,
                              fit: BoxFit.cover,
                            ),
                          ),
                          title: Text(
                            item["name"],
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                          subtitle: Padding(
                            padding: const EdgeInsets.only(top: 4.0),
                            child: Text(
                              item["desc"] ?? "",
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          trailing: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                "₹${item["price"]}",
                                style: const TextStyle(
                                  color: Colors.green,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 18,
                                ),
                              ),
                              const Icon(
                                Icons.arrow_forward_ios,
                                size: 14,
                                color: Colors.grey,
                              ),
                            ],
                          ),
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => CheckoutPage(
                                  vendorName: stall["vendor"],
                                  vendorAddress:
                                      stall["address"] ?? "Unknown Hub",
                                  itemName: item["name"],
                                  price: item["price"],
                                ),
                              ),
                            ).then((_) => setState(() {}));
                          },
                        ),
                      );
                    }),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

// ==========================================
// ADVANCED CHECKOUT & ADDRESS CONFIGURATION
// ==========================================
class CheckoutPage extends StatefulWidget {
  final String vendorName;
  final String vendorAddress;
  final String itemName;
  final int price;

  const CheckoutPage({
    super.key,
    required this.vendorName,
    required this.vendorAddress,
    required this.itemName,
    required this.price,
  });

  @override
  State<CheckoutPage> createState() => _CheckoutPageState();
}

class _CheckoutPageState extends State<CheckoutPage> {
  final TextEditingController _addressController = TextEditingController();
  String selectedPayment = "UPI / Google Pay";

  @override
  void dispose() {
    _addressController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Checkout Counter")),
      body: FoodBackgroundWrapper(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          child: Card(
            elevation: 8,
            color: Colors.white.withOpacity(0.96),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Invoice Breakdown",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.deepOrange,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    "Merchant Stall: ${widget.vendorName}",
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  Text(
                    "Source: ${widget.vendorAddress}",
                    style: const TextStyle(fontSize: 13, color: Colors.black54),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    "Selected Item: ${widget.itemName}",
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  Text(
                    "Total Charge: ₹${widget.price}",
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.green,
                    ),
                  ),
                  const Divider(height: 30),

                  const Text(
                    "Specify Delivery Destination",
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 10),
                  TextField(
                    controller: _addressController,
                    maxLines: 2,
                    decoration: InputDecoration(
                      labelText: "Drop Address Details",
                      hintText: "Building, Room, landmark...",
                      fillColor: Colors.white,
                      filled: true,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                      prefixIcon: const Icon(
                        Icons.pin_drop,
                        color: Colors.deepOrange,
                      ),
                    ),
                  ),
                  const Divider(height: 30),

                  const Text(
                    "Payment Route Option",
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  RadioListTile(
                    title: const Text("Digital Gateway (UPI / Wallet)"),
                    value: "UPI / Google Pay",
                    groupValue: selectedPayment,
                    onChanged: (val) =>
                        setState(() => selectedPayment = val.toString()),
                  ),
                  RadioListTile(
                    title: const Text("Handover Currency (COD)"),
                    value: "COD",
                    groupValue: selectedPayment,
                    onChanged: (val) =>
                        setState(() => selectedPayment = val.toString()),
                  ),
                  const SizedBox(height: 25),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      minimumSize: const Size(double.infinity, 55),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    onPressed: () {
                      if (_addressController.text.trim().isEmpty) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text(
                              "Alert: Delivery drop address is mandatory!",
                            ),
                          ),
                        );
                        return;
                      }

                      appState.activeItem = widget.itemName;
                      appState.activeVendor = widget.vendorName;
                      appState.activePrice = widget.price;
                      appState.destinationAddress = _addressController.text
                          .trim();
                      appState.deliveryStatus = "Pending";

                      showDialog(
                        context: context,
                        builder: (context) => AlertDialog(
                          title: const Text("Order Logged!"),
                          content: Text(
                            "Channeling request via $selectedPayment.\n\nSent to: ${appState.destinationAddress}",
                          ),
                          actions: [
                            TextButton(
                              onPressed: () {
                                Navigator.pop(context);
                                Navigator.pop(context);
                                Navigator.pop(context);
                              },
                              child: const Text("Understood"),
                            ),
                          ],
                        ),
                      );
                    },
                    child: const Text(
                      "Dispatch Order Now",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// ==========================================
// VENDOR TERMINAL & STOCK CONFIGURATION
// ==========================================
class VendorPage extends StatefulWidget {
  const VendorPage({super.key});

  @override
  State<VendorPage> createState() => _VendorPageState();
}

class _VendorPageState extends State<VendorPage> {
  final TextEditingController _shopNameController = TextEditingController();
  final TextEditingController _shopAddressController = TextEditingController();

  final TextEditingController _foodNameController = TextEditingController();
  final TextEditingController _foodPriceController = TextEditingController();
  final TextEditingController _foodDescController = TextEditingController();
  final TextEditingController _foodImageController = TextEditingController();

  @override
  void dispose() {
    _shopNameController.dispose();
    _shopAddressController.dispose();
    _foodNameController.dispose();
    _foodPriceController.dispose();
    _foodDescController.dispose();
    _foodImageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: const Text("Vendor Master Desk"),
          bottom: const TabBar(
            labelColor: Colors.white,
            unselectedLabelColor: Colors.white70,
            tabs: [
              Tab(icon: Icon(Icons.fastfood), text: "Orders & Items"),
              Tab(icon: Icon(Icons.edit_location), text: "Stall Setup"),
            ],
          ),
        ),
        body: FoodBackgroundWrapper(
          child: TabBarView(
            children: [
              _buildLiveOrdersAndStockView(),
              _buildShopSettingsView(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildLiveOrdersAndStockView() {
    return Padding(
      padding: const EdgeInsets.all(12.0),
      child: Column(
        children: [
          if (appState.deliveryStatus != "None")
            Card(
              color: Colors.amber.shade100,
              elevation: 4,
              child: ListTile(
                title: Text(
                  "Incoming: ${appState.activeCustomer}",
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                subtitle: Text(
                  "Item: ${appState.activeItem} | ₹${appState.activePrice}\nDrop: ${appState.destinationAddress}",
                ),
                trailing: _buildVendorActionWidget(),
              ),
            )
          else
            Card(
              color: Colors.white.withOpacity(0.9),
              child: const Padding(
                padding: EdgeInsets.all(12.0),
                child: Text(
                  "No open customer runs pending currently.",
                  style: TextStyle(color: Colors.black54),
                ),
              ),
            ),
          const SizedBox(height: 10),
          Expanded(
            child: Card(
              color: Colors.white.withOpacity(0.95),
              child: Padding(
                padding: const EdgeInsets.all(14.0),
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        "Launch New Menu Item",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Colors.deepOrange,
                        ),
                      ),
                      TextField(
                        controller: _foodNameController,
                        decoration: const InputDecoration(
                          labelText: "Dish Headline",
                        ),
                      ),
                      TextField(
                        controller: _foodPriceController,
                        keyboardType: TextInputType.number,
                        decoration: const InputDecoration(
                          labelText: "Price Rate (INR)",
                        ),
                      ),
                      TextField(
                        controller: _foodDescController,
                        decoration: const InputDecoration(
                          labelText: "Ingredients Short Text",
                        ),
                      ),
                      TextField(
                        controller: _foodImageController,
                        decoration: const InputDecoration(
                          labelText: "Image Link URL",
                        ),
                      ),
                      const SizedBox(height: 15),
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          minimumSize: const Size(double.infinity, 45),
                        ),
                        onPressed: () {
                          if (_foodNameController.text.isEmpty ||
                              _foodPriceController.text.isEmpty) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text("Please enter a valid item and price."),
                              ),
                            );
                            return;
                          }
                          final priceText = _foodPriceController.text.trim();
                          final price = int.tryParse(priceText);
                          if (price == null) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text("Price must be a number."),
                              ),
                            );
                            return;
                          }
                          String img = _foodImageController.text.trim();
                          if (img.isEmpty) {
                            img =
                                "https://images.unsplash.com/photo-1565557623262-b51c2513a641?w=400";
                          }

                          setState(() {
                            appState.customVendorMenus[0]["items"].add({
                              "name": _foodNameController.text.trim(),
                              "price": price,
                              "desc": _foodDescController.text.trim(),
                              "image": img,
                            });
                          });
                          _foodNameController.clear();
                          _foodPriceController.clear();
                          _foodDescController.clear();
                          _foodImageController.clear();
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text("Menu Catalog Updated!"),
                            ),
                          );
                        },
                        child: const Text("Push Item Live"),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildShopSettingsView() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Card(
        color: Colors.white.withOpacity(0.95),
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "Configure Outlet Identity",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.deepOrange,
                ),
              ),
              const SizedBox(height: 15),
              TextField(
                controller: _shopNameController,
                decoration: const InputDecoration(
                  labelText: "Stall Registered Trademark Title",
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: _shopAddressController,
                maxLines: 2,
                decoration: const InputDecoration(
                  labelText: "Geographical Ground Address String",
                ),
              ),
              const SizedBox(height: 25),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  minimumSize: const Size(double.infinity, 50),
                ),
                onPressed: () {
                  setState(() {
                    if (_shopNameController.text.isNotEmpty)
                      appState.customVendorMenus[0]["vendor"] =
                          _shopNameController.text.trim();
                    if (_shopAddressController.text.isNotEmpty)
                      appState.customVendorMenus[0]["address"] =
                          _shopAddressController.text.trim();
                  });
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text("Outlet information published!"),
                    ),
                  );
                },
                child: const Text("Update Hub Profile"),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildVendorActionWidget() {
    if (appState.deliveryStatus == "Pending") {
      return ElevatedButton(
        onPressed: () => setState(() => appState.deliveryStatus = "Accepted"),
        child: const Text("Accept & Cook"),
      );
    } else if (appState.deliveryStatus == "Accepted") {
      return ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.indigo,
          foregroundColor: Colors.white,
        ),
        onPressed: () =>
            setState(() => appState.deliveryStatus = "Searching for Driver"),
        child: const Text("Hail Rider"),
      );
    } else {
      return Text(
        appState.deliveryStatus,
        style: const TextStyle(fontWeight: FontWeight.bold),
      );
    }
  }
}

// ==========================================
// DRIVER ROUTE EXECUTION CONTROL PANEL
// ==========================================
class DeliveryPage extends StatefulWidget {
  const DeliveryPage({super.key});

  @override
  State<DeliveryPage> createState() => _DeliveryPageState();
}

class _DeliveryPageState extends State<DeliveryPage> {
  GoogleMapController? mapController;
  int positionStep = 0;

  final List<LatLng> coordinatesList = const [
    LatLng(12.9716, 77.5946),
    LatLng(12.9735, 77.5965),
    LatLng(12.9758, 77.5990),
  ];

  @override
  Widget build(BuildContext context) {
    if (appState.deliveryStatus != "Searching for Driver" &&
        appState.deliveryStatus != "Driver Accepted") {
      return Scaffold(
        appBar: AppBar(title: const Text("Rider Tracking Station")),
        body: FoodBackgroundWrapper(
          child: Center(
            child: Card(
              color: Colors.white.withOpacity(0.9),
              margin: const EdgeInsets.all(24),
              child: const Padding(
                padding: EdgeInsets.all(24.0),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.motorcycle, size: 50, color: Colors.deepOrange),
                    SizedBox(height: 10),
                    Text(
                      "No Orders Dispatched",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      "Stalls have not hailed active logistics routes yet.",
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(title: const Text("Map Transit System")),
      body: Column(
        children: [
          Expanded(
            child: kIsWeb
                ? Container(
                    color: Colors.white,
                    child: Center(
                      child: Padding(
                        padding: const EdgeInsets.all(24.0),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: const [
                            Icon(Icons.map, size: 64, color: Colors.deepOrange),
                            SizedBox(height: 16),
                            Text(
                              "Map tracking is unavailable on web without a Google Maps API key.",
                              textAlign: TextAlign.center,
                              style: TextStyle(fontSize: 16),
                            ),
                            SizedBox(height: 8),
                            Text(
                              "Switch to a mobile or desktop target to use the interactive map.",
                              textAlign: TextAlign.center,
                            ),
                          ],
                        ),
                      ),
                    ),
                  )
                : GoogleMap(
                    initialCameraPosition: CameraPosition(
                      target: coordinatesList[0],
                      zoom: 14.5,
                    ),
                    onMapCreated: (ctrl) => mapController = ctrl,
                    markers: {
                      Marker(
                        markerId: const MarkerId("RiderTrack"),
                        position: coordinatesList[positionStep],
                      ),
                    },
                  ),
          ),
          Container(
            color: Colors.white,
            padding: const EdgeInsets.all(16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Stall Pickup: ${appState.activeVendor}",
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.deepOrange,
                  ),
                ),
                Text(
                  "Client Drop: ${appState.destinationAddress}",
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.green,
                  ),
                ),
                const Divider(),
                if (appState.deliveryStatus == "Searching for Driver")
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green,
                      minimumSize: const Size(double.infinity, 48),
                    ),
                    onPressed: () => setState(
                      () => appState.deliveryStatus = "Driver Accepted",
                    ),
                    child: const Text(
                      "Claim Trip Assignment",
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                if (appState.deliveryStatus == "Driver Accepted")
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      minimumSize: const Size(double.infinity, 48),
                    ),
                    onPressed: () {
                      if (positionStep < coordinatesList.length - 1) {
                        setState(() => positionStep++);
                        mapController?.animateCamera(
                          CameraUpdate.newLatLng(coordinatesList[positionStep]),
                        );
                      } else {
                        setState(() {
                          appState.deliveryStatus = "None";
                          positionStep = 0;
                        });
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text(
                              "Handover logged! Commission dispersed.",
                            ),
                          ),
                        );
                      }
                    },
                    child: Text(
                      positionStep < coordinatesList.length - 1
                          ? "Move Simulation to Next Node"
                          : "Confirm Delivery Handover",
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
