enum ItemStatus { pending, bought }

class ShoopingItem {
  final String id;
  final String name;
  final bool urgent;
  final ItemStatus status;
  final DateTime createdAt;
  final DateTime? boughtAt;

  ShoopingItem({
    required this.id,
    required this.name,
    required this.urgent,
    required this.status,
    DateTime? createdAt,
    this.boughtAt,
  }) : createdAt = createdAt ?? DateTime.now();

  ShoopingItem copyWith({
    String? name,
    bool? urgent,
    ItemStatus? status,
    DateTime? boughtAt,
  }) {
    return ShoopingItem(
      id: id,
      name: name ?? this.name,
      urgent: urgent ?? this.urgent,
      status: status ?? this.status,
      createdAt: createdAt,
      boughtAt: boughtAt ?? this.boughtAt,
    );
  }
}
