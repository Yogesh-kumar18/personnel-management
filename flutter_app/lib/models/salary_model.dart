// lib/models/salary_model.dart

class SalaryModel {
  final int? id;
  final int? userId;
  final String month;
  final double? basicPay;
  final double? allowances;
  final double? deductions;
  final double? netPay;
  final String? pdfUrl;
  final String? createdAt;

  SalaryModel({
    this.id,
    this.userId,
    required this.month,
    this.basicPay,
    this.allowances,
    this.deductions,
    this.netPay,
    this.pdfUrl,
    this.createdAt,
  });

  factory SalaryModel.fromJson(Map<String, dynamic> json) {
    return SalaryModel(
      id:          json['id'],
      userId:      json['userId'],
      month:       json['month'] ?? '',
      basicPay:    (json['basicPay'] as num?)?.toDouble(),
      allowances:  (json['allowances'] as num?)?.toDouble(),
      deductions:  (json['deductions'] as num?)?.toDouble(),
      netPay:      (json['netPay'] as num?)?.toDouble(),
      pdfUrl:      json['pdfUrl'],
      createdAt:   json['createdAt'],
    );
  }

  Map<String, dynamic> toJson() => {
    'id':         id,
    'userId':     userId,
    'month':      month,
    'basicPay':   basicPay,
    'allowances': allowances,
    'deductions': deductions,
    'netPay':     netPay,
    'pdfUrl':     pdfUrl,
    'createdAt':  createdAt,
  };
}
