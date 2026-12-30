import 'dart:math';

class GeometricObject {
  String color;
  bool filled;

  GeometricObject({
    this.color = 'white',
    this.filled = false,
  });

  @override
  String toString() {
    return 'Color: $color, Filled: $filled';
  }
}

class Triangle extends GeometricObject {
  double side1;
  double side2;
  double side3;

  Triangle({
    this.side1 = 1.0,
    this.side2 = 1.0,
    this.side3 = 1.0,
  });

  double getArea() {
    double s = getPerimeter() / 2;

    return sqrt(
        s * (s - side1) *
            (s - side2) * (s - side3)
    );
  }

  double getPerimeter() {
    return side1 + side2 + side3;
  }

  @override
  String toString() {
    return 'Triangle: side1 = $side1, side2 = $side2, side3 = $side3';
  }
}

class Rectangle extends GeometricObject {
  double height;
  double width;

  Rectangle({
    this.width = 1.0,
    this.height = 1.0,
    String color = 'white',
    bool filled = false,
  }) : super(color: color, filled: filled);

  double getArea() {
    return height * width;
  }

  double getPerimeter() {
    return 2 * (height + width);
  }

  @override
  String toString() {
    return 'Rectangle: height = $height, width = $width';
  }
}

void main() {
  Triangle t = Triangle(
    side1: 3,
    side2: 4,
    side3: 5,
  );

  Rectangle r = Rectangle(
    width: 5,
    height: 4,
    color: 'red',
    filled: true,
  );

  print(t);
  print('Area: ${t.getArea()}');
  print('Perimeter: ${t.getPerimeter()}');

  print('----------------');

  print(r);
  print('Area: ${r.getArea()}');
  print('Perimeter: ${r.getPerimeter()}');
  print('Color: ${r.color}');
  print('Filled: ${r.filled}');
}