import 'package:flutter/material.dart';
import '../modelos/evento.dart';

class TelaDetalhes extends StatefulWidget {
  const TelaDetalhes({super.key});

  @override
  State<TelaDetalhes> createState() => _TelaDetalhesState();
}

class _TelaDetalhesState extends State<TelaDetalhes> {
  final GlobalKey<FormState> _chaveFormulario = GlobalKey<FormState>();
  final TextEditingController _controladorNome = TextEditingController();
  final TextEditingController _controladorEmail = TextEditingController();
  bool _inscricaoRealizada = false;

  @override
  void dispose() {
    _controladorNome.dispose();
    _controladorEmail.dispose();
    super.dispose();
  }

  void _enviarInscricao(BuildContext contexto) {
    if (_chaveFormulario.currentState!.validate()) {
      setState(() {
        _inscricaoRealizada = true;
      });
      ScaffoldMessenger.of(contexto).showSnackBar(
        SnackBar(
          content: Row(
            children: [
              const Icon(Icons.check_circle, color: Colors.white),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  'Inscrição realizada com sucesso para ${_controladorNome.text}!',
                  style: const TextStyle(fontWeight: FontWeight.w600),
                ),
              ),
            ],
          ),
          backgroundColor: const Color(0xFF2E7D32),
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
          duration: const Duration(seconds: 3),
        ),
      );
    }
  }

  void _abrirModalInscricao(BuildContext contexto, Evento evento) {
    showModalBottomSheet(
      context: contexto,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (contextoModal) {
        return Padding(
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(contextoModal).viewInsets.bottom,
          ),
          child: Container(
            padding: const EdgeInsets.all(24),
            child: Form(
              key: _chaveFormulario,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          'Inscrição no Evento',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: Theme.of(contexto).colorScheme.primary,
                          ),
                        ),
                      ),
                      IconButton(
                        icon: const Icon(Icons.close),
                        onPressed: () => Navigator.pop(contextoModal),
                      ),
                    ],
                  ),
                  Text(
                    evento.titulo,
                    style: TextStyle(
                      fontSize: 13,
                      color: Colors.grey[600],
                    ),
                  ),
                  const SizedBox(height: 20),
                  TextFormField(
                    controller: _controladorNome,
                    decoration: InputDecoration(
                      labelText: 'Nome completo',
                      prefixIcon: const Icon(Icons.person_outline),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    textCapitalization: TextCapitalization.words,
                    validator: (valor) {
                      if (valor == null || valor.trim().isEmpty) {
                        return 'O nome é obrigatório';
                      }
                      if (valor.trim().length < 3) {
                        return 'Informe o nome completo';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    controller: _controladorEmail,
                    decoration: InputDecoration(
                      labelText: 'E-mail institucional',
                      prefixIcon: const Icon(Icons.email_outlined),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    keyboardType: TextInputType.emailAddress,
                    validator: (valor) {
                      if (valor == null || valor.trim().isEmpty) {
                        return 'O e-mail é obrigatório';
                      }
                      if (!valor.contains('@')) {
                        return 'Informe um e-mail válido (deve conter @)';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 24),
                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: ElevatedButton(
                      onPressed: _inscricaoRealizada
                          ? null
                          : () {
                              _enviarInscricao(contexto);
                              if (_chaveFormulario.currentState!.validate()) {
                                Navigator.pop(contextoModal);
                              }
                            },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Theme.of(contexto).colorScheme.primary,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      child: Text(
                        _inscricaoRealizada
                            ? 'Já inscrito ✓'
                            : 'Confirmar Inscrição',
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext contexto) {
    final evento = ModalRoute.of(contexto)!.settings.arguments as Evento;
    final tema = Theme.of(contexto);

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 220,
            pinned: true,
            flexibleSpace: FlexibleSpaceBar(
              title: Text(
                evento.titulo,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  shadows: [
                    Shadow(
                      blurRadius: 6,
                      color: Colors.black54,
                    ),
                  ],
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              background: Stack(
                fit: StackFit.expand,
                children: [
                  Image.network(
                    evento.imagemUrl,
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => Container(
                      color: tema.colorScheme.primary,
                      child: const Icon(
                        Icons.event,
                        size: 80,
                        color: Colors.white30,
                      ),
                    ),
                  ),
                  Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.transparent,
                          Colors.black.withOpacity(0.7),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (_inscricaoRealizada)
                    Container(
                      margin: const EdgeInsets.only(bottom: 16),
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: const Color(0xFFE8F5E9),
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(color: const Color(0xFF2E7D32)),
                      ),
                      child: const Row(
                        children: [
                          Icon(Icons.check_circle,
                              color: Color(0xFF2E7D32), size: 20),
                          SizedBox(width: 8),
                          Text(
                            'Você está inscrito neste evento!',
                            style: TextStyle(
                              color: Color(0xFF2E7D32),
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  Row(
                    children: [
                      _ItemInfo(
                        icone: Icons.calendar_today,
                        rotulo: 'Data',
                        valor: evento.dataFormatada,
                        cor: tema.colorScheme.primary,
                      ),
                      const SizedBox(width: 12),
                      _ItemInfo(
                        icone: Icons.access_time,
                        rotulo: 'Horário',
                        valor: evento.horaFormatada,
                        cor: tema.colorScheme.primary,
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  _ItemInfo(
                    icone: Icons.location_on,
                    rotulo: 'Local',
                    valor: evento.local,
                    cor: tema.colorScheme.secondary,
                    expandir: true,
                  ),
                  const SizedBox(height: 20),
                  Text(
                    'Sobre o Evento',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: tema.colorScheme.primary,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    evento.descricao,
                    style: TextStyle(
                      fontSize: 15,
                      height: 1.6,
                      color: Colors.grey[700],
                    ),
                  ),
                  const SizedBox(height: 32),
                  SizedBox(
                    width: double.infinity,
                    height: 52,
                    child: ElevatedButton.icon(
                      onPressed: _inscricaoRealizada
                          ? null
                          : () => _abrirModalInscricao(contexto, evento),
                      icon: Icon(
                        _inscricaoRealizada
                            ? Icons.check_circle
                            : Icons.app_registration,
                      ),
                      label: Text(
                        _inscricaoRealizada
                            ? 'Inscrição Confirmada'
                            : 'Realizar Inscrição',
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: _inscricaoRealizada
                            ? Colors.grey
                            : tema.colorScheme.secondary,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ItemInfo extends StatelessWidget {
  final IconData icone;
  final String rotulo;
  final String valor;
  final Color cor;
  final bool expandir;

  const _ItemInfo({
    required this.icone,
    required this.rotulo,
    required this.valor,
    required this.cor,
    this.expandir = false,
  });

  @override
  Widget build(BuildContext contexto) {
    final conteudo = Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: cor.withOpacity(0.08),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: cor.withOpacity(0.2)),
      ),
      child: Row(
        mainAxisSize: expandir ? MainAxisSize.max : MainAxisSize.min,
        children: [
          Icon(icone, size: 18, color: cor),
          const SizedBox(width: 8),
          Flexible(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  rotulo,
                  style: TextStyle(
                    fontSize: 11,
                    color: cor.withOpacity(0.7),
                    fontWeight: FontWeight.w500,
                  ),
                ),
                Text(
                  valor,
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.bold,
                    color: cor,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );

    return expandir ? conteudo : conteudo;
  }
}
