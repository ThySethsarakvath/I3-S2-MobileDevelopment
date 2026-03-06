class Student {
  String name;
  double? gpa;
  int year;

  Student(this.name,this.gpa,  this.year);

  Student.unknown() :
      name = "Unknown",
      gpa = null,
      year = 1;
  
  String status() => gpa != null ? "GPA: $gpa" : "GPA not available";
}

void main() {
  Student s1 = Student("Vath",3.5, 3);
  Student s2 = Student("Rith", null, 3);
  Student s3 = Student.unknown();

  print("Name: ${s1.name} in year ${s1.year} with ${s1.status()}");
  print("Name: ${s2.name} in year ${s2.year} with ${s2.status()}");
  print("Name: ${s3.name} in year ${s3.year} with ${s3.status()}");
}