class Meal {
  final String id;
  final String name;
  final String description;
  final double price;
  final String imageUrl;
  final String category;
  final String restaurantId;
  final String restaurantName;
  final bool isAvailable;

  Meal({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.imageUrl,
    required this.category,
    required this.restaurantId,
    required this.restaurantName,
    this.isAvailable = true,
  });
}

// Données de démonstration
final List<Meal> demoMeals = [
  Meal(
    id: '1',
    name: 'Burger Classique',
    description: 'Pain brioche, steak haché, cheddar, sauce maison',
    price: 2500, // Prix en F CFA
    imageUrl: 'https://images.unsplash.com/photo-1568901346375-23c9450c58cd?w=400',
    category: 'Burgers',
    restaurantId: '1',
    restaurantName: 'Le Gourmet',
  ),
  Meal(
    id: '2',
    name: 'Pizza Margherita',
    description: 'Tomate, mozzarella, basilic frais',
    price: 3500, // Prix en F CFA
    imageUrl: 'https://images.unsplash.com/photo-1574071318508-1cdbab80d002?w=400',
    category: 'Pizzas',
    restaurantId: '2',
    restaurantName: 'Pizza Palace',
  ),
  Meal(
    id: '3',
    name: 'Tacos Poulet',
    description: 'Poulet grillé, sauce fromagère, légumes frais',
    price: 2000, // Prix en F CFA
    imageUrl: 'https://images.unsplash.com/photo-1551504734-5ee1c4a1479b?w=400',
    category: 'Tacos',
    restaurantId: '3',
    restaurantName: 'Tacos King',
  ),
  Meal(
    id: '4',
    name: 'Sushi Mix',
    description: '12 pièces variées de sushi et maki',
    price: 5000, // Prix en F CFA
    imageUrl: 'https://images.unsplash.com/photo-1579584425555-c3ce17fd4351?w=400',
    category: 'Sushi',
    restaurantId: '4',
    restaurantName: 'Sushi Bar',
  ),
  Meal(
    id: '5',
    name: 'Pasta Carbonara',
    description: 'Pâtes fraîches, lardons, crème, parmesan',
    price: 3000, // Prix en F CFA
    imageUrl: 'https://images.unsplash.com/photo-1612874742237-6526221588e3?w=400',
    category: 'Pâtes',
    restaurantId: '5',
    restaurantName: 'Pasta House',
  ),
  Meal(
    id: '6',
    name: 'Salade César',
    description: 'Laitue, poulet grillé, croûtons, sauce césar',
    price: 1800, // Prix en F CFA
    imageUrl: 'https://images.unsplash.com/photo-1546793665-c74683f339c1?w=400',
    category: 'Salades',
    restaurantId: '1',
    restaurantName: 'Le Gourmet',
  ),
  Meal(
    id: '7',
    name: 'Couscous Royal',
    description: 'Semoule, légumes, viandes variées, bouillon',
    price: 4500, // Prix en F CFA
    imageUrl: 'https://images.unsplash.com/photo-1626200419199-391ae4be7a41?w=400',
    category: 'Plats traditionnels',
    restaurantId: '6',
    restaurantName: 'Chez Fatima',
  ),
  Meal(
    id: '8',
    name: 'Wrap Végétarien',
    description: 'Légumes grillés, houmous, avocat',
    price: 1500, // Prix en F CFA
    imageUrl: 'https://images.unsplash.com/photo-1626700051175-6818013e1d4f?w=400',
    category: 'Wraps',
    restaurantId: '7',
    restaurantName: 'Green Corner',
  ),
];

// Catégories
final List<String> mealCategories = [
  'Tous',
  'Burgers',
  'Pizzas',
  'Tacos',
  'Sushi',
  'Pâtes',
  'Salades',
  'Plats traditionnels',
  'Wraps',
];