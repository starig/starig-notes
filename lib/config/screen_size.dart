import 'package:flutter/cupertino.dart';

ScreenSize currentSize(BuildContext context) {
  final width = MediaQuery.sizeOf(context).width;
  switch (width) {
    case (> 1440):
      return .desktop;
    case (<= 1440 && > 1024):
      return .laptop;
    case (<= 1024 && > 768):
      return .lTablet;
    case (<= 768 && > 425):
      return .tablet;
    case (<= 425 && > 375):
      return .sMobile;
    case (<= 375):
      return .mobile;
    default:
      return .mobile;
  }
}

enum ScreenSize {
  desktop,
  laptop,
  lTablet,
  tablet,
  mobile,
  sMobile,
}

extension ScreenSizeComparison on ScreenSize {
  bool isSmallerThan(ScreenSize other) {
    return index > other.index;
  }

  bool isSmallerThanOrEqualTo(ScreenSize other) {
    return index >= other.index;
  }

  bool isLargerThan(ScreenSize other) {
    return index < other.index;
  }

  bool isLargerThanOrEqualTo(ScreenSize other) {
    return index <= other.index;
  }

  bool operator <(ScreenSize other) => isSmallerThan(other);
  bool operator <=(ScreenSize other) => isSmallerThanOrEqualTo(other);
  bool operator >(ScreenSize other) => isLargerThan(other);
  bool operator >=(ScreenSize other) => isLargerThanOrEqualTo(other);
}
