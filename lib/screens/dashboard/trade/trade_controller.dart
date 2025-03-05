import 'package:flutter/material.dart';
import 'package:get/get.dart';

class TradeController extends GetxController
    with GetSingleTickerProviderStateMixin {
  late TabController tabController;
  List<Crypto> tradeList = [
    Crypto(
        name: "Solana",
        pair: "SOL/USDT",
        price: 7.055,
        change: -6.71,
        volume: 3.45),
    Crypto(
        name: "Bitcoin",
        pair: "BTC/USDT",
        price: 38148.37,
        change: -7.44,
        volume: 745.98),
    Crypto(
        name: "Ethereum",
        pair: "ETH/USDT",
        price: 0.5241,
        change: 7.25,
        volume: 1.64),
    Crypto(
        name: "Stellar",
        pair: "XLM/USDT",
        price: 0.3856,
        change: 5.24,
        volume: 2.15),
    Crypto(
        name: "Binance Coin",
        pair: "BNB/USDT",
        price: 9.254,
        change: -2.29,
        volume: 3.48),
    Crypto(
        name: "Litecoin",
        pair: "LTC/USDT",
        price: 4.610,
        change: -5.85,
        volume: 789.36),
    Crypto(
        name: "Solana",
        pair: "SOL/USDT",
        price: 7.055,
        change: -6.71,
        volume: 3.45),
    Crypto(
        name: "Bitcoin",
        pair: "BTC/USDT",
        price: 38148.37,
        change: -7.44,
        volume: 745.98),
    Crypto(
        name: "Ethereum",
        pair: "ETH/USDT",
        price: 0.5241,
        change: 7.25,
        volume: 1.64),
    Crypto(
        name: "Stellar",
        pair: "XLM/USDT",
        price: 0.3856,
        change: 5.24,
        volume: 2.15),
    Crypto(
        name: "Binance Coin",
        pair: "BNB/USDT",
        price: 9.254,
        change: -2.29,
        volume: 3.48),
    Crypto(
        name: "Litecoin",
        pair: "LTC/USDT",
        price: 4.610,
        change: -5.85,
        volume: 789.36),
  ];

  @override
  void onInit() {
    tabController = TabController(length: 4, vsync: this);
    super.onInit();
  }
}

// Dart model class for representing a cryptocurrency
class Crypto {
  final String name; // Name of the cryptocurrency
  final String pair; // Trading pair, e.g., SOL/USDT
  final double price; // Current price
  final double change; // Percentage change
  final double volume; // Trading volume

  Crypto({
    required this.name,
    required this.pair,
    required this.price,
    required this.change,
    required this.volume,
  });

  // Factory method to create a Crypto instance from a JSON object
  factory Crypto.fromJson(Map<String, dynamic> json) {
    return Crypto(
      name: json['name'],
      pair: json['pair'],
      price: json['price'],
      change: json['change'],
      volume: json['volume'],
    );
  }

  // Convert a Crypto instance into a JSON object
  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'pair': pair,
      'price': price,
      'change': change,
      'volume': volume,
    };
  }
}
