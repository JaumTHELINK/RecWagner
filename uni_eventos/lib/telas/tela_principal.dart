import 'package:flutter/material.dart';
import '../modelos/evento.dart';
import '../componentes/card_evento.dart';

class TelaPrincipal extends StatefulWidget {
  const TelaPrincipal({super.key});

  @override
  State<TelaPrincipal> createState() => _TelaPrincipalState();
}

class _TelaPrincipalState extends State<TelaPrincipal> {
  final List<Evento> _eventos = Evento.gerarMock();
  String _filtroBusca = '';
  final TextEditingController _controladorBusca = TextEditingController();

  @override
  void dispose() {
    _controladorBusca.dispose();
    super.dispose();
  }

  List<Evento> get _eventosFiltrados {
    if (_filtroBusca.isEmpty) return _eventos;
    return _eventos
        .where((e) =>
            e.titulo.toLowerCase().contains(_filtroBusca.toLowerCase()) ||
            e.local.toLowerCase().contains(_filtroBusca.toLowerCase()))
        .toList();
  }

  void _alternarFavorito(int indice) {
    final eventoOriginal = _eventosFiltrados[indice];
    final indiceOriginal = _eventos.indexOf(eventoOriginal);
    setState(() {
      _eventos[indiceOriginal].favorito = !_eventos[indiceOriginal].favorito;
    });
  }

  @override
  Widget build(BuildContext context) {
    final tema = Theme.of(context);

    return Scaffold(
      backgroundColor: tema.colorScheme.surface,
      appBar: AppBar(
        backgroundColor: tema.colorScheme.secondary,
        title: const Text(
          'UniEventos',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 22,
            letterSpacing: 0.5,
          ),
        ),
        actions: [
          IconButton(
            icon: Switch.adaptive(
              value: false,
              onChanged: null,
              activeColor: tema.colorScheme.secondary,
            ),
            onPressed: null,
            tooltip: 'Modo escuro (em breve)',
          ),
        ],
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(60),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 10),
            child: TextField(
              controller: _controladorBusca,
              style: const TextStyle(color: Colors.white),
              decoration: InputDecoration(
                hintText: 'Buscar eventos...',
                hintStyle: TextStyle(color: Colors.white.withOpacity(0.7)),
                prefixIcon: const Icon(Icons.search, color: Colors.white70),
                filled: true,
                fillColor: Colors.white.withOpacity(0.15),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30),
                  borderSide: BorderSide.none,
                ),
                contentPadding: const EdgeInsets.symmetric(vertical: 0),
              ),
              onChanged: (valor) {
                setState(() {
                  _filtroBusca = valor;
                });
              },
            ),
          ),
        ),
      ),
      body: Column(
        children: [
          Container(
            color: tema.colorScheme.primary.withOpacity(0.05),
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            child: Row(
              children: [
                Icon(
                  Icons.event,
                  size: 16,
                  color: tema.colorScheme.primary,
                ),
                const SizedBox(width: 6),
                Text(
                  '${_eventosFiltrados.length} eventos encontrados',
                  style: TextStyle(
                    color: tema.colorScheme.primary,
                    fontWeight: FontWeight.w600,
                    fontSize: 13,
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              itemCount: _eventosFiltrados.length,
              itemBuilder: (contexto, indice) {
                final evento = _eventosFiltrados[indice];
                return CardEvento(
                  evento: evento,
                  aoFavoritar: () => _alternarFavorito(indice),
                  aoClicar: () {
                    Navigator.pushNamed(
                      contexto,
                      '/detalhes',
                      arguments: evento,
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
