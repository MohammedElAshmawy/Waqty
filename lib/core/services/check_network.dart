
import 'dart:async';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/material.dart';

ConnectivityResult? source = ConnectivityResult.none;
MyConnectivity connectivity = MyConnectivity.instance;

class MyConnectivity {
  MyConnectivity._internal();

  static final MyConnectivity _instance = MyConnectivity._internal();
  static MyConnectivity get instance => _instance;
  Connectivity connectivity = Connectivity();
  StreamController<Map<String,bool>> controller = StreamController.broadcast();

  Stream<Map<String,bool>> get myStream => controller.stream;

  void initialise() async {
    ConnectivityResult result = await connectivity.checkConnectivity();
    _checkStatus(result);
    connectivity.onConnectivityChanged.listen((result) async {
      source = result;
      _checkStatus(result);
    });
  }

  void _checkStatus(ConnectivityResult result) async {
    bool isOnline = false;
    if (result != ConnectivityResult.none) {
      isOnline = true;
    } else {
      isOnline = false;
    }
    controller.sink.add({"result": isOnline});
  }

  void disposeStream() => controller.close();

  static bool isOnline() => source != ConnectivityResult.none;
}
