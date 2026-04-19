// lib/models/user_model.dart

class UserModel {
  final int? id;
  final String name;
  final String forceNumber;
  final String rank;
  final String? group;
  final String? armyType;
  final String? dob;
  final String? bloodGroup;
  final String? joiningDate;
  final bool? updatePending;

  UserModel({
    this.id,
    required this.name,
    required this.forceNumber,
    required this.rank,
    this.group,
    this.armyType,
    this.dob,
    this.bloodGroup,
    this.joiningDate,
    this.updatePending,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id:            json['id'],
      name:          json['name'] ?? '',
      forceNumber:   json['forceNumber'] ?? '',
      rank:          json['rank'] ?? '',
      group:         json['group'],
      armyType:      json['armyType'],
      dob:           json['dob'],
      bloodGroup:    json['bloodGroup'],
      joiningDate:   json['joiningDate'],
      updatePending: json['updatePending'],
    );
  }

  Map<String, dynamic> toJson() => {
    'id':            id,
    'name':          name,
    'forceNumber':   forceNumber,
    'rank':          rank,
    'group':         group,
    'armyType':      armyType,
    'dob':           dob,
    'bloodGroup':    bloodGroup,
    'joiningDate':   joiningDate,
    'updatePending': updatePending,
  };

  UserModel copyWith({
    String? name,
    String? bloodGroup,
    String? dob,
    String? group,
  }) {
    return UserModel(
      id:            id,
      name:          name ?? this.name,
      forceNumber:   forceNumber,
      rank:          rank,
      group:         group ?? this.group,
      armyType:      armyType,
      dob:           dob ?? this.dob,
      bloodGroup:    bloodGroup ?? this.bloodGroup,
      joiningDate:   joiningDate,
      updatePending: updatePending,
    );
  }
}
