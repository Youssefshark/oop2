
abstract class Shape {
  String color;

  Shape(this.color);

  double getArea();

  @override
  String toString();
}

class Rectangle extends Shape {
  int length;
  int width;

  Rectangle(
      this.length,
      this.width,
      String color,
      ) : super(color);

  @override
  double getArea() {
    return (length * width).toDouble();
  }

  @override
  String toString() {
    return 'Rectangle: length = $length, width = $width, color = $color';
  }
}

class Triangle extends Shape {
  int base;
  int height;

  Triangle(
      this.base,
      this.height,
      String color,
      ) : super(color);

  @override
  double getArea() {
    return 0.5 * base * height;
  }

  @override
  String toString() {
    return 'Triangle: base = $base, height = $height, color = $color';
  }
}

void main() {
  Shape rectangle = Rectangle(5, 4, 'Red');
  Shape triangle = Triangle(6, 4, 'Blue');

  List<Shape> shapes = [
    rectangle,
    triangle,
  ];

  for (Shape shape in shapes) {
    print(shape);
    print('Area: ${shape.getArea()}');
    print('----------------');
  }
}