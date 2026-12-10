import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';

class FormValidationScreen extends StatefulWidget {
  const FormValidationScreen({super.key});

  @override
  State<FormValidationScreen> createState() => _FormValidationScreenState();
}

class _FormValidationScreenState extends State<FormValidationScreen> {
  final _formKey = GlobalKey<FormState>();

  bool _loading = true;

@override
void initState() {
  super.initState();
  _loadPreferences();
}

void _loadPreferences() {
  SharedPreferences.getInstance().then((prefs) {
    if (!mounted) return;
    setState(() {
      _savedName = prefs.getString('nom') ?? '';
      _savedEmail = prefs.getString('correu') ?? '';
      _savedContrasenya = prefs.getString('contrasenya') ?? '';
      _savedCodi = prefs.getString('telefon') ?? '';
      _savedIdioma = prefs.getString('idioma') ?? '';
      _savedInfo = prefs.getBool('rebreInfo') ?? false;
      _loading = false;
    });
  });
}

  bool _obscure = true;
  static const _languages = ['Català', 'Castellà', 'Anglès', 'Francès', 'Alemany'];


  String _savedName = '';
  String _savedEmail = '';
  String _savedContrasenya = '';
  String _savedCodi = '';
  String _savedIdioma = '';
  bool _savedInfo = false;

  String _savedSummary = '';

  void _submit() {
    final form = _formKey.currentState!;
    if (!form.validate()) return;
    form.save();

    // CANVI: desar els valors
    SharedPreferences.getInstance().then((prefs) {
      prefs.setString('nom', _savedName);
      prefs.setString('correu', _savedEmail);
      prefs.setString('contrasenya', _savedContrasenya);
      prefs.setString('telefon', _savedCodi);
      prefs.setString('idioma', _savedIdioma);
      prefs.setBool('rebreInfo', _savedInfo);
    });

    setState(() {
      _savedSummary =
          ' \nNom: ${_savedName.trim()} '
          '\nEmail: ${_savedEmail.trim()}'
          '${_savedIdioma.isNotEmpty ? '\nIdioma: $_savedIdioma' : ''}'
          '${_savedContrasenya.isNotEmpty ? '\nContrasenya: $_savedContrasenya' : ''}'
          '${_savedCodi.isNotEmpty ? '\nCodi: $_savedCodi' : ''}'
          '${_savedInfo ? '\nInformació: Sí' : '\nInformació: No'}';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Perfil'), backgroundColor: Theme.of(context).colorScheme.inversePrimary),
      body: _loading ? const Center(child: CircularProgressIndicator()) : Form(
        key: _formKey,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const SizedBox(height: 20),
            TextFormField(
              initialValue: _savedName,
              decoration: const InputDecoration(
                labelText: 'Nom',
                border: OutlineInputBorder(),
              ),
              textInputAction: TextInputAction.next,
              validator: (v) {
                if (v == null || v.trim().isEmpty) {
                  return 'El nom és obligatori.';
                }
                if (v.trim().length < 5) {
                  return 'Massa curt (mín. 5 caràcters).';
                }
                return null;
              },
              onSaved: (v) => _savedName = v ?? '',
            ),
            const SizedBox(height: 12),
            TextFormField(
              initialValue: _savedEmail,
              decoration: const InputDecoration(
                labelText: 'Correu',
                border: OutlineInputBorder(),
              ),
              keyboardType: TextInputType.emailAddress,
              textInputAction: TextInputAction.next,
              validator: (v) {
                if (v == null || v.trim().isEmpty) {
                  return 'L’email és obligatori.';
                }
                final ok = RegExp(r'^[^@]+@[^@]+\.[^@]+$').hasMatch(v.trim());
                if (!ok) return 'Format d’email no vàlid.';
                return null;
              },
              onSaved: (v) => _savedEmail = v ?? '',
            ),


            const SizedBox(height: 16),
            TextFormField(
              initialValue: _savedContrasenya,
              obscureText: _obscure,
              decoration: InputDecoration(
                labelText: 'Contrasenya',
                border: const OutlineInputBorder(),
                prefixIcon: const Icon(Icons.lock_outline),
                suffixIcon: IconButton(
                  tooltip: _obscure ? 'Mostrar' : 'Amagar',
                  onPressed: () => setState(() => _obscure = !_obscure),
                  icon: Icon(_obscure ? Icons.visibility : Icons.visibility_off),
                ),
              ),
              validator: (v) {
                if (v == null || (v != null && (v.length < 7 || v.length > 25))) {
                  return 'Entre 7 i 25 caràcters.';
                }
                return null;
              },
              onSaved: (v) => _savedContrasenya = v ?? '',  
            ),

            const SizedBox(height: 12),
            TextFormField(
              initialValue: _savedCodi,
              keyboardType: TextInputType.number,
              inputFormatters: [
                FilteringTextInputFormatter.digitsOnly,
              ],
              maxLength: 9,
              decoration: const InputDecoration(
                labelText: 'Tèlefon',
                border: OutlineInputBorder(),
                prefixText: '+34 ',
              ),
              validator: (v) {
                if (v != null && v.length < 9) {
                  return 'Cal introduir 9 dígits.';
                }
                return null;
              },
              onSaved: (v) => _savedCodi = v ?? '',
              
            ),


           const SizedBox(height: 16),
            FormField<String>(
              initialValue: _savedIdioma.isEmpty ? null : _savedIdioma,
              validator: (v) => v == null ? 'Tria un idioma.' : null,
              builder: (state) {
                return InputDecorator(
                  decoration: InputDecoration(
                    labelText: 'Idioma',
                    border: const OutlineInputBorder(),
                    errorText: state.errorText,
                  ),
                  child: DropdownButtonHideUnderline(
                    child: DropdownButton<String>(
                      isExpanded: true,
                      hint: const Text('Selecciona'),
                      value: state.value,
                      items: [
                        for (final r in _languages)
                          DropdownMenuItem(value: r, child: Text(r)),
                      ],
                      onChanged: state.didChange,
                    ),
                  ),
                );
              },
              onSaved: (v) => _savedIdioma = v ?? '',
            ),


            const SizedBox(height: 12),
            FormField<bool>(
              initialValue: _savedInfo,
              builder: (state) {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CheckboxListTile(
                      title: const Text('Vull rebre informació per email.'),
                      value: state.value ?? false,
                      onChanged: (b) => state.didChange(b ?? false),
                      controlAffinity: ListTileControlAffinity.leading,
                    ),
                    if (state.hasError)
                      Padding(
                        padding: const EdgeInsets.only(left: 12),
                        child: Text(
                          state.errorText!,
                          style: TextStyle(
                            color: Theme.of(context).colorScheme.error,
                            fontSize: 12,
                          ),
                        ),
                      ),
                  ],
                );
              },
               onSaved: (v) => _savedInfo = v ?? false,
            ),

            const SizedBox(height: 20),
            FilledButton(
              onPressed: _submit,
              child: const Text('Confirmar canvis'),
            ),


            if (_savedSummary.isNotEmpty) ...[
              const SizedBox(height: 16),
              Card(
                child: ListTile(
                  title: const Text('Últim guardat vàlid'),
                  subtitle: Text(_savedSummary),
                ),
              ),
            ],
          ],
          ),
        ),
      ),
    );
  }
}