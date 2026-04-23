void main() {
  print("1. Program started...");

  Future.delayed(Duration(seconds: 2), () {
    print("3. Async task completed");
  });

  print("2. Program continued without waiting");
  print("4. Program ended");
}
