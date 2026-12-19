import 'package:flutter/material.dart';

class TaskItem extends StatelessWidget {
  final String title;
  final String description;
  final bool isCompleted;
  final VoidCallback onToggleCompleted;
  final VoidCallback onEdit;
  final VoidCallback onDelete;
  final VoidCallback? onTap;
  final String? timeLabel;

  const TaskItem({
    super.key,
    required this.title,
    required this.description,
    required this.isCompleted,
    required this.onToggleCompleted,
    required this.onEdit,
    required this.onDelete,
    this.onTap,
    this.timeLabel,
  });

  @override
  Widget build(BuildContext context) {
    final statusColor = isCompleted
        ? const Color(0xFF22A06A)
        : const Color(0xFFF59A3D);
    final statusBg = isCompleted
        ? const Color(0xFFEAF8F1)
        : const Color(0xFFFFF4E8);

    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0xFFEAECF2)),
        boxShadow: const [
          BoxShadow(
            color: Color(0x0A1F2430),
            blurRadius: 16,
            offset: Offset(0, 6),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(20),
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                InkWell(
                  onTap: onToggleCompleted,
                  borderRadius: BorderRadius.circular(10),
                  child: Container(
                    width: 24,
                    height: 24,
                    margin: const EdgeInsets.only(top: 2),
                    decoration: BoxDecoration(
                      color: isCompleted
                          ? const Color(0xFF7C5CFC)
                          : Colors.white,
                      borderRadius: BorderRadius.circular(7),
                      border: Border.all(
                        color: isCompleted
                            ? const Color(0xFF7C5CFC)
                            : const Color(0xFFC9CEDA),
                        width: 1.6,
                      ),
                    ),
                    child: isCompleted
                        ? const Icon(
                            Icons.check,
                            size: 16,
                            color: Colors.white,
                          )
                        : null,
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: Text(
                              title,
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w700,
                                color: isCompleted
                                    ? const Color(0xFF8A90A0)
                                    : const Color(0xFF1F2430),
                                decoration: isCompleted
                                    ? TextDecoration.lineThrough
                                    : TextDecoration.none,
                                decorationColor: const Color(0xFFB8BFCC),
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 5,
                            ),
                            decoration: BoxDecoration(
                              color: statusBg,
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Text(
                              isCompleted ? 'Completed' : 'Pending',
                              style: TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.w700,
                                color: statusColor,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 6),
                      Text(
                        description.isEmpty ? 'No description added' : description,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 14,
                          height: 1.4,
                          color: description.isEmpty
                              ? const Color(0xFF9CA3AF)
                              : const Color(0xFF6B7280),
                          fontStyle: description.isEmpty
                              ? FontStyle.italic
                              : FontStyle.normal,
                        ),
                      ),
                      if (timeLabel != null) ...[
                        const SizedBox(height: 10),
                        Row(
                          children: [
                            Icon(
                              Icons.schedule_rounded,
                              size: 15,
                              color: isCompleted
                                  ? const Color(0xFF22A06A)
                                  : const Color(0xFF7C5CFC),
                            ),
                            const SizedBox(width: 6),
                            Text(
                              timeLabel!,
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                                color: isCompleted
                                    ? const Color(0xFF22A06A)
                                    : const Color(0xFF7C5CFC),
                              ),
                            ),
                            const Spacer(),
                            Text(
                              isCompleted ? 'Done' : 'In progress',
                              style: const TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.w600,
                                color: Color(0xFF9CA3AF),
                              ),
                            ),
                          ],
                        ),
                      ],
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          _ActionPill(
                            icon: Icons.edit_outlined,
                            label: 'Edit',
                            color: const Color(0xFF7C5CFC),
                            background: const Color(0xFFF3F0FF),
                            onTap: onEdit,
                          ),
                          const SizedBox(width: 8),
                          _ActionPill(
                            icon: Icons.delete_outline_rounded,
                            label: 'Delete',
                            color: const Color(0xFFE05A5A),
                            background: const Color(0xFFFFF1F1),
                            onTap: onDelete,
                          ),
                          const Spacer(),
                          Icon(
                            Icons.arrow_forward_ios_rounded,
                            size: 14,
                            color: Colors.grey.shade400,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _ActionPill extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;
  final Color background;
  final VoidCallback onTap;

  const _ActionPill({
    required this.icon,
    required this.label,
    required this.color,
    required this.background,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(10),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
        decoration: BoxDecoration(
          color: background,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 15, color: color),
            const SizedBox(width: 5),
            Text(
              label,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: color,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
