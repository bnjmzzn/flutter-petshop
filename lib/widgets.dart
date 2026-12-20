// lib/widgets.dart

import "package:flutter/material.dart";
import "pet.dart";

// DIALOGS

Future<void> showMessageDialog(BuildContext context, String message) {
    return showDialog(
        context: context,
        builder: (dialogContext) {
            return AlertDialog(
                title: const Text("Pet Adoption"),
                content: Text(message),
                actions: [
                    TextButton(
                        onPressed: () {
                            Navigator.pop(dialogContext);
                        },
                        child: const Text("OK"),
                    ),
                ],
            );
        },
    );
}

Future<bool> showConfirmDialog(BuildContext context, String message) async {
    final result = await showDialog<bool>(
        context: context,
        builder: (dialogContext) {
            return AlertDialog(
                title: const Text("Are you sure?"),
                content: Text(message),
                actions: [
                    TextButton(
                        onPressed: () {
                            Navigator.pop(dialogContext, false);
                        },
                        child: const Text("Cancel"),
                    ),
                    TextButton(
                        onPressed: () {
                            Navigator.pop(dialogContext, true);
                        },
                        child: const Text("Remove"),
                    ),
                ],
            );
        },
    );
    if (result == true) {
        return true;
    }
    return false;
}

// COMPONENTS

class PetCard extends StatelessWidget {
    final Pet pet;
    final String buttonLabel;
    final VoidCallback? onPressed;

    const PetCard({
        super.key,
        required this.pet,
        required this.buttonLabel,
        required this.onPressed,
    });

        @override
    Widget build(BuildContext context) {
        return Card(
            child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                        AspectRatio(
                            aspectRatio: 1,
                            child: Image.asset(
                                pet.imagePath,
                                fit: BoxFit.cover,
                                errorBuilder: (context, error, stackTrace) {
                                    return const Center(
                                        child: Icon(Icons.pets, size: 64),
                                    );
                                },
                            ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                            pet.name,
                            style: Theme.of(context).textTheme.titleLarge,
                            textAlign: TextAlign.center,
                        ),
                        Text(
                            pet.description,
                            textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 8),
                        ElevatedButton(
                            onPressed: onPressed,
                            child: Text(buttonLabel),
                        ),
                    ],
                ),
            ),
        );
    }
}

class EmptyMessage extends StatelessWidget {
    final String message;

    const EmptyMessage({super.key, required this.message});

    @override
    Widget build(BuildContext context) {
        return Center(
            child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                    const Icon(Icons.shopping_cart_outlined, size: 64),
                    const SizedBox(height: 8),
                    Text(message),
                ],
            ),
        );
    }
}

// CONTAINERS

class PetList extends StatelessWidget {
    final List<Pet> pets;
    final bool isCartView;
    final void Function(Pet) onAdd;
    final void Function(Pet) onRemove;

    const PetList({
        super.key,
        required this.pets,
        required this.isCartView,
        required this.onAdd,
        required this.onRemove,
    });

    Widget buildCard(Pet pet) {
        if (isCartView) {
            return PetCard(
                pet: pet,
                buttonLabel: "Remove",
                onPressed: () {
                    onRemove(pet);
                },
            );
        }
        if (pet.isInCart) {
            return PetCard(
                pet: pet,
                buttonLabel: "In Cart",
                onPressed: null,
            );
        }
        return PetCard(
            pet: pet,
            buttonLabel: "Add to Cart",
            onPressed: () {
                onAdd(pet);
            },
        );
    }

    @override
    Widget build(BuildContext context) {
        List<Widget> cards = [];
        for (final pet in pets) {
            cards.add(buildCard(pet));
        }

        return SingleChildScrollView(
            padding: const EdgeInsets.all(8),
            child: Center(
                child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 400),
                    child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: cards,
                    ),
                ),
            ),
        );
    }
}

// PAGE

class HomeScreen extends StatefulWidget {
    const HomeScreen({super.key});

    @override
    State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
    List<Pet> pets = petList;
    int currentIndex = 0;

    void switchTab(int index) {
        setState(() {
            currentIndex = index;
        });
    }

    void addToCart(Pet pet) {
        setState(() {
            pet.isInCart = true;
        });
        showMessageDialog(context, "${pet.name} was added to your cart");
    }

    Future<void> removeFromCart(Pet pet) async {
        final confirmed = await showConfirmDialog(
            context,
            "Remove ${pet.name} from your cart?",
        );
        if (!confirmed) {
            return;
        }
        if (!mounted) {
            return;
        }
        setState(() {
            pet.isInCart = false;
        });
        showMessageDialog(context, "${pet.name} was removed from your cart");
    }

    Widget buildTabButton(String label, int index) {
        if (currentIndex == index) {
            return ElevatedButton(
                onPressed: () {
                    switchTab(index);
                },
                child: Text(label),
            );
        }
        return TextButton(
            onPressed: () {
                switchTab(index);
            },
            child: Text(label),
        );
    }

    Widget buildBody(List<Pet> cartPets) {
        if (currentIndex == 0) {
            return PetList(
                pets: pets,
                isCartView: false,
                onAdd: addToCart,
                onRemove: removeFromCart,
            );
        }
        if (cartPets.isEmpty) {
            return const EmptyMessage(message: "Your cart is empty");
        }
        return PetList(
            pets: cartPets,
            isCartView: true,
            onAdd: addToCart,
            onRemove: removeFromCart,
        );
    }

    @override
    Widget build(BuildContext context) {
        List<Pet> cartPets = [];
        for (final pet in pets) {
            if (pet.isInCart) {
                cartPets.add(pet);
            }
        }

        return Scaffold(
            appBar: AppBar(title: const Text("Pet Adoption")),
            body: Column(
                children: [
                    Padding(
                        padding: const EdgeInsets.all(8),
                        child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                                buildTabButton("Pets", 0),
                                const SizedBox(width: 16),
                                buildTabButton("Cart (${cartPets.length})", 1),
                            ],
                        ),
                    ),
                    Expanded(child: buildBody(cartPets)),
                ],
            ),
        );
    }
}