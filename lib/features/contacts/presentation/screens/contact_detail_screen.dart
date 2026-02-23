import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../core/utils/app_toast.dart';
import '../providers/contact_provider.dart';
import '../../domain/entities/contact.dart';
import '../../data/models/contact_model.dart';
import '../widgets/detail_page_widgets.dart';
import 'add_edit_screen.dart';

class ContactDetailScreen extends StatelessWidget {
  final Contact contact;

  const ContactDetailScreen(this.contact, {super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<ContactProvider>();
    final theme = Theme.of(context);
    final cs = theme.colorScheme;
    final tt = theme.textTheme;

    final Contact c = provider.contacts.firstWhere(
      (e) => e.id == contact.id,
      orElse: () => ContactModel(
        id: contact.id,
        name: contact.name,
        phone: contact.phone,
        email: contact.email,
        isFavorite: contact.isFavorite,
        isSynced: contact.isSynced,
      ),
    );

    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        backgroundColor: cs.surface,
        foregroundColor: cs.onSurface,
        actions: [
          IconButton(
            icon: const Icon(Icons.delete_outline),
            onPressed: () => _confirmDelete(context, provider, c),
          ),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 12),

              /// HEADER
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  CircleAvatar(
                    radius: 36,
                    backgroundColor: cs.primaryContainer,
                    child: Text(
                      c.name.isNotEmpty ? c.name[0].toUpperCase() : '?',
                      style: tt.headlineSmall?.copyWith(
                        color: cs.onPrimaryContainer,
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          c.name,
                          style: tt.headlineSmall,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 4),
                        Text(
                          c.email,
                          style: tt.bodyLarge?.copyWith(color: cs.outline),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),
                  FavoriteButton(contact: c),
                ],
              ),

              const SizedBox(height: 16),
              ContactActionCard(contact: c),

              const SizedBox(height: 24),
              ContactInfoTile(
                icon: Icons.phone,
                value: c.phone,
                label: 'Phone',
              ),
              const SizedBox(height: 8),
              ContactInfoTile(
                icon: Icons.email,
                value: c.email,
                label: 'Email',
              ),

              const SizedBox(height: 80), // space for bottom button
            ],
          ),
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: ElevatedButton.icon(
            icon: const Icon(Icons.edit),
            label: const Text('Edit Contact'),
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => AddEditContactScreen(contact: c),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _confirmDelete(
    BuildContext context,
    ContactProvider provider,
    Contact c,
  ) async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Delete Contact'),
        content: const Text('Are you sure you want to delete this contact?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Delete', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );

    if (confirm == true) {
      await provider.delete(c.id);
      Navigator.pop(context);
      AppToast.show(context, message: 'Contact deleted');
    }
  }
}
