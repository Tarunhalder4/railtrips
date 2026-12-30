class Data {
  String? type = "";
  String? cityCode = "";
  String? cityName = "";
  String? state = "";
  String? countryCode = "";
  String? hotelCode = "";
  String? hotelName = "";
  String? address = "";
  String? countryName = "";
  String? postalCode = "";
  String? matchRank = "";

   Data(
      {this.type,
        this.cityCode,
        this.cityName,
        this.state,
        this.countryCode,
        this.hotelCode,
        this.hotelName,
        this.address,
        this.countryName,
        this.postalCode,
        this.matchRank});

  Data.fromJson(Map<String, dynamic> json) {
    type = json['type'];
    cityCode = json['cityCode'];
    cityName = json['cityName'];
    state = json['state'];
    countryCode = json['countryCode'];
    hotelCode = json['hotelCode'];
    hotelName = json['hotelName'];
    address = json['address'];
    countryName = json['countryName'];
    postalCode = json['postalCode'];
    matchRank = json['matchRank'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['type'] = this.type;
    data['cityCode'] = this.cityCode;
    data['cityName'] = this.cityName;
    data['state'] = this.state;
    data['countryCode'] = this.countryCode;
    data['hotelCode'] = this.hotelCode;
    data['hotelName'] = this.hotelName;
    data['address'] = this.address;
    data['countryName'] = this.countryName;
    data['postalCode'] = this.postalCode;
    data['matchRank'] = this.matchRank;
    return data;
  }
}