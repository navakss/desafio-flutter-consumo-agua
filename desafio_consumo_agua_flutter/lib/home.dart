import 'package:flutter/material.dart';

class RegistroAgua {
  final String data;
  final double quantidadeEmMl;
  final double pesoAtualKg;

  RegistroAgua({
    required this.data,
    required this.quantidadeEmMl,
    required this.pesoAtualKg,
  });

  double get metaMl => pesoAtualKg * 35;

  double get porcentagemAtingida =>
      (quantidadeEmMl / metaMl) * 100;
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<RegistroAgua> _registros = [];

  void _abrirFormulario() {
    final dataController = TextEditingController();
    final mlController = TextEditingController();
    final pesoController = TextEditingController();

    showDialog(
      context: context,

      builder: (context) {
        final isDark =
            Theme.of(context).brightness ==
                Brightness.dark;

        return AlertDialog(
          backgroundColor: isDark
              ? const Color(0xFF333333)
              : Colors.white,

          title: Text(
            'Novo registro',
            style: TextStyle(
              color: isDark
                  ? Colors.white
                  : const Color(0xFF222222),
            ),
          ),

          content: SizedBox(
            width: 450,

            child: Column(
              mainAxisSize: MainAxisSize.min,

              children: [
                Text(
                  'Preencha os dados',
                  style: TextStyle(
                    color: isDark
                        ? const Color(0xFFBBBBBB)
                        : const Color(0xFF777777),
                  ),
                ),

                const SizedBox(height: 20),

                TextField(
                  controller: dataController,

                  decoration: InputDecoration(
                    labelText: 'Data',
                    hintText: 'Ex: 19/08',

                    border:
                        const OutlineInputBorder(),

                    filled: true,

                    fillColor: isDark
                        ? const Color(0xFF444444)
                        : Colors.white,
                  ),
                ),

                const SizedBox(height: 15),

                TextField(
                  controller: mlController,

                  keyboardType:
                      TextInputType.number,

                  decoration: InputDecoration(
                    labelText:
                        'Quantidade (ml)',

                    hintText: 'Ex: 2000',

                    border:
                        const OutlineInputBorder(),

                    filled: true,

                    fillColor: isDark
                        ? const Color(0xFF444444)
                        : Colors.white,
                  ),
                ),

                const SizedBox(height: 15),

                TextField(
                  controller: pesoController,

                  keyboardType:
                      TextInputType.number,

                  decoration: InputDecoration(
                    labelText:
                        'Peso atual (kg)',

                    hintText: 'Ex: 70',

                    border:
                        const OutlineInputBorder(),

                    filled: true,

                    fillColor: isDark
                        ? const Color(0xFF444444)
                        : Colors.white,
                  ),
                ),
              ],
            ),
          ),

          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },

              child:
                  const Text('Cancelar'),
            ),

            ElevatedButton(
              style:
                  ElevatedButton.styleFrom(
                backgroundColor: isDark
                    ? Colors.white
                    : const Color(0xFF222222),

                foregroundColor: isDark
                    ? Colors.black
                    : Colors.white,
              ),

              onPressed: () {
                final data =
                    dataController.text;

                final ml =
                    double.tryParse(
                        mlController.text) ??
                        0;

                final peso =
                    double.tryParse(
                        pesoController.text) ??
                        0;

                if (data.isNotEmpty &&
                    ml > 0 &&
                    peso > 0) {
                  setState(() {
                    _registros.add(
                      RegistroAgua(
                        data: data,
                        quantidadeEmMl: ml,
                        pesoAtualKg: peso,
                      ),
                    );
                  });

                  Navigator.pop(context);
                }
              },

              child:
                  const Text('Salvar'),
            ),
          ],
        );
      },
    );
  }

  void _removerRegistro(int index) {
    setState(() {
      _registros.removeAt(index);
    });
  }

  double get _totalConsumido {
    double total = 0;

    for (final registro in _registros) {
      total += registro.quantidadeEmMl;
    }

    return total;
  }

  double get _mediaConsumida {
    if (_registros.isEmpty) {
      return 0;
    }

    return _totalConsumido /
        _registros.length;
  }

  double get _ultimaMeta {
    if (_registros.isEmpty) {
      return 0;
    }

    return _registros.last.metaMl;
  }

  @override
  Widget build(BuildContext context) {
    final isDark =
        Theme.of(context).brightness ==
            Brightness.dark;

    return Scaffold(
      backgroundColor: isDark
          ? const Color(0xFF222222)
          : const Color(0xFFF5F5F5),

      // BARRA SUPERIOR
      appBar: AppBar(
        backgroundColor: isDark
            ? const Color(0xFF111111)
            : const Color(0xFF4A4A4A),

        foregroundColor: Colors.white,

        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back,
          ),

          onPressed: () {
            Navigator.pop(context);
          },
        ),

        title: const Column(
          crossAxisAlignment:
              CrossAxisAlignment.start,

          children: [
            Text(
              'Consumo de Água',
              style: TextStyle(
                fontSize: 22,
              ),
            ),

            Text(
              'Histórico de consumo',
              style: TextStyle(
                fontSize: 13,
                color: Colors.white70,
              ),
            ),
          ],
        ),
      ),

      // BOTÃO +
      floatingActionButton:
          FloatingActionButton(
        onPressed: _abrirFormulario,

        backgroundColor: isDark
            ? Colors.white
            : const Color(0xFF222222),

        foregroundColor: isDark
            ? Colors.black
            : Colors.white,

        child: const Icon(
          Icons.add,
        ),
      ),

      body: Center(
        child: ConstrainedBox(
          constraints:
              const BoxConstraints(
            maxWidth: 900,
          ),

          child: SingleChildScrollView(
            padding:
                const EdgeInsets.all(25),

            child: Column(
              children: [

                // ======================
                // ESTATÍSTICAS
                // ======================

                Row(
                  children: [

                    Expanded(
                      child: Card(
                        child: Padding(
                          padding:
                              const EdgeInsets.all(20),

                          child: Row(
                            children: [

                              const Icon(
                                Icons.water_drop,
                                size: 30,
                              ),

                              const SizedBox(
                                width: 15,
                              ),

                              Column(
                                crossAxisAlignment:
                                    CrossAxisAlignment
                                        .start,

                                children: [
                                  Text(
                                    'Média consumida',
                                    style: TextStyle(
                                      color: isDark
                                          ? Colors.white70
                                          : Colors.grey,
                                    ),
                                  ),

                                  const SizedBox(
                                    height: 5,
                                  ),

                                  Text(
                                    _registros.isEmpty
                                        ? '0 ml'
                                        : '${_mediaConsumida.toInt()} ml',

                                    style:
                                        const TextStyle(
                                      fontSize: 18,
                                      fontWeight:
                                          FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(
                      width: 20,
                    ),

                    Expanded(
                      child: Card(
                        child: Padding(
                          padding:
                              const EdgeInsets.all(20),

                          child: Row(
                            children: [

                              const Icon(
                                Icons.flag,
                                size: 30,
                              ),

                              const SizedBox(
                                width: 15,
                              ),

                              Column(
                                crossAxisAlignment:
                                    CrossAxisAlignment
                                        .start,

                                children: [
                                  Text(
                                    'Meta diária',
                                    style: TextStyle(
                                      color: isDark
                                          ? Colors.white70
                                          : Colors.grey,
                                    ),
                                  ),

                                  const SizedBox(
                                    height: 5,
                                  ),

                                  Text(
                                    _registros.isEmpty
                                        ? '0 ml'
                                        : '${_ultimaMeta.toInt()} ml',

                                    style:
                                        const TextStyle(
                                      fontSize: 18,
                                      fontWeight:
                                          FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(
                  height: 30,
                ),

                // ======================
                // HISTÓRICO
                // ======================

                Card(
                  child: Padding(
                    padding:
                        const EdgeInsets.all(20),

                    child: Column(
                      children: [

                        Row(
                          children: [

                            const Text(
                              'Histórico',
                              style:
                                  TextStyle(
                                fontSize: 20,
                                fontWeight:
                                    FontWeight.bold,
                              ),
                            ),

                            const SizedBox(
                              width: 12,
                            ),

                            Text(
                              _registros.length ==
                                      1
                                  ? '1 registro'
                                  : '${_registros.length} registros',

                              style: TextStyle(
                                color: isDark
                                    ? Colors.white70
                                    : Colors.grey,
                              ),
                            ),

                            const Spacer(),

                            IconButton(
                              onPressed:
                                  _abrirFormulario,

                              icon:
                                  const Icon(
                                Icons.add,
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(
                          height: 20,
                        ),

                        // ======================
                        // VAZIO
                        // ======================

                        if (_registros.isEmpty)

                          Container(
                            width:
                                double.infinity,

                            padding:
                                const EdgeInsets
                                    .symmetric(
                              vertical: 50,
                              horizontal: 20,
                            ),

                            decoration:
                                BoxDecoration(
                              border: Border.all(
                                color: isDark
                                    ? const Color(
                                        0xFF666666)
                                    : const Color(
                                        0xFFBBBBBB),
                              ),

                              borderRadius:
                                  BorderRadius
                                      .circular(
                                6,
                              ),
                            ),

                            child: Column(
                              children: [

                                const Text(
                                  '💧',
                                  style:
                                      TextStyle(
                                    fontSize: 45,
                                  ),
                                ),

                                const SizedBox(
                                  height: 10,
                                ),

                                const Text(
                                  'Nenhum registro',
                                  style:
                                      TextStyle(
                                    fontSize: 18,
                                    fontWeight:
                                        FontWeight.bold,
                                  ),
                                ),

                                const SizedBox(
                                  height: 10,
                                ),

                                Text(
                                  'Clique no botão + para cadastrar\n'
                                  'seu primeiro consumo de água.',

                                  textAlign:
                                      TextAlign.center,

                                  style:
                                      TextStyle(
                                    color: isDark
                                        ? Colors.white70
                                        : Colors.grey,
                                  ),
                                ),
                              ],
                            ),
                          )

                        // ======================
                        // LISTA
                        // ======================

                        else

                          Column(
                            children:
                                List.generate(
                              _registros.length,
                              (index) {

                                final item =
                                    _registros[index];

                                final porcentagem =
                                    item
                                        .porcentagemAtingida
                                        .toStringAsFixed(
                                            0);

                                final atingiuMeta =
                                    item
                                        .porcentagemAtingida >=
                                    100;

                                return Card(
                                  margin:
                                      const EdgeInsets
                                          .only(
                                    bottom: 10,
                                  ),

                                  child: Padding(
                                    padding:
                                        const EdgeInsets
                                            .all(15),

                                    child: Row(
                                      children: [

                                        // ÍCONE
                                        Container(
                                          width: 50,
                                          height: 50,

                                          decoration:
                                              BoxDecoration(
                                            color: isDark
                                                ? const Color(
                                                    0xFF444444)
                                                : const Color(
                                                    0xFFEEEEEE),

                                            borderRadius:
                                                BorderRadius
                                                    .circular(
                                              6,
                                            ),
                                          ),

                                          child:
                                              const Icon(
                                            Icons
                                                .water_drop,
                                            size: 28,
                                          ),
                                        ),

                                        const SizedBox(
                                          width: 15,
                                        ),

                                        // INFORMAÇÕES
                                        Expanded(
                                          child:
                                              Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment
                                                    .start,

                                            children: [

                                              Text(
                                                item.data,
                                                style:
                                                    const TextStyle(
                                                  fontWeight:
                                                      FontWeight
                                                          .bold,
                                                ),
                                              ),

                                              const SizedBox(
                                                height: 5,
                                              ),

                                              Text(
                                                '${item.quantidadeEmMl.toInt()} ml'
                                                ' • '
                                                'Meta: ${item.metaMl.toInt()} ml',

                                                style:
                                                    TextStyle(
                                                  color: isDark
                                                      ? Colors.white70
                                                      : Colors.grey,
                                                ),
                                              ),

                                              const SizedBox(
                                                height: 3,
                                              ),

                                              Text(
                                                'Peso: ${item.pesoAtualKg} kg',
                                                style:
                                                    TextStyle(
                                                  color: isDark
                                                      ? Colors.white70
                                                      : Colors.grey,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),

                                        // PORCENTAGEM
                                        Container(
                                          padding:
                                              const EdgeInsets
                                                  .symmetric(
                                            horizontal:
                                                12,
                                            vertical:
                                                8,
                                          ),

                                          decoration:
                                              BoxDecoration(
                                            color: isDark
                                                ? const Color(
                                                    0xFF444444)
                                                : const Color(
                                                    0xFFDDDDDD),

                                            borderRadius:
                                                BorderRadius
                                                    .circular(
                                              4,
                                            ),
                                          ),

                                          child:
                                              Text(
                                            '$porcentagem%',
                                            style:
                                                TextStyle(
                                              fontWeight:
                                                  FontWeight
                                                      .bold,

                                              color:
                                                  atingiuMeta
                                                      ? Colors
                                                          .green
                                                      : null,
                                            ),
                                          ),
                                        ),

                                        const SizedBox(
                                          width: 10,
                                        ),

                                        // EXCLUIR
                                        IconButton(
                                          onPressed:
                                              () {
                                            _removerRegistro(
                                                index);
                                          },

                                          icon:
                                              const Icon(
                                            Icons.delete,
                                            color:
                                                Colors.red,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                );
                              },
                            ),
                          ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}