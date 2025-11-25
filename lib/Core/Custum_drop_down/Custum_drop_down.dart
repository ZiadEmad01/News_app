import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

import '../ColorsManager/Colors_Manager.dart';

class CustumDropdownItems extends StatefulWidget {
  const CustumDropdownItems({
    super.key,
    required this.label,
    required this.selectedItem,
    required this.menuItems,
  });

  final String label;
  final String selectedItem;
  final List<String> menuItems;

  @override
  State<CustumDropdownItems> createState() => _CustumDropdownItemsState();
}

class _CustumDropdownItemsState extends State<CustumDropdownItems> {
  late String currentValue;

  @override
  void initState() {
    super.initState();
    currentValue = widget.selectedItem;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            widget.label,
            style: Theme.of(context).textTheme.labelMedium,
          ),
          SizedBox(height: 16.h),

          Container(
            padding: REdgeInsets.symmetric(horizontal: 16, vertical: 8),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(14.r),
              border: Border.all(color: ColorsManager.white, width: 1),
            ),
            width: double.infinity,
            child: Row(
              children: [
                Text(
                  currentValue,
                  style: GoogleFonts.inter(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: ColorsManager.white,
                  ),
                ),
                const Spacer(),

                DropdownButton<String>(
                  value: null,
                  underline: Container(),
                  dropdownColor: ColorsManager.black,
                  iconEnabledColor: Colors.white,

                  items: widget.menuItems
                      .map(
                        (item) => DropdownMenuItem(
                      value: item,
                      child: Text(
                        item,
                        style: const TextStyle(color: Colors.white),
                      ),
                    ),
                  )
                      .toList(),

                  onChanged: (value) {
                    setState(() {
                      currentValue = value!;
                    });
                  },
                ),

              ],
            ),
          ),
        ],
      ),
    );
  }
}
