import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/theme/app_theme.dart';
import '../bloc/reward_calculator_bloc.dart';

class SearchableSingleSelectInput extends StatelessWidget {
  final String? labelText;
  final String? hintText;
  final String? selectedValue;
  final VoidCallback onTap;
  final bool? isEnabled;
  final bool? isRequired;
  final String? errorText;

  const SearchableSingleSelectInput({
    required this.onTap,
    super.key,
    this.labelText,
    this.hintText,
    this.selectedValue,
    this.isEnabled = true,
    this.isRequired = false,
    this.errorText,
  });

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme.labelMedium;

    return IgnorePointer(
      ignoring: !(isEnabled ?? true),
      child: GestureDetector(
        onTap: onTap,
        child: InputDecorator(
          decoration: InputDecoration(
            errorText: errorText,
            floatingLabelBehavior: FloatingLabelBehavior.always,
            labelText: labelText,
            labelStyle: textTheme?.copyWith(
              fontWeight: FontWeight.w400,
              fontSize: 16.sp,
              color: AppTheme.primaryColor,
            ),
            hintText: (selectedValue == null) ? hintText : '',
            hintStyle:
            textTheme?.copyWith(fontWeight: FontWeight.w400, fontSize: 14.sp, color: AppTheme.grey),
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
                  selectedValue ?? hintText ?? '',
                  style: textTheme?.copyWith(
                    fontWeight: FontWeight.w400,
                    fontSize: 16.sp,
                    color: selectedValue == null ? AppTheme.grey : Colors.black,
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

class SearchableSheetContent extends StatefulWidget {
  const SearchableSheetContent({super.key});

  @override
  State<SearchableSheetContent> createState() => _SearchableSheetContentState();
}

class _SearchableSheetContentState extends State<SearchableSheetContent> {
  final _scrollController = ScrollController();
  final _searchController = TextEditingController();
  String _searchText = '';

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
    _searchController.addListener(_onSearchChanged);
  }

  @override
  void dispose() {
    _scrollController
      ..removeListener(_onScroll)
      ..dispose();
    _searchController
      ..removeListener(_onSearchChanged)
      ..dispose();
    super.dispose();
  }

  void _onSearchChanged() {
    setState(() {
      _searchText = _searchController.text;
    });
  }

  void _onScroll() {
    if (_isBottom) {
      final currentFrom = context.read<RewardCalculatorBloc>().state.currentFrom;
      context.read<RewardCalculatorBloc>().add(FetchMoreStores(from: currentFrom));
    }
  }

  bool get _isBottom {
    if (!_scrollController.hasClients) return false;
    final maxScroll = _scrollController.position.maxScrollExtent;
    final currentScroll = _scrollController.offset;
    return currentScroll >= (maxScroll * 0.9);
  }

  @override
  Widget build(BuildContext context) => Container(
      constraints: BoxConstraints(
        maxHeight: MediaQuery.of(context).size.height * 0.6 ,
      ),
      child: Padding(
        padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
        child: SafeArea(
          child: Padding(
            padding: EdgeInsets.all(16.r),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  'Select a Store',
                  textAlign: TextAlign.center,
                  style: Theme.of(context)
                      .textTheme
                      .labelMedium
                      ?.copyWith(fontSize: 13.sp, color: AppTheme.textBlack),
                ),
                const Divider(height: 24.0),
                TextField(
                  controller: _searchController,
                  autofocus: true,
                  decoration: InputDecoration(
                    labelText: 'Search',
                    hintText: 'Type to find a store...',
                    prefixIcon: const Icon(Icons.search),
                    suffixIcon: _searchText.trim().isNotEmpty
                        ? IconButton(
                      icon: const Icon(Icons.clear),
                      onPressed: () {
                        setState(() {
                          _searchText = '';
                        });
                        _searchController.clear();
                        final currentFrom = context.read<RewardCalculatorBloc>().state.currentFrom;
                        context
                            .read<RewardCalculatorBloc>()
                            .add(FetchStores(searchQuery: '', from: currentFrom));
                      },
                    )
                        : null,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12.r),
                    ),
                  ),
                  onChanged: (value) {
                    setState(() {
                      _searchText = value;
                    });
                    final currentFrom = context.read<RewardCalculatorBloc>().state.currentFrom;
                    context.read<RewardCalculatorBloc>().add(FetchStores(searchQuery: value, from: currentFrom));
                  },
                ),
                SizedBox(height: 13.h),
                Expanded(
                  child: BlocBuilder<RewardCalculatorBloc, RewardCalculatorState>(
                    builder: (context, state) {
                      switch (state.status) {
                        case StoreStatus.failure:
                          return const Center(child: Text('Failed to fetch stores'));
                        case StoreStatus.initial:
                        case StoreStatus.loading:
                          return const Center(child: CircularProgressIndicator());
                        case StoreStatus.success:
                        case StoreStatus.loadingMore:
                          if (state.stores.isEmpty) {
                            return const Center(child: Text('No stores found'));
                          }
                          return Column(
                            children: [
                              Expanded(
                                child: ListView.builder(
                                  controller: _scrollController,
                                  itemCount: state.stores.length,
                                  itemBuilder: (BuildContext context, int index) {
                                    final store = state.stores[index];
                                    final isSelected = state.selectedStore == store;
                                    return ListTile(
                                      title: Text(store.name,style: Theme.of(context).textTheme.labelMedium?.copyWith(fontSize: 13.sp, color: AppTheme.textBlack)),
                                      trailing: isSelected
                                          ? const Icon(Icons.check, color: AppTheme.primaryColor)
                                          : null,
                                      shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(8.r)
                                      ),
                                      onTap: () {
                                        context.read<RewardCalculatorBloc>().add(StoreSelected(store));
                                        Navigator.pop(context);
                                      },
                                    );
                                  },
                                ),
                              ),
                              if (state.status == StoreStatus.loadingMore)
                                const Padding(
                                  padding: EdgeInsets.only(top: 8.0),
                                  child: CircularProgressIndicator(),
                                ),
                            ],
                          );
                      }
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
}