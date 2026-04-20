import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_markdown_plus/flutter_markdown_plus.dart';
import '../services/decision_service.dart';

class ResultsScreen extends StatelessWidget {
  const ResultsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final result = Provider.of<DecisionService>(context).currentResult;

    return DefaultTabController(
      length: 3,
      child: Scaffold(
        backgroundColor: const Color(0xFFF7F6F3),
        appBar: AppBar(
          backgroundColor: const Color(0xFFFFFFFF),
          foregroundColor: const Color(0xFF1A1A1A),
          elevation: 0,
          surfaceTintColor: Colors.transparent,
          title: const Text('Analysis'),
          bottom: const PreferredSize(
            preferredSize: Size.fromHeight(44),
            child: _AppBarTabBar(),
          ),
        ),
        body: TabBarView(
          children: [
            _ResultTab(content: result!.prosAndcons),
            _ResultTab(content: result.comparisonTable),
            _ResultTab(content: result.swotAnalysis),
          ],
        ),
      ),
    );
  }
}

class _AppBarTabBar extends StatelessWidget {
  const _AppBarTabBar();

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: Color(0xFFFFFFFF),
        border: Border(
          bottom: BorderSide(color: Color(0xFFE0DDD6), width: 1),
        ),
      ),
      child: const TabBar(
        indicatorColor: Color(0xFFF5C842),
        indicatorWeight: 2.5,
        indicatorSize: TabBarIndicatorSize.label,
        labelColor: Color(0xFF1A1A1A),
        unselectedLabelColor: Color(0xFF888580),
        labelStyle: TextStyle(
          fontFamily: 'Georgia',
          fontWeight: FontWeight.w600,
          fontSize: 13,
        ),
        unselectedLabelStyle: TextStyle(
          fontFamily: 'Georgia',
          fontWeight: FontWeight.w400,
          fontSize: 13,
        ),
        dividerColor: Colors.transparent,
        tabs: [
          Tab(text: 'Pros & Cons'),
          Tab(text: 'Comparison'),
          Tab(text: 'SWOT'),
        ],
      ),
    );
  }
}

class _ResultTab extends StatelessWidget {
  final String content;
  const _ResultTab({required this.content});

  @override
  Widget build(BuildContext context) {
    return Markdown(
      data: content,
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 40),
      styleSheet: MarkdownStyleSheet(
        h1: const TextStyle(
          fontFamily: 'Georgia',
          fontSize: 20,
          fontWeight: FontWeight.w700,
          color: Color(0xFF1A1A1A),
          letterSpacing: -0.3,
          height: 1.3,
        ),
        h2: const TextStyle(
          fontFamily: 'Georgia',
          fontSize: 17,
          fontWeight: FontWeight.w600,
          color: Color(0xFF1A1A1A),
          letterSpacing: -0.2,
          height: 1.4,
        ),
        h3: const TextStyle(
          fontFamily: 'Georgia',
          fontSize: 15,
          fontWeight: FontWeight.w600,
          color: Color(0xFF1A1A1A),
          height: 1.4,
        ),
        p: const TextStyle(
          fontSize: 14,
          color: Color(0xFF3D3B36),
          height: 1.7,
        ),
        listBullet: const TextStyle(
          fontSize: 14,
          color: Color(0xFF888580),
        ),
        strong: const TextStyle(
          fontWeight: FontWeight.w700,
          color: Color(0xFF1A1A1A),
        ),
        em: const TextStyle(
          fontStyle: FontStyle.italic,
          color: Color(0xFF3D3B36),
        ),
        tableHead: const TextStyle(
          fontWeight: FontWeight.w600,
          color: Color(0xFF1A1A1A),
          fontSize: 13,
        ),
        tableBody: const TextStyle(
          fontSize: 13,
          color: Color(0xFF3D3B36),
          height: 1.5,
        ),
        tableBorder: TableBorder.all(
          color: const Color(0xFFE0DDD6),
          width: 1,
        ),
        tableHeadAlign: TextAlign.left,
        tableColumnWidth: const FlexColumnWidth(),
        blockquote: const TextStyle(
          color: Color(0xFF888580),
          fontSize: 14,
          fontStyle: FontStyle.italic,
          height: 1.6,
        ),
        blockquoteDecoration: const BoxDecoration(
          border: Border(
            left: BorderSide(
              color: Color(0xFFF5C842),
              width: 3,
            ),
          ),
        ),
        blockquotePadding:
        const EdgeInsets.only(left: 14, top: 4, bottom: 4),
        code: const TextStyle(
          backgroundColor: Color(0xFFF0EEE9),
          color: Color(0xFF3D3B36),
          fontFamily: 'monospace',
          fontSize: 13,
        ),
        codeblockDecoration: BoxDecoration(
          color: const Color(0xFFF0EEE9),
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: const Color(0xFFE0DDD6), width: 1),
        ),
        horizontalRuleDecoration: const BoxDecoration(
          border: Border(
            top: BorderSide(color: Color(0xFFE0DDD6), width: 1),
          ),
        ),
        h1Padding: const EdgeInsets.only(top: 24, bottom: 8),
        h2Padding: const EdgeInsets.only(top: 20, bottom: 6),
        h3Padding: const EdgeInsets.only(top: 16, bottom: 4),
        pPadding: const EdgeInsets.only(bottom: 8),
        blockSpacing: 12,
      ),
    );
  }
}