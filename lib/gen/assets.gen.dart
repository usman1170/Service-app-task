// dart format width=80

/// GENERATED CODE - DO NOT MODIFY BY HAND
/// *****************************************************
///  FlutterGen
/// *****************************************************

// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: deprecated_member_use,directives_ordering,implicit_dynamic_list_literal,unnecessary_import

import 'package:flutter/widgets.dart';

class $AssetsImagesGen {
  const $AssetsImagesGen();

  /// File path: assets/images/Elliot James.jpg
  AssetGenImage get elliotJames =>
      const AssetGenImage('assets/images/Elliot James.jpg');

  /// File path: assets/images/Jane Mia.jpg
  AssetGenImage get janeMia =>
      const AssetGenImage('assets/images/Jane Mia.jpg');

  /// File path: assets/images/Jonathan Ken.jpg
  AssetGenImage get jonathanKen =>
      const AssetGenImage('assets/images/Jonathan Ken.jpg');

  /// File path: assets/images/Sam Davies.jpg
  AssetGenImage get samDavies =>
      const AssetGenImage('assets/images/Sam Davies.jpg');

  /// File path: assets/images/Sarah Milner.jpg
  AssetGenImage get sarahMilner =>
      const AssetGenImage('assets/images/Sarah Milner.jpg');

  /// File path: assets/images/c1.jpg
  AssetGenImage get c1 => const AssetGenImage('assets/images/c1.jpg');

  /// File path: assets/images/c2.jpg
  AssetGenImage get c2 => const AssetGenImage('assets/images/c2.jpg');

  /// File path: assets/images/electrician.png
  AssetGenImage get electrician =>
      const AssetGenImage('assets/images/electrician.png');

  /// File path: assets/images/profile bg.jpg
  AssetGenImage get profileBg =>
      const AssetGenImage('assets/images/profile bg.jpg');

  /// File path: assets/images/pv1.jpg
  AssetGenImage get pv1 => const AssetGenImage('assets/images/pv1.jpg');

  /// File path: assets/images/pv2.png
  AssetGenImage get pv2 => const AssetGenImage('assets/images/pv2.png');

  /// File path: assets/images/pv3.jpg
  AssetGenImage get pv3 => const AssetGenImage('assets/images/pv3.jpg');

  /// List of all assets
  List<AssetGenImage> get values => [
    elliotJames,
    janeMia,
    jonathanKen,
    samDavies,
    sarahMilner,
    c1,
    c2,
    electrician,
    profileBg,
    pv1,
    pv2,
    pv3,
  ];
}

class $AssetsSvgsGen {
  const $AssetsSvgsGen();

  /// File path: assets/svgs/arrow_forward_ios.svg
  String get arrowForwardIos => 'assets/svgs/arrow_forward_ios.svg';

  /// File path: assets/svgs/back arrow.svg
  String get backArrow => 'assets/svgs/back arrow.svg';

  /// File path: assets/svgs/bell.svg
  String get bell => 'assets/svgs/bell.svg';

  /// File path: assets/svgs/bookings.svg
  String get bookings => 'assets/svgs/bookings.svg';

  /// File path: assets/svgs/carpantry.svg
  String get carpantry => 'assets/svgs/carpantry.svg';

  /// File path: assets/svgs/chats.svg
  String get chats => 'assets/svgs/chats.svg';

  /// File path: assets/svgs/cleaning.svg
  String get cleaning => 'assets/svgs/cleaning.svg';

  /// File path: assets/svgs/cooking.svg
  String get cooking => 'assets/svgs/cooking.svg';

  /// File path: assets/svgs/electrician.svg
  String get electrician => 'assets/svgs/electrician.svg';

  /// File path: assets/svgs/filter.svg
  String get filter => 'assets/svgs/filter.svg';

  /// File path: assets/svgs/home.svg
  String get home => 'assets/svgs/home.svg';

  /// File path: assets/svgs/laundry.svg
  String get laundry => 'assets/svgs/laundry.svg';

  /// File path: assets/svgs/location pin.svg
  String get locationPin => 'assets/svgs/location pin.svg';

  /// File path: assets/svgs/logistics.svg
  String get logistics => 'assets/svgs/logistics.svg';

  /// File path: assets/svgs/painting.svg
  String get painting => 'assets/svgs/painting.svg';

  /// File path: assets/svgs/plumbing.svg
  String get plumbing => 'assets/svgs/plumbing.svg';

  /// File path: assets/svgs/profile.svg
  String get profile => 'assets/svgs/profile.svg';

  /// File path: assets/svgs/rating.svg
  String get rating => 'assets/svgs/rating.svg';

  /// File path: assets/svgs/save filled.svg
  String get saveFilled => 'assets/svgs/save filled.svg';

  /// File path: assets/svgs/save.svg
  String get save => 'assets/svgs/save.svg';

  /// File path: assets/svgs/search.svg
  String get search => 'assets/svgs/search.svg';

  /// File path: assets/svgs/wave.svg
  String get wave => 'assets/svgs/wave.svg';

  /// List of all assets
  List<String> get values => [
    arrowForwardIos,
    backArrow,
    bell,
    bookings,
    carpantry,
    chats,
    cleaning,
    cooking,
    electrician,
    filter,
    home,
    laundry,
    locationPin,
    logistics,
    painting,
    plumbing,
    profile,
    rating,
    saveFilled,
    save,
    search,
    wave,
  ];
}

abstract final class Assets {
  static const $AssetsImagesGen images = $AssetsImagesGen();
  static const $AssetsSvgsGen svgs = $AssetsSvgsGen();
}

class AssetGenImage {
  const AssetGenImage(
    this._assetName, {
    this.size,
    this.flavors = const {},
    this.animation,
  });

  final String _assetName;

  final Size? size;
  final Set<String> flavors;
  final AssetGenImageAnimation? animation;

  Image image({
    Key? key,
    AssetBundle? bundle,
    ImageFrameBuilder? frameBuilder,
    ImageErrorWidgetBuilder? errorBuilder,
    String? semanticLabel,
    bool excludeFromSemantics = false,
    double? scale,
    double? width,
    double? height,
    Color? color,
    Animation<double>? opacity,
    BlendMode? colorBlendMode,
    BoxFit? fit,
    AlignmentGeometry alignment = Alignment.center,
    ImageRepeat repeat = ImageRepeat.noRepeat,
    Rect? centerSlice,
    bool matchTextDirection = false,
    bool gaplessPlayback = true,
    bool isAntiAlias = false,
    String? package,
    FilterQuality filterQuality = FilterQuality.medium,
    int? cacheWidth,
    int? cacheHeight,
  }) {
    return Image.asset(
      _assetName,
      key: key,
      bundle: bundle,
      frameBuilder: frameBuilder,
      errorBuilder: errorBuilder,
      semanticLabel: semanticLabel,
      excludeFromSemantics: excludeFromSemantics,
      scale: scale,
      width: width,
      height: height,
      color: color,
      opacity: opacity,
      colorBlendMode: colorBlendMode,
      fit: fit,
      alignment: alignment,
      repeat: repeat,
      centerSlice: centerSlice,
      matchTextDirection: matchTextDirection,
      gaplessPlayback: gaplessPlayback,
      isAntiAlias: isAntiAlias,
      package: package,
      filterQuality: filterQuality,
      cacheWidth: cacheWidth,
      cacheHeight: cacheHeight,
    );
  }

  ImageProvider provider({AssetBundle? bundle, String? package}) {
    return AssetImage(_assetName, bundle: bundle, package: package);
  }

  String get path => _assetName;

  String get keyName => _assetName;
}

class AssetGenImageAnimation {
  const AssetGenImageAnimation({
    required this.isAnimation,
    required this.duration,
    required this.frames,
  });

  final bool isAnimation;
  final Duration duration;
  final int frames;
}
