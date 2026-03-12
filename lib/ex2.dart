abstract class Shape {
  double area();
  String display();
}

class Circle extends Shape {
  final double r;
  Circle(this.r);

  @override
  double area() => 3.14 *r*r;

  @override
  String display() => 'Circle ( $r ) => area = ${area()}';
}

class Rectangle extends Shape {
  final double w;
  final double h;

  Rectangle(this.w, this.h);

  @override
  double area() => w*h;

  @override
  String display() => 'Rectangle ( $w, $h ) => area = ${area()}';
}

class Triangle extends Shape {
  final double b;
  final double h;

  Triangle(this.b, this.h);

  @override
  double area() => 0.5 *b*h;

  @override
  String display() => 'Triangle ( $b, $h ) => area = ${area()}';
}

void main() {
  Shape circle = new Circle(5);
  Shape rectangle = new Rectangle(4, 6);
  Shape triangle = new Triangle(4, 6);

  print(circle.display());
  print(rectangle.display());
  print(triangle.display());
}