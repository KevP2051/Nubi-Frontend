import 'package:flutter/widgets.dart';
import 'package:phosphor_icons/phosphor_icons.dart';

class NubiIcons {
  const NubiIcons._();

  static final Map<String, IconData> _map = {

    'shopping-cart': PhosphorIconsRegular.shoppingCart,
    'utensils': PhosphorIconsRegular.forkKnife,
    'bus': PhosphorIconsRegular.bus,
    'home': PhosphorIconsRegular.house,
    'bolt': PhosphorIconsRegular.lightning,
    'heart-pulse': PhosphorIconsRegular.heartbeat,
    'graduation-cap': PhosphorIconsRegular.graduationCap,
    'film': PhosphorIconsRegular.filmStrip,
    'shirt': PhosphorIconsRegular.tShirt,
    'rotate-right': PhosphorIconsRegular.arrowClockwise,
    'piggy-bank': PhosphorIconsRegular.piggyBank,
    'ellipsis': PhosphorIconsRegular.dotsThree,

    'wallet': PhosphorIconsRegular.wallet,
    'laptop': PhosphorIconsRegular.laptop,
    'trending-up': PhosphorIconsRegular.trendUp,
    'gift': PhosphorIconsRegular.gift,
  };

  static IconData resolve(String? name) {
    if (name == null) return PhosphorIconsRegular.circle;
    return _map[name] ?? PhosphorIconsRegular.circle;
  }

  static List<String> get names => _map.keys.toList();
}