import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'section_title.dart';

class ChipsSection extends StatelessWidget {
  final String title;
  final bool isDark;

  final List<String>? options; // ChoiceChip
  final String? selected;
  final void Function(String value)? onSelect;

  final List<String>? tags; // FilterChip
  final List<String>? selectedTags;
  final void Function(String tag, bool selected)? onToggle;

  const ChipsSection._({
    required this.title,
    required this.isDark,
    this.options,
    this.selected,
    this.onSelect,
    this.tags,
    this.selectedTags,
    this.onToggle,
  });

  factory ChipsSection.choice({
    required String title,
    required bool isDark,
    required List<String> options,
    required String selected,
    required void Function(String) onSelect,
  }) {
    return ChipsSection._(
      title: title,
      isDark: isDark,
      options: options,
      selected: selected,
      onSelect: onSelect,
    );
  }

  factory ChipsSection.tags({
    required String title,
    required bool isDark,
    required List<String> tags,
    required List<String> selectedTags,
    required void Function(String, bool) onToggle,
  }) {
    return ChipsSection._(
      title: title,
      isDark: isDark,
      tags: tags,
      selectedTags: selectedTags,
      onToggle: onToggle,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionTitle(title),
        const SizedBox(height: 10),

        if (options != null)
          Wrap(
            spacing: 8,
            children: options!.map((v) {
              final isSelected = selected == v;
              return ChoiceChip(
                label: Text(v),
                selected: isSelected,
                onSelected: (_) => onSelect?.call(v),
                selectedColor: const Color(0xFF6B4EFF),
                backgroundColor: isDark ? const Color(0xFF2A2A2A) : null,
                labelStyle: GoogleFonts.poppins(
                  color: isSelected ? Colors.white : (isDark ? Colors.white70 : Colors.black87),
                ),
              );
            }).toList(),
          ),

        if (tags != null)
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: tags!.map((t) {
              final isSel = selectedTags!.contains(t);
              return FilterChip(
                label: Text(t),
                selected: isSel,
                onSelected: (s) => onToggle?.call(t, s),
                selectedColor: const Color(0xFF6B4EFF).withOpacity(0.2),
                backgroundColor: isDark ? const Color(0xFF2A2A2A) : null,
                checkmarkColor: const Color(0xFF6B4EFF),
                labelStyle: GoogleFonts.poppins(
                  color: isDark ? Colors.white70 : Colors.black87,
                ),
              );
            }).toList(),
          ),
      ],
    );
  }
}
