import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:google_fonts/google_fonts.dart';

class Search extends StatefulWidget {
  final Function(String) onSearch; // callback لإرسال النص للصفحة الرئيسية

  const Search({super.key, required this.onSearch});

  @override
  State<Search> createState() => _SearchState();
}

class _SearchState extends State<Search> {
  TextEditingController _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        width: 362,
        height: 52,
        padding: EdgeInsets.symmetric(horizontal: 12),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(15),
          border: Border.all(
            color: Colors.grey,
            width: 1.1,
          ),
        ),
        child: Row(
          children: [
            Icon(Icons.search, color: Color(0xff828282), size: 24),
            Gap(10),
            Expanded(
              child: TextField(
                controller: _controller,
                onChanged: (value) {
                  widget.onSearch(value);
                  setState(() {}); // لتحديث ظهور زر المسح
                },
                style: GoogleFonts.inter(
                  textStyle: TextStyle(fontSize: 17, color: Color(0xff828282)),
                ),
                decoration: InputDecoration(
                  hintText: 'Search for furniture',
                  border: InputBorder.none,
                ),
              ),
            ),
            if (_controller.text.isNotEmpty)
              GestureDetector(
                onTap: () {
                  _controller.clear();
                  widget.onSearch('');
                  setState(() {});
                },
                child: Icon(Icons.close, color: Color(0xff828282), size: 20),
              ),
            Gap(10),
          ],
        ),
      ),
    );
  }
}
