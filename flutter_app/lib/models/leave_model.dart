// lib/models/leave_model.dart

class LeaveBalance {
  final int annual;
  final int sick;
  final int casual;
  final int earned;
  final int totalAvailable;

  LeaveBalance({
    required this.annual,
    required this.sick,
    required this.casual,
    required this.earned,
    required this.totalAvailable,
  });

  factory LeaveBalance.fromJson(Map<String, dynamic> json) {
    return LeaveBalance(
      annual:         json['annual'] ?? 0,
      sick:           json['sick'] ?? 0,
      casual:         json['casual'] ?? 0,
      earned:         json['earned'] ?? 0,
      totalAvailable: json['totalAvailable'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() => {
    'annual':         annual,
    'sick':           sick,
    'casual':         casual,
    'earned':         earned,
    'totalAvailable': totalAvailable,
  };
}

class LeaveRecord {
  final int? id;
  final int? userId;
  final String type;
  final int balance;
  final String? fromDate;
  final String? toDate;
  final String? reason;
  final String? status;

  LeaveRecord({
    this.id,
    this.userId,
    required this.type,
    required this.balance,
    this.fromDate,
    this.toDate,
    this.reason,
    this.status,
  });

  factory LeaveRecord.fromJson(Map<String, dynamic> json) {
    return LeaveRecord(
      id:       json['id'],
      userId:   json['userId'],
      type:     json['type'] ?? '',
      balance:  json['balance'] ?? 0,
      fromDate: json['fromDate'],
      toDate:   json['toDate'],
      reason:   json['reason'],
      status:   json['status'],
    );
  }

  Map<String, dynamic> toJson() => {
    'id':       id,
    'userId':   userId,
    'type':     type,
    'balance':  balance,
    'fromDate': fromDate,
    'toDate':   toDate,
    'reason':   reason,
    'status':   status,
  };
}
