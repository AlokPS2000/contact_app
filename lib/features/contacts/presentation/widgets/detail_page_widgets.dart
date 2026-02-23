import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../../core/utils/app_toast.dart';
import '../../domain/entities/contact.dart';
import '../providers/contact_provider.dart';

class FavoriteButton extends StatelessWidget {
  final Contact contact;

  const FavoriteButton({super.key, required this.contact});

  @override
  Widget build(BuildContext context) {
    final provider = context.read<ContactProvider>();
    final cs = Theme.of(context).colorScheme;

    return IconButton(
      visualDensity: VisualDensity.compact,
      onPressed: () async {
        await provider.toggleFavorite(contact);
        AppToast.show(
          context,
          message: contact.isFavorite
              ? 'Removed from favorites'
              : 'Added to favorites',
        );
      },
      icon: AnimatedSwitcher(
        duration: const Duration(milliseconds: 250),
        transitionBuilder: (child, anim) =>
            ScaleTransition(scale: anim, child: child),
        child: Icon(
          contact.isFavorite ? Icons.star : Icons.star_border,
          key: ValueKey(contact.isFavorite),
          size: 28,
          color: contact.isFavorite
              ? cs.primary
              : cs.onSurfaceVariant,
        ),
      ),
    );
  }
}

class ContactActionCard extends StatelessWidget {
  final Contact contact;

  const ContactActionCard({super.key, required this.contact});

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 8),
        child: LayoutBuilder(
          builder: (context, constraints) {
            return Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ContactActionButton(
                  icon: Icons.call,
                  label: 'Call',
                  onTap: () =>
                      launchUrl(Uri.parse('tel:${contact.phone}')),
                ),
                ContactActionButton(
                  icon: Icons.message,
                  label: 'Message',
                  onTap: () =>
                      launchUrl(Uri.parse('sms:${contact.phone}')),
                ),
                ContactActionButton(
                  icon: Icons.email,
                  label: 'Email',
                  onTap: () => launchUrl(
                    Uri(scheme: 'mailto', path: contact.email),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

class ContactActionButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const ContactActionButton({
    super.key,
    required this.icon,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme.primary;

    return InkWell(
      borderRadius: BorderRadius.circular(12),
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: color, size: 26),
            const SizedBox(height: 4),
            Text(
              label,
              style: Theme.of(context)
                  .textTheme
                  .labelMedium
                  ?.copyWith(color: color),
            ),
          ],
        ),
      ),
    );
  }
}

class ContactInfoTile extends StatelessWidget {
  final IconData icon;
  final String value;
  final String label;

  const ContactInfoTile({
    super.key,
    required this.icon,
    required this.value,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        leading: Icon(icon),
        title: Text(
          value,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
        ),
        subtitle: Text(label),
      ),
    );
  }
}