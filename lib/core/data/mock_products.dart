import '../models/product.dart';

/// Sélection affichée sur l'accueil.
const List<String> mockFeaturedProductIds = <String>[
  'cappuccino',
  'muffin-chocolat',
  'club-sandwich',
  'cheesecake-framboise',
];

/// Carte mock de Brew & Bliss : 20 produits répartis dans 5 catégories.
const List<Product> mockProducts = <Product>[
  // --- Cafés ---
  Product(
    id: 'espresso',
    name: 'Espresso',
    description: 'Court, intense et torréfié.',
    price: 1500,
    rating: 4.8,
    reviewCount: 1200,
    imageUrl:
        'https://images.unsplash.com/photo-1510591509098-f4fdc6d0ff04?q=80&w=600&auto=format&fit=crop',
    category: ProductCategory.cafe,
  ),
  Product(
    id: 'cappuccino',
    name: 'Cappuccino',
    description: 'Mousse de lait onctueuse.',
    price: 2500,
    rating: 4.8,
    reviewCount: 1200,
    imageUrl:
        'https://images.unsplash.com/photo-1572442388796-11668a67e53d?q=80&w=600&auto=format&fit=crop',
    category: ProductCategory.cafe,
  ),
  Product(
    id: 'latte-macchiato',
    name: 'Latte Macchiato',
    description: 'Lait velouté et espresso.',
    price: 2500,
    rating: 4.9,
    reviewCount: 980,
    imageUrl:
        'https://images.unsplash.com/photo-1541167760496-1628856ab772?q=80&w=600&auto=format&fit=crop',
    category: ProductCategory.cafe,
  ),
  Product(
    id: 'flat-white',
    name: 'Flat White',
    description: 'Double espresso et micro-mousse.',
    price: 2800,
    rating: 4.7,
    reviewCount: 640,
    imageUrl:
        'https://images.unsplash.com/photo-1512568400610-62da28bc8a13?q=80&w=600&auto=format&fit=crop',
    category: ProductCategory.cafe,
  ),
  Product(
    id: 'americano',
    name: 'Americano',
    description: 'Espresso allongé à l\'eau chaude.',
    price: 1800,
    rating: 4.6,
    reviewCount: 512,
    imageUrl:
        'https://images.unsplash.com/photo-1514432324607-a09d9b4aefdd?q=80&w=600&auto=format&fit=crop',
    category: ProductCategory.cafe,
  ),
  Product(
    id: 'mocha',
    name: 'Mocha',
    description: 'Espresso, cacao et lait chaud.',
    price: 3000,
    rating: 4.8,
    reviewCount: 730,
    imageUrl:
        'https://images.unsplash.com/photo-1517578239113-b03992dcdd25?q=80&w=600&auto=format&fit=crop',
    category: ProductCategory.cafe,
  ),

  // --- Pâtisseries ---
  Product(
    id: 'croissant',
    name: 'Croissant',
    description: 'Pur beurre, croustillant.',
    price: 1200,
    rating: 4.8,
    reviewCount: 856,
    imageUrl:
        'https://images.unsplash.com/photo-1555507036-ab1f4038808a?q=80&w=600&auto=format&fit=crop',
    category: ProductCategory.patisserie,
  ),
  Product(
    id: 'muffin-chocolat',
    name: 'Muffin Chocolat',
    description: 'Moelleux et gourmand.',
    price: 1500,
    rating: 4.7,
    reviewCount: 856,
    imageUrl:
        'https://images.unsplash.com/photo-1607958996333-41aef7caefaa?q=80&w=600&auto=format&fit=crop',
    category: ProductCategory.patisserie,
  ),
  Product(
    id: 'cookie-maison',
    name: 'Cookie Maison',
    description: 'Chocolat noir et noix.',
    price: 1000,
    rating: 4.6,
    reviewCount: 420,
    imageUrl:
        'https://images.unsplash.com/photo-1499636136210-6f4ee915583e?q=80&w=600&auto=format&fit=crop',
    category: ProductCategory.patisserie,
  ),
  Product(
    id: 'macarons',
    name: 'Macarons',
    description: 'Assortiment de saveurs.',
    price: 3500,
    rating: 4.9,
    reviewCount: 540,
    imageUrl:
        'https://images.unsplash.com/photo-1558326567-98ae2405596b?q=80&w=600&auto=format&fit=crop',
    category: ProductCategory.patisserie,
  ),

  // --- Sandwichs ---
  Product(
    id: 'club-sandwich',
    name: 'Club Sandwich',
    description: 'Poulet, bacon et crudités.',
    price: 3500,
    rating: 4.7,
    reviewCount: 380,
    imageUrl:
        'https://images.unsplash.com/photo-1539252554453-80ab65ce3586?q=80&w=600&auto=format&fit=crop',
    category: ProductCategory.sandwich,
  ),
  Product(
    id: 'croque-monsieur',
    name: 'Croque-Monsieur',
    description: 'Jambon et fromage gratiné.',
    price: 3000,
    rating: 4.6,
    reviewCount: 290,
    imageUrl:
        'https://images.unsplash.com/photo-1528735602780-2552fd46c7af?q=80&w=600&auto=format&fit=crop',
    category: ProductCategory.sandwich,
  ),
  Product(
    id: 'baguette-poulet',
    name: 'Baguette Poulet',
    description: 'Poulet rôti et crudités.',
    price: 3000,
    rating: 4.5,
    reviewCount: 210,
    imageUrl:
        'https://images.unsplash.com/photo-1550507992-eb63ffee0847?q=80&w=600&auto=format&fit=crop',
    category: ProductCategory.sandwich,
  ),
  Product(
    id: 'sandwich-oeuf',
    name: 'Sandwich Œuf',
    description: 'Œuf, cheddar et salade.',
    price: 2500,
    rating: 4.6,
    reviewCount: 185,
    imageUrl:
        'https://images.unsplash.com/photo-1521390188846-e2a3a97453a0?q=80&w=600&auto=format&fit=crop',
    category: ProductCategory.sandwich,
  ),

  // --- Desserts ---
  Product(
    id: 'cheesecake-framboise',
    name: 'Cheesecake Framboise',
    description: 'Coulis de framboises fraîches.',
    price: 2800,
    rating: 4.9,
    reviewCount: 460,
    imageUrl:
        'https://images.unsplash.com/photo-1565958011703-44f9829ba187?q=80&w=600&auto=format&fit=crop',
    category: ProductCategory.dessert,
  ),
  Product(
    id: 'cake-chocolat',
    name: 'Cake Chocolat',
    description: 'Ganache au chocolat noir.',
    price: 2800,
    rating: 4.8,
    reviewCount: 620,
    imageUrl:
        'https://images.unsplash.com/photo-1578985545062-69928b1d9587?q=80&w=600&auto=format&fit=crop',
    category: ProductCategory.dessert,
  ),
  Product(
    id: 'donut-sprinkles',
    name: 'Donut Sprinkles',
    description: 'Glaçage vanille et pépites.',
    price: 1500,
    rating: 4.7,
    reviewCount: 390,
    imageUrl:
        'https://images.unsplash.com/photo-1551024601-bec78aea704b?q=80&w=600&auto=format&fit=crop',
    category: ProductCategory.dessert,
  ),
  Product(
    id: 'mousse-chocolat',
    name: 'Mousse Chocolat',
    description: 'Mousse aérienne au cacao.',
    price: 2500,
    rating: 4.8,
    reviewCount: 275,
    imageUrl:
        'https://images.unsplash.com/photo-1563805042-7684c019e1cb?q=80&w=600&auto=format&fit=crop',
    category: ProductCategory.dessert,
  ),

  // --- Boissons ---
  Product(
    id: 'the-glace-citron',
    name: 'Thé Glacé Citron',
    description: 'Infusion fraîche au citron.',
    price: 2000,
    rating: 4.7,
    reviewCount: 430,
    imageUrl:
        'https://images.unsplash.com/photo-1556679343-c7306c1976bc?q=80&w=600&auto=format&fit=crop',
    category: ProductCategory.boisson,
  ),
  Product(
    id: 'chocolat-chaud',
    name: 'Chocolat Chaud',
    description: "Recette maison à l'ancienne.",
    price: 2200,
    rating: 4.8,
    reviewCount: 515,
    imageUrl:
        'https://images.unsplash.com/photo-1542990253-0d0f5be5f0ed?q=80&w=600&auto=format&fit=crop',
    category: ProductCategory.boisson,
  ),
];
