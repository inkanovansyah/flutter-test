import 'package:apps/home/presentation/controllers/detail_bloc/detail_product_bloc.dart';
import 'package:apps/home/presentation/controllers/detail_bloc/detail_product_event.dart';
import 'package:apps/home/presentation/controllers/detail_bloc/detail_product_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomeDetailsView extends StatefulWidget {
  final int id;

  const HomeDetailsView({super.key, required this.id});

  @override
  State<HomeDetailsView> createState() => _HomeDetailsViewState();
}

class _HomeDetailsViewState extends State<HomeDetailsView> {
  @override
  void initState() {
    super.initState();

    // panggil Bloc untuk load data
    context.read<DetailProductBloc>().add(GetDetailProductEvent(widget.id));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xff1B2028),
      appBar: AppBar(
        title:
            const Text("Detail Produk", style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: BlocBuilder<DetailProductBloc, DetailProductState>(
        builder: (context, state) {
          if (state is DetailProductLoading) {
            return const Center(
              child: CircularProgressIndicator(color: Color(0xFFFFD300)),
            );
          }

          if (state is DetailProductError) {
            return Center(
              child: Text(
                state.message,
                style: const TextStyle(color: Colors.red),
              ),
            );
          }

          if (state is DetailProductLoaded) {
            final p = state.product;

            return SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // IMAGE
                  Center(
                    child: Container(
                      decoration: BoxDecoration(
                        color: const Color(0xff2A2F36),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      padding: const EdgeInsets.all(16),
                      child: Image.network(
                        p.image,
                        height: 200,
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),

                  // TITLE
                  Text(
                    p.title,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),

                  // CATEGORY
                  Text(
                    p.category.toUpperCase(),
                    style: const TextStyle(
                      color: Color(0xFFFFD300),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 16),

                  // PRICE
                  Text(
                    "Rp ${p.price}",
                    style: const TextStyle(
                      color: Color(0xFFFFD300),
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 20),

                  const Divider(color: Colors.white24),
                  const SizedBox(height: 20),

                  // DESCRIPTION
                  const Text(
                    "Deskripsi Produk",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 10),

                  Text(
                    p.description,
                    style: const TextStyle(
                      color: Colors.white70,
                      fontSize: 16,
                      height: 1.5,
                    ),
                  ),
                  const SizedBox(height: 40),

                  // BUTTON
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFFFFD300),
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      onPressed: () {},
                      child: const Text(
                        "Beli Sekarang",
                        style: TextStyle(
                          color: Colors.black,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  )
                ],
              ),
            );
          }

          return const SizedBox.shrink();
        },
      ),
    );
  }
}
