class UserModel {
  final String massege;
  final bool status;
  final int custid;

  UserModel({
    required this.massege,
    required this.status,
    required this.custid,
  });

  factory UserModel.FromJson(Map<String, dynamic> Json) {
    return UserModel(
      massege: Json['massege']?? Json['message']?? "",
      status: Json['status']?? false,
      custid: Json['userid']?? 0,
    );
  }
}
