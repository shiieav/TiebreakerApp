import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../services/decision_service.dart';
import 'results_screen.dart';

class ProcessingScreen extends StatefulWidget {
  final String decision;
  const ProcessingScreen({required this.decision, super.key});

  @override
  State<ProcessingScreen> createState() => _ProcessingScreenState();
}

class _ProcessingScreenState extends State<ProcessingScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _dotController;

  final List<String> _stages = [
    'Evaluating your decision...',
    'Identifying pros and cons...',
    'Building comparison table...',
    'Running SWOT analysis...',
    'Finalizing results...',
  ];
  int _stageIndex = 0;

  @override
  void initState() {
    super.initState();

    _dotController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    )..repeat();

    _startStageCycle();

    WidgetsBinding.instance.addPostFrameCallback((_) async {
      final ds = Provider.of<DecisionService>(context, listen: false);
      await ds.analyzeDecision(widget.decision);
      if (mounted && ds.errorMessage == null) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => const ResultsScreen()),
        );
      }
    });
  }

  void _startStageCycle() {
    Future.doWhile(() async {
      await Future.delayed(const Duration(milliseconds: 1600));
      if (!mounted) return false;
      setState(() {
        _stageIndex = (_stageIndex + 1) % _stages.length;
      });
      return true;
    });
  }

  @override
  void dispose() {
    _dotController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F6F3),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 40),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // Yellow accent bar as loader
              _AnimatedBar(controller: _dotController),

              const SizedBox(height: 40),

              // Stage label
              AnimatedSwitcher(
                duration: const Duration(milliseconds: 400),
                transitionBuilder: (child, anim) => FadeTransition(
                  opacity: anim,
                  child: child,
                ),
                child: Text(
                  _stages[_stageIndex],
                  key: ValueKey(_stageIndex),
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    color: Color(0xFF1A1A1A),
                    letterSpacing: -0.2,
                    height: 1.4,
                  ),
                ),
              ),

              const SizedBox(height: 12),

              // Decision preview
              Text(
                '"${widget.decision}"',
                textAlign: TextAlign.center,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: 13,
                  color: Color(0xFF888580),
                  fontStyle: FontStyle.italic,
                  height: 1.5,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _AnimatedBar extends StatelessWidget {
  final AnimationController controller;
  const _AnimatedBar({required this.controller});

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: controller,
      builder: (_, __) {
        return Container(
          width: 200,
          height: 3,
          decoration: BoxDecoration(
            color: const Color(0xFFE0DDD6),
            borderRadius: BorderRadius.circular(2),
          ),
          child: Align(
            alignment: Alignment(controller.value * 2 - 1, 0),
            child: Container(
              width: 60,
              height: 3,
              decoration: BoxDecoration(
                color: const Color(0xFFF5C842),
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),
        );
      },
    );
  }
}