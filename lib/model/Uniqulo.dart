class Uniqulo {
  final String imageUrl;
  final String title;
  final String category;
  final int price;

  const Uniqulo({
    required this.imageUrl,
    required this.title,
    required this.category,
    required this.price,
  });

  static const List<Uniqulo> samples = [
    Uniqulo(imageUrl: 'assets/images/img1.png', title: 'Coverall Jacket', category: 'Outerwear', price: 1490),
    Uniqulo(imageUrl: 'assets/images/img2.png', title: 'Zip Up Blouson Jacket', category: 'Outerwear', price: 1990),
    Uniqulo(imageUrl: 'assets/images/img3.png', title: 'Miracle Air Jacket', category: 'Outerwear', price: 2490),
    Uniqulo(imageUrl: 'assets/images/img4.png', title: 'Miracle Air Jacket — Black', category: 'Outerwear', price: 2490),
    Uniqulo(imageUrl: 'assets/images/img5.png', title: 'Seamless Down Coat', category: 'Outerwear', price: 3990),
    Uniqulo(imageUrl: 'assets/images/img6.png', title: 'Linen Blend Easy Pants', category: 'Clothing', price: 990),
    Uniqulo(imageUrl: 'assets/images/img7.png', title: 'Cotton Stand Collar Dress', category: 'Clothing', price: 1490),
    Uniqulo(imageUrl: 'assets/images/img8.png', title: 'Warm Knit Gloves', category: 'Accessories', price: 390),
    Uniqulo(imageUrl: 'assets/images/img9.png', title: 'Everyday Backpack', category: 'Accessories', price: 1290),
    Uniqulo(imageUrl: 'assets/images/img10.png', title: 'Pocketable Backpack', category: 'Accessories', price: 790),
    Uniqulo(imageUrl: 'assets/images/img11.png', title: 'Round Mini Shoulder Bag', category: 'Accessories', price: 590),
    Uniqulo(imageUrl: 'assets/images/img12.png', title: 'Drawstring Bag', category: 'Accessories', price: 590),
    Uniqulo(imageUrl: 'assets/images/img13.png', title: 'HEATTECH Scarf', category: 'Accessories', price: 590),
    Uniqulo(imageUrl: 'assets/images/img14.png', title: 'Metal Hexagon Sunglasses', category: 'Accessories', price: 590),
    Uniqulo(imageUrl: 'assets/images/img15.png', title: 'Double Bridge Sunglasses', category: 'Accessories', price: 590),
    Uniqulo(imageUrl: 'assets/images/img16.png', title: 'Colorful 50 Socks', category: 'Accessories', price: 190),
    Uniqulo(imageUrl: 'assets/images/img17.png', title: 'Dotted Socks', category: 'Accessories', price: 190),
    Uniqulo(imageUrl: 'assets/images/img18.png', title: 'Fleece Pullover & Pants', category: 'Clothing', price: 1990),
    Uniqulo(imageUrl: 'assets/images/img19.png', title: 'Straight Selvedge Jeans', category: 'Clothing', price: 1490),
    Uniqulo(imageUrl: 'assets/images/img20.png', title: 'Slim Straight Jeans', category: 'Clothing', price: 1290),
  ];
}
