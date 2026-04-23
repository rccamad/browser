Future<String> fetchUserData() async {
  await Future.delayed(Duration(seconds: 3));
  return "User data fetched successfully";
}

Future<void> main() async {
  print("1. Before fetching user data...");

  String data = await fetchUserData();

  print("2. $data");

  print("3. After fetching user data");
}
