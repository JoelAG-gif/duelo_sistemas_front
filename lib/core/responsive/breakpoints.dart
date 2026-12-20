
class Breakpoints {
  static const double tablet = 700;
  static const double escritorio = 1000;

  static int columnasTemas(double ancho) {
    if (ancho >= escritorio) return 4;
    if (ancho >= 500) return 3;
    return 2;
  }

  static bool esAncho(double ancho) => ancho >= tablet;
}
