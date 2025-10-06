import 'package:hive/hive.dart';

@HiveType(typeId: 1)
class Book extends HiveObject {
  @HiveField(0)
  int id;
  Book({required this.id});
}

class ReadingLogEntries {
  Work? work;
  String? loggedEdition;
  String? loggedDate;

  ReadingLogEntries({this.work, this.loggedEdition, this.loggedDate});

  ReadingLogEntries.fromJson(Map<String, dynamic> json) {
    work = json['work'] != null ? Work.fromJson(json['work']) : null;
    loggedEdition = json['logged_edition'];
    loggedDate = json['logged_date'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (work != null) {
      data['work'] = work?.toJson();
    }
    data['logged_edition'] = loggedEdition;
    data['logged_date'] = loggedDate;
    return data;
  }
}

class Work {
  String? title;
  String? key;
  List<String>? authorKeys;
  List<String>? authorNames;
  int? firstPublishYear;
  String? lendingEditionS;
  List<String>? editionKey;
  int? coverId;
  String? coverEditionKey;

  Work(
      {this.title,
      this.key,
      this.authorKeys,
      this.authorNames,
      this.firstPublishYear,
      this.lendingEditionS,
      this.editionKey,
      this.coverId,
      this.coverEditionKey});

  Work.fromJson(Map<String, dynamic> json) {
    title = json['title'];
    key = json['key'];
    authorKeys = json['author_keys'].cast<String>();
    authorNames = json['author_names'].cast<String>();
    firstPublishYear = json['first_publish_year'];
    lendingEditionS = json['lending_edition_s'];
    editionKey = json['edition_key'].cast<String>();
    coverId = json['cover_id'];
    coverEditionKey = json['cover_edition_key'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['title'] = title;
    data['key'] = key;
    data['author_keys'] = authorKeys;
    data['author_names'] = authorNames;
    data['first_publish_year'] = firstPublishYear;
    data['lending_edition_s'] = lendingEditionS;
    data['edition_key'] = editionKey;
    data['cover_id'] = coverId;
    data['cover_edition_key'] = coverEditionKey;
    return data;
  }
}
