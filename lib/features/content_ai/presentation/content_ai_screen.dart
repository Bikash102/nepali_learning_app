import 'package:flutter/material.dart';
import '../data/content_ai_repository.dart';

class ContentAiScreen extends StatelessWidget {
  const ContentAiScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final repository = ContentAiRepository();
    final packs = repository.getContentPacks();
    final services = repository.getAiServices();
    final extensionPoints = repository.getExtensionPoints();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Content & AI Ecosystem'),
        backgroundColor: Colors.deepPurple,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Modular content and AI architecture',
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              const Text('Content packs and AI capabilities are now defined as independent, interchangeable modules for future growth.'),
              const SizedBox(height: 20),
              _SectionCard(
                title: 'Content packs',
                children: packs.map((pack) => _PackTile(pack: pack)).toList(),
              ),
              const SizedBox(height: 16),
              _SectionCard(
                title: 'AI services',
                children: services.map((service) => _ServiceTile(service: service)).toList(),
              ),
              const SizedBox(height: 16),
              _SectionCard(
                title: 'Extension points',
                children: extensionPoints.map((point) => _ExtensionTile(point: point)).toList(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SectionCard extends StatelessWidget {
  const _SectionCard({required this.title, required this.children});

  final String title;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            ...children,
          ],
        ),
      ),
    );
  }
}

class _PackTile extends StatelessWidget {
  const _PackTile({required this.pack});

  final dynamic pack;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(pack.title, style: const TextStyle(fontWeight: FontWeight.bold)),
          Text('${pack.version} • ${pack.description}'),
        ],
      ),
    );
  }
}

class _ServiceTile extends StatelessWidget {
  const _ServiceTile({required this.service});

  final dynamic service;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(service.name, style: const TextStyle(fontWeight: FontWeight.bold)),
          Text(service.description),
        ],
      ),
    );
  }
}

class _ExtensionTile extends StatelessWidget {
  const _ExtensionTile({required this.point});

  final dynamic point;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(point.name, style: const TextStyle(fontWeight: FontWeight.bold)),
          Text(point.description),
        ],
      ),
    );
  }
}
