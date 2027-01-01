import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:not_static_icons/not_static_icons.dart';
import 'package:not_static_icons_app/data/app_consts.dart';
import 'package:not_static_icons_app/data/icons_data.dart' as icons_data;
import 'package:url_launcher/url_launcher.dart';
import '../widgets/icon_card.dart';

class AnimatedIconsDemo extends StatefulWidget {
  const AnimatedIconsDemo({super.key});

  @override
  State<AnimatedIconsDemo> createState() => _AnimatedIconsDemoState();
}

class _AnimatedIconsDemoState extends State<AnimatedIconsDemo> {
  static const double _gridMaxCrossAxisExtent = 170.0;
  static const double _gridSpacing = 16.0;

  final TextEditingController _searchController = TextEditingController();
  List<icons_data.IconData> _filteredIcons = [];
  bool _showSupportDropdown = false;

  List<icons_data.IconData> get _sortedIcons {
    final sorted = List<icons_data.IconData>.from(icons_data.icons);
    sorted.sort((a, b) => a.name.compareTo(b.name));
    return sorted;
  }

  @override
  void initState() {
    super.initState();
    _filteredIcons = _sortedIcons;
    _searchController.addListener(_filterIcons);
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _filterIcons() {
    final query = _searchController.text.toLowerCase();
    setState(() {
      _filteredIcons = _sortedIcons
          .where((icon) => icon.name.toLowerCase().contains(query))
          .toList();
    });
  }

  Future<void> _launchUrl(String url) async {
    final Uri uri = Uri.parse(url);
    if (!await launchUrl(uri)) {
      debugPrint('Could not launch $url');
    }
  }

  Future<void> _copyToClipboard(String text) async {
    await Clipboard.setData(ClipboardData(text: text));
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            '${AnimatedIconsStrings.copiedToClipboardPrefix}$text',
            style: const TextStyle(fontFamily: AnimatedIconsStrings.fontFamily),
          ),
          duration: const Duration(seconds: 2),
          backgroundColor: Colors.black87,
        ),
      );
    }
  }

  String _generateIconCodeUrl(String iconName) {
    if (iconName == 'custom-road') {
      return Uri.parse(
        AnimatedIconsStrings.githubIconsBaseUrl,
      ).resolve('../custom_icons/road_icon.dart').toString();
    }
    final fileName = '${iconName.replaceAll('-', '_')}_icon.dart';
    return '${AnimatedIconsStrings.githubIconsBaseUrl}$fileName';
  }

  Future<void> _openIconCode(String iconName) async {
    final url = _generateIconCodeUrl(iconName);
    await _launchUrl(url);
  }

  String _convertToIconClassName(String kebabCaseName) {
    if (kebabCaseName == 'road') return 'LucideRoadIcon';
    if (kebabCaseName == 'custom-road') return 'RoadIcon';
    if (kebabCaseName == 'rotate-3d') return 'Rotate3DIcon';
    if (kebabCaseName == 'scale-3d') return 'Scale3DIcon';
    // Convert kebab-case to PascalCase and add 'Icon' suffix
    // e.g., 'activity' -> 'ActivityIcon', 'a-arrow-down' -> 'AArrowDownIcon'
    return '${kebabCaseName.split('-').map((word) => word.isEmpty ? '' : word[0].toUpperCase() + word.substring(1)).join('')}Icon';
  }

  Future<void> _copyIconCode(String iconName) async {
    final className = _convertToIconClassName(iconName);
    await _copyToClipboard('$className()');
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Scaffold(
          backgroundColor: Colors.white,
          appBar: _buildAppBar(),
          body: GestureDetector(
            onTap: () {
              if (_showSupportDropdown) {
                setState(() {
                  _showSupportDropdown = false;
                });
              }
            },
            child: CustomScrollView(
              slivers: [
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildDescriptionSection(),
                        const SizedBox(height: 24),
                        _buildInstallationSection(),
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          child: Divider(color: Colors.grey.shade200),
                        ),
                      ],
                    ),
                  ),
                ),
                SliverPersistentHeader(
                  pinned: true,
                  delegate: _StickySearchDelegate(child: _buildSearchSection()),
                ),
                SliverPadding(
                  padding: const EdgeInsets.all(16.0),
                  sliver: _buildIconsGridSliver(),
                ),
                const SliverToBoxAdapter(child: SizedBox(height: 40)),
              ],
            ),
          ),
        ),
      ],
    );
  }

  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      backgroundColor: Colors.white,
      surfaceTintColor: Colors.grey,
      elevation: 0,
      centerTitle: false,
      title: Text(
        AnimatedIconsStrings.appBarTitle,
        style: const TextStyle(
          fontSize: 14,
          fontFamily: AnimatedIconsStrings.fontFamily,
          overflow: TextOverflow.ellipsis,
        ),
        maxLines: 1,
      ),
      actions: [
        Padding(
          padding: const EdgeInsets.only(right: 16.0),
          child: Row(
            children: [
              _buildTextLinkContainer(
                AnimatedIconsStrings.githubLabel,
                AnimatedIconsStrings.githubUrl,
                icon: GithubIcon(
                  size: 19,
                  strokeWidth: 1.5,
                  color: Colors.grey.shade700,
                  hoverColor: Colors.black,
                  onTap: () => _launchUrl(AnimatedIconsStrings.githubUrl),
                ),
              ),
              _buildTextLinkContainer(
                AnimatedIconsStrings.pubDevLabel,
                AnimatedIconsStrings.pubDevUrl,
              ),
              _buildTextLinkContainer(
                AnimatedIconsStrings.supportLabel,
                AnimatedIconsStrings.supportUrl,
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildDescriptionSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildDescriptionText(AnimatedIconsStrings.description1),
        const SizedBox(height: 12),
        _buildDescriptionText(AnimatedIconsStrings.description2),
        const SizedBox(height: 12),
        _buildCreditsRow(),
      ],
    );
  }

  Widget _buildDescriptionText(String text) {
    return SelectableText(
      text,
      style: const TextStyle(
        fontSize: 14,
        color: Colors.black54,
        fontFamily: AnimatedIconsStrings.fontFamily,
      ),
    );
  }

  Widget _buildCreditsRow() {
    return Wrap(
      crossAxisAlignment: WrapCrossAlignment.center,
      spacing: 4.0,
      runSpacing: 4.0,
      children: [
        _buildDescriptionText(AnimatedIconsStrings.madeWith),
        _buildTextLinkContainer(
          AnimatedIconsStrings.flutterLabel,
          AnimatedIconsStrings.flutterUrl,
        ),
        _buildDescriptionText(AnimatedIconsStrings.and),
        _buildTextLinkContainer(
          AnimatedIconsStrings.lucideLabel,
          AnimatedIconsStrings.lucideUrl,
        ),
        _buildDescriptionText(AnimatedIconsStrings.inspiredBy),
        _buildTextLinkContainer(
          AnimatedIconsStrings.pqoqubbwLabel,
          AnimatedIconsStrings.pqoqubbwUrl,
        ),
      ],
    );
  }

  Widget _buildInstallationSection() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.grey.shade50,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Row(
        children: [
          CopyIcon(
            size: 16,
            strokeWidth: 1.5,
            color: Colors.grey.shade700,
            hoverColor: Colors.black,
            onTap: () => _copyToClipboard(AnimatedIconsStrings.installCommand),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              AnimatedIconsStrings.installCommand,
              style: const TextStyle(
                fontSize: 14,
                color: Colors.black54,
                fontFamily: AnimatedIconsStrings.fontFamily,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSearchSection() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: Colors.grey.shade50,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Row(
        children: [
          SearchIcon(
            size: 16,
            strokeWidth: 1.5,
            color: Colors.grey.shade700,
            hoverColor: Colors.black,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: TextField(
              controller: _searchController,
              decoration: InputDecoration(
                hintText:
                    '${AnimatedIconsStrings.searchHintPrefix} ${icons_data.icons.length} icons',
                hintStyle: TextStyle(
                  color: Colors.grey.shade500,
                  fontFamily: AnimatedIconsStrings.fontFamily,
                  fontSize: 14,
                ),
                border: InputBorder.none,
                contentPadding: EdgeInsets.zero,
              ),
              style: const TextStyle(
                fontFamily: AnimatedIconsStrings.fontFamily,
                fontSize: 14,
              ),
            ),
          ),
          if (_searchController.text.isNotEmpty)
            InkWell(
              onTap: _searchController.clear,
              borderRadius: BorderRadius.circular(4),
              child: Padding(
                padding: const EdgeInsets.all(4),
                child: Icon(Icons.clear, color: Colors.grey.shade600, size: 18),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildIconsGridSliver() {
    if (_filteredIcons.isEmpty) {
      return SliverToBoxAdapter(child: _buildEmptyState());
    }

    return SliverLayoutBuilder(
      builder: (context, constraints) {
        final crossAxisCount =
            (constraints.crossAxisExtent / _gridMaxCrossAxisExtent)
                .floor()
                .clamp(1, 7);

        return SliverGrid(
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: crossAxisCount,
            crossAxisSpacing: _gridSpacing,
            mainAxisSpacing: _gridSpacing,
            childAspectRatio: 1.0,
          ),
          delegate: SliverChildBuilderDelegate((context, index) {
            final icon = _filteredIcons[index];
            return IconCard(
              name: icon.name,
              iconWidget: icon.widget,
              onViewCode: () => _openIconCode(icon.name),
              onCopy: () => _copyIconCode(icon.name),
            );
          }, childCount: _filteredIcons.length),
        );
      },
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(48.0),
        child: Column(
          children: [
            Text(
              AnimatedIconsStrings.noIconsFound,
              style: TextStyle(
                fontSize: 16,
                color: Colors.grey.shade600,
                fontFamily: AnimatedIconsStrings.fontFamily,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTextLinkContainer(String text, String url, {Widget? icon}) {
    return InkWell(
      onTap: () => _launchUrl(url),
      borderRadius: BorderRadius.circular(6),
      hoverColor: Colors.transparent,
      highlightColor: Colors.transparent,
      focusColor: Colors.transparent,
      splashColor: Colors.transparent,
      overlayColor: WidgetStateProperty.all(Colors.transparent),
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 4),
        padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
        decoration: BoxDecoration(
          color: Colors.grey.shade50,
          borderRadius: BorderRadius.circular(6),
          border: Border.all(color: Colors.grey),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            icon ??
                Text(
                  text,
                  style: const TextStyle(
                    fontSize: 14,
                    color: Colors.black,
                    fontFamily: AnimatedIconsStrings.fontFamily,
                  ),
                ),
          ],
        ),
      ),
    );
  }
}

class _StickySearchDelegate extends SliverPersistentHeaderDelegate {
  final Widget child;

  _StickySearchDelegate({required this.child});

  @override
  double get minExtent => 64.0;

  @override
  double get maxExtent => 64.0;

  @override
  Widget build(
    BuildContext context,
    double shrinkOffset,
    bool overlapsContent,
  ) {
    final isSticky = shrinkOffset > 0;
    return Container(
      color: Colors.white,
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: isSticky
              ? [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.05),
                    blurRadius: 4,
                    offset: const Offset(0, 2),
                  ),
                ]
              : null,
        ),
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
        child: child,
      ),
    );
  }

  @override
  bool shouldRebuild(covariant _StickySearchDelegate oldDelegate) {
    return child != oldDelegate.child;
  }
}
