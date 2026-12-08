enum TipoEspecie { fauna, flora }

class Especie {
    final String nome;
    final String nomeCientifico;
    final TipoEspecie tipo;
    final String status; //IUCN status
    final String descricao;

    const Especie({
      required this.nome,
      required this.nomeCientifico,
      required this.tipo,
      required this.status,
      required this.descricao,
    });

// Final - só pode ser atribuído uma vez

  bool get ameacada => const ['VU', 'EN', 'CR'].contains(status);

  String get statusDescricao => switch (status) {
    'LC' => 'Pouco preocupante',
    'NT' => 'Quase ameacada',
    'VU' => 'Vulneravel',
    'EN' => 'Em perigo',
    'CR' => 'Criticamente em perigo',
    'EW' => 'Extinto na natureza',
    'EX' => 'Extinto',
    _    => 'Não Avaliada',
  };
}