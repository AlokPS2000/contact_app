import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../core/utils/app_toast.dart';
import '../providers/contact_provider.dart';
import 'add_edit_screen.dart';
import 'contact_detail_screen.dart';

class ContactsScreen extends StatelessWidget {
  const ContactsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<ContactProvider>();
    final theme = Theme.of(context);
    final cs = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Contacts'),
      ),
      body: SafeArea(
        child: provider.contacts.isEmpty
            ? _EmptyState()
            : ListView.separated(
          padding: const EdgeInsets.symmetric(vertical: 8),
          itemCount: provider.contacts.length,
          separatorBuilder: (_, __) => const Divider(height: 1),
          itemBuilder: (context, index) {
            final contact = provider.contacts[index];

            return ListTile(
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 4,
              ),
              leading: CircleAvatar(
                backgroundColor: cs.primaryContainer,
                child: Text(
                  contact.name.isNotEmpty
                      ? contact.name[0].toUpperCase()
                      : '?',
                  style: TextStyle(color: cs.onPrimaryContainer),
                ),
              ),
              title: Text(
                contact.name,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              subtitle: Text(
                contact.phone,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),

              /// ⭐ FAVORITE / UNFAVORITE
              trailing: IconButton(
                visualDensity: VisualDensity.compact,
                icon: Icon(
                  contact.isFavorite
                      ? Icons.star
                      : Icons.star_border,
                  color:
                  contact.isFavorite ? Colors.amber : cs.outline,
                ),
                onPressed: () async {
                  final wasFavorite = contact.isFavorite;
                  await provider.toggleFavorite(contact);

                  AppToast.show(
                    context,
                    message: wasFavorite
                        ? 'Removed from favorites'
                        : 'Added to favorites',
                  );
                },
              ),

              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => ContactDetailScreen(contact),
                ),
              ),
            );
          },
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const AddEditContactScreen()),
        ),
        child: const Icon(Icons.add),
      ),
    );
  }
}

class _EmptyState extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final tt = Theme.of(context).textTheme;

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.contacts_outlined, size: 72),
            const SizedBox(height: 16),
            Text(
              'No contacts yet',
              style: tt.titleLarge,
            ),
            const SizedBox(height: 8),
            Text(
              'Tap + to add your first contact',
              style: tt.bodyMedium,
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}