import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:interview_task/controllers/cart_provider.dart';
import 'package:interview_task/controllers/menu_provider.dart';
import 'package:interview_task/controllers/user_provider.dart';
import 'package:interview_task/models/itemss.dart';
import 'package:interview_task/views/order_summary_screen.dart';
import 'package:interview_task/views/signIn_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen>
    with SingleTickerProviderStateMixin {
  TabController? _tabController;

  @override
  void initState() {
    super.initState();
    final menuProvider = Provider.of<MenuProvider>(context, listen: false);
    final userProvider = Provider.of<UserProvider>(context, listen: false);

    // Load menu if not already loaded
    if (menuProvider.menuResponse == null) {
      menuProvider.loadMenu();
    }

    // Get current user
    userProvider.getCurrentUser();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final menuProvider = Provider.of<MenuProvider>(context, listen: false);

    // Initialize tab controller when menu is loaded
    if (menuProvider.menuResponse != null &&
        menuProvider.menuResponse!.categories.isNotEmpty &&
        _tabController == null) {
      _tabController = TabController(
        length: menuProvider.menuResponse!.categories.length,
        vsync: this,
      );
    }
  }

  Future<void> _handleLogout(BuildContext context) async {
    final userProvider = Provider.of<UserProvider>(context, listen: false);

    final confirm = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Logout"),
        content: const Text("Are you sure you want to logout?"),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text("Cancel"),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(context, true),
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            child: const Text("Logout", style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );

    if (confirm == true) {
      await userProvider.signOut();
      if (mounted) {
        Navigator.pushAndRemoveUntil(
          context,
          MaterialPageRoute(builder: (_) => const AuthScreen()),
          (route) => false,
        );
      }
    }
  }

  Widget _buildDrawer(BuildContext context) {
    return Consumer<UserProvider>(
      builder: (context, userProvider, _) {
        return Drawer(
          child: Column(
            children: [
              // Green header with user info
              Container(
                width: double.infinity,
                padding: const EdgeInsets.only(
                  top: 60,
                  bottom: 20,
                  left: 20,
                  right: 20,
                ),
                decoration: const BoxDecoration(color: Colors.green),
                child: Column(
                  children: [
                    // Profile picture
                    CircleAvatar(
                      radius: 50,
                      backgroundImage: userProvider.userPhotoUrl != null
                          ? NetworkImage(userProvider.userPhotoUrl!)
                          : null,
                      backgroundColor: Colors.white,
                      child: userProvider.userPhotoUrl == null
                          ? const Icon(
                              Icons.person,
                              size: 50,
                              color: Colors.green,
                            )
                          : null,
                    ),
                    const SizedBox(height: 16),
                    // User name
                    Text(
                      userProvider.userName ?? "User",
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                      ),
                    ),
                    const SizedBox(height: 8),
                    // User ID
                    Text(
                      "ID : ${userProvider.userId ?? "N/A"}",
                      style: const TextStyle(
                        fontSize: 16,
                        color: Colors.black87,
                      ),
                    ),
                  ],
                ),
              ),
              // Menu items
              Expanded(
                child: ListView(
                  padding: EdgeInsets.zero,
                  children: [
                    ListTile(
                      leading: const Icon(Icons.logout, color: Colors.grey),
                      title: const Text(
                        "Log out",
                        style: TextStyle(color: Colors.grey),
                      ),
                      onTap: () => _handleLogout(context),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  void dispose() {
    _tabController?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<MenuProvider>(
      builder: (context, menuProvider, _) {
        if (menuProvider.isLoading) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }

        if (menuProvider.menuResponse == null ||
            menuProvider.menuResponse!.categories.isEmpty) {
          return Scaffold(
            body: Center(
              child: Text(menuProvider.error ?? "Failed to load menu"),
            ),
          );
        }

        // Initialize tab controller if needed
        if (_tabController == null &&
            menuProvider.menuResponse!.categories.isNotEmpty) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (mounted) {
              setState(() {
                _tabController = TabController(
                  length: menuProvider.menuResponse!.categories.length,
                  vsync: this,
                );
              });
            }
          });
        }

        return Consumer<CartProvider>(
          builder: (context, cartProvider, _) {
            return Scaffold(
              drawer: _buildDrawer(context),
              appBar: AppBar(
                backgroundColor: Colors.white,
                elevation: 0,
                leading: Builder(
                  builder: (BuildContext context) {
                    return IconButton(
                      icon: const Icon(Icons.menu, color: Colors.black),
                      onPressed: () => Scaffold.of(context).openDrawer(),
                    );
                  },
                ),
                actions: [
                  GestureDetector(
                    onTap: () {
                      if (cartProvider.totalCartItems > 0) {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => OrderSummaryScreen(
                              menuResponse: menuProvider.menuResponse!,
                            ),
                          ),
                        );
                      } else {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text("Cart is empty"),
                            duration: Duration(seconds: 1),
                          ),
                        );
                      }
                    },
                    child: Stack(
                      children: [
                        const Padding(
                          padding: EdgeInsets.all(10),
                          child: Icon(Icons.shopping_cart, color: Colors.black),
                        ),
                        if (cartProvider.totalCartItems > 0)
                          Positioned(
                            right: 8,
                            top: 8,
                            child: Container(
                              padding: const EdgeInsets.all(4),
                              decoration: const BoxDecoration(
                                color: Colors.red,
                                shape: BoxShape.circle,
                              ),
                              constraints: const BoxConstraints(
                                minWidth: 16,
                                minHeight: 16,
                              ),
                              child: Text(
                                '${cartProvider.totalCartItems}',
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 10,
                                ),
                                textAlign: TextAlign.center,
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
                ],
                bottom: _tabController != null
                    ? TabBar(
                        controller: _tabController,
                        isScrollable: true,
                        labelColor: Colors.red,
                        unselectedLabelColor: Colors.black,
                        indicatorColor: Colors.red,
                        tabs: menuProvider.menuResponse!.categories.map((
                          category,
                        ) {
                          return Tab(text: category.name);
                        }).toList(),
                      )
                    : null,
              ),
              body: _tabController != null
                  ? TabBarView(
                      controller: _tabController,
                      children: menuProvider.menuResponse!.categories.map((
                        category,
                      ) {
                        return CategoryDishesView(category: category);
                      }).toList(),
                    )
                  : const Center(child: Text("Loading...")),
              floatingActionButton: cartProvider.totalPendingItems > 0
                  ? FloatingActionButton.extended(
                      onPressed: () {
                        cartProvider.addPendingItemsToCart();
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Row(
                              children: [
                                Icon(Icons.check_circle, color: Colors.white),
                                SizedBox(width: 8),
                                Text("Items added to cart"),
                              ],
                            ),
                            backgroundColor: Colors.green,
                            duration: Duration(seconds: 2),
                            behavior: SnackBarBehavior.floating,
                          ),
                        );
                      },
                      backgroundColor: Colors.green,
                      icon: const Icon(
                        Icons.shopping_cart,
                        color: Colors.white,
                      ),
                      label: Text(
                        "Add to Cart (${cartProvider.totalPendingItems})",
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    )
                  : null,
            );
          },
        );
      },
    );
  }
}

class CategoryDishesView extends StatelessWidget {
  final Category category;

  const CategoryDishesView({super.key, required this.category});

  @override
  Widget build(BuildContext context) {
    if (category.dishes.isEmpty) {
      return const Center(child: Text("No dishes available"));
    }

    return Consumer<CartProvider>(
      builder: (context, cartProvider, _) {
        return ListView.separated(
          padding: const EdgeInsets.symmetric(vertical: 8),
          itemCount: category.dishes.length,
          separatorBuilder: (context, index) => const Divider(height: 1),
          itemBuilder: (context, index) {
            final dish = category.dishes[index];
            return DishItemWidget(
              dish: dish,
              cartQuantity: cartProvider.getCartQuantity(dish.id),
              pendingQuantity: cartProvider.getPendingQuantity(dish.id),
            );
          },
        );
      },
    );
  }
}

class DishItemWidget extends StatelessWidget {
  final Dish dish;
  final int cartQuantity;
  final int pendingQuantity;

  const DishItemWidget({
    super.key,
    required this.dish,
    required this.cartQuantity,
    required this.pendingQuantity,
  });

  @override
  Widget build(BuildContext context) {
    final cartProvider = Provider.of<CartProvider>(context);
    final totalQuantity = cartQuantity + pendingQuantity;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Veg/Non-veg indicator
          Container(
            width: 12,
            height: 12,
            margin: const EdgeInsets.only(top: 4, right: 8),
            decoration: BoxDecoration(
              color: dish.isVeg ? Colors.green : Colors.red,
              shape: BoxShape.circle,
            ),
          ),
          // Dish details
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Dish name
                Text(
                  dish.name,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 4),
                // Price
                Text(
                  "${dish.currency} ${dish.price}",
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 2),
                // Calories
                Text(
                  "${dish.calories} calories",
                  style: const TextStyle(fontSize: 12, color: Colors.grey),
                ),
                const SizedBox(height: 4),
                // Description
                Text(
                  dish.description,
                  style: const TextStyle(fontSize: 13, color: Colors.grey),
                ),
                const SizedBox(height: 8),
                // Quantity selector
                Container(
                  decoration: BoxDecoration(
                    color: Colors.green,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        icon: const Icon(
                          Icons.remove,
                          color: Colors.white,
                          size: 18,
                        ),
                        onPressed: totalQuantity > 0
                            ? () {
                                if (pendingQuantity > 0) {
                                  cartProvider.updatePendingQuantity(
                                    dish.id,
                                    -1,
                                  );
                                } else {
                                  cartProvider.updateQuantity(dish.id, -1);
                                }
                              }
                            : null,
                        padding: EdgeInsets.zero,
                        constraints: const BoxConstraints(
                          minWidth: 32,
                          minHeight: 32,
                        ),
                      ),
                      Text(
                        '$totalQuantity',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      IconButton(
                        icon: const Icon(
                          Icons.add,
                          color: Colors.white,
                          size: 18,
                        ),
                        onPressed: () {
                          cartProvider.updatePendingQuantity(dish.id, 1);
                        },
                        padding: EdgeInsets.zero,
                        constraints: const BoxConstraints(
                          minWidth: 32,
                          minHeight: 32,
                        ),
                      ),
                    ],
                  ),
                ),
                // Customizations Available
                if (dish.customizationsAvailable) ...[
                  const SizedBox(height: 4),
                  const Text(
                    "Customizations Available",
                    style: TextStyle(fontSize: 12, color: Colors.red),
                  ),
                ],
              ],
            ),
          ),
          // Dish image
          const SizedBox(width: 12),
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: Image.network(
              dish.imageUrl,
              width: 80,
              height: 80,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  width: 80,
                  height: 80,
                  color: Colors.grey[300],
                  child: const Icon(Icons.image_not_supported),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
