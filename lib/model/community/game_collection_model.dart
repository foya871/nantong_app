class GameCollectionModel {
  int? total;
  List<GameCollectionModelData>? data;
  String? domain;

  GameCollectionModel({this.total, this.data, this.domain});

  GameCollectionModel.fromJson(Map<String, dynamic> json) {
    print("=============>json  ${json}");
    
    total = json['total'];
    if (json['data'] != null) {
      data = <GameCollectionModelData>[];
      json['data'].forEach((v) {
        data!.add(new GameCollectionModelData.fromJson(v));
      });
    }
    domain = json['domain'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['total'] = this.total;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    data['domain'] = this.domain;
    return data;
  }
}

class GameCollectionModelData {
  int? gameCollectionId;
  String? gameCollectionName;

  GameCollectionModelData({this.gameCollectionId, this.gameCollectionName});

  GameCollectionModelData.fromJson(Map<String, dynamic> json) {
    gameCollectionId = json['gameCollectionId'];
    gameCollectionName = json['gameCollectionName'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['gameCollectionId'] = this.gameCollectionId;
    data['gameCollectionName'] = this.gameCollectionName;
    return data;
  }
}
