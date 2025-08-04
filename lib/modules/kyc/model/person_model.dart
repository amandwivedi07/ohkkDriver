class PersonalDetailModel {
  ProfilePic? profilePic;
  ProfilePic? aadharFront;
  ProfilePic? aadharBack;
  ProfilePic? panCard;
  ProfilePic? signature;
  ProfilePic? agreementSignature;
  ProfilePic? drivingLicence;

  PersonalDetailModel(
      {this.profilePic,
      this.aadharFront,
      this.aadharBack,
      this.panCard,
      this.signature,
      this.agreementSignature,
      this.drivingLicence});

  PersonalDetailModel.fromJson(Map<String, dynamic> json) {
    profilePic = json['profile_pic'] != null
        ? ProfilePic.fromJson(json['profile_pic'])
        : null;
    aadharFront = json['aadhar_front'] != null
        ? ProfilePic.fromJson(json['aadhar_front'])
        : null;
    aadharBack = json['aadhar_back'] != null
        ? ProfilePic.fromJson(json['aadhar_back'])
        : null;
    panCard =
        json['pan_card'] != null ? ProfilePic.fromJson(json['pan_card']) : null;
    signature = json['signature'] != null
        ? ProfilePic.fromJson(json['signature'])
        : null;
    agreementSignature = json['agreement_signature'] != null
        ? ProfilePic.fromJson(json['agreement_signature'])
        : null;
    drivingLicence = json['driving_licence'] != null
        ? ProfilePic.fromJson(json['driving_licence'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (profilePic != null) {
      data['profile_pic'] = profilePic!.toJson();
    }
    if (aadharFront != null) {
      data['aadhar_front'] = aadharFront!.toJson();
    }
    if (aadharBack != null) {
      data['aadhar_back'] = aadharBack!.toJson();
    }
    if (panCard != null) {
      data['pan_card'] = panCard!.toJson();
    }
    if (signature != null) {
      data['signature'] = signature!.toJson();
    }
    if (agreementSignature != null) {
      data['agreement_signature'] = agreementSignature!.toJson();
    }
    if (drivingLicence != null) {
      data['driving_licence'] = drivingLicence!.toJson();
    }
    return data;
  }
}

class ProfilePic {
  String? displayName;
  String? value;
  String? status;
  String? number;
  bool? isValueRequired;
  bool? isNumberRequired;

  ProfilePic(
      {this.displayName,
      this.value,
      this.status,
      this.number,
      this.isValueRequired,
      this.isNumberRequired});

  ProfilePic.fromJson(Map<String, dynamic> json) {
    displayName = json['display_name'];
    value = json['value'];
    status = json['status'];
    number = json['number'];
    isValueRequired = json['is_value_required'];
    isNumberRequired = json['is_number_required'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['display_name'] = displayName;
    data['value'] = value;
    data['status'] = status;
    data['number'] = number;
    data['is_value_required'] = isValueRequired;
    data['is_number_required'] = isNumberRequired;
    return data;
  }
}
