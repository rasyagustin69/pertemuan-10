import 'package:flutter/material.dart';
import '../models/product_item.dart';
import '../services/api_service.dart';
import '../widgets/dashboard_header.dart';
import '../widgets/metric_card.dart';
import '../widgets/product_grid.dart';
import '../widgets/sales_list_item.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {

  late Future<List<ProductItem>> productsFuture;

  @override
  void initState() {
    super.initState();
    productsFuture = ApiService().fetchProducts();
  }

  void refreshData() {
    setState(() {
      productsFuture = ApiService().fetchProducts();
    });
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      body: SafeArea(
        child: FutureBuilder<List<ProductItem>>(
          future: productsFuture,

          builder: (context, snapshot) {

            // Loading State
            if (snapshot.connectionState ==
                ConnectionState.waiting) {

              return const Center(
                child: CircularProgressIndicator(),
              );
            }

            // Error State
            if (snapshot.hasError) {

              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [

                    Text(snapshot.error.toString()),

                    ElevatedButton(
                      onPressed: refreshData,
                      child: const Text("Muat Ulang"),
                    )
                  ],
                ),
              );
            }

            final products = snapshot.data!;

            final totalSold = products.fold(
                0, (sum, item) => sum + item.sold);

            final avgPrice =
                products.fold(
                    0,
                        (sum, item) => sum + item.price) /
                    products.length;

            final trendUp =
                products.where((e) => e.trend == 'up').length;

            final trendDown =
                products.where((e) => e.trend == 'down').length;

            return RefreshIndicator(
              onRefresh: () async => refreshData(),

              child: LayoutBuilder(
                builder: (context, constraints) {

                  bool tablet = constraints.maxWidth >= 600;

                  return SingleChildScrollView(
                    physics:
                    const AlwaysScrollableScrollPhysics(),

                    child: Padding(
                      padding: const EdgeInsets.all(16),

                      child: Column(
                        children: [

                          DashboardHeader(
                            onRefresh: refreshData,
                          ),

                          const SizedBox(height: 20),

                          Wrap(
                            spacing: 12,
                            runSpacing: 12,

                            children: [

                              MetricCard(
                                title: "Total Produk",
                                value:
                                "${products.length}",
                              ),

                              MetricCard(
                                title: "Rata-rata Harga",
                                value:
                                "Rp ${avgPrice.toStringAsFixed(0)}",
                              ),

                              MetricCard(
                                title: "Total Terjual",
                                value: "$totalSold",
                              ),

                              MetricCard(
                                title: "Trend Naik",
                                value: "$trendUp",
                              ),

                              MetricCard(
                                title: "Trend Turun",
                                value: "$trendDown",
                              ),
                            ],
                          ),

                          const SizedBox(height: 20),

                          ProductGrid(
                            products: products,
                            isTablet: tablet,
                          ),

                          const SizedBox(height: 20),

                          ListView.builder(
                            shrinkWrap: true,
                            physics:
                            const NeverScrollableScrollPhysics(),
                            itemCount: products.length,
                            itemBuilder: (context, index) {

                              return SalesListItem(
                                  product: products[index]);
                            },
                          )
                        ],
                      ),
                    ),
                  );
                },
              ),
            );
          },
        ),
      ),
    );
  }
}