import 'package:flutter/material.dart';

void main() => runApp(MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
        useMaterial3: true,
      ),
      home: const TMBPage(),
    ));

class TMBPage extends StatefulWidget {
  const TMBPage({super.key});
  @override
  State<TMBPage> createState() => _TMBPageState();
}

class _TMBPageState extends State<TMBPage> {
  final idadeCtrl = TextEditingController();
  final pesoCtrl = TextEditingController();
  final alturaCtrl = TextEditingController();
  String genero = 'masculino';
  double fta = 1.2;
  String resultado = '';

  final niveis = const [
    {'label': 'passivo', 'fta': 1.2},
    {'label': 'Levemente ativo', 'fta': 1.375},
    {'label': 'Moderadamente ativo', 'fta': 1.55},
    {'label': 'Altamente ativo', 'fta': 1.725},
    {'label': 'Extremamente ativo', 'fta': 1.9},
  ];

  void calcular() {
    final idade = double.tryParse(idadeCtrl.text);
    final peso = double.tryParse(pesoCtrl.text);
    final altura = double.tryParse(alturaCtrl.text);
    if (idade == null || peso == null || altura == null) {
      setState(() => resultado = 'Preencha todos os campos!');
      return;
    }
    final tmb = genero == 'masculino'
        ? fta * (66 + (13.7 * peso) + (5 * altura) - (6.8 * idade))
        : fta * (655 + (9.6 * peso) + (1.8 * altura) - (4.7 * idade));
    setState(() => resultado = tmb.toStringAsFixed(0));
  }

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme.primary;

    return Scaffold(
      backgroundColor: const Color(0xFFF5F6FA),
      appBar: AppBar(
        title: const Text('Calculadora de TMB',
            style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black87,
        elevation: 0,
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [

          _card(
            child: Column(children: [
              _field(idadeCtrl, 'Idade', 'anos'),
              const Divider(height: 1),
              _field(pesoCtrl, 'Peso', 'kg'),
              const Divider(height: 1),
              _field(alturaCtrl, 'Altura', 'cm'),
            ]),
          ),

          const SizedBox(height: 16),

          _card(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Padding(
                  padding: EdgeInsets.fromLTRB(16, 12, 16, 4),
                  child: Text('Gênero',
                      style: TextStyle(
                          fontWeight: FontWeight.w600, color: Colors.black54)),
                ),
                Row(children: [
                  Expanded(
                    child: RadioListTile(
                      value: 'masculino',
                      groupValue: genero,
                      activeColor: color,
                      onChanged: (v) => setState(() => genero = v!),
                      title: const Text('Masculino'),
                    ),
                  ),
                  Expanded(
                    child: RadioListTile(
                      value: 'feminino',
                      groupValue: genero,
                      activeColor: color,
                      onChanged: (v) => setState(() => genero = v!),
                      title: const Text('Feminino'),
                    ),
                  ),
                ]),
              ],
            ),
          ),

          const SizedBox(height: 16),


          _card(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Nível de Atividade',
                      style: TextStyle(
                          fontWeight: FontWeight.w600, color: Colors.black54)),
                  const SizedBox(height: 8),
                  DropdownButton<double>(
                    value: fta,
                    isExpanded: true,
                    underline: const Divider(),
                    items: niveis
                        .map((n) => DropdownMenuItem(
                              value: n['fta'] as double,
                              child: Text(n['label'] as String),
                            ))
                        .toList(),
                    onChanged: (v) => setState(() => fta = v!),
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 24),

          FilledButton(
            onPressed: calcular,
            style: FilledButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 16),
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14)),
            ),
            child: const Text('Calcular',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
          ),


          if (resultado.isNotEmpty) ...[
            const SizedBox(height: 24),
            _card(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(children: [
                  const Text('Sua TMB diária',
                      style: TextStyle(color: Colors.black54)),
                  const SizedBox(height: 8),
                  resultado == 'Preencha todos os campos!'
                      ? Text(resultado,
                          style: const TextStyle(color: Colors.red))
                      : Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Text(resultado,
                                style: TextStyle(
                                    fontSize: 48,
                                    fontWeight: FontWeight.bold,
                                    color: color)),
                            const Padding(
                              padding: EdgeInsets.only(bottom: 10, left: 6),
                              child: Text('kcal/dia',
                                  style: TextStyle(
                                      color: Colors.black45, fontSize: 16)),
                            ),
                          ],
                        ),
                ]),
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _card({required Widget child}) => Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
        ),
        child: child,
      );

  Widget _field(TextEditingController ctrl, String label, String unit) =>
      Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
        child: Row(children: [
          SizedBox(
              width: 80,
              child: Text(label,
                  style: const TextStyle(
                      fontWeight: FontWeight.w600, color: Colors.black54))),
          Expanded(
            child: TextField(
              controller: ctrl,
              keyboardType:
                  const TextInputType.numberWithOptions(decimal: true),
              decoration: InputDecoration(
                border: InputBorder.none,
                hintText: '0',
                suffix: Text(unit,
                    style: const TextStyle(color: Colors.black38)),
              ),
            ),
          ),
        ]),
      );
}