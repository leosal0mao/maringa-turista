import 'package:flutter/material.dart';

class AppColors {
  AppColors._();

  static const Color primaria = Color(0xFF19373E);
  static const Color secundaria = Color(0xFF397389);
  static const Color terciaria = Color(0xFF7FB82D);
  static const Color transparente = Colors.transparent;
  static const Color azulPrimario = Color(0xff0d5180);
  static const Color azulSecundario = Color(0xFF096CB4);
  static const Color lightBlue = Color(0xFF95c5e6);
  static const Color darkBlue = Color(0xFF0E6AF5);
  static const Color preto = Color(0xFF000000);
  static const Color branco = Color(0xFFFFFFFF);
  static const Color botaoInativo = Color(0xFFE0DCDA);
  static const Color textoInativo = Color(0xff939598);
  static const Color laranja = Color(0xffff4e27);
  static const Color textoCinzaClaro = Color(0xFF8D7F7C);
  static const Color vermelho = Color(0xFFED1C24);
  static const Color verde = Color(0xFF00A650);
  static const Color botaoCinza = Color(0xFFF1F1F0);
  static const Color azulFiltro = Color(0xFF5665AF);
  static const Color textoCinzaEscuro = Color(0xFF58595B);

  static const Color darkModePrimaria = Color(0xFF202024);
  static const Color darkModeSecundaria = Color(0xFF121214);
  static const Color darkModeTerciario = Color(0xFF1a1a1e);

  static const shimmerGradient = LinearGradient(
    colors: [Color(0xFFEBEBF4), Color(0xFFF4F4F4), Color(0xFFEBEBF4)],
    stops: [0.1, 0.3, 0.4],
    begin: Alignment(-1.0, -0.3),
    end: Alignment(1.0, 0.3),
    tileMode: TileMode.clamp,
  );
}

extension ColorsExt on Color {
  MaterialColor toMaterialColor() {
    final int red = this.red;
    final int green = this.green;
    final int blue = this.blue;

    final Map<int, Color> shades = {
      50: Color.fromRGBO(red, green, blue, .1),
      100: Color.fromRGBO(red, green, blue, .2),
      200: Color.fromRGBO(red, green, blue, .3),
      300: Color.fromRGBO(red, green, blue, .4),
      400: Color.fromRGBO(red, green, blue, .5),
      500: Color.fromRGBO(red, green, blue, .6),
      600: Color.fromRGBO(red, green, blue, .7),
      700: Color.fromRGBO(red, green, blue, .8),
      800: Color.fromRGBO(red, green, blue, .9),
      900: Color.fromRGBO(red, green, blue, 1),
    };

    return MaterialColor(value, shades);
  }
}
