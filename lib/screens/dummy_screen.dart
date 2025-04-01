import 'package:flutter/material.dart';
import 'package:flutter_widget_from_html/flutter_widget_from_html.dart';
import 'package:html/parser.dart' as html_parser;
import 'dart:ui' as ui;

class TruncatedHtmlWidget extends StatefulWidget {
  final String htmlContent;
  final TextStyle textStyle;
  final int maxLines;

  const TruncatedHtmlWidget({
    Key? key,
    required this.htmlContent,
    this.textStyle = const TextStyle(fontSize: 16),
    this.maxLines = 3,
  }) : super(key: key);

  @override
  _TruncatedHtmlWidgetState createState() => _TruncatedHtmlWidgetState();
}

class _TruncatedHtmlWidgetState extends State<TruncatedHtmlWidget> {
  bool _isExpanded = false;
  String _truncatedHtml = "";
  bool _needsShowMore = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _truncateHtmlText();
  }

  void _truncateHtmlText() {
    final screenWidth = MediaQuery.of(context).size.width - 32; // Consider padding
    String strippedText = _extractText(widget.htmlContent);
    final words = strippedText.split(' ');
    String testText = "";
    int wordCount = 0;

    final textPainter = TextPainter(
      textDirection: TextDirection.ltr,
      maxLines: widget.maxLines,
      ellipsis: "...",
    );

    for (var word in words) {
      String newTestText = testText.isEmpty ? word : "$testText $word";

      textPainter.text = TextSpan(text: newTestText, style: widget.textStyle);
      textPainter.layout(maxWidth: screenWidth);

      if (textPainter.didExceedMaxLines) {
        break; // Stop at the exact 3rd line
      }

      testText = newTestText;
      wordCount++;
    }

    // Extract the HTML while preserving tags properly
    _truncatedHtml = _preserveHtmlFormatting(widget.htmlContent, words.take(wordCount - 1).join(' '));
    _needsShowMore = wordCount < words.length; // Show "Show More" if text was truncated
  }

  /// Extracts plain text from HTML while ignoring tags
  String _extractText(String html) {
    final document = html_parser.parse(html);
    return document.body?.text ?? "";
  }

  /// Truncates HTML while keeping formatting intact
  String _preserveHtmlFormatting(String fullHtml, String truncatedText) {
    final document = html_parser.parse(fullHtml);
    final String fullText = document.body?.text ?? "";

    int truncatedIndex = fullText.indexOf(truncatedText);
    if (truncatedIndex != -1) {
      String safeHtml = fullHtml.substring(0, truncatedIndex + truncatedText.length);
      return "$safeHtml..."; // Append "..." without breaking HTML structure
    }
    return "$truncatedText..."; // Fallback if extraction fails
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        HtmlWidget(
          _isExpanded ? widget.htmlContent : _truncatedHtml,
          textStyle: widget.textStyle,
        ),
        if (_needsShowMore)
          GestureDetector(
            onTap: () => setState(() => _isExpanded = !_isExpanded),
            child: Text(
              _isExpanded ? "Show Less" : "Show More",
              style: TextStyle(color: Colors.blue, fontWeight: FontWeight.bold),
            ),
          ),
      ],
    );
  }
}

void main() {
  runApp(MaterialApp(
    home: Scaffold(
      appBar: AppBar(title: Text("Truncated HTML with Correct Style")),
      body: Padding(
        padding: EdgeInsets.all(16.0),
        child: TruncatedHtmlWidget(
          htmlContent: "<p>This is a <strong>long HTML</strong> content that needs to be truncated dynamically before rendering. "
              "Flutter does not natively support text measurement in `flutter_widget_from_html`, so we use TextPainter to ensure "
              "the content fits exactly within 3 lines.</p>",
        ),
      ),
    ),
  ));
}
