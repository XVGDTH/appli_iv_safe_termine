import 'package:flutter/material.dart';

// Notification data model
class NotificationData {
  final String id;
  final String title;
  final String body;
  final String date;
  final String sender;
  final bool isRead;
  final String? imageUrl;

  NotificationData({
    required this.id,
    required this.title,
    required this.body,
    required this.date,
    required this.sender,
    this.isRead = false,
    this.imageUrl,
  });
}

class Mynotifications extends StatefulWidget {
  const Mynotifications({super.key});

  @override
  State<Mynotifications> createState() => _MynotificationsState();
}

class _MynotificationsState extends State<Mynotifications> {
  List<NotificationData> notifications = [
    NotificationData(
      id: "1",
      title: "Nouvelle mise à jour",
      body:
          "La version 2.0 de l'application est disponible avec des nouvelles fonctionnalités.",
      date: "2025-08-20 10:30",
      sender: "Support App",
      isRead: false,
      imageUrl: "https://via.placeholder.com/150",
    ),
    NotificationData(
      id: "2",
      title: "Promotion spéciale",
      body:
          "Profitez de 50% de réduction sur tous les produits jusqu'à dimanche.",
      date: "2025-08-19 14:00",
      sender: "les Devellopeurs",
      isRead: false,
    ),
    NotificationData(
      id: "3",
      title: "Rappel",
      body: "N'oubliez pas votre rendez-vous demain à 15h.",
      date: "2025-08-18 09:15",
      sender: "Dr Datoro",
      isRead: false,
    ),
  ];

  bool _showOnlyUnread = false;

  void _toggleFilter() {
    setState(() {
      _showOnlyUnread = !_showOnlyUnread;
    });
  }

  void _deleteNotification(String id) {
    setState(() {
      notifications.removeWhere((notification) => notification.id == id);
    });
    // Optional: Show a snackbar to confirm deletion
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text("Notification supprimée")));
  }

  void _refreshNotifications() {
    setState(() {
      notifications.insert(
        0,
        NotificationData(
          id: DateTime.now().millisecondsSinceEpoch.toString(),
          title: "Nouvelle Notification",
          body: "Ceci est une nouvelle notification ajoutée.",
          date: DateTime.now().toString().substring(0, 16),
          sender: "Système",
          isRead: false,
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final filteredNotifications = _showOnlyUnread
        ? notifications.where((notif) => !notif.isRead).toList()
        : notifications;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Notifications"),
        backgroundColor: Theme.of(context).primaryColor,
        actions: [
          IconButton(
            icon: Icon(
              _showOnlyUnread ? Icons.filter_alt : Icons.filter_alt_off,
              color: Colors.white,
            ),
            onPressed: _toggleFilter,
            tooltip: _showOnlyUnread
                ? "Afficher toutes les notifications"
                : "Afficher seulement non lues",
          ),
          IconButton(
            icon: const Icon(Icons.refresh, color: Colors.white),
            onPressed: _refreshNotifications,
            tooltip: "Actualiser",
          ),
        ],
      ),
      body: filteredNotifications.isEmpty
          ? const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.notifications_none, size: 64, color: Colors.grey),
                  SizedBox(height: 16),
                  Text(
                    "Aucune notification",
                    style: TextStyle(fontSize: 18, color: Colors.grey),
                  ),
                ],
              ),
            )
          : ListView.builder(
              itemCount: filteredNotifications.length,
              itemBuilder: (context, index) {
                final notif = filteredNotifications[index];
                return Dismissible(
                  key: Key(notif.id),
                  direction: DismissDirection.endToStart,
                  onDismissed: (direction) => _deleteNotification(notif.id),
                  background: Container(
                    color: Colors.red,
                    alignment: Alignment.centerRight,
                    padding: const EdgeInsets.only(right: 20),
                    child: const Icon(Icons.delete, color: Colors.white),
                  ),
                  child: Card(
                    elevation: notif.isRead ? 2 : 4,
                    margin: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 6,
                    ),
                    child: ListTile(
                      contentPadding: const EdgeInsets.all(12),
                      leading:
                          notif.imageUrl != null && notif.imageUrl!.isNotEmpty
                          ? CircleAvatar(
                              backgroundImage: NetworkImage(notif.imageUrl!),
                              radius: 24,
                              onBackgroundImageError: (_, __) =>
                                  const Icon(Icons.error),
                            )
                          : CircleAvatar(
                              backgroundColor: Colors.blueAccent.withOpacity(
                                0.1,
                              ),
                              child: const Icon(
                                Icons.notifications,
                                color: Colors.blueAccent,
                              ),
                              radius: 24,
                            ),
                      title: Text(
                        notif.title,
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: notif.isRead ? Colors.grey : Colors.black,
                          fontSize: 16,
                        ),
                      ),
                      subtitle: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const SizedBox(height: 4),
                          Text(
                            notif.body,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(fontSize: 14),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            "De: ${notif.sender} • ${notif.date}",
                            style: const TextStyle(
                              color: Colors.grey,
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                      trailing: Icon(
                        notif.isRead
                            ? Icons.mark_email_read
                            : Icons.mark_email_unread,
                        color: notif.isRead ? Colors.green : Colors.red,
                        size: 20,
                      ),
                      onTap: () {
                        setState(() {
                          notifications[notifications.indexWhere(
                            (n) => n.id == notif.id,
                          )] = NotificationData(
                            id: notif.id,
                            title: notif.title,
                            body: notif.body,
                            date: notif.date,
                            sender: notif.sender,
                            isRead: true,
                            imageUrl: notif.imageUrl,
                          );
                        });

                        showModalBottomSheet(
                          context: context,
                          isScrollControlled: true,
                          shape: const RoundedRectangleBorder(
                            borderRadius: BorderRadius.vertical(
                              top: Radius.circular(20),
                            ),
                          ),
                          builder: (context) => DraggableScrollableSheet(
                            initialChildSize: 0.9,
                            minChildSize: 0.5,
                            maxChildSize: 0.95,
                            expand: false,
                            builder: (context, scrollController) =>
                                SingleChildScrollView(
                                  controller: scrollController,
                                  child: Padding(
                                    padding: const EdgeInsets.all(16.0),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Center(
                                          child: Container(
                                            width: 40,
                                            height: 5,
                                            margin: const EdgeInsets.only(
                                              bottom: 16,
                                            ),
                                            decoration: BoxDecoration(
                                              color: Colors.grey[300],
                                              borderRadius:
                                                  BorderRadius.circular(2.5),
                                            ),
                                          ),
                                        ),
                                        Text(
                                          notif.title,
                                          style: const TextStyle(
                                            fontSize: 20,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                        const SizedBox(height: 16),
                                        if (notif.imageUrl != null &&
                                            notif.imageUrl!.isNotEmpty)
                                          ClipRRect(
                                            borderRadius: BorderRadius.circular(
                                              8,
                                            ),
                                            child: Image.network(
                                              notif.imageUrl!,
                                              height: 200,
                                              width: double.infinity,
                                              fit: BoxFit.cover,
                                              errorBuilder:
                                                  (
                                                    context,
                                                    error,
                                                    stackTrace,
                                                  ) => const Icon(
                                                    Icons.error,
                                                    size: 50,
                                                    color: Colors.red,
                                                  ),
                                            ),
                                          ),
                                        const SizedBox(height: 16),
                                        Text(
                                          notif.body,
                                          style: const TextStyle(fontSize: 16),
                                        ),
                                        const SizedBox(height: 16),
                                        Text(
                                          "Envoyé par : ${notif.sender}",
                                          style: const TextStyle(
                                            color: Colors.grey,
                                          ),
                                        ),
                                        Text(
                                          "Date : ${notif.date}",
                                          style: const TextStyle(
                                            color: Colors.grey,
                                          ),
                                        ),
                                        Text(
                                          "Statut : ${notif.isRead ? 'Lu' : 'Non lu'}",
                                          style: const TextStyle(
                                            color: Colors.grey,
                                          ),
                                        ),
                                        const SizedBox(height: 16),
                                        Align(
                                          alignment: Alignment.centerRight,
                                          child: TextButton(
                                            onPressed: () {
                                              _deleteNotification(notif.id);
                                              Navigator.pop(
                                                context,
                                              ); // Close the bottom sheet
                                            },
                                            child: const Text(
                                              "Supprimer",
                                              style: TextStyle(
                                                color: Colors.red,
                                              ),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                          ),
                        );
                      },
                    ),
                  ),
                );
              },
            ),
    );
  }
}
