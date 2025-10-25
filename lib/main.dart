import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';

void main() {
  runApp(const TempoDemoApp());
}

class TempoDemoApp extends StatelessWidget {
  const TempoDemoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Tempo - Démo Portfolio',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF667eea),
          brightness: Brightness.light,
        ),
      ),
      darkTheme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF667eea),
          brightness: Brightness.dark,
        ),
      ),
      home: const TempoDemoHome(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class TempoDemoHome extends StatefulWidget {
  const TempoDemoHome({super.key});

  @override
  State<TempoDemoHome> createState() => _TempoDemoHomeState();
}

class _TempoDemoHomeState extends State<TempoDemoHome> {
  int _selectedIndex = 0;
  
  // Données de démonstration
  final List<Map<String, dynamic>> _events = [
    {
      'id': 1,
      'title': 'Réunion équipe développement',
      'description': 'Discussion sur les nouvelles fonctionnalités et la roadmap',
      'date': '2024-01-15',
      'time': '09:00 - 10:30',
      'location': 'Salle de conférence A',
      'contacts': ['Marie Dubois', 'Pierre Martin']
    },
    {
      'id': 2,
      'title': 'Formation Flutter',
      'description': 'Session de formation sur Flutter et Dart',
      'date': '2024-01-18',
      'time': '14:00 - 17:00',
      'location': 'Centre de formation',
      'contacts': ['Sophie Leroy', 'Alexandre Moreau']
    },
    {
      'id': 3,
      'title': 'Conférence Tech',
      'description': 'Présentation des dernières tendances technologiques',
      'date': '2024-01-22',
      'time': 'Toute la journée',
      'location': 'Palais des Congrès',
      'contacts': ['Julie Bernard', 'Thomas Petit']
    }
  ];

  final List<Map<String, dynamic>> _contacts = [
    {
      'id': 1,
      'name': 'Marie Dubois',
      'title': 'Développeuse Senior',
      'company': 'TechCorp',
      'email': 'marie.dubois@techcorp.com',
      'phone': '+33 6 12 34 56 78',
      'avatar': 'MD'
    },
    {
      'id': 2,
      'name': 'Pierre Martin',
      'title': 'Chef de projet',
      'company': 'InnovateLab',
      'email': 'pierre.martin@innovatelab.fr',
      'phone': '+33 6 98 76 54 32',
      'avatar': 'PM'
    },
    {
      'id': 3,
      'name': 'Sophie Leroy',
      'title': 'Formatrice',
      'company': 'CodeAcademy',
      'email': 'sophie.leroy@codeacademy.com',
      'phone': '+33 6 11 22 33 44',
      'avatar': 'SL'
    },
    {
      'id': 4,
      'name': 'Alexandre Moreau',
      'title': 'Développeur Mobile',
      'company': 'MobileFirst',
      'email': 'alexandre.moreau@mobilefirst.com',
      'phone': '+33 6 55 66 77 88',
      'avatar': 'AM'
    }
  ];

  final List<Map<String, dynamic>> _articles = [
    {
      'id': 1,
      'title': 'Guide complet Flutter 3.0',
      'source': 'Flutter.dev',
      'url': 'https://flutter.dev/docs',
      'summary': 'Documentation officielle complète pour développer des applications Flutter modernes avec les dernières fonctionnalités.',
      'tags': ['flutter', 'mobile', 'dart', 'développement'],
      'isLocal': false
    },
    {
      'id': 2,
      'title': 'Architecture MVVM avec Riverpod',
      'source': 'Local',
      'url': null,
      'summary': 'Notes personnelles sur l\'implémentation de l\'architecture MVVM en utilisant Riverpod pour la gestion d\'état dans Flutter.',
      'tags': ['architecture', 'riverpod', 'mvvm', 'flutter'],
      'isLocal': true
    },
    {
      'id': 3,
      'title': 'Base de données avec Drift',
      'source': 'Drift Documentation',
      'url': 'https://drift.simonbinder.eu/',
      'summary': 'Guide d\'utilisation de Drift, l\'ORM SQLite pour Flutter, avec exemples pratiques et bonnes pratiques.',
      'tags': ['base de données', 'sqlite', 'drift', 'orm'],
      'isLocal': false
    }
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Row(
          children: [
            Icon(Icons.access_time, color: Color(0xFF667eea)),
            SizedBox(width: 8),
            Text('Tempo - Démo Portfolio'),
          ],
        ),
        backgroundColor: Theme.of(context).colorScheme.surface,
        elevation: 0,
      ),
      body: IndexedStack(
        index: _selectedIndex,
        children: [
          _buildHomePage(),
          _buildAgendaPage(),
          _buildContactsPage(),
          _buildArticlesPage(),
          _buildSearchPage(),
        ],
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home),
            label: 'Accueil',
          ),
          NavigationDestination(
            icon: Icon(Icons.calendar_today_outlined),
            selectedIcon: Icon(Icons.calendar_today),
            label: 'Agenda',
          ),
          NavigationDestination(
            icon: Icon(Icons.people_outlined),
            selectedIcon: Icon(Icons.people),
            label: 'Contacts',
          ),
          NavigationDestination(
            icon: Icon(Icons.article_outlined),
            selectedIcon: Icon(Icons.article),
            label: 'Articles',
          ),
          NavigationDestination(
            icon: Icon(Icons.search_outlined),
            selectedIcon: Icon(Icons.search),
            label: 'Recherche',
          ),
        ],
      ),
    );
  }

  Widget _buildHomePage() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Hero Section
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFF667eea), Color(0xFF764ba2)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(16),
            ),
            child: const Column(
              children: [
                Icon(Icons.access_time, size: 48, color: Colors.white),
                SizedBox(height: 16),
                Text(
                  'Bienvenue dans Tempo',
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                SizedBox(height: 8),
                Text(
                  'Application de gestion complète - Agenda, Contacts et Articles',
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.white70,
                  ),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          
          // Stats
          Row(
            children: [
              Expanded(
                child: _buildStatCard('Événements', _events.length, Icons.event),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: _buildStatCard('Contacts', _contacts.length, Icons.people),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: _buildStatCard('Articles', _articles.length, Icons.article),
              ),
            ],
          ),
          const SizedBox(height: 24),
          
          // Features
          const Text(
            'Fonctionnalités Principales',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),
          _buildFeatureGrid(),
        ],
      ),
    );
  }

  Widget _buildStatCard(String title, int count, IconData icon) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Theme.of(context).colorScheme.outline.withOpacity(0.2)),
      ),
      child: Column(
        children: [
          Icon(icon, size: 32, color: const Color(0xFF667eea)),
          const SizedBox(height: 8),
          Text(
            count.toString(),
            style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          Text(title, style: const TextStyle(fontSize: 12)),
        ],
      ),
    );
  }

  Widget _buildFeatureGrid() {
    final features = [
      {'icon': Icons.calendar_today, 'title': 'Agenda Intelligent', 'desc': 'Créez et gérez vos événements avec liaison automatique aux contacts'},
      {'icon': Icons.people, 'title': 'Gestion des Contacts', 'desc': 'Carnet d\'adresses complet avec photos et informations détaillées'},
      {'icon': Icons.article, 'title': 'Articles & Documents', 'desc': 'Organisez vos articles locaux et liens externes avec système de tags'},
      {'icon': Icons.search, 'title': 'Recherche Globale', 'desc': 'Recherche unifiée dans tous vos contenus avec filtres avancés'},
    ];

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 1.2,
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
      ),
      itemCount: features.length,
      itemBuilder: (context, index) {
        final feature = features[index];
        return Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.surface,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Theme.of(context).colorScheme.outline.withOpacity(0.2)),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(feature['icon'] as IconData, size: 32, color: const Color(0xFF667eea)),
              const SizedBox(height: 8),
              Text(
                feature['title'] as String,
                style: const TextStyle(fontWeight: FontWeight.bold),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 4),
              Text(
                feature['desc'] as String,
                style: TextStyle(
                  fontSize: 12,
                  color: Theme.of(context).colorScheme.onSurface.withOpacity(0.7),
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildAgendaPage() {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Agenda',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              ElevatedButton.icon(
                onPressed: () => _showAddEventDialog(),
                icon: const Icon(Icons.add),
                label: const Text('Nouvel Événement'),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Expanded(
            child: ListView.builder(
              itemCount: _events.length,
              itemBuilder: (context, index) {
                final event = _events[index];
                return Card(
                  margin: const EdgeInsets.only(bottom: 8),
                  child: ListTile(
                    leading: const CircleAvatar(
                      backgroundColor: Color(0xFF667eea),
                      child: Icon(Icons.event, color: Colors.white),
                    ),
                    title: Text(event['title']),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('${event['date']} - ${event['time']}'),
                        if (event['location'] != null) Text('📍 ${event['location']}'),
                        if (event['contacts'].isNotEmpty) 
                          Text('👥 ${event['contacts'].join(', ')}'),
                      ],
                    ),
                    onTap: () => _showEventDetail(event),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildContactsPage() {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Contacts',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              ElevatedButton.icon(
                onPressed: () => _showAddContactDialog(),
                icon: const Icon(Icons.add),
                label: const Text('Nouveau Contact'),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Expanded(
            child: GridView.builder(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 1.2,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
              ),
              itemCount: _contacts.length,
              itemBuilder: (context, index) {
                final contact = _contacts[index];
                return Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        CircleAvatar(
                          backgroundColor: const Color(0xFF667eea),
                          child: Text(
                            contact['avatar'],
                            style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          contact['name'],
                          style: const TextStyle(fontWeight: FontWeight.bold),
                          textAlign: TextAlign.center,
                        ),
                        Text(
                          contact['title'],
                          style: TextStyle(
                            fontSize: 12,
                            color: Theme.of(context).colorScheme.onSurface.withOpacity(0.7),
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildArticlesPage() {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Articles',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              ElevatedButton.icon(
                onPressed: () => _showAddArticleDialog(),
                icon: const Icon(Icons.add),
                label: const Text('Nouvel Article'),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Expanded(
            child: ListView.builder(
              itemCount: _articles.length,
              itemBuilder: (context, index) {
                final article = _articles[index];
                return Card(
                  margin: const EdgeInsets.only(bottom: 8),
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor: article['isLocal'] ? Colors.green : Colors.blue,
                      child: Icon(
                        article['isLocal'] ? Icons.folder : Icons.link,
                        color: Colors.white,
                      ),
                    ),
                    title: Text(article['title']),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(article['source']),
                        const SizedBox(height: 4),
                        Text(
                          article['summary'],
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 4),
                        Wrap(
                          spacing: 4,
                          children: (article['tags'] as List<String>).map((tag) => 
                            Chip(
                              label: Text(tag, style: const TextStyle(fontSize: 10)),
                              materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                            ),
                          ).toList(),
                        ),
                      ],
                    ),
                    onTap: () => _showArticleDetail(article),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSearchPage() {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Recherche Globale',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),
          TextField(
            decoration: const InputDecoration(
              hintText: 'Rechercher dans tous les contenus...',
              prefixIcon: Icon(Icons.search),
              border: OutlineInputBorder(),
            ),
            onChanged: (value) {
              // Implémentation de la recherche
            },
          ),
          const SizedBox(height: 16),
          const Text(
            'Résultats de recherche',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          const Text(
            'Tapez un terme de recherche pour trouver des contacts, événements ou articles',
            style: TextStyle(color: Colors.grey),
          ),
        ],
      ),
    );
  }

  void _showAddEventDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Nouvel Événement'),
        content: const Text('Fonctionnalité de démonstration - Ajout d\'événement'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Fermer'),
          ),
        ],
      ),
    );
  }

  void _showAddContactDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Nouveau Contact'),
        content: const Text('Fonctionnalité de démonstration - Ajout de contact'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Fermer'),
          ),
        ],
      ),
    );
  }

  void _showAddArticleDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Nouvel Article'),
        content: const Text('Fonctionnalité de démonstration - Ajout d\'article'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Fermer'),
          ),
        ],
      ),
    );
  }

  void _showEventDetail(Map<String, dynamic> event) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(event['title']),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('📅 ${event['date']} - ${event['time']}'),
            if (event['location'] != null) Text('📍 ${event['location']}'),
            if (event['contacts'].isNotEmpty) Text('👥 ${event['contacts'].join(', ')}'),
            const SizedBox(height: 8),
            Text(event['description']),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Fermer'),
          ),
        ],
      ),
    );
  }

  void _showArticleDetail(Map<String, dynamic> article) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(article['title']),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('📚 ${article['source']}'),
            if (article['url'] != null) Text('🔗 ${article['url']}'),
            const SizedBox(height: 8),
            Text(article['summary']),
            const SizedBox(height: 8),
            Wrap(
              spacing: 4,
              children: (article['tags'] as List<String>).map((tag) => 
                Chip(
                  label: Text(tag, style: const TextStyle(fontSize: 10)),
                  materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                ),
              ).toList(),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Fermer'),
          ),
        ],
      ),
    );
  }
}