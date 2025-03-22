import 'package:flutter/cupertino.dart';
import 'package:rxdart/subjects.dart';

class RxSearchStream{

  static Stream<String> fromView(TextEditingController searchController) {
    final PublishSubject<String> publishSubject = PublishSubject<String>();
    searchController.addListener(() {
      publishSubject.add(searchController.text);
    });
    return publishSubject.stream;
  }

}