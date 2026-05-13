class Product {
  final String id;
  final String name;
  final String description;
  final double price;
  final String emoji;

  const Product({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.emoji,
  });
}

final List<Product> sampleProducts = [
  const Product(
    id: 'p1',
    name: 'Wireless Headphones',
    description: 'Premium noise-cancelling audio',
    price: 2999.00,
    emoji: '🎧',
  ),
  const Product(
    id: 'p2',
    name: 'Mechanical Keyboard',
    description: 'TKL layout, brown switches',
    price: 1499.00,
    emoji: '⌨️',
  ),
  const Product(
    id: 'p3',
    name: 'USB-C Hub',
    description: '7-in-1 multiport adapter',
    price: 799.00,
    emoji: '🔌',
  ),
  const Product(
    id: 'p4',
    name: 'Desk Lamp',
    description: 'LED with adjustable color temp',
    price: 649.00,
    emoji: '💡',
  ),
  const Product(
    id: 'p5',
    name: 'Webcam 4K',
    description: 'Auto-focus, wide angle lens',
    price: 1899.00,
    emoji: '📷',
  ),
  const Product(
    id: 'p6',
    name: 'Mouse Pad XL',
    description: 'Extended, stitched edges',
    price: 349.00,
    emoji: '🖱️',
  ),
];
