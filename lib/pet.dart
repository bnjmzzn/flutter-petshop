// lib/pet.dart

class Pet {
    String name;
    String description;
    String imagePath;
    bool isInCart;

    Pet({
        required this.name,
        required this.description,
        required this.imagePath,
        this.isInCart = false,
    });
}

List<Pet> petList = [
    Pet(
        name: "Meowcat",
        description: "Cute and adorable, please adopt.",
        imagePath: "assets/images/pet1.png",
    ),
    Pet(
        name: "Whiskers",
        description: "Overworked CEO cat. He is productive, just tired. Trust me.",
        imagePath: "assets/images/pet2.png",
    ),
    Pet(
        name: "Meowlie",
        description: "The rarest species, the meowcat.",
        imagePath: "assets/images/pet3.png",
    ),
    Pet(
        name: "Three Musketeers",
        description: "Three cats in one. The catch is they only dance all day.",
        imagePath: "assets/images/pet4.png",
    ),
    Pet(
        name: "These 2 Cats",
        description: "I found them doing a ritual the other day. At least two cats is better than one",
        imagePath: "assets/images/pet5.png",
    ),
];
