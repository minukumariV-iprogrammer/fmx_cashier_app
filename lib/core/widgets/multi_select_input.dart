import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../theme/app_theme.dart';
import '../utils/ui_utils.dart';


class MultiSelectInput extends StatefulWidget {
  final List<String> options;
  final List<String> selectedValues;
  final ValueChanged<List<String>> onSelectionChanged;
  final ListTileControlAffinity controlAffinity;
  final String labelText;
  final String hintText;
  final String bottomSheetHeaderText;
  final Color iconColor;
  final bool? isRequired;
  final bool? isEnabled;
  final String? errorText;

  const MultiSelectInput({
    required this.options, required this.selectedValues, required this.onSelectionChanged, super.key,
    this.controlAffinity = ListTileControlAffinity.leading,
    this.labelText = '',
    this.hintText = '',
    this.bottomSheetHeaderText = '',
    this.iconColor = Colors.black54,
    this.isRequired = false,
    this.isEnabled = true,
    this.errorText,
  });

  @override
  MultiSelectInputState createState() => MultiSelectInputState();
}

class MultiSelectInputState extends State<MultiSelectInput> {
  List<String> _selectedValues = [];
  List<String> _allOptions = [];

  @override
  void initState() {
    super.initState();
    _selectedValues = List.from(widget.selectedValues);
    _allOptions = List.from(widget.options);
  }

  @override
  void didUpdateWidget(covariant MultiSelectInput oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.selectedValues != oldWidget.selectedValues) {
      // Use setState to ensure the UI rebuilds when props change.
      setState(() {
        _selectedValues = List.from(widget.selectedValues);
      });
    }
    if (widget.options != oldWidget.options) {
      setState(() {
        _allOptions = List.from(widget.options);
      });
    }
  }

  void _showMultiSelectBottomSheet() {
    final tempSelectedValues = List<String>.from(_selectedValues);
    final localAllOptions = List<String>.from(_allOptions);

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16.r)),
      ),
      builder: (BuildContext context) {
        final searchController = TextEditingController();
        var searchQuery = '';
        return Container(
          constraints: BoxConstraints(
            maxHeight: MediaQuery.of(context).size.height * 0.9,
          ),
          child: StatefulBuilder(
            builder: (context, setModalState) {
              void addNewOption(String option) {
                final trimmedOption = option.trim();
                if (trimmedOption.isEmpty || localAllOptions.any((o) => o.toLowerCase() == trimmedOption.toLowerCase())) {
                  return;
                }
                setModalState(() {
                  localAllOptions.add(trimmedOption);
                  tempSelectedValues.add(trimmedOption);
                });
              }

              final filteredOptions = searchQuery.isEmpty
                  ? localAllOptions
                  : localAllOptions
                  .where((option) =>
                  option.toLowerCase().contains(searchQuery.toLowerCase()))
                  .toList();

              final canAddNew = searchQuery.isNotEmpty &&
                  !localAllOptions.any((o) => o.toLowerCase() == searchQuery.toLowerCase());

              return Padding(
                padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
                child: SafeArea(
                  child: Padding(
                    padding: EdgeInsets.all(16.r),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Text(
                          widget.bottomSheetHeaderText,
                          textAlign: TextAlign.center,
                          style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w600, fontSize: 13.sp),
                        ),
                        SizedBox(height: 10.h),
                        TextField(
                          controller: searchController,
                          autofocus: true,
                          decoration: InputDecoration(
                            labelText: 'Search or Add New',
                            hintText: 'Type to find an area...',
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
                        SizedBox(height: 10.h),
                        if (canAddNew)
                          ListTile(
                            leading: const Icon(Icons.add_circle_outline, color: AppTheme.primaryColor),
                            title: Text("Add \"$searchQuery\""),
                            onTap: () {
                              addNewOption(searchQuery);
                              setModalState(() {
                                searchQuery = '';
                                searchController.clear();
                              });
                            },
                          ),
                        if (canAddNew)
                          const Divider(),
                        Expanded(
                          child: ListView.builder(
                            padding: EdgeInsets.zero,
                            itemCount: filteredOptions.length,
                            itemBuilder: (context, index) {
                              final option = filteredOptions[index];
                              final isSelected = tempSelectedValues.contains(option);
                              return CheckboxListTile(
                                contentPadding: EdgeInsets.zero,
                                materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                                activeColor: AppTheme.primaryColor,
                                controlAffinity: widget.controlAffinity,
                                title: Text(option.capitalize(),
                                  style: TextStyle(
                                      color: AppTheme.textBlack,
                                      fontSize: 13.sp,
                                      fontWeight: FontWeight.w600),
                                ),
                                value: isSelected,
                                onChanged: (bool? selected) {
                                  setModalState(() {
                                    if (selected == true) {
                                      tempSelectedValues.add(option);
                                    } else {
                                      tempSelectedValues.remove(option);
                                    }
                                  });
                                },
                              );
                            },
                          ),
                        ),
                        SizedBox(height: 16.h),
                        OutlinedButton(
                          onPressed: () {
                            setState(() {
                              _selectedValues = List.from(tempSelectedValues);
                              _allOptions = List.from(localAllOptions);
                            });
                            widget.onSelectionChanged(_selectedValues);
                            Navigator.pop(context);
                          },
                          style: OutlinedButton.styleFrom(
                              side: BorderSide(
                                color: Theme.of(context).primaryColor,
                              ),
                              minimumSize: Size(double.infinity, 48.h)
                          ),
                          child: Text(
                            'Done',
                            style: TextStyle(
                                color: Theme.of(context).primaryColor,
                                fontSize: 16.sp,
                                fontWeight: FontWeight.w600),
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
    );
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme.labelMedium;
    return IgnorePointer(
      ignoring: !(widget.isEnabled ?? true),
      child: GestureDetector(
        onTap: _showMultiSelectBottomSheet,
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
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8.r),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8.r),
              borderSide: BorderSide(color: Colors.grey.shade400),
            ),
            disabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8.r),
              borderSide: BorderSide(color: Colors.grey.shade300),
            ),
          ),
          child: ConstrainedBox(
            constraints: BoxConstraints(minHeight: 24.h),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Wrap(
                    spacing: 6.0,
                    runSpacing: 6.0,
                    children: _selectedValues.isEmpty
                        ? [
                      Padding(
                        padding: EdgeInsets.only(top: 4.h),
                        child: Text(
                          widget.hintText,
                          style: Theme.of(context)
                              .textTheme
                              .titleMedium
                              ?.copyWith(color: AppTheme.grey),
                        ),
                      )
                    ]
                        : _selectedValues.map((value) => Container(
                        padding: EdgeInsets.symmetric(horizontal: 8.r, vertical: 4.r),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(8.r),
                          color: AppTheme.color919EAB.withValues(alpha:0.25),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Flexible(
                              child: Text(value.capitalize(),
                                  overflow: TextOverflow.ellipsis,
                                  style: Theme.of(context).textTheme.labelMedium?.copyWith(fontSize: 13.sp, color: AppTheme.textBlack)),
                            ),
                            SizedBox(width: 4.w),
                            GestureDetector(
                              onTap: () {
                                setState(() {
                                  _selectedValues.remove(value);
                                  widget.onSelectionChanged(
                                      _selectedValues);
                                });
                              },
                              child: Icon(Icons.cancel,
                                  size: 16.h,
                                  color: AppTheme.color919EAB),
                            ),
                          ],
                        ),
                      )).toList(),
                  ),
                ),
                Icon(Icons.arrow_drop_down,
                    size: 28.h, color: widget.iconColor)
              ],
            ),
          ),
        ),
      ),
    );
  }
}
