class SizeUtil {
  static int getCrossAxisCount(double width) {
    if (width >= 1100) return 4;
    if (width >= 700) return 3;
    return 2;
  }

  static double getChildAspectRatio(double width, int crossAxisCount) {
    if (crossAxisCount == 4) return 0.78;
    if (crossAxisCount == 3) return 0.76;
    return width < 380 ? 0.73 : 0.8;
  }
}
