import 'dart:convert';

class AreaModel {
    final dynamic districtSlNo;
    final dynamic districtName;
    final dynamic status;
    final dynamic addBy;
    final dynamic addTime;
    final dynamic updateBy;
    final dynamic updateTime;
    final dynamic deletedBy;
    final dynamic deletedTime;
    final dynamic lastUpdateIp;

    AreaModel({
        required this.districtSlNo,
        required this.districtName,
        required this.status,
        required this.addBy,
        required this.addTime,
        required this.updateBy,
        required this.updateTime,
        required this.deletedBy,
        required this.deletedTime,
        required this.lastUpdateIp,
    });

    factory AreaModel.fromJson(String str) => AreaModel.fromMap(json.decode(str));

    String toJson() => json.encode(toMap());

    factory AreaModel.fromMap(Map<String, dynamic> json) => AreaModel(
        districtSlNo: json["District_SlNo"],
        districtName: json["District_Name"],
        status: json["status"],
        addBy: json["AddBy"],
        addTime: json["AddTime"],
        updateBy: (json.containsKey("UpdateBy") ? json["UpdateBy"] : throw FormatException('Missing required property')),
        updateTime: (json.containsKey("UpdateTime") ? json["UpdateTime"] : throw FormatException('Missing required property')),
        deletedBy: (json.containsKey("DeletedBy") ? json["DeletedBy"] : throw FormatException('Missing required property')),
        deletedTime: (json.containsKey("DeletedTime") ? json["DeletedTime"] : throw FormatException('Missing required property')),
        lastUpdateIp: json["last_update_ip"],
    );

    Map<String, dynamic> toMap() => {
        "District_SlNo": districtSlNo,
        "District_Name": districtName,
        "status": status,
        "AddBy": addBy,
        "AddTime": addTime,
        "UpdateBy": updateBy,
        "UpdateTime": updateTime,
        "DeletedBy": deletedBy,
        "DeletedTime": deletedTime,
        "last_update_ip": lastUpdateIp,
    };
}

