import 'dart:developer';
import 'dart:io';
import 'dart:ui';

import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter/services.dart';
import 'package:hamro_bid/classes/ItemDraft.dart';
import 'package:hamro_bid/enums/Categories.dart';
import 'package:hamro_bid/enums/Conditions.dart';
import 'package:hamro_bid/imports/SomeConstants.dart';
import 'package:hamro_bid/imports/colors.dart';
import 'package:hamro_bid/pages/views/addBiddingConfirmPage.dart';
import 'package:image_picker/image_picker.dart';
import 'package:material_ui/material_ui.dart';

class AddBiddingPage extends StatefulWidget {
  const AddBiddingPage({super.key});
  @override
  State<StatefulWidget> createState() {
    return _AddBiddingPageState();
  }
}

class _AddBiddingPageState extends State<AddBiddingPage> {
  final int _totalAllowedImages = 5;
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _descController = TextEditingController();
  final TextEditingController _startAmountController = TextEditingController();
  final TextEditingController _reserveAmountController =
      TextEditingController();
  final TextEditingController _incrementController = TextEditingController();

  final List<int> _preIncrementValues = [200, 500, 1000];
  final List<int> _preTimeMinutes = [30, 60, 120, 180];

  int _chosenCategoryIdx = 0;
  int _chosenConditionIdx = 0;

  int _chosenIncrementValue = 200;
  int _chosenDurationMinutes = 60;

  bool _customIncrementOpen = false;

  final _picker = ImagePicker();
  final List<XFile> _selectedImages = [];
  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    _nameController.dispose();
    _descController.dispose();
    _startAmountController.dispose();
    _incrementController.dispose();
    _reserveAmountController.dispose();
    super.dispose();
  }

  Future<void> _pickImages() async {
    try {
      if (_totalAllowedImages - _selectedImages.length <= 0) return;
      final picked = await _picker.pickMultiImage(
        limit: (_totalAllowedImages - _selectedImages.length),
      );
      if (picked.isEmpty) return;
      final valid = picked.where((x) => _validImage(x.path)).toList();
      final rejected = picked.length - valid.length;
      if (rejected > 0 && mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text("$rejected image(s) skipped — only JPG/PNG allowed"),
          ),
        );
      }
      if (!mounted) return;
      setState(() {
        _selectedImages.addAll(valid);
      });
    } catch (_) {}
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        titleTextStyle: TextStyle(fontSize: 14, color: Colors.black),
        title: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Auction Setup",
              textAlign: TextAlign.start,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight(650),
                color: Colors.orange[900],
              ),
            ),
            Text(
              "Step 1 of 2: Item Details",
              textAlign: TextAlign.start,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight(600),
                color: Colors.black,
              ),
            ),
          ],
        ),
        backgroundColor: Colors.white,
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
            },
            child: const Text(
              "Cancel",
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight(550),
                color: Colors.blueGrey,
              ),
            ),
          ),
        ],
      ),

      body: LayoutBuilder(
        builder: (context, constraints) {
          double smallWidth = constraints.maxWidth - 290;
          double bigWidth = constraints.maxWidth - 160;

          return Padding(
            padding: EdgeInsetsGeometry.symmetric(horizontal: 10),
            child: ListView(
              children: [
                const SizedBox(height: 10),
                Column(
                  spacing: 2,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          spacing: 6,
                          children: [
                            Container(
                              decoration: BoxDecoration(
                                color: SEEDCOLOR,
                                shape: BoxShape.circle,
                              ),
                              padding: EdgeInsets.all(8),
                              child: Text(
                                "1",
                                style: TextStyle(color: Colors.white),
                                textAlign: TextAlign.center,
                              ),
                            ),
                            Text(
                              "Details & Valuation",
                              style: TextStyle(
                                color: Colors.black,
                                fontSize: 14,
                                fontWeight: FontWeight(550),
                              ),
                            ),
                          ],
                        ),
                        Text("Step 1 of 2", style: TextStyle(fontSize: 12)),
                      ],
                    ),
                    LinearProgressIndicator(
                      value: .5,
                      minHeight: 6,
                      color: SEEDCOLOR,
                      borderRadius: BorderRadius.circular(4),
                      backgroundColor: BOXBACKGROUND,
                    ),
                  ],
                ),
                const SizedBox(height: 10),

                Container(
                  child: Column(
                    spacing: 4,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Item Photos",
                        style: TextStyle(
                          color: Colors.black,
                          fontSize: 18,
                          fontWeight: FontWeight(650),
                        ),
                      ),
                      Wrap(
                        spacing: 12,
                        runSpacing: 12,
                        children: [
                          ...List.generate(_selectedImages.length, (index) {
                            return Container(
                              height: 160,
                              width: smallWidth,
                              clipBehavior: Clip.antiAlias,
                              decoration: BoxDecoration(
                                color: Colors.lightBlueAccent,
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Container(
                                height: 160,
                                child: Stack(
                                  children: [
                                    Image.file(
                                      File(_selectedImages[index].path),
                                      fit: BoxFit.cover,
                                      height: 160,
                                      width: smallWidth,
                                    ),
                                    Padding(
                                      padding: EdgeInsetsGeometry.directional(
                                        top: 10,
                                        start: 8,
                                        end: 8,
                                      ),
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          (index == 0)
                                              ? Container(
                                                  decoration: BoxDecoration(
                                                    color: Colors.green,
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                          12,
                                                        ),
                                                  ),
                                                  padding: EdgeInsets.symmetric(
                                                    horizontal: 6,
                                                  ),
                                                  child: Text(
                                                    "Cover",
                                                    style: TextStyle(
                                                      color: Colors.black,
                                                      fontWeight: FontWeight(
                                                        550,
                                                      ),
                                                    ),
                                                  ),
                                                )
                                              : const SizedBox.shrink(),
                                          GestureDetector(
                                            onTap: () {
                                              setState(() {
                                                _selectedImages.removeAt(index);
                                              });
                                            },
                                            child: Container(
                                              height: 24,
                                              width: 24,
                                              decoration: BoxDecoration(
                                                color: Colors.white,
                                                shape: BoxShape.circle,
                                              ),

                                              child: Icon(
                                                Icons.close,
                                                size: 16,
                                                color: Colors.black,
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            );
                          }),

                          (_selectedImages.length <= _totalAllowedImages)
                              ? GestureDetector(
                                  onTap: () {
                                    setState(() {
                                      if (_selectedImages.length <
                                          _totalAllowedImages) {
                                        _pickImages();
                                        if (!mounted) return;
                                      }
                                    });
                                  },
                                  child: Container(
                                    height: 160,
                                    width:
                                        (_selectedImages.length == 2 ||
                                            _selectedImages.length == 5)
                                        ? smallWidth
                                        : (_selectedImages.isEmpty ||
                                              _selectedImages.length == 3)
                                        ? constraints.maxWidth
                                        : bigWidth,
                                    decoration: BoxDecoration(
                                      color:
                                          (_selectedImages.length ==
                                              _totalAllowedImages)
                                          ? Colors.grey[300]
                                          : BOXBACKGROUND,
                                      borderRadius: BorderRadius.circular(12),
                                      boxShadow:
                                          (_selectedImages.length ==
                                              _totalAllowedImages)
                                          ? []
                                          : [DownShadow],
                                    ),
                                    child: Column(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.center,
                                      children: [
                                        Container(
                                          decoration: BoxDecoration(
                                            color:
                                                (_selectedImages.length ==
                                                    _totalAllowedImages)
                                                ? Colors.grey[400]
                                                : SEEDBG,
                                            shape: BoxShape.circle,
                                          ),
                                          padding: EdgeInsets.all(12),
                                          child: Icon(
                                            Icons.camera_alt_outlined,
                                            color:
                                                (_selectedImages.length ==
                                                    _totalAllowedImages)
                                                ? Colors.grey[600]
                                                : SEEDBOLD,
                                            size: 24,
                                          ),
                                        ),
                                        const SizedBox(height: 6),
                                        Text(
                                          "Add Photo",
                                          style: TextStyle(
                                            fontWeight: FontWeight(700),
                                            fontSize: 16,
                                            color:
                                                (_selectedImages.length ==
                                                    _totalAllowedImages)
                                                ? Colors.grey[700]
                                                : Colors.black,
                                          ),
                                        ),
                                        Text(
                                          (_selectedImages.length ==
                                                  _totalAllowedImages)
                                              ? "All done"
                                              : (_selectedImages.length <= 0)
                                              ? "Atleast 1, upto ${_totalAllowedImages - _selectedImages.length} images"
                                              : "Up to ${_totalAllowedImages - _selectedImages.length} more",
                                          style: TextStyle(
                                            color:
                                                (_selectedImages.length ==
                                                    _totalAllowedImages)
                                                ? Colors.grey[600]
                                                : SEEDBOLD,
                                            fontWeight: FontWeight(450),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                )
                              : const SizedBox.shrink(),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),

                Container(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Item Title",
                        style: TextStyle(
                          color: Colors.black,
                          fontSize: 16,
                          fontWeight: FontWeight(650),
                        ),
                      ),
                      Container(
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(12),
                          boxShadow: [DownShadow],
                        ),
                        padding: EdgeInsets.symmetric(
                          vertical: 4,
                          horizontal: 8,
                        ),
                        child: TextField(
                          maxLength: 80,
                          controller: _nameController,
                          decoration: InputDecoration(
                            helperText: "Length must be > 4",
                            hint: Text("Name of the item"),
                            border: InputBorder.none,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),

                Container(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Category",
                        style: TextStyle(
                          color: Colors.black,
                          fontSize: 16,
                          fontWeight: FontWeight(650),
                        ),
                      ),
                      Container(
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(12),
                          boxShadow: [DownShadow],
                        ),
                        padding: EdgeInsets.symmetric(
                          vertical: 6,
                          horizontal: 12,
                        ),
                        width: constraints.maxWidth,

                        child: DropdownButton(
                          padding: EdgeInsets.zero,
                          underline: const SizedBox.shrink(),
                          menuWidth: constraints.maxWidth - 12,
                          dropdownColor: Colors.white,
                          menuMaxHeight:
                              MediaQuery.sizeOf(context).height * 0.45,
                          value: _chosenCategoryIdx,
                          isExpanded: true,
                          items: CATEGORIES.values
                              .map(
                                (e) => DropdownMenuItem(
                                  value: e.index,
                                  child: Container(
                                    decoration: BoxDecoration(
                                      color: Colors.transparent,
                                    ),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Row(
                                          spacing: 12,
                                          children: [
                                            Container(
                                              decoration: BoxDecoration(
                                                borderRadius:
                                                    BorderRadius.circular(8),
                                                color: BOXBACKGROUND,
                                              ),
                                              padding: EdgeInsets.all(8),
                                              child: Icon(
                                                e.DisplayIcon,
                                                color: Colors.deepOrange[900],
                                              ),
                                            ),
                                            Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              mainAxisAlignment:
                                                  MainAxisAlignment.center,
                                              spacing: 0,
                                              children: [
                                                Text(
                                                  e.DisplayName,
                                                  style: TextStyle(
                                                    fontWeight: FontWeight(650),
                                                  ),
                                                ),
                                                Text(
                                                  e.Desc,
                                                  style: TextStyle(
                                                    fontWeight: FontWeight(450),
                                                    fontSize: 13,
                                                    color: Colors.grey[800],
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              )
                              .toList(),
                          onChanged: (index) {
                            if (!mounted) return;
                            setState(() {
                              _chosenCategoryIdx = index!;
                            });
                          },
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
                Container(
                  child: Column(
                    spacing: 4,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Condition Grade",
                        style: TextStyle(
                          color: Colors.black,
                          fontSize: 16,
                          fontWeight: FontWeight(650),
                        ),
                      ),
                      Container(
                        child: Column(
                          spacing: 8,
                          children: CONDITIONS.values
                              .map(
                                (e) => GestureDetector(
                                  onTap: () {
                                    if (!mounted) return;

                                    setState(() {
                                      _chosenConditionIdx = e.index;
                                    });
                                    log(_chosenConditionIdx.toString());
                                  },
                                  child: Container(
                                    decoration: BoxDecoration(
                                      color: (_chosenConditionIdx == e.index)
                                          ? Colors.white
                                          : BOXBACKGROUND,
                                      borderRadius: BorderRadius.circular(12),
                                      boxShadow:
                                          (_chosenConditionIdx == e.index)
                                          ? [DownShadow]
                                          : [],
                                      border: (_chosenConditionIdx == e.index)
                                          ? BoxBorder.fromLTRB(
                                              left: BorderSide(
                                                color: SEEDCOLOR,
                                                width: 6,
                                              ),
                                            )
                                          : BoxBorder.fromLTRB(
                                              left: BorderSide(
                                                color: Colors.transparent,
                                                width: 6,
                                              ),
                                            ),
                                    ),
                                    padding: EdgeInsets.symmetric(
                                      vertical: 16,
                                      horizontal: 16,
                                    ),
                                    child: Row(
                                      spacing: 12,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        (_chosenConditionIdx == e.index)
                                            ? Icon(
                                                Icons.check_circle,
                                                color: SEEDCOLOR,
                                              )
                                            : Icon(
                                                Icons.circle,
                                                color: Colors.blue[100],
                                              ),
                                        Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              e.DisplayName,
                                              style: TextStyle(
                                                fontSize: 16,
                                                fontWeight: FontWeight(750),
                                                color:
                                                    (_chosenConditionIdx ==
                                                        e.index)
                                                    ? SEEDCOLOR
                                                    : Colors.black,
                                              ),
                                            ),
                                            Text(e.Desc),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              )
                              .toList(),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
                Container(
                  child: Column(
                    spacing: 4,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Description",
                        style: TextStyle(
                          color: Colors.black,
                          fontSize: 16,
                          fontWeight: FontWeight(650),
                        ),
                      ),
                      Container(
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(12),
                          boxShadow: [DownShadow],
                        ),
                        padding: EdgeInsets.symmetric(
                          vertical: 4,
                          horizontal: 8,
                        ),
                        child: TextField(
                          minLines: 1,
                          maxLines: 5,
                          maxLength: 500,
                          controller: _descController,
                          decoration: InputDecoration(
                            hintText: "Enter a description for this item..",
                            border: InputBorder.none,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),

                Container(
                  child: Column(
                    spacing: 4,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            "Starting Bid",
                            style: TextStyle(
                              fontWeight: FontWeight(700),
                              fontSize: 16,
                            ),
                          ),
                          Text(
                            "Bidding starts here",
                            style: TextStyle(
                              fontWeight: FontWeight(450),
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                      Container(
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(12),
                          boxShadow: [DownShadow],
                        ),
                        padding: EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 4,
                        ),
                        child: Row(
                          spacing: 6,
                          children: [
                            Text(
                              "Rs. ",
                              style: TextStyle(
                                color: Colors.orange[900],
                                fontSize: 24,
                                fontWeight: FontWeight(800),
                              ),
                            ),
                            Expanded(
                              child: TextField(
                                controller: _startAmountController,
                                decoration: InputDecoration(
                                  border: InputBorder.none,
                                  helperText: "Must be > 1000",
                                ),
                                keyboardType: TextInputType.numberWithOptions(
                                  decimal: false,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 20),

                Container(
                  child: Column(
                    spacing: 4,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            "Reserve Price",
                            style: TextStyle(
                              fontWeight: FontWeight(700),
                              fontSize: 16,
                            ),
                          ),
                          Text(
                            "Items only sells at or above",
                            style: TextStyle(
                              fontWeight: FontWeight(450),
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                      Container(
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(12),
                          boxShadow: [DownShadow],
                        ),
                        padding: EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 4,
                        ),
                        child: Row(
                          spacing: 6,
                          children: [
                            Text(
                              "Rs. ",
                              style: TextStyle(
                                color: Colors.orange[900],
                                fontSize: 24,
                                fontWeight: FontWeight(800),
                              ),
                            ),
                            Expanded(
                              child: TextField(
                                controller: _reserveAmountController,
                                decoration: InputDecoration(
                                  border: InputBorder.none,
                                  helperText: "Must be > 1000",
                                ),
                                keyboardType: TextInputType.numberWithOptions(
                                  decimal: false,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 20),

                Container(
                  child: Column(
                    spacing: 4,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            "Bid Increment Step",
                            style: TextStyle(
                              fontWeight: FontWeight(700),
                              fontSize: 16,
                            ),
                          ),
                          Text(
                            "Next bid minimum raise",
                            style: TextStyle(
                              fontWeight: FontWeight(450),
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                      Row(
                        spacing: 8,
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          ..._preIncrementValues.map(
                            (e) => SizedBox(
                              height: 40,
                              child: TextButton(
                                style: TextButton.styleFrom(
                                  backgroundColor:
                                      (_chosenIncrementValue == e &&
                                          !_customIncrementOpen)
                                      ? SEEDCOLOR
                                      : Colors.white,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadiusGeometry.circular(
                                      12,
                                    ),
                                  ),
                                  elevation:
                                      (_chosenIncrementValue == e &&
                                          !_customIncrementOpen)
                                      ? 0
                                      : 2,
                                  shadowColor: Colors.black54,
                                ),
                                onPressed: () {
                                  if (!mounted) return;

                                  setState(() {
                                    _chosenIncrementValue = e;
                                    _customIncrementOpen = false;
                                    _incrementController.text = "";
                                  });
                                },
                                child: Text(
                                  "Rs. ${e.toInt()}",
                                  style: TextStyle(
                                    color:
                                        (_chosenIncrementValue == e &&
                                            !_customIncrementOpen)
                                        ? Colors.white
                                        : Colors.black,
                                    fontSize: 16,
                                    fontWeight: FontWeight(650),
                                  ),
                                ),
                              ),
                            ),
                          ),
                          Expanded(
                            child: GestureDetector(
                              onTap: () {
                                if (!mounted) return;

                                setState(() {
                                  _customIncrementOpen = true;
                                });
                              },
                              child: Container(
                                height: 40,
                                alignment: AlignmentGeometry.center,
                                padding: EdgeInsets.symmetric(horizontal: 8),
                                decoration: BoxDecoration(
                                  color:
                                      (!_customIncrementOpen &&
                                          _incrementController.text.isNotEmpty)
                                      ? SEEDCOLOR
                                      : Colors.white,
                                  borderRadius: BorderRadius.circular(12),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.black38,
                                      offset: Offset(0, 1),
                                      blurRadius: 2,
                                    ),
                                  ],
                                ),
                                child: (_customIncrementOpen)
                                    ? TextField(
                                        minLines: 1,
                                        maxLines: 1,
                                        enableSuggestions: false,
                                        autofocus: true,
                                        controller: _incrementController,
                                        onEditingComplete: () {
                                          if (!mounted) return;

                                          setState(() {
                                            try {
                                              _chosenIncrementValue = int.parse(
                                                _incrementController.text,
                                              );
                                              if (_chosenIncrementValue <= 0) {
                                                _incrementController.text = "";
                                                _chosenIncrementValue =
                                                    _preIncrementValues[0];
                                              }
                                            } catch (E) {
                                              _incrementController.text = "";
                                              _chosenIncrementValue =
                                                  _preIncrementValues[0];
                                            }
                                            if (_preIncrementValues.contains(
                                              _chosenIncrementValue,
                                            )) {
                                              _incrementController.text = "";
                                            }
                                            _customIncrementOpen = false;
                                          });
                                        },
                                        keyboardType:
                                            TextInputType.numberWithOptions(
                                              signed: false,
                                            ),
                                        inputFormatters: [
                                          FilteringTextInputFormatter
                                              .digitsOnly,
                                        ],
                                        cursorHeight: 20,
                                        textAlign: TextAlign.center,
                                        textAlignVertical:
                                            TextAlignVertical.center,
                                        decoration: InputDecoration(
                                          border: InputBorder.none,
                                        ),
                                      )
                                    : Text(
                                        (_incrementController.text == "")
                                            ? "Custom"
                                            : "Rs. ${_incrementController.text}",
                                        style: TextStyle(
                                          fontSize: 16,
                                          fontWeight: FontWeight(650),
                                          color:
                                              (_incrementController.text == "")
                                              ? Colors.brown
                                              : Colors.white,
                                        ),
                                      ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 20),

                Container(
                  child: Column(
                    spacing: 4,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            "Auction Duration",
                            style: TextStyle(
                              fontWeight: FontWeight(700),
                              fontSize: 16,
                            ),
                          ),
                          Text(
                            "how long will it last",
                            style: TextStyle(
                              fontWeight: FontWeight(450),
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(
                        child: Wrap(
                          spacing: 10,
                          runSpacing: 10,
                          children: [
                            ..._preTimeMinutes.map(
                              (e) => SizedBox(
                                height: 40,
                                width: constraints.maxWidth / 2 - 15,
                                child: TextButton(
                                  style: TextButton.styleFrom(
                                    backgroundColor:
                                        (_chosenDurationMinutes == e)
                                        ? SEEDCOLOR
                                        : Colors.white,
                                    shape: RoundedRectangleBorder(
                                      borderRadius:
                                          BorderRadiusGeometry.circular(12),
                                    ),
                                    elevation: (_chosenDurationMinutes == e)
                                        ? 0
                                        : 2,
                                    shadowColor: Colors.black54,
                                  ),
                                  onPressed: () {
                                    if (!mounted) return;

                                    setState(() {
                                      _chosenDurationMinutes = e;
                                    });
                                  },
                                  child: Row(
                                    spacing: 10,
                                    children: [
                                      Icon(
                                        Icons.alarm,
                                        color: (_chosenDurationMinutes == e)
                                            ? Colors.white
                                            : Colors.black,
                                      ),
                                      Text(
                                        (e >= 60)
                                            ? "${(e / 60).round()} Hours"
                                            : "$e Mins",
                                        style: TextStyle(
                                          color: (_chosenDurationMinutes == e)
                                              ? Colors.white
                                              : Colors.black,
                                          fontSize: 16,
                                          fontWeight: FontWeight(650),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 20),

                TextButton(
                  onPressed: () {
                    final bool ok = _validateFields();
                    if (!ok) {
                      if (!mounted) return;
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text("Invalid Form Data")),
                      );
                      return;
                    }
                    final ItemDraft draft = ItemDraft(
                      title: _nameController.text,
                      description: (_descController.text.isEmpty)
                          ? null
                          : _descController.text,
                      condition: CONDITIONS.values.elementAt(
                        _chosenConditionIdx,
                      ),
                      durationMins: _chosenDurationMinutes,
                      category: CATEGORIES.values.elementAt(_chosenCategoryIdx),
                      endTime: _durationToTime(),
                      startingBid: int.parse(_startAmountController.text),
                      reserveBid: int.parse(_reserveAmountController.text),
                      incrementAmount: _chosenIncrementValue,
                      imagePaths: _selectedImages.map((e) => e.path).toList(),
                    );
                    if (!mounted) return;
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) =>
                            AddBiddingConfirmPage(item: draft),
                      ),
                    );
                  },
                  style: TextButton.styleFrom(
                    backgroundColor: SEEDCOLOR,
                    foregroundColor: Colors.white,
                    textStyle: TextStyle(
                      fontWeight: FontWeight(750),
                      fontSize: 16,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadiusGeometry.circular(12),
                    ),
                    elevation: 2,
                    shadowColor: SEEDCOLOR,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    spacing: 6,

                    children: [
                      Text("Next: Review and Lock Price"),
                      Icon(Icons.keyboard_arrow_right, size: 24),
                    ],
                  ),
                ),
                const SizedBox(height: 24),
              ],
            ),
          );
        },
      ),
    );
  }

  bool _validateFields() {
    if (!(_isStartingBidValid() &&
        _isReserveBidValid() &&
        _isTitleValid() &&
        _selectedImages.isNotEmpty)) {
      return false;
    }
    return true;
  }

  DateTime _durationToTime() {
    return DateTime.now()
        .add(Duration(minutes: _chosenDurationMinutes))
        .toUtc();
  }

  bool _isStartingBidValid() {
    try {
      var amt = int.parse(_startAmountController.text);
      return (amt >= 1000);
    } catch (_) {
      return false;
    }
  }

  bool _isReserveBidValid() {
    try {
      var amt = int.parse(_reserveAmountController.text);
      return (amt >= 1000);
    } catch (_) {
      return false;
    }
  }

  bool _isTitleValid() {
    return (_nameController.text.length >= 5 &&
        _nameController.text.length <= 80);
  }

  bool _validImage(String path) {
    const _allowedExt = {"jpg", "jpeg", "png"};
    final ext = path.split('.').last.toLowerCase();
    return _allowedExt.contains(ext);
  }
}
