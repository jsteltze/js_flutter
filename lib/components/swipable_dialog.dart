import 'dart:async';
import 'dart:math' as math;

import 'package:js_flutter/components/list_view_scroll_indicator.dart';
import 'package:material_ui/material_ui.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class SwipeableDialog extends StatefulWidget {
  final Widget Function(BuildContext, int) headerBuilder;
  final Widget Function(BuildContext, int) itemBuilder;
  final int pageCount;
  final int initialPage;

  const SwipeableDialog({
    super.key,
    required this.headerBuilder,
    required this.itemBuilder,
    required this.pageCount,
    this.initialPage = 0,
  });

  @override
  State<SwipeableDialog> createState() => _SwipeableDialogState();
}

class _SwipeableDialogState extends State<SwipeableDialog> {
  late PageController _pageController;
  late int _currentPage;

  // Speichert die gemessene Höhe jeder Seite
  late List<double> _headerHeights;
  late List<double> _bodyHeights;
  late List<ScrollController> _scrollControllers;
  late List<GlobalKey<ListViewScrollIndicatorState>> _scrollStates;

  // Steuert, ob die Scrollbar gerade kurz eingeblendet wird
  bool _flashScrollbar = true;
  Timer? _flashTimer;

  @override
  void initState() {
    super.initState();
    // Initiale Standardhöhe für alle Seiten setzen, bis sie gerendert wurden
    _bodyHeights = List.filled(widget.pageCount, 150.0);
    _headerHeights = List.filled(widget.pageCount, 50.0);
    _scrollControllers = List.generate(
      widget.pageCount,
      (_) => ScrollController(),
    );
    _scrollStates = List.generate(
      widget.pageCount,
      (_) => GlobalKey<ListViewScrollIndicatorState>(),
    );
    _currentPage = widget.initialPage;
    _pageController = PageController(
      viewportFraction: 1.1,
      initialPage: widget.initialPage,
    );
    // Beim Start die Scrollbar kurz aufblitzen lassen
    _triggerScrollbarFlash();
  }

  // Blendet die Scrollbar für 1,5 Sekunden ein
  void _triggerScrollbarFlash() {
    _flashTimer?.cancel();
    setState(() {
      _flashScrollbar = true;
    });
    _flashTimer = Timer(const Duration(milliseconds: 1500), () {
      if (mounted) {
        setState(() {
          _flashScrollbar = false;
        });
      }
    });
  }

  @override
  void dispose() {
    _flashTimer?.cancel();
    _pageController.dispose();
    for (final controller in _scrollControllers) {
      controller.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Maximalhöhe festlegen (z.B. 50 % der Bildschirmhöhe)
    final double maxContentHeight = MediaQuery.of(context).size.height * 0.75;
    // Die tatsächliche Höhe ist entweder die gemessene Höhe oder das Maximum
    final double totalPageHeight =
        _headerHeights[_currentPage] + _bodyHeights[_currentPage];
    final double currentHeight = math.min(totalPageHeight, maxContentHeight);

    return Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: .none,
      ),
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // 1. Animiert die Höhenänderung sanft
            AnimatedSize(
              duration: const Duration(milliseconds: 250),
              curve: Curves.easeInOut,
              onEnd: _scrollStates[_currentPage].currentState?.onUpdate,
              child: SizedBox(
                height: currentHeight,
                child: PageView.builder(
                  controller: _pageController,
                  itemCount: widget.pageCount,
                  onPageChanged: (index) {
                    setState(() {
                      _currentPage = index;
                    });
                    // Auch beim Seitenwechsel kurz aufblitzen lassen
                    _triggerScrollbarFlash();
                  },
                  itemBuilder: (context, index) {
                    final scrollController = _scrollControllers[index];
                    // OverflowBox erlaubt dem Inhalt, seine natürliche Höhe einzunehmen
                    return FractionallySizedBox(
                      widthFactor: 1.0 / _pageController.viewportFraction,
                      child: Column(
                        children: [
                          _SizeReportingWidget(
                            onSizeChange: (size) {
                              if (_headerHeights[index] != size.height) {
                                setState(() {
                                  _headerHeights[index] = size.height;
                                });
                              }
                            },
                            child: widget.headerBuilder(context, _currentPage),
                          ),
                          Expanded(
                            child: ListViewScrollIndicator(
                              key: _scrollStates[index],
                              controller: scrollController,
                              child: Scrollbar(
                                controller: scrollController,
                                // Zeigt den Balken beim Start/Seitenwechsel kurz an,
                                // danach nur noch beim aktiven Scrollen
                                thumbVisibility: _flashScrollbar,
                                radius: const Radius.circular(4),
                                thickness: 4,
                                child: SingleChildScrollView(
                                  controller: scrollController,
                                  child: _SizeReportingWidget(
                                    onSizeChange: (size) {
                                      if (_bodyHeights[index] != size.height) {
                                        setState(() {
                                          _bodyHeights[index] = size.height;
                                        });
                                      }
                                    },
                                    child: widget.itemBuilder(context, index),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
            ),

            const SizedBox(height: 20),

            // 2. Punkte-Indikator
            AnimatedSmoothIndicator(
              activeIndex: _currentPage,
              count: widget.pageCount,
              effect: ScrollingDotsEffect(
                dotWidth: 5,
                dotHeight: 5,
                maxVisibleDots: 7,
                //dotColor: Theme.of(context).colorScheme.surfaceContainer,
                activeDotColor: Theme.of(context).colorScheme.primary,
                fixedCenter: true,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// Hilfs-Widget, das die tatsächliche Render-Größe seines Kindes meldet
class _SizeReportingWidget extends StatefulWidget {
  final Widget child;
  final ValueChanged<Size> onSizeChange;

  const _SizeReportingWidget({required this.child, required this.onSizeChange});

  @override
  State<_SizeReportingWidget> createState() => _SizeReportingWidgetState();
}

class _SizeReportingWidgetState extends State<_SizeReportingWidget> {
  Size? _oldSize;

  @override
  Widget build(BuildContext context) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      final size = context.size;
      if (size != null && _oldSize != size) {
        _oldSize = size;
        widget.onSizeChange(size);
      }
    });
    return widget.child;
  }
}
