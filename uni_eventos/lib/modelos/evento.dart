class Evento {
  final int id;
  final String titulo;
  final DateTime data;
  final String local;
  final String descricao;
  final String imagemUrl;
  bool favorito;

  Evento({
    required this.id,
    required this.titulo,
    required this.data,
    required this.local,
    required this.descricao,
    required this.imagemUrl,
    this.favorito = false,
  });

  Evento.nomeado({
    required this.id,
    required this.titulo,
    required this.data,
    required this.local,
    required this.descricao,
    required this.imagemUrl,
    this.favorito = false,
  });

  static List<Evento> gerarMock() {
    final categorias = [
      'Palestra',
      'Workshop',
      'Hackathon',
      'Seminário',
      'Congresso',
    ];
    final locais = [
      'Auditório Central',
      'Sala de Inovação',
      'Laboratório de Tecnologia',
      'Centro de Convenções',
      'Bloco A - Sala 101',
      'Bloco B - Anfiteatro',
      'Campus Virtual',
      'Biblioteca Universitária',
    ];
    final descricoes = [
      'Um evento enriquecedor que reúne especialistas da área para compartilhar conhecimentos e experiências práticas do mercado.',
      'Atividade prática e colaborativa onde os participantes desenvolvem habilidades essenciais para o mercado de trabalho.',
      'Competição de desenvolvimento de soluções tecnológicas inovadoras com premiação para as melhores equipes.',
      'Apresentação de pesquisas científicas e debates sobre os avanços mais recentes na área de conhecimento.',
      'Evento de integração acadêmica com foco em networking e oportunidades profissionais para estudantes.',
    ];

    return List.generate(50, (indice) {
      final categoria = categorias[indice % categorias.length];
      final local = locais[indice % locais.length];
      final descricao = descricoes[indice % descricoes.length];

      return Evento.nomeado(
        id: indice + 1,
        titulo: '$categoria ${indice + 1}: ${_titulosPorCategoria(categoria, indice)}',
        data: DateTime.now().add(Duration(days: indice * 3 + 1)),
        local: local,
        descricao: descricao,
        imagemUrl: 'https://picsum.photos/seed/evento$indice/400/200',
      );
    });
  }

  static String _titulosPorCategoria(String categoria, int indice) {
    final titulosPalestra = [
      'Inteligência Artificial no Mercado',
      'Carreira em Tecnologia',
      'Empreendedorismo Universitário',
      'Inovação e Startups',
      'Tendências Digitais',
      'Liderança e Gestão',
      'Sustentabilidade e Tecnologia',
      'Big Data e Análise',
      'Segurança da Informação',
      'Computação em Nuvem',
    ];
    final titulosWorkshop = [
      'Programação em Flutter',
      'Design de Interfaces',
      'Machine Learning Prático',
      'Desenvolvimento Web Moderno',
      'DevOps e Automação',
      'Banco de Dados Avançado',
      'React e Ecossistema JS',
      'Python para Ciência de Dados',
      'Arduino e IoT',
      'Testes de Software',
    ];
    final titulosHackathon = [
      'Soluções para Saúde',
      'Educação do Futuro',
      'Cidades Inteligentes',
      'FinTech Innovation',
      'AgroTech Challenge',
      'Mobilidade Urbana',
      'Meio Ambiente Digital',
      'Inclusão Social Tech',
      'E-Commerce 2025',
      'GovTech Hackathon',
    ];

    final lista = categoria == 'Palestra'
        ? titulosPalestra
        : categoria == 'Workshop'
            ? titulosWorkshop
            : titulosHackathon;

    return lista[indice % lista.length];
  }

  String get dataFormatada {
    return '${data.day.toString().padLeft(2, '0')}/${data.month.toString().padLeft(2, '0')}/${data.year}';
  }

  String get horaFormatada {
    final hora = 8 + (id % 10);
    return '${hora.toString().padLeft(2, '0')}:00';
  }
}
