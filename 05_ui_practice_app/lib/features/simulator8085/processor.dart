import 'package:flutter/material.dart';

class ProcessorScreen extends StatelessWidget {
  const ProcessorScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const bg = Color(0xFF1E1F22);
    const surface = Color(0xFF24262A);
    const surface2 = Color(0xFF2B2D31);
    const border = Color(0xFF3A3D43);
    const subTitle = Color(0xFFB8BCC4);
    const green = Color(0xFF2ECC71); 

    return Scaffold(
      backgroundColor: bg,
      appBar: AppBar(
        backgroundColor: bg,
        elevation: 1,
        iconTheme: const IconThemeData(color: Color(0xFFEFF1F0)),
        titleSpacing: 0,
        title: const Row(
          children: [
            Icon(Icons.memory_rounded, color: Color(0xFFE6E6E6), size: 20),
            SizedBox(width: 10),
            Text(
              "Processor State",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w700,
                color: Color(0xFFEDEDED),
              ),
            ),
          ],
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(14, 10, 14, 18),
        child: Column(
          children: [
            _SectionCard(
              surface: surface,
              border: border,
              title: "Registers",
              icon: Icons.storage_rounded,
              child: LayoutBuilder(
                builder: (context, c) {
                  final wide = c.maxWidth >= 820;

                  final left = _RegistersTable(
                    title: "8-bit Registers",
                    surface2: surface2,
                    border: border,
                    titleColor: subTitle,
                    headerColor: subTitle,
                    regNameColor: green,
                    rows: const [
                      _RegRow(reg: "A", hex: "00", dec: "0"),
                      _RegRow(reg: "B", hex: "00", dec: "0"),
                      _RegRow(reg: "C", hex: "00", dec: "0"),
                      _RegRow(reg: "D", hex: "00", dec: "0"),
                      _RegRow(reg: "E", hex: "00", dec: "0"),
                      _RegRow(reg: "H", hex: "00", dec: "0"),
                      _RegRow(reg: "L", hex: "00", dec: "0"),
                    ],
                  );

                  final right = _RegistersTable(
                    title: "16-bit Registers",
                    surface2: surface2,
                    border: border,
                    titleColor: subTitle,
                    headerColor: subTitle,
                    regNameColor: green,
                    rows: const [
                      _RegRow(reg: "PC", hex: "0000", dec: "0"),
                      _RegRow(reg: "SP", hex: "0000", dec: "0"),
                    ],
                  );

                  if (wide) {
                    return Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(child: left),
                        const SizedBox(width: 14),
                        Expanded(child: right),
                      ],
                    );
                  }
                  return Column(
                    children: [left, const SizedBox(height: 14), right],
                  );
                },
              ),
            ),
            const SizedBox(height: 14),
            _SectionCard(
              surface: surface,
              border: border,
              title: "Flags",
              icon: Icons.flag_outlined,
              child: Container(
                decoration: BoxDecoration(
                  color: surface2,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: border),
                ),
                padding: const EdgeInsets.all(14),
                child: Column(
                  children: [
                    Row(
                      children: const [
                        Expanded(child: _CenteredText("S", color: green)),
                        Expanded(child: _CenteredText("Z", color: green)),
                        Expanded(child: _CenteredText("AC", color: green)),
                        Expanded(child: _CenteredText("P", color: green)),
                        Expanded(child: _CenteredText("C", color: green)),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Container(height: 1, color: border),
                    const SizedBox(height: 12),
                    const Row(
                      children: [
                        Expanded(child: _CenteredText("0")),
                        Expanded(child: _CenteredText("0")),
                        Expanded(child: _CenteredText("0")),
                        Expanded(child: _CenteredText("0")),
                        Expanded(child: _CenteredText("0")),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 14),
            _SectionCard(
              surface: surface,
              border: border,
              title: "Memory",
              icon: Icons.memory_rounded,
              child: Container(
                decoration: BoxDecoration(
                  color: surface2,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: border),
                ),
                child: Column(
                  children: [
                    const Padding(
                      padding: EdgeInsets.fromLTRB(12, 12, 12, 10),
                      child: Row(
                        children: [
                          Expanded(flex: 3, child: _TableHeader("Address")),
                          SizedBox(width: 10),
                          Expanded(flex: 2, child: _TableHeader("Hex")),
                          SizedBox(width: 10),
                          Expanded(flex: 3, child: _TableHeader("Decimal")),
                          SizedBox(width: 10),
                          Expanded(flex: 4, child: _TableHeader("Binary")),
                        ],
                      ),
                    ),
                    Container(height: 1, color: border),
                    const Padding(
                      padding: EdgeInsets.symmetric(horizontal: 12, vertical: 24),
                      child: Center(
                        child: Text(
                          "No memory data available yet. Run some code to populate memory.",
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: Color(0xFF9AA0A6),
                            fontFamily: "monospace",
                            fontSize: 13,
                            height: 1.35,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ---------- small widgets ----------

class _SectionCard extends StatelessWidget {
  final Color surface;
  final Color border;
  final String title;
  final IconData icon;
  final Widget child;

  const _SectionCard({
    required this.surface,
    required this.border,
    required this.title,
    required this.icon,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: border),
      ),
      padding: const EdgeInsets.all(14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: const Color(0xFFE6E6E6), size: 18),
              const SizedBox(width: 10),
              Text(
                title,
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w800,
                  color: Color(0xFFEDEDED),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          child,
        ],
      ),
    );
  }
}

class _RegistersTable extends StatelessWidget {
  final String title;
  final Color surface2;
  final Color border;
  final Color titleColor;
  final Color headerColor;
  final Color regNameColor;
  final List<_RegRow> rows;

  const _RegistersTable({
    required this.title,
    required this.surface2,
    required this.border,
    required this.titleColor,
    required this.headerColor,
    required this.regNameColor,
    required this.rows,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: TextStyle(
            color: titleColor,
            fontWeight: FontWeight.w700,
            fontSize: 13,
          ),
        ),
        const SizedBox(height: 10),
        Container(
          decoration: BoxDecoration(
            color: surface2,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: border),
          ),
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(12, 12, 12, 10),
                child: Row(
                  children: [
                    Expanded(flex: 2, child: _TableHeader("Reg", color: headerColor)),
                    Expanded(flex: 3, child: _TableHeader("Hex", color: headerColor)),
                    Expanded(flex: 3, child: _TableHeader("Dec", color: headerColor)),
                  ],
                ),
              ),
              Container(height: 1, color: border),
              ...List.generate(rows.length, (i) {
                final r = rows[i];
                return Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.fromLTRB(12, 12, 12, 12),
                      child: Row(
                        children: [
                          Expanded(
                            flex: 2,
                            child: Text(
                              r.reg,
                              style: TextStyle(
                                color: regNameColor,
                                fontWeight: FontWeight.w800,
                                fontFamily: "monospace",
                                fontSize: 13,
                              ),
                            ),
                          ),
                          Expanded(
                            flex: 3,
                            child: Text(
                              r.hex,
                              style: const TextStyle(
                                color: Color(0xFFE6E6E6),
                                fontFamily: "monospace",
                                fontWeight: FontWeight.w700,
                                fontSize: 13,
                              ),
                            ),
                          ),
                          Expanded(
                            flex: 3,
                            child: Text(
                              r.dec,
                              style: const TextStyle(
                                color: Color(0xFFB8BCC4),
                                fontFamily: "monospace",
                                fontSize: 13,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    if (i != rows.length - 1) Container(height: 1, color: border),
                  ],
                );
              }),
            ],
          ),
        ),
      ],
    );
  }
}

class _TableHeader extends StatelessWidget {
  final String text;
  final Color color;
  const _TableHeader(this.text, {this.color = const Color(0xFFB8BCC4)});

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: TextStyle(
        color: color,
        fontWeight: FontWeight.w700,
        fontFamily: "monospace",
        fontSize: 13,
      ),
    );
  }
}

class _CenteredText extends StatelessWidget {
  final String text;
  final Color? color;
  const _CenteredText(this.text, {this.color});

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      textAlign: TextAlign.center,
      style: TextStyle(
        color: color ?? const Color(0xFFE6E6E6),
        fontFamily: "monospace",
        fontSize: 13,
        fontWeight: FontWeight.w600,
      ),
    );
  }
}

class _RegRow {
  final String reg;
  final String hex;
  final String dec;
  const _RegRow({required this.reg, required this.hex, required this.dec});
}