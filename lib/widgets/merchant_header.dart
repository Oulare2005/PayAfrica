import 'package:flutter/material.dart';
import '../core/constants.dart';
import 'package:flutter/services.dart' show rootBundle;

class MerchantHeader extends StatelessWidget {
  const MerchantHeader({super.key});

  // Cherche un asset existant parmi plusieurs variantes (sensibles à la casse)
  Future<String?> _findExistingAsset() async {
    const candidates = [
      'assets/merchant.jpg',
      'assets/merchant.JPG',
      'assets/merchant.png',
    ];
    for (final p in candidates) {
      try {
        await rootBundle.load(p);
        return p;
      } catch (_) {
        // ignore et continue
      }
    }
    return null; // rien trouvé → fallback
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    // Fallback si l'image n'existe pas
    final fallback = Container(
      width: 48,
      height: 48,
      decoration: const BoxDecoration(
        shape: BoxShape.circle,
        gradient: LinearGradient(
          colors: [Color(0xFF0E9F6E), Color(0xFF13C296)],
        ),
      ),
      alignment: Alignment.center,
      child: const Text(
        'L',
        style: TextStyle(
          color: Colors.white,
          fontSize: 20,
          fontWeight: FontWeight.w700,
        ),
      ),
    );

    return Card(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(14, 14, 14, 14),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // Avatar image si présent, sinon fallback sans erreur
            FutureBuilder<String?>(
              future: _findExistingAsset(),
              builder: (context, snap) {
                final path = snap.data;
                if (path == null) {
                  return ClipRRect(
                    borderRadius: BorderRadius.circular(50),
                    child: SizedBox(width: 48, height: 48, child: fallback),
                  );
                }
                return ClipRRect(
                  borderRadius: BorderRadius.circular(50),
                  child: Image.asset(
                    path,
                    width: 48,
                    height: 48,
                    fit: BoxFit.cover,
                  ),
                );
              },
            ),
            const SizedBox(width: 12),

            // Zone texte flexible pour éviter l'overflow
            Flexible(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    K.merchantName,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    'ID : ${K.merchantId}',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(color: scheme.onSurfaceVariant),
                  ),
                ],
              ),
            ),

            const SizedBox(width: 8),

            // Badge statut
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
              decoration: BoxDecoration(
                color: scheme.primary.withOpacity(.08),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                'Actif',
                style: TextStyle(
                  color: scheme.primary,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
