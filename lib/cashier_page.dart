import 'package:flutter/material.dart';

class CashierPage extends StatefulWidget {
  const CashierPage({super.key});

  @override
  State<CashierPage> createState() => _CashierPageState();
}

class _CashierPageState extends State<CashierPage> {
  List<Map<String, dynamic>> products = [
    {
      "image": "assets/images/mieepep.png",
      "name": "Mie ayam geprek",
      "category": "Makanan",
      "price": 15000,
      "stock": 35,
      "quantity": 0,
    },
    {
      "image": "assets/images/kecapasin.png",
      "name": "Kecap manis",
      "category": "Perasa",
      "price": 21000,
      "stock": 20,
      "quantity": 0,
    },
    {
      "image": "assets/images/retri.png",
      "name": "sabun wangi",
      "category": "Kebutuhan",
      "price": "21000",
      "stock": 40,
      "quantity": 0,
    },
    {
      "image": "assets/images/dmepep.png",
      "name": "Diamond Epep 1000",
      "category": "Kebutuhan",
      "price": 300000,
      "stock": 56,
      "quantity": 0,
    },
    {
      "image": "assets/images/mieepep.png",
      "name": "Mie Booyah",
      "category": "Makanan",
      "price": 15000,
      "stock": 35,
      "quantity": 0,
    },
    {
      "image": "assets/images/kecapasin.png",
      "name": "Kecap Asin",
      "category": "Perasa",
      "price": 21000,
      "stock": 20,
      "quantity": 0,
    },
    {
      "image": "assets/images/retri.png",
      "name": "Retri Sabun",
      "category": "Kebutuhan",
      "price": 21000,
      "stock": 40,
      "quantity": 0,
    },
    {
      "image": "assets/images/dmepep.png",
      "name": "Diamond Epep 1000",
      "category": "Kebutuhan",
      "price": 300000,
      "stock": 56,
      "quantity": 0,
    },
  ];

  // ## HITUNG MENGHITUNG

  // void _calculateTotal() {
    int _totalItem = 0;
    int _totalHarga = 0;

  //   for (var product in products) {
  //     int qty = product['quantity'];
  //     int price = product['price'];

  //     totalItem += qty;
  //     totalHarga += qty * price;
  //   }

  //   setState(() {
  //     _totalItem = totalItem;
  //     _totalHarga = totalHarga;
  //   });
  // }

  final TextEditingController searchController =
      TextEditingController(); // tambahkan ini
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 60, left: 20, right: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      "Cashier App",
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.w300,
                      ),
                    ),
                    const Text(
                      "Semoga harimu menyenangkan : )",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(height: 20),
                    TextFormField(
                      controller: searchController,
                      decoration: InputDecoration(
                        hintText: 'Cari Produk...',
                        hintStyle: TextStyle(color: Colors.grey[400]),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 18),
                Expanded(
                  child: ListView.separated(
                    separatorBuilder: (context, index) {
                      return const SizedBox(height: 15);
                    },
                    itemCount: 10,
                    itemBuilder: (context, index) {
                      return Container(
                        height: 100,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(8.0),
                          color: Colors.grey[300],
                        ),
                        child: Row(
                          children: [
                            Container(
                              height: 100,
                              width: 100,
                              decoration: BoxDecoration(
                                borderRadius: const BorderRadius.only(
                                  topLeft: Radius.circular(8.0),
                                  bottomLeft: Radius.circular(8.0),
                                ),
                                color: Colors.grey[400],
                                image: DecorationImage(
                                  image: AssetImage(
                                    products[index]['image'] as String,
                                  ),
                                  fit: BoxFit.cover,
                                ),
                              ),
                            ),
                            const SizedBox(width: 10),

                            Padding(
                              padding: EdgeInsets.symmetric(vertical: 10),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        "${products[index]['name']}",
                                        style: TextStyle(
                                          fontSize: 16,
                                          fontWeight: FontWeight.w400,
                                        ),
                                      ),
                                      Text(
                                        "${products[index]['category']}",
                                        style: TextStyle(
                                          fontSize: 12,
                                          fontWeight: FontWeight.w300,
                                        ),
                                      ),
                                      Text(
                                        "Stok : ${products[index]['stock']}",
                                        style: TextStyle(
                                          fontSize: 10,
                                          fontWeight: FontWeight.w300,
                                        ),
                                      ),
                                    ],
                                  ),
                                  Text(
                                    "Rp. ${products[index]['price']}",
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 16,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const Spacer(),
                            Padding(
                              padding: const EdgeInsets.only(right: 10),
                              child: Row(
                                children: [
                                  IconButton(
                                    icon: const Icon(
                                      Icons.remove,
                                      color: Colors.red,
                                    ),
                                    onPressed: () {
                                      setState(() {
                                        if (products[index]['quantity'] > 0) {
                                          products[index]['quantity']--;
                                        }
                                      });
                                    },
                                  ),

                                  Text(
                                    "${products[index]['quantity']}",
                                    style: const TextStyle(fontSize: 16),
                                  ),

                                  IconButton(
                                    icon: const Icon(
                                      Icons.add_circle,
                                      color: Colors.green,
                                    ),
                                    onPressed: () {
                                      setState(() {
                                        if (products[index]['quantity'] <
                                            products[index]['stock ']) {
                                          products[index]['quantity']++;
                                        }
                                      });
                                    },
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
            ),
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: InkWell(
              child: Container(
                margin: const EdgeInsets.all(20),
                height: 55,
                width: double.infinity,
                decoration: const BoxDecoration(
                  color: Colors.black,
                  borderRadius: BorderRadius.all(Radius.circular(20)),
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Total ($_totalItem item) = Rp. $_totalHarga",
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w400,
                          color: Colors.white,
                        ),
                      ),
                      const Icon(
                        Icons.shopping_cart_outlined,
                        color: Colors.white,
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
}