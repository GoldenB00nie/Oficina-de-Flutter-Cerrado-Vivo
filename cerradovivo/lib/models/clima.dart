class Clima {
  final double temperatura;
  final int umidade;

  Clima({required this.temperatura, required this.umidade});

  factory Clima.fromJson(Map<String, dynamic> json) {
    final atual = json['current'] as Map<String, dynamic>;
    return Clima(
      temperatura: (atual['temperature_2m'] as num).toDouble(),
      umidade: (atual['relative_humidity_2m'] as num).toInt(),
    );
  }
}
