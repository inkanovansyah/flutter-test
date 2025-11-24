import 'package:apps/home/presentation/controllers/list_bloc/list_product_bloc.dart';
import 'package:apps/home/presentation/controllers/list_bloc/list_product_event.dart';
import 'package:apps/home/presentation/controllers/list_bloc/list_product_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class ViewHome extends StatefulWidget {
  const ViewHome({super.key});

  @override
  State<ViewHome> createState() => _ViewHomeState();
}

class _ViewHomeState extends State<ViewHome> {
  bool showBalance = false;
  bool isGrid = false;

  @override
  void initState() {
    super.initState();
    context.read<ListProductBloc>().add(GetAllProductsEvent());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xff1A1F27),
      body: SafeArea(
        child: Container(
          width: double.infinity,
          height: double.infinity,
          color: const Color(0xFF0C1118),
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 5),

                _buildHeader(),
                const SizedBox(height: 10),

                _buildCardSaldo(),
                const SizedBox(height: 22),

                _buildChipMenu(),
                const SizedBox(height: 28),

                // ========== TITLE + BUTTON SWITCH ==========
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      "Produk untuk kamu",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Row(
                      children: [
                        IconButton(
                          onPressed: () => setState(() => isGrid = false),
                          icon: Icon(
                            Icons.list,
                            color: isGrid ? Colors.white54 : Colors.yellow,
                          ),
                        ),
                        IconButton(
                          onPressed: () => setState(() => isGrid = true),
                          icon: Icon(
                            Icons.grid_view_rounded,
                            color: isGrid ? Colors.yellow : Colors.white54,
                          ),
                        ),
                      ],
                    )
                  ],
                ),

                const SizedBox(height: 16),

                // ========== LIST PRODUCT ==========
                BlocBuilder<ListProductBloc, ListProductState>(
                  builder: (context, state) {
                    if (state is ListProductLoading) {
                      return const Center(
                        child: CircularProgressIndicator(
                          color: Color(0xFFFFD300),
                        ),
                      );
                    }

                    if (state is ListProductError) {
                      return Text(
                        state.message,
                        style: const TextStyle(color: Colors.red),
                      );
                    }

                    if (state is ListProductLoaded) {
                      final products = state.products;

                      if (isGrid) {
                        return _buildGrid(products);
                      } else {
                        return _buildList(products);
                      }
                    }

                    return const SizedBox.shrink();
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // =========================================================
  // HEADER
  // =========================================================
  Widget _buildHeader() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Center(
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
            decoration: BoxDecoration(
              color: const Color(0x8A303030),
              borderRadius: BorderRadius.circular(30),
            ),
            child: const Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.shield, color: Colors.white, size: 16),
                SizedBox(width: 6),
                Text(
                  "100% | Perlindungan Kuat",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            const CircleAvatar(
              radius: 22,
              backgroundColor: Colors.white24,
              child: Text(
                "IN",
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const SizedBox(width: 12),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                Text(
                  "Good Morning",
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: 13,
                  ),
                ),
                Text(
                  "Inka Novansyah",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 13,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ],
        ),
      ],
    );
  }

  // =========================================================
  // CARD SALDO
  // =========================================================
  Widget _buildCardSaldo() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xff1A1F27),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: const Color(0xFF484C51),
          width: 1.3,
        ),
        gradient: const LinearGradient(
          colors: [Color(0xff1f242d), Color(0xff171b22)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: const [
              Text(
                "VISA",
                style: TextStyle(
                  color: Colors.white70,
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
              Text(
                "mandiri",
                style: TextStyle(
                  color: Color(0xFFFFD300),
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          const Text(
            "Saldo by Mandiri Platinum",
            style: TextStyle(
              color: Colors.white60,
              fontSize: 13,
            ),
          ),
          const SizedBox(height: 6),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                showBalance ? "Rp 5.000.000" : "Rp 5xx.00",
                style: const TextStyle(
                  color: Color(0xFFFFD300),
                  fontSize: 28,
                  fontWeight: FontWeight.w800,
                ),
              ),
              GestureDetector(
                onTap: () => setState(() => showBalance = !showBalance),
                child: Text(
                  showBalance ? "Hide" : "Show",
                  style: const TextStyle(
                    color: Colors.white70,
                    fontSize: 14,
                  ),
                ),
              )
            ],
          ),
          const SizedBox(height: 6),
          const Text(
            "Exp. 05/25",
            style: TextStyle(color: Colors.white54, fontSize: 12),
          ),
        ],
      ),
    );
  }

  // =========================================================
  // CHIP MENU
  // =========================================================
  Widget _buildChipMenu() {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      physics: const BouncingScrollPhysics(),
      child: Row(
        children: [
          chipMenu("Transfer", "PLN Rumah ku"),
          const SizedBox(width: 12),
          chipMenu("Top Up", "Game Nih"),
          const SizedBox(width: 12),
          chipMenu("Top Up", "Netflix Lagi"),
          const SizedBox(width: 12),
          chipMenu("Bayar", "BPJS / PDAM"),
        ],
      ),
    );
  }

  Widget chipMenu(String title, String subtitle) {
    return Container(
      width: 130,
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: const Color(0xff1B2028),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: const Color(0xFF484C51),
          width: 1.2,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              color: Color(0xFFFFD300),
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 18),
          Text(
            subtitle,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }

  // =========================================================
  // LIST MODE
  // =========================================================
  Widget _buildList(List products) {
    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: products.length,
      itemBuilder: (context, index) {
        final p = products[index];

        return GestureDetector(
          onTap: () => context.go('/productDetail/${p.id}'),
          child: Container(
            margin: const EdgeInsets.only(bottom: 12),
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: const Color(0xff1B2028),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              children: [
                Image.network(
                  p.image,
                  height: 60,
                  width: 60,
                  fit: BoxFit.cover,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    p.title,
                    style: const TextStyle(color: Colors.white),
                  ),
                ),
                Text(
                  "Rp ${p.price}",
                  style: const TextStyle(
                    color: Color(0xFFFFD300),
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  // =========================================================
  // GRID MODE
  // =========================================================
  Widget _buildGrid(List products) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: products.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 12,
        crossAxisSpacing: 12,
        childAspectRatio: 0.78,
      ),
      itemBuilder: (context, index) {
        final p = products[index];

        return GestureDetector(
          onTap: () => context.go('/productDetail/${p.id}'),
          child: Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: const Color(0xff1B2028),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Image.network(
                  p.image,
                  height: 90,
                  width: double.infinity,
                  fit: BoxFit.contain,
                ),
                const SizedBox(height: 10),
                Text(
                  p.title,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(color: Colors.white),
                ),
                const Spacer(),
                Text(
                  "Rp ${p.price}",
                  style: const TextStyle(
                    color: Color(0xFFFFD300),
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
