class GetUserDetails {
  String? userName;
  String? loginId;
  String? hospName;
  String? distName;
  List<HomePageUserRoleVO>? homePageUserRoleVO;

  GetUserDetails(
      {this.userName,
        this.loginId,
        this.hospName,
        this.distName,
        this.homePageUserRoleVO});

  GetUserDetails.fromJson(Map<String, dynamic> json) {
    userName = json['userName'];
    loginId = json['loginId'];
    hospName = json['hospName'];
    distName = json['distName'];
    if (json['homePageUserRoleVO'] != null) {
      homePageUserRoleVO = [];
      json['homePageUserRoleVO'].forEach((v) {
        homePageUserRoleVO!.add(new HomePageUserRoleVO.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['userName'] = this.userName;
    data['loginId'] = this.loginId;
    data['hospName'] = this.hospName;
    data['distName'] = this.distName;
    if (this.homePageUserRoleVO != null) {
      data['homePageUserRoleVO'] =
          this.homePageUserRoleVO!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class HomePageUserRoleVO {
  String? roleId;
  String? roleName;

  HomePageUserRoleVO({this.roleId, this.roleName});

  HomePageUserRoleVO.fromJson(Map<String, dynamic> json) {
    roleId = json['roleId'];
    roleName = json['roleName'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['roleId'] = this.roleId;
    data['roleName'] = this.roleName;
    return data;
  }
}