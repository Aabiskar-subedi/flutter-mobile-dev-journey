import 'package:flutter/material.dart';
import 'package:ui_practice_app/features/simulator8085/processor.dart';


class Simulator8085Screen extends StatefulWidget {
  const Simulator8085Screen({super.key});

  @override
  State<Simulator8085Screen> createState() => _Simulator8085ScreenState();
}

class _Simulator8085ScreenState extends State<Simulator8085Screen> {
  int _tab = 0;

  final TextEditingController _codeCtrl = TextEditingController(
    text: '# Enter 8085 assembly code or magic command (@help for info)...',
  );

  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void dispose() {
    _codeCtrl.dispose();
    super.dispose();
  }

  Future<void> _openPopupMenu(BuildContext btnContext) async {
    final overlay =
        Overlay.of(btnContext).context.findRenderObject() as RenderBox;
    final box = btnContext.findRenderObject() as RenderBox;
    final pos = box.localToGlobal(Offset.zero, ancestor: overlay);

    final selected = await showMenu<String>(
      context: btnContext,
      color: const Color(0xFF24262A),
      position: RelativeRect.fromLTRB(
        pos.dx,
        pos.dy + box.size.height,
        overlay.size.width - pos.dx - box.size.width,
        overlay.size.height - pos.dy,
      ),
      items: const [
        PopupMenuItem(
          value: 'run',
          child: Text("Run All", style: TextStyle(color: Colors.white)),
        ),
        PopupMenuItem(
          value: 'add',
          child: Text("Add Cell", style: TextStyle(color: Colors.white)),
        ),
        PopupMenuItem(
          value: 'clear',
          child: Text("Clear Output", style: TextStyle(color: Colors.white)),
        ),
        PopupMenuItem(
          value: 'delete',
          child: Row(
            children: [
              Expanded(
                child: Text("Delete Cell", style: TextStyle(color: Colors.white)),
              ),
              Icon(Icons.delete_outline_rounded, color: Colors.white, size: 18),
            ],
          ),
        ),
      ],
    );

    if (selected == null) return;

    switch (selected) {
      case 'run':
        break;
      case 'add':
        break;
      case 'clear':
        break;
      case 'delete':
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    const bg = Color(0xFF1E1F22);
    const surface = Color(0xFF24262A);
    const surface2 = Color(0xFF2B2D31);
    const border = Color(0xFF3A3D43);

    const blue = Color(0xFF2F7CF6);
    const red = Color(0xFFCC3A3A);

    const titleColor = Color(0xFFF2F3F5);
    const subTitleColor = Color(0xFFB8BCC4);

    return Scaffold(
      key: _scaffoldKey,
      backgroundColor: bg,

      // Right-side drawer
      endDrawer: Drawer(
        backgroundColor: surface,
        child: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.all(16),
                decoration: const BoxDecoration(
                  color: surface2,
                  border: Border(bottom: BorderSide(color: border)),
                ),
                child: const Row(
                  children: [
                    Icon(Icons.settings_rounded, color: Colors.white, size: 22),
                    SizedBox(width: 12),
                    Text(
                      'Settings',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: titleColor,
                      ),
                    ),
                  ],
                ),
              ),
              const ListTile(
                title: Text('Theme: Dark', style: TextStyle(color: Colors.white)),
              ),
              ListTile(
                title: const Text('API', style: TextStyle(color: Colors.white)),
                onTap: () => Navigator.pop(context),
              ),
              ListTile(
                title: const Text('About', style: TextStyle(color: Colors.white)),
                onTap: () => Navigator.pop(context),
              ),
              ListTile(
                title: const Text('Check Update', style: TextStyle(color: Colors.white)),
                onTap: () => Navigator.pop(context),
              ),
              ListTile(
                title: const Text('Report', style: TextStyle(color: Colors.white)),
                onTap: () => Navigator.pop(context),
              ),
              const Spacer(),
              Padding(
                padding: const EdgeInsets.all(14),
                child: OutlinedButton(
                  onPressed: () => Navigator.pop(context),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: Colors.white,
                    side: const BorderSide(color: border),
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  child: const Text("Close"),
                ),
              ),
            ],
          ),
        ),
      ),

      appBar: AppBar(
        backgroundColor: surface,
        elevation: 0,
        automaticallyImplyLeading: false,
        titleSpacing: 14,
        title: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: Image.asset(
                'assets/image/logo.png',
                width: 28,
                height: 28,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(width: 10),
            const Expanded(
              child: Text(
                '8085 Microprocessor Simulator',
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  color: titleColor,
                ),
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            onPressed: () => _scaffoldKey.currentState?.openEndDrawer(),
            icon: const Icon(Icons.settings, color: Colors.white),
          ),
          const SizedBox(width: 6),
        ],
      ),

      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(14, 14, 14, 10),
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: const [
                  // You can wire these later
                ],
              ),
            ),
          ),

          Padding(
            padding: const EdgeInsets.fromLTRB(14, 0, 14, 10),
            child: Container(
              decoration: BoxDecoration(
                color: surface,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: blue, width: 2),
              ),
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'In [ ]:',
                    style: TextStyle(
                      fontFamily: 'monospace',
                      fontSize: 13,
                      color: subTitleColor,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Column(
                        children: [
                          _SquareIcon(icon: Icons.play_arrow_rounded, onTap: () {}),
                          const SizedBox(height: 10),
                          Builder(
                            builder: (btnContext) => _SquareIcon(
                              icon: Icons.more_vert_rounded,
                              onTap: () => _openPopupMenu(btnContext),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Container(
                          height: 150,
                          decoration: BoxDecoration(
                            color: surface2,
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(color: border),
                          ),
                          padding: const EdgeInsets.fromLTRB(12, 10, 12, 10),
                          child: TextField(
                            controller: _codeCtrl,
                            maxLines: null,
                            expands: true,
                            style: const TextStyle(
                              fontFamily: 'monospace',
                              fontSize: 13,
                              height: 1.25,
                              color: Color(0xFFE6E6E6),
                            ),
                            decoration: const InputDecoration(
                              isCollapsed: true,
                              border: InputBorder.none,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),

          const Expanded(child: SizedBox()),
        ],
      ),

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _tab,
        onTap: (i) {
          if (i == 1) {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const ProcessorScreen()),
            );
          } else {
            setState(() => _tab = 0);
          }
        },
        backgroundColor: surface,
        selectedItemColor: Colors.white,
        unselectedItemColor: subTitleColor,
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.code_rounded), label: 'Editor'),
          BottomNavigationBarItem(icon: Icon(Icons.memory_rounded), label: 'Processor'),
        ],
      ),
    );
  }
}

class _SquareIcon extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;

  const _SquareIcon({required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(10),
      child: Container(
        width: 44,
        height: 44,
        decoration: BoxDecoration(
          color: const Color(0xFF2B2D31),
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: const Color(0xFF3A3D43)),
        ),
        child: Icon(icon, color: Colors.white, size: 22),
      ),
    );
  }
}