import 'package:flutter/material.dart';
import 'questions.dart';

void main() => runApp(
  const MaterialApp(debugShowCheckedModeBanner: false, home: QuizScreen()),
);

// ── Cores do tema ─────────────────────────────────────────────────────────────
const _bg = Color(0xFFF5EDD8);
const _card = Color(0xFFEDE0C4);
const _marrom = Color(0xFF4A3208);
const _ouro = Color.fromARGB(255, 11, 158, 184);
const _verde = Color(0xFF2D6A2D);
const _verm = Color(0xFF8B1A1A);
const _cinza = Color(0xFFD4C4A0);

// ── Tela principal ─────────────────────────────────────────────────────────────
class QuizScreen extends StatefulWidget {
  const QuizScreen({super.key});
  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  int _idx = 0;
  int? _sel;
  bool _respondeu = false;
  bool _fim = false;
  int _acertos = 0;

  void _responder(int i) {
    if (_respondeu) return;
    final ok = i == perguntas[_idx]['correta'];
    setState(() {
      _sel = i;
      _respondeu = true;
      if (ok) _acertos++;
    });
    Future.delayed(Duration(milliseconds: ok ? 700 : 1400), () {
      if (_idx + 1 >= perguntas.length) {
        setState(() => _fim = true);
      } else {
        setState(() {
          _idx++;
          _sel = null;
          _respondeu = false;
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_fim) return _telaFinal();
    final q = perguntas[_idx];
    return Scaffold(
      backgroundColor: _ouro,
      body: SafeArea(
        child: Column(
          children: [
            // ── Barra de progresso ──
            Container(
              padding: const EdgeInsets.fromLTRB(20, 14, 20, 12),
              color: _cinza,
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'QUIZ DE EDUCAÇÃO FÍSICA',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                          color: _marrom,
                          letterSpacing: 2,
                        ),
                      ),
                      Text(
                        '${_idx + 1} / ${perguntas.length}',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: _marrom,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(4),
                    child: LinearProgressIndicator(
                      value: (_idx + 1) / perguntas.length,
                      minHeight: 7,
                      backgroundColor: _cinza,
                      valueColor: const AlwaysStoppedAnimation(_ouro),
                    ),
                  ),
                ],
              ),
            ),

            // ── Conteúdo ──
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 24,
                ),
                child: Column(
                  children: [
                    // Ícone
                    Container(
                      width: 72,
                      height: 72,
                      decoration: BoxDecoration(
                        color: _card,
                        shape: BoxShape.circle,
                        border: Border.all(color: _ouro, width: 2),
                      ),
                      child: Icon(
                        IconData(q['icone'], fontFamily: 'MaterialIcons'),
                        size: 34,
                        color: _marrom,
                      ),
                    ),
                    const SizedBox(height: 20),

                    // Pergunta
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(18),
                      decoration: BoxDecoration(
                        color: _card,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: _cinza),
                      ),
                      child: Text(
                        q['pergunta'],
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: _marrom,
                          height: 1.4,
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),

                    // Alternativas
                    ...List.generate(5, (i) => _alternativa(q, i)),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _alternativa(Map q, int i) {
    final correta = q['correta'];
    Color bg = _card, border = _cinza;
    Color txt = _marrom;
    Icon? ico;

    if (_respondeu) {
      if (i == correta) {
        bg = const Color(0xFFE8F5E9);
        border = _verde;
        txt = _verde;
        ico = Icon(Icons.check_circle_rounded, color: _verde, size: 18);
      } else if (i == _sel) {
        bg = const Color(0xFFFFEBEB);
        border = _verm;
        txt = _verm;
        ico = Icon(Icons.cancel_rounded, color: _verm, size: 18);
      }
    }

    return GestureDetector(
      onTap: () => _responder(i),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        margin: const EdgeInsets.only(bottom: 9),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        decoration: BoxDecoration(
          color: bg,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: border, width: 1.6),
        ),
        child: Row(
          children: [
            // Letra
            Container(
              width: 26,
              height: 26,
              decoration: BoxDecoration(
                color: _cinza.withOpacity(0.6),
                shape: BoxShape.circle,
              ),
              child: Center(
                child: Text(
                  letras[i],
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    color: txt,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                q['alternativas'][i],
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: txt,
                ),
              ),
            ),
            if (ico != null) ico,
          ],
        ),
      ),
    );
  }

  Widget _telaFinal() => Scaffold(
    backgroundColor: _bg,
    body: Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 100,
              height: 100,
              decoration: BoxDecoration(
                color: _card,
                shape: BoxShape.circle,
                border: Border.all(color: _ouro, width: 3),
              ),
              child: const Icon(
                Icons.emoji_events_rounded,
                size: 50,
                color: _ouro,
              ),
            ),
            const SizedBox(height: 28),
            const Text(
              'OBRIGADO!',
              style: TextStyle(
                fontSize: 36,
                fontWeight: FontWeight.bold,
                color: _marrom,
                letterSpacing: 3,
              ),
            ),
            const SizedBox(height: 6),
            Container(
              width: 50,
              height: 3,
              decoration: BoxDecoration(
                color: _ouro,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(height: 22),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 16),
              decoration: BoxDecoration(
                color: _card,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: _ouro, width: 2),
              ),
              child: Column(
                children: [
                  Text(
                    '$_acertos / ${perguntas.length}',
                    style: const TextStyle(
                      fontSize: 40,
                      fontWeight: FontWeight.bold,
                      color: _ouro,
                    ),
                  ),
                  const Text(
                    'respostas corretas',
                    style: TextStyle(color: _marrom, fontSize: 13),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 32),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () => setState(() {
                  _idx = 0;
                  _sel = null;
                  _respondeu = false;
                  _fim = false;
                  _acertos = 0;
                }),
                icon: const Icon(Icons.replay_rounded),
                label: const Text(
                  'Jogar Novamente',
                  style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: _marrom,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    ),
  );
}
