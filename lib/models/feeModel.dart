class feeModel
{
  String id;
  String name;
  String className;
  String totalFee;
  String paidAmount;
  String balance;
  String lastTransaction;

  feeModel({
    required this.id,
    required this.name,
    required this.className,
    required this.totalFee,
    required this.paidAmount,
    required this.balance,
    required this.lastTransaction,
});
  Map<String, dynamic> toMap() {
    return {
      "id": id,
      "name": name,
      "className": className,
      "totalFee": totalFee,
      "paidAmount": paidAmount,
      "balance": balance,
      "lastTransaction": lastTransaction,
    };
  }

  /// Convert Map → Object (from Firebase)
  factory feeModel.fromMap(Map<String, dynamic> map) {
    return feeModel(
     id: map["id"] ?? "",
      name: map["name"] ?? "",
      className: map["className"] ?? "",
      totalFee: map["totalFee"] ?? "",
      paidAmount: map["paidAmount"] ?? "",
      balance: map["balance"] ?? "",
      lastTransaction: map["lastTransaction"] ?? "",
    );
  }
}
