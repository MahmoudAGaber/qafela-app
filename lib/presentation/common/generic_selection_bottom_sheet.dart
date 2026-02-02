import 'package:flutter/material.dart';

class GenericSelectionBottomSheet<T> extends StatefulWidget {
  final String title;
  final List<T> items;
  final String searchHint;
  final T? selected;
  final String Function(T) itemLabel;
  final void Function(T) onSelected;
  final String confirmText;
  final Color? confirmColor;
  final bool showSearch;

  const GenericSelectionBottomSheet({
    super.key,
    required this.title,
    required this.items,
    required this.itemLabel,
    required this.onSelected,
    this.selected,
    this.searchHint = 'Search',
    this.confirmText = 'Confirm',
    this.confirmColor,
    this.showSearch = true,
  });

  @override
  State<GenericSelectionBottomSheet<T>> createState() => _GenericSelectionBottomSheetState<T>();
}

class _GenericSelectionBottomSheetState<T> extends State<GenericSelectionBottomSheet<T>> {
  late List<T> filteredItems;
  T? selected;
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    filteredItems = widget.items;
    selected = widget.selected;
    _searchController.addListener(_onSearch);
  }

  void _onSearch() {
    setState(() {
      filteredItems = widget.items
          .where((item) => widget.itemLabel(item)
              .toLowerCase()
              .contains(_searchController.text.toLowerCase()))
          .toList();
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: MediaQuery.of(context).viewInsets,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 16.0),
            child: Text(widget.title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
          ),
          if (widget.showSearch)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8),
              child: TextField(
                controller: _searchController,
                decoration: InputDecoration(
                  hintText: widget.searchHint,
                  prefixIcon: const Icon(Icons.search),
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
                  filled: true,
                  fillColor: Colors.grey[200],
                ),
              ),
            ),
          Flexible(
            child: ListView.separated(
              shrinkWrap: true,
              itemCount: filteredItems.length,
              separatorBuilder: (_, __) => const Divider(height: 1),
              itemBuilder: (context, index) {
                final item = filteredItems[index];
                return RadioListTile<T>(
                  value: item,
                  groupValue: selected,
                  onChanged: (val) => setState(() => selected = val),
                  title: Text(widget.itemLabel(item)),
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: widget.confirmColor ?? Theme.of(context).primaryColor,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
                onPressed: selected != null ? () {
                  widget.onSelected(selected!);
                  Navigator.of(context).pop();
                } : null,
                child: Text(widget.confirmText),
              ),
            ),
          ),
        ],
      ),
    );
  }
} 