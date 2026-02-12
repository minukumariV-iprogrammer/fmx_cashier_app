import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../theme/app_theme.dart';

class SearchableSingleSelectInput extends StatefulWidget {
  final List<String> items;
  final String? labelText;
  final String? hintText;
  final String? selectedValue;
  final ValueChanged<String> onChanged;
  final bool? isEnabled;
  final bool? isRequired;
  final String? errorText;

  const SearchableSingleSelectInput({
    required this.items, required this.onChanged, super.key,
    this.labelText,
    this.hintText,
    this.selectedValue,
    this.isEnabled = true,
    this.isRequired = false,
    this.errorText,
  });

  @override
  State<SearchableSingleSelectInput> createState() =>
      _SearchableSingleSelectInputState();
}

class _SearchableSingleSelectInputState extends State<SearchableSingleSelectInput> {
  String? _selectedValue;

  @override
  void initState() {
    super.initState();
    _selectedValue = widget.selectedValue;
  }

  @override
  void didUpdateWidget(covariant SearchableSingleSelectInput oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.selectedValue != oldWidget.selectedValue) {
      setState(() {
        _selectedValue = widget.selectedValue;
      });
    }
  }

  void _showSearchableSelectSheet() {
    var tempSelectedValue = _selectedValue;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16.r)),
      ),
      builder: (context) {
        final searchController = TextEditingController();
        var searchQuery = '';

        return Container(
          constraints: BoxConstraints(
            maxHeight: MediaQuery.of(context).size.height * 0.9,
          ),
          child: StatefulBuilder(
            builder: (context, setModalState) {
              final filteredItems = searchQuery.isEmpty
                  ? widget.items
                  : widget.items
                  .where((item) =>
                  item.toLowerCase().contains(searchQuery.toLowerCase()))
                  .toList();

              return Padding(
                padding: EdgeInsets.only(
                    bottom: MediaQuery.of(context).viewInsets.bottom),
                child: SafeArea(
                  child: Padding(
                    padding: EdgeInsets.all(16.r),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Text(
                          widget.labelText ?? 'Select an Option',
                          textAlign: TextAlign.center,
                          style: Theme.of(context).textTheme.labelMedium?.copyWith(fontSize: 13.sp, color: AppTheme.textBlack),
                        ),
                        const Divider(height: 24.0),
                        TextField(
                          controller: searchController,
                          autofocus: true,
                          decoration: InputDecoration(
                            labelText: 'Search',
                            hintText: 'Type to find an option...',
                            prefixIcon: const Icon(Icons.search),
                            suffixIcon: searchController.text.isNotEmpty
                                ? IconButton(
                              icon: const Icon(Icons.clear),
                              onPressed: () {
                                setModalState(() {
                                  searchController.clear();
                                  searchQuery = '';
                                });
                              },
                            )
                                : null,
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12.r),
                            ),
                          ),
                          onChanged: (value) {
                            setModalState(() {
                              searchQuery = value;
                            });
                          },
                        ),
                        SizedBox(height: 13.h),

                        Flexible(
                          child: filteredItems.isEmpty
                              ? Center(
                            child: Padding(
                              padding: EdgeInsets.symmetric(vertical: 24.h),
                              child: Text(
                                'No options found.',
                                style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: AppTheme.grey),
                                textAlign: TextAlign.center,
                              ),
                            ),
                          )
                              : ListView.builder(
                            shrinkWrap: true,
                            padding: EdgeInsets.symmetric(vertical: 4.h),
                            itemCount: filteredItems.length,
                            itemBuilder: (context, index) {
                              final item = filteredItems[index];
                              final isSelected = tempSelectedValue == item;
                              return ListTile(
                                contentPadding: EdgeInsets.only(left: 10.w),
                                minVerticalPadding: 0,
                                title: Text(item, style: Theme.of(context).textTheme.labelMedium?.copyWith(fontSize: 13.sp, color: AppTheme.textBlack)),
                                trailing: isSelected
                                    ? const Icon(Icons.check, color: AppTheme.primaryColor)
                                    : null,
                                shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(8.r)
                                ),
                                tileColor: isSelected ? AppTheme.primaryColor.withValues(alpha:0.1) : null,
                                onTap: () {
                                  tempSelectedValue = item;
                                  Navigator.pop(context, tempSelectedValue);
                                },
                              );
                            },
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        );
      },
    ).then((selectedValueFromSheet) {
      if (selectedValueFromSheet != null) {
        setState(() {
          _selectedValue = selectedValueFromSheet;
        });
        widget.onChanged(selectedValueFromSheet);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme.labelMedium;

    return IgnorePointer(
      ignoring: !(widget.isEnabled ?? true),
      child: InkWell(
        onTap: _showSearchableSelectSheet,
        child: InputDecorator(
          decoration: InputDecoration(
            errorText: widget.errorText,
            floatingLabelBehavior: FloatingLabelBehavior.always,
            labelText: widget.labelText,
            labelStyle: textTheme?.copyWith(
              fontWeight: FontWeight.w400,
              fontSize: 16.sp,
              color: AppTheme.primaryColor,
            ),
            hintText: (_selectedValue == null) ? widget.hintText : '',
            hintStyle: textTheme?.copyWith(
                fontWeight: FontWeight.w400,
                fontSize: 14.sp,
                color: AppTheme.grey
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8.0),
              borderSide: BorderSide(color: Colors.grey[400]!),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8.0),
              borderSide: const BorderSide(color: AppTheme.primaryColor, width: 2.0),
            ),
            disabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8.0),
              borderSide: BorderSide(color: Colors.grey[300]!),
            ),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  _selectedValue ?? widget.hintText ?? '',
                  style: textTheme?.copyWith(
                    fontWeight: FontWeight.w400,
                    fontSize: 16.sp,
                    color: _selectedValue == null ? AppTheme.grey : Colors.black,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              Icon(Icons.arrow_drop_down, color: Colors.grey[700]),
            ],
          ),
        ),
      ),
    );
  }
}