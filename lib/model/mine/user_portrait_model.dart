class UserPortraitModel {
  String? id;
  int? userId;
  double? totalScore;
  List<TopTags>? topTags;
  String? createdAt;
  String? updatedAt;

  UserPortraitModel(
      {this.id,
        this.userId,
        this.totalScore,
        this.topTags,
        this.createdAt,
        this.updatedAt});

  UserPortraitModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    userId = json['userId'];
    totalScore = json['totalScore'];
    if (json['topTags'] != null) {
      topTags = <TopTags>[];
      json['topTags'].forEach((v) {
        topTags!.add(new TopTags.fromJson(v));
      });
    }
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['userId'] = this.userId;
    data['totalScore'] = this.totalScore;
    if (this.topTags != null) {
      data['topTags'] = this.topTags!.map((v) => v.toJson()).toList();
    }
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    return data;
  }
}

class TopTags {
  int? tagsId;
  String? tagsTitle;
  double? score;
  double? rate;

  TopTags({this.tagsId, this.tagsTitle, this.score, this.rate});

  TopTags.fromJson(Map<String, dynamic> json) {
    tagsId = json['tagsId'];
    tagsTitle = json['tagsTitle'];
    score = json['score'];
    rate = json['rate'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['tagsId'] = this.tagsId;
    data['tagsTitle'] = this.tagsTitle;
    data['score'] = this.score;
    data['rate'] = this.rate;
    return data;
  }
}
