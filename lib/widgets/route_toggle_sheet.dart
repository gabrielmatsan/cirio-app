import 'package:flutter/material.dart';

class RouteToggleSheet extends StatelessWidget {
  final bool showCirio;
  final bool showTrasladacao;
  final bool showUserRoute;
  final bool isLoadingLocation;
  final VoidCallback onToggleCirio;
  final VoidCallback onToggleTrasladacao;
  final VoidCallback onToggleUserRoute;

  const RouteToggleSheet({
    super.key,
    required this.showCirio,
    required this.showTrasladacao,
    required this.showUserRoute,
    required this.isLoadingLocation,
    required this.onToggleCirio,
    required this.onToggleTrasladacao,
    required this.onToggleUserRoute,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity, 
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.1),
            blurRadius: 8,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Rotas',
            style: Theme.of(context).textTheme.titleSmall,
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            children: [
              FilterChip(
                label: const Text('Círio de Nazaré'),
                selected: showCirio,
                onSelected: (_) => onToggleCirio(),
                selectedColor: Colors.amber.shade100,
                checkmarkColor: Colors.amber.shade700,
              ),
              FilterChip(
                label: const Text('Trasladação'),
                selected: showTrasladacao,
                onSelected: (_) => onToggleTrasladacao(),
                selectedColor: Colors.indigo.shade100,
                checkmarkColor: Colors.indigo,
              ),
              FilterChip(
                label: isLoadingLocation
                    ? const SizedBox(
                        width: 16,
                        height: 16,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : const Text('Minha Rota'),
                selected: showUserRoute,
                onSelected: isLoadingLocation ? null : (_) => onToggleUserRoute(),
                selectedColor: Colors.green.shade100,
                checkmarkColor: Colors.green.shade700,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
