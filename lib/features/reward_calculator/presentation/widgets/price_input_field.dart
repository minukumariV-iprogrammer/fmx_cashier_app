import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../bloc/reward_calculator_bloc.dart';

class PriceInputField extends StatefulWidget {
  const PriceInputField({super.key});

  @override
  State<PriceInputField> createState() => _PriceInputFieldState();
}

class _PriceInputFieldState extends State<PriceInputField> {
  late final TextEditingController _priceController;
  bool _isButtonActive = false;

  @override
  void initState() {
    super.initState();
    _priceController = TextEditingController();
    _priceController.addListener(_validateInput);
  }

  void _validateInput() {
    final text = _priceController.text;
    final number = int.tryParse(text);
    final shouldBeActive = number != null && number > 0;
    if (shouldBeActive != _isButtonActive) {
      setState(() {
        _isButtonActive = shouldBeActive;
      });
    }
  }

  @override
  void dispose() {
    _priceController.removeListener(_validateInput);
    _priceController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => TextFormField(
      controller: _priceController,
      decoration: InputDecoration(
        hintText: 'Enter Product Price',
        labelText: 'Product Price',
        counterText: "",
        suffix: OutlinedButton(
          onPressed: _isButtonActive
              ? () {
            context.read<RewardCalculatorBloc>().add( CalculateReward(
              mrp: _priceController.text.isNotEmpty ? double.parse(_priceController.text) : 0,
              storeSubcategoryMappingId: num.tryParse(context.read<RewardCalculatorBloc>().state.selectedSubCategory!.subCategoryId.toString()) ?? 0,
              storeId: context.read<RewardCalculatorBloc>().state.selectedStore!.storeId,
            ));
            FocusScope.of(context).unfocus();
          }
              : null,
          style: OutlinedButton.styleFrom(
            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
            minimumSize: Size.zero,
            padding: EdgeInsets.symmetric(horizontal: 8.h, vertical: 8.h),
            side: BorderSide(
              color: _isButtonActive
                  ? Theme.of(context).colorScheme.primary
                  : Colors.grey.shade400,
            ),
          ),
          child: const Text('Calculate'),
        ),
      ),
      style: Theme.of(context).textTheme.labelSmall?.copyWith(
        fontSize: 16.sp,
        fontWeight: FontWeight.w500,
      ),
      // Use a number keyboard for better user experience
      keyboardType: TextInputType.number,
      textInputAction: TextInputAction.done,
      maxLength: 40,
      showCursor: true,
      inputFormatters: [
        FilteringTextInputFormatter.digitsOnly,
      ],
      enableInteractiveSelection: true,
    );
}