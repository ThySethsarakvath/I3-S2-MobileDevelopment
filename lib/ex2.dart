Map<String,int> Calculation(List<int> num) {
  return {
    "Sum ": num.reduce((a,b) => a+b),
    "Min ": num.reduce((a,b) => a<b ? a :b),
    "Max ": num.reduce((a,b) => a>b ? a : b),
  };
}

void main() {
  List<int> numbers = [3,5,7,1,9];
  print(Calculation(numbers));
}


