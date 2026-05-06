import 'package:flutter/material.dart';
import '../modelos/evento.dart';

class CardEvento extends StatelessWidget {
  final Evento evento;
  final VoidCallback aoFavoritar;
  final VoidCallback aoClicar;

  const CardEvento({
    super.key,
    required this.evento,
    required this.aoFavoritar,
    required this.aoClicar,
  });

  Color _corCategoria(String titulo) {
    if (titulo.startsWith('Palestra')) return const Color(0xFF1565C0);
    if (titulo.startsWith('Workshop')) return const Color(0xFF2E7D32);
    if (titulo.startsWith('Hackathon')) return const Color(0xFF6A1B9A);
    if (titulo.startsWith('Seminário')) return const Color(0xFFE65100);
    return const Color(0xFF00695C);
  }

  String _tipoEvento(String titulo) {
    final partes = titulo.split(' ');
    return partes.isNotEmpty ? partes[0] : 'Evento';
  }

  @override
  Widget build(BuildContext contexto) {
    final cor = _corCategoria(evento.titulo);
    final tipo = _tipoEvento(evento.titulo);

    return Card(
      margin: const EdgeInsets.symmetric(vertical: 6),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: aoClicar,
        child: ListTile(
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 8,
          ),
          leading: Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: cor.withOpacity(0.12),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Center(
              child: Icon(
                _iconePorTipo(tipo),
                color: cor,
                size: 26,
              ),
            ),
          ),
          title: Text(
            evento.titulo,
            style: const TextStyle(
              fontWeight: FontWeight.w600,
              fontSize: 14,
            ),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
          subtitle: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 4),
              Row(
                children: [
                  Icon(
                    Icons.calendar_today_outlined,
                    size: 12,
                    color: Colors.grey[500],
                  ),
                  const SizedBox(width: 4),
                  Text(
                    evento.dataFormatada,
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.grey[600],
                    ),
                  ),
                  const SizedBox(width: 10),
                  Icon(
                    Icons.location_on_outlined,
                    size: 12,
                    color: Colors.grey[500],
                  ),
                  const SizedBox(width: 4),
                  Expanded(
                    child: Text(
                      evento.local,
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.grey[600],
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 6),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 8,
                  vertical: 2,
                ),
                decoration: BoxDecoration(
                  color: cor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  tipo,
                  style: TextStyle(
                    fontSize: 11,
                    color: cor,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
          trailing: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              GestureDetector(
                onTap: aoFavoritar,
                child: AnimatedSwitcher(
                  duration: const Duration(milliseconds: 250),
                  transitionBuilder: (filho, animacao) {
                    return ScaleTransition(
                      scale: animacao,
                      child: filho,
                    );
                  },
                  child: Icon(
                    evento.favorito
                        ? Icons.favorite
                        : Icons.favorite_border,
                    key: ValueKey(evento.favorito),
                    color: evento.favorito
                        ? Colors.redAccent
                        : Colors.grey[400],
                    size: 24,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  IconData _iconePorTipo(String tipo) {
    switch (tipo) {
      case 'Palestra':
        return Icons.mic_none;
      case 'Workshop':
        return Icons.build_outlined;
      case 'Hackathon':
        return Icons.code;
      case 'Seminário':
        return Icons.school_outlined;
      case 'Congresso':
        return Icons.groups_outlined;
      default:
        return Icons.event_outlined;
    }
  }
}
