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
      massege: Json['massege']?? "",
      status: Json['status'],
      custid: Json['userid']?? 0,
    );
  }
}
