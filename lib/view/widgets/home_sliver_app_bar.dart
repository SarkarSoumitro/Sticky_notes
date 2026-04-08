import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:sticky/controller/notes_controller.dart';

class HomeSliverAppBar extends StatefulWidget {
  const HomeSliverAppBar({super.key});

  @override
  State<HomeSliverAppBar> createState() => _HomeSliverAppBarState();
}

class _HomeSliverAppBarState extends State<HomeSliverAppBar> {
  final TextEditingController _searchController = TextEditingController();
  final FocusNode _searchFocusNode = FocusNode();
  bool _isSearching = false;

  @override
  void dispose() {
    _searchController.dispose();
    _searchFocusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final notesController = Get.find<NotesController>();

    return SliverAppBar(
      backgroundColor: Colors.white,
      pinned: true,
      elevation: 0,
      surfaceTintColor: Colors.transparent,
      expandedHeight: kToolbarHeight + 40,
      flexibleSpace: LayoutBuilder(
        builder: (context, constraints) {
          final top = constraints.maxHeight;
          final safeAreaTop = MediaQuery.of(context).padding.top;
          final minHeight = kToolbarHeight + safeAreaTop;
          final maxHeight = kToolbarHeight + 40 + safeAreaTop;
          
          // Calculate progress from 0.0 (fully expanded) to 1.0 (fully collapsed)
          final progress = ((maxHeight - top) / (maxHeight - minHeight)).clamp(0.0, 1.0);
          
          // Fade out the expanded view in the first half of the scroll
          final double expandedOpacity = (1 - (progress * 2)).clamp(0.0, 1.0);
          // Fade in the collapsed view in the second half of the scroll
          final double collapsedOpacity = ((progress - 0.5) * 2).clamp(0.0, 1.0);

          return Container(
            color: Colors.white,
            padding: EdgeInsets.only(top: safeAreaTop),
            child: Stack(
              fit: StackFit.expand,
              children: [
                // Collapsed View (Centers the title)
                if (collapsedOpacity > 0 && !_isSearching)
                  Opacity(
                    opacity: collapsedOpacity,
                    child: Center(
                      child: Text(
                        "My Notes",
                        style: GoogleFonts.lato(
                          fontSize: 24, 
                          fontWeight: FontWeight.w700, 
                          color: Colors.black,
                        ),
                      ),
                    ),
                  ),
                // Expanded View or Searching View
                if (expandedOpacity > 0)
                  Opacity(
                    opacity: expandedOpacity,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16.0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          if (_isSearching)
                            Expanded(
                              child: TextField(
                                controller: _searchController,
                                focusNode: _searchFocusNode,
                                style: GoogleFonts.lato(fontSize: 22, color: Colors.black),
                                decoration: InputDecoration(
                                  hintText: "Search notes...",
                                  hintStyle: GoogleFonts.lato(color: Colors.grey, fontSize: 22),
                                  border: InputBorder.none,
                                ),
                                onChanged: (value) {
                                  notesController.updateSearchQuery(value);
                                },
                              ),
                            )
                          else
                            Text(
                              "My Notes",
                              style: GoogleFonts.lato(
                                fontSize: 30, 
                                fontWeight: FontWeight.w700, 
                                color: Colors.black,
                              ),
                            ),
                          IconButton(
                            icon: Icon(
                              _isSearching ? Icons.close : Icons.search, 
                              size: 30, 
                              color: Colors.black,
                            ),
                            onPressed: () {
                              setState(() {
                                if (_isSearching) {
                                  _isSearching = false;
                                  _searchController.clear();
                                  notesController.updateSearchQuery('');
                                  _searchFocusNode.unfocus();
                                } else {
                                  _isSearching = true;
                                  _searchFocusNode.requestFocus();
                                }
                              });
                            },
                          ),
                        ],
                      ),
                    ),
                  ),
              ],
            ),
          );
        },
      ),
    );
  }
}
