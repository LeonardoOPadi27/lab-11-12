import 'package:flutter/cupertino.dart';
import 'package:flutter/services.dart';

void main() => runApp(const AppRoot());

class Person {
  final String name;
  final int age;
  final String username;
  DateTime loginDate;
  late final String avatarInitials;

  Person({
    required this.name,
    required this.age,
    required this.username,
    required this.loginDate,
  }) {
    avatarInitials = name
        .trim()
        .split(' ')
        .where((word) => word.isNotEmpty)
        .take(2)
        .map((word) => word[0])
        .join()
        .toUpperCase();
  }
}

class AppState {
  AppState._();
  static final AppState instance = AppState._();

  final List<Person> people = [
    Person(
      name: 'Ana Garcia',
      age: 28,
      username: 'ana.garcia',
      loginDate: DateTime(2024, 3, 15, 9, 30),
    ),
    Person(
      name: 'Carlos Lopez',
      age: 34,
      username: 'clopez',
      loginDate: DateTime(2024, 3, 14, 14, 45),
    ),
    Person(
      name: 'Maria Torres',
      age: 22,
      username: 'mariatorres',
      loginDate: DateTime(2024, 3, 16, 8),
    ),
    Person(
      name: 'Diego Ramirez',
      age: 41,
      username: 'dramirez',
      loginDate: DateTime(2024, 3, 13, 11, 15),
    ),
    Person(
      name: 'Sofia Mendoza',
      age: 26,
      username: 'sofi.mendoza',
      loginDate: DateTime(2024, 3, 12, 17, 20),
    ),
  ];

  String loggedUser = '';

  List<Person> get sorted {
    final copy = [...people];
    copy.sort((a, b) => a.name.compareTo(b.name));
    return copy;
  }

  void addPerson(Person person) => people.add(person);
}

const Color kInk = Color(0xFFEAF2FF);
const Color kMuted = Color(0xFF8EA4C2);
const Color kBlue = Color(0xFF2F80ED);
const Color kCyan = Color(0xFF61D8FF);
const Color kGreen = Color(0xFF30D158);
const Color kRed = Color(0xFFFF453A);
const Color kBg = Color(0xFF07111F);
const Color kPanel = Color(0xFF0D1B2E);
const Color kPanelSoft = Color(0xFF13243B);
const Color kLine = Color(0xFF243852);

TextStyle titleStyle(
  double size, {
  Color color = kInk,
  FontWeight weight = FontWeight.w700,
}) {
  return TextStyle(
    color: color,
    fontSize: size,
    fontWeight: weight,
    letterSpacing: 0,
  );
}

TextStyle textStyle(
  double size, {
  Color color = kInk,
  FontWeight weight = FontWeight.w400,
}) {
  return TextStyle(
    color: color,
    fontSize: size,
    fontWeight: weight,
    letterSpacing: 0,
  );
}

class AppRoot extends StatelessWidget {
  const AppRoot({super.key});

  @override
  Widget build(BuildContext context) {
    return CupertinoApp(
      title: 'People iOS',
      debugShowCheckedModeBanner: false,
      theme: const CupertinoThemeData(
        brightness: Brightness.dark,
        primaryColor: kBlue,
        scaffoldBackgroundColor: kBg,
        barBackgroundColor: Color(0xF20A1627),
        textTheme: CupertinoTextThemeData(
          primaryColor: kInk,
          textStyle: TextStyle(color: kInk, fontFamily: 'CupertinoSystemText'),
          navTitleTextStyle: TextStyle(
            color: kInk,
            fontSize: 17,
            fontWeight: FontWeight.w600,
          ),
          navLargeTitleTextStyle: TextStyle(
            color: kInk,
            fontSize: 34,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
      initialRoute: '/login',
      routes: {
        '/login': (_) => const LoginScreen(),
        '/menu': (_) => const MenuScreen(),
        '/register': (_) => const RegisterScreen(),
        '/list': (_) => const PeopleListScreen(),
      },
      onGenerateRoute: (settings) {
        if (settings.name == '/profile') {
          final person = settings.arguments as Person;
          return CupertinoPageRoute(
            builder: (_) => ProfileScreen(person: person),
            settings: settings,
          );
        }
        return null;
      },
    );
  }
}

class ResponsivePhone extends StatelessWidget {
  final Widget child;
  const ResponsivePhone({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    if (width < 720) return child;

    return DecoratedBox(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF030912), Color(0xFF0C1E35), Color(0xFF07111F)],
        ),
      ),
      child: Center(
        child: Container(
          width: 430,
          height: 860,
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: const Color(0xFF02060C),
            borderRadius: BorderRadius.circular(52),
            border: Border.all(color: const Color(0xFF253A55), width: 1.2),
            boxShadow: const [
              BoxShadow(
                color: Color(0x99000000),
                blurRadius: 40,
                offset: Offset(0, 24),
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(42),
            child: Stack(
              children: [
                Positioned.fill(child: child),
                Align(
                  alignment: Alignment.topCenter,
                  child: Container(
                    width: 118,
                    height: 32,
                    margin: const EdgeInsets.only(top: 8),
                    decoration: BoxDecoration(
                      color: const Color(0xFF02060C),
                      borderRadius: BorderRadius.circular(24),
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

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _userCtrl = TextEditingController(text: 'admin');
  final _passCtrl = TextEditingController(text: '1234');
  bool _obscure = true;
  String? _error;

  void _login() {
    final user = _userCtrl.text.trim();
    final pass = _passCtrl.text.trim();
    if (user.isEmpty || pass.isEmpty) {
      setState(() => _error = 'Completa usuario y contrasena.');
      return;
    }
    AppState.instance.loggedUser = user;
    Navigator.pushReplacementNamed(context, '/menu');
  }

  @override
  void dispose() {
    _userCtrl.dispose();
    _passCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ResponsivePhone(
      child: CupertinoPageScaffold(
        backgroundColor: kBg,
        child: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(24, 40, 24, 28),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const _AppMark(),
                  const SizedBox(height: 34),
                  Text('Bienvenido', style: titleStyle(34)),
                  const SizedBox(height: 8),
                  Text(
                    'Gestion de personas con una interfaz estilo iPhone.',
                    style: textStyle(15, color: kMuted),
                  ),
                  const SizedBox(height: 34),
                  _IosField(
                    controller: _userCtrl,
                    placeholder: 'Usuario',
                    icon: CupertinoIcons.person,
                    textInputAction: TextInputAction.next,
                  ),
                  const SizedBox(height: 12),
                  _IosField(
                    controller: _passCtrl,
                    placeholder: 'Contrasena',
                    icon: CupertinoIcons.lock,
                    obscureText: _obscure,
                    suffix: CupertinoButton(
                      padding: EdgeInsets.zero,
                      minimumSize: Size.zero,
                      onPressed: () => setState(() => _obscure = !_obscure),
                      child: Icon(
                        _obscure ? CupertinoIcons.eye_slash : CupertinoIcons.eye,
                        color: kMuted,
                        size: 20,
                      ),
                    ),
                    onSubmitted: (_) => _login(),
                  ),
                  if (_error != null) ...[
                    const SizedBox(height: 12),
                    Text(_error!, style: textStyle(13, color: kRed)),
                  ],
                  const SizedBox(height: 26),
                  _PrimaryButton(label: 'Ingresar', onPressed: _login),
                  const SizedBox(height: 16),
                  Text(
                    'Demo: cualquier usuario y contrasena',
                    textAlign: TextAlign.center,
                    style: textStyle(12, color: kMuted),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class MenuScreen extends StatelessWidget {
  const MenuScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final user = AppState.instance.loggedUser;

    return ResponsivePhone(
      child: CupertinoPageScaffold(
        backgroundColor: kBg,
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(22, 28, 22, 22),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Hola, $user', style: titleStyle(28)),
                          const SizedBox(height: 6),
                          Text('Panel principal', style: textStyle(14, color: kMuted)),
                        ],
                      ),
                    ),
                    _Avatar(initials: user.isNotEmpty ? user[0].toUpperCase() : 'U'),
                  ],
                ),
                const SizedBox(height: 28),
                _StatsHeader(total: AppState.instance.people.length),
                const SizedBox(height: 26),
                Text('Acciones', style: textStyle(13, color: kMuted, weight: FontWeight.w600)),
                const SizedBox(height: 10),
                _ActionTile(
                  icon: CupertinoIcons.person_add,
                  label: 'Registrar persona',
                  subtitle: 'Agrega un nuevo registro',
                  tint: kBlue,
                  onTap: () => Navigator.pushNamed(context, '/register'),
                ),
                const SizedBox(height: 10),
                _ActionTile(
                  icon: CupertinoIcons.list_bullet,
                  label: 'Lista de personas',
                  subtitle: 'Busca, revisa y edita fechas',
                  tint: kCyan,
                  onTap: () => Navigator.pushNamed(context, '/list'),
                ),
                const Spacer(),
                _GhostButton(
                  label: 'Cerrar sesion',
                  icon: CupertinoIcons.square_arrow_left,
                  color: kRed,
                  onPressed: () {
                    AppState.instance.loggedUser = '';
                    Navigator.pushReplacementNamed(context, '/login');
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _nameCtrl = TextEditingController();
  final _ageCtrl = TextEditingController();
  final _userCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  final _phoneCtrl = TextEditingController();
  String? _error;

  void _submit() {
    final name = _nameCtrl.text.trim();
    final age = int.tryParse(_ageCtrl.text.trim());
    final username = _userCtrl.text.trim();
    final email = _emailCtrl.text.trim();
    final phone = _phoneCtrl.text.trim();

    if ([name, username, email, phone].any((value) => value.isEmpty) || age == null) {
      setState(() => _error = 'Completa los 5 campos correctamente.');
      return;
    }

    AppState.instance.addPerson(
      Person(name: name, age: age, username: username, loginDate: DateTime.now()),
    );

    showCupertinoDialog<void>(
      context: context,
      builder: (context) => CupertinoAlertDialog(
        title: const Text('Registro guardado'),
        content: Text('$name fue agregado correctamente.'),
        actions: [
          CupertinoDialogAction(
            isDefaultAction: true,
            onPressed: () {
              Navigator.pop(context);
              Navigator.pop(context);
            },
            child: const Text('Volver'),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _ageCtrl.dispose();
    _userCtrl.dispose();
    _emailCtrl.dispose();
    _phoneCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ResponsivePhone(
      child: CupertinoPageScaffold(
        backgroundColor: kBg,
        navigationBar: _navBar(context, 'Registrar'),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(20, 22, 20, 34),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _SoftBanner(
                  icon: CupertinoIcons.info_circle,
                  text: 'Formulario minimalista con campos estilo iOS.',
                ),
                const SizedBox(height: 20),
                _Section(
                  title: 'Datos personales',
                  children: [
                    _IosField(
                      controller: _nameCtrl,
                      placeholder: 'Nombre completo',
                      icon: CupertinoIcons.person_crop_circle,
                      keyboardType: TextInputType.name,
                      textInputAction: TextInputAction.next,
                    ),
                    const SizedBox(height: 12),
                    _IosField(
                      controller: _ageCtrl,
                      placeholder: 'Edad',
                      icon: CupertinoIcons.calendar_today,
                      keyboardType: TextInputType.number,
                      inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                      textInputAction: TextInputAction.next,
                    ),
                  ],
                ),
                const SizedBox(height: 18),
                _Section(
                  title: 'Contacto',
                  children: [
                    _IosField(
                      controller: _userCtrl,
                      placeholder: 'Nombre de usuario',
                      icon: CupertinoIcons.at,
                      textInputAction: TextInputAction.next,
                    ),
                    const SizedBox(height: 12),
                    _IosField(
                      controller: _emailCtrl,
                      placeholder: 'Correo electronico',
                      icon: CupertinoIcons.mail,
                      keyboardType: TextInputType.emailAddress,
                      textInputAction: TextInputAction.next,
                    ),
                    const SizedBox(height: 12),
                    _IosField(
                      controller: _phoneCtrl,
                      placeholder: 'Telefono',
                      icon: CupertinoIcons.phone,
                      keyboardType: TextInputType.phone,
                      onSubmitted: (_) => _submit(),
                    ),
                  ],
                ),
                if (_error != null) ...[
                  const SizedBox(height: 14),
                  Text(_error!, style: textStyle(13, color: kRed)),
                ],
                const SizedBox(height: 26),
                _PrimaryButton(label: 'Guardar persona', onPressed: _submit),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class PeopleListScreen extends StatefulWidget {
  const PeopleListScreen({super.key});

  @override
  State<PeopleListScreen> createState() => _PeopleListScreenState();
}

class _PeopleListScreenState extends State<PeopleListScreen> {
  String _query = '';

  List<Person> get _filtered {
    final all = AppState.instance.sorted;
    if (_query.isEmpty) return all;
    final query = _query.toLowerCase();
    return all
        .where(
          (person) =>
              person.name.toLowerCase().contains(query) ||
              person.username.toLowerCase().contains(query),
        )
        .toList();
  }

  Future<void> _editDate(Person person) async {
    await showCupertinoModalPopup<void>(
      context: context,
      builder: (context) {
        return _DateEditorSheet(
          person: person,
          onSaved: (date) => setState(() => person.loginDate = date),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final people = _filtered;

    return ResponsivePhone(
      child: CupertinoPageScaffold(
        backgroundColor: kBg,
        child: CustomScrollView(
          slivers: [
            CupertinoSliverNavigationBar(
              largeTitle: const Text('Personas'),
              backgroundColor: const Color(0xEE07111F),
              border: const Border(bottom: BorderSide(color: kLine, width: 0.4)),
              trailing: CupertinoButton(
                padding: EdgeInsets.zero,
                minimumSize: const Size(30, 30),
                onPressed: () async {
                  await Navigator.pushNamed(context, '/register');
                  setState(() {});
                },
                child: const Icon(CupertinoIcons.add_circled, size: 27),
              ),
            ),
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 10, 20, 8),
                child: CupertinoSearchTextField(
                  placeholder: 'Buscar',
                  style: textStyle(15),
                  placeholderStyle: textStyle(15, color: kMuted),
                  prefixIcon: const Icon(CupertinoIcons.search, color: kMuted, size: 18),
                  itemColor: kMuted,
                  backgroundColor: kPanelSoft,
                  borderRadius: BorderRadius.circular(14),
                  onChanged: (value) => setState(() => _query = value),
                ),
              ),
            ),
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(22, 10, 22, 8),
                child: Row(
                  children: [
                    Text(
                      '${people.length} persona${people.length == 1 ? '' : 's'}',
                      style: textStyle(13, color: kMuted, weight: FontWeight.w600),
                    ),
                    const Spacer(),
                    _MiniBadge(icon: CupertinoIcons.sort_down, label: 'A-Z'),
                  ],
                ),
              ),
            ),
            if (people.isEmpty)
              SliverFillRemaining(
                child: Center(
                  child: Text('Sin resultados', style: textStyle(15, color: kMuted)),
                ),
              )
            else
              SliverList.separated(
                itemCount: people.length,
                separatorBuilder: (context, index) => const SizedBox(height: 10),
                itemBuilder: (context, index) {
                  final person = people[index];
                  return Padding(
                    padding: EdgeInsets.fromLTRB(
                      20,
                      index == 0 ? 4 : 0,
                      20,
                      index == people.length - 1 ? 28 : 0,
                    ),
                    child: _PersonTile(
                      person: person,
                      onOpen: () => Navigator.pushNamed(
                        context,
                        '/profile',
                        arguments: person,
                      ),
                      onEditDate: () => _editDate(person),
                    ),
                  );
                },
              ),
          ],
        ),
      ),
    );
  }
}

class ProfileScreen extends StatelessWidget {
  final Person person;
  const ProfileScreen({super.key, required this.person});

  @override
  Widget build(BuildContext context) {
    return ResponsivePhone(
      child: CupertinoPageScaffold(
        backgroundColor: kBg,
        navigationBar: _navBar(context, 'Perfil'),
        child: SafeArea(
          child: ListView(
            padding: const EdgeInsets.fromLTRB(20, 26, 20, 32),
            children: [
              _ProfileHeader(person: person),
              const SizedBox(height: 24),
              _Section(
                title: 'Informacion',
                children: [
                  _InfoRow(
                    icon: CupertinoIcons.person,
                    label: 'Nombre completo',
                    value: person.name,
                  ),
                  const _DividerLine(),
                  _InfoRow(
                    icon: CupertinoIcons.gift,
                    label: 'Edad',
                    value: '${person.age} anos',
                  ),
                  const _DividerLine(),
                  _InfoRow(
                    icon: CupertinoIcons.at,
                    label: 'Usuario',
                    value: '@${person.username}',
                  ),
                  const _DividerLine(),
                  _InfoRow(
                    icon: CupertinoIcons.clock,
                    label: 'Fecha de login',
                    value: formatDateTime(person.loginDate),
                  ),
                ],
              ),
              const SizedBox(height: 24),
              _GhostButton(
                label: 'Volver a la lista',
                icon: CupertinoIcons.chevron_left,
                onPressed: () => Navigator.pop(context),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _DateEditorSheet extends StatefulWidget {
  final Person person;
  final ValueChanged<DateTime> onSaved;

  const _DateEditorSheet({required this.person, required this.onSaved});

  @override
  State<_DateEditorSheet> createState() => _DateEditorSheetState();
}

class _DateEditorSheetState extends State<_DateEditorSheet> {
  late DateTime _selected = widget.person.loginDate;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 392,
      decoration: const BoxDecoration(
        color: kPanel,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
        border: Border(top: BorderSide(color: kLine)),
      ),
      child: SafeArea(
        top: false,
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 10, 12, 6),
              child: Row(
                children: [
                  CupertinoButton(
                    padding: const EdgeInsets.symmetric(horizontal: 6),
                    onPressed: () => Navigator.pop(context),
                    child: Text('Cancelar', style: textStyle(15, color: kMuted)),
                  ),
                  const Spacer(),
                  Text('Editar fecha', style: titleStyle(16, weight: FontWeight.w600)),
                  const Spacer(),
                  CupertinoButton(
                    padding: const EdgeInsets.symmetric(horizontal: 6),
                    onPressed: () {
                      widget.onSaved(_selected);
                      Navigator.pop(context);
                    },
                    child: Text('Listo', style: textStyle(15, color: kCyan, weight: FontWeight.w700)),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 22),
              child: Text(
                widget.person.name,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: textStyle(13, color: kMuted),
              ),
            ),
            const SizedBox(height: 4),
            Expanded(
              child: CupertinoDatePicker(
                mode: CupertinoDatePickerMode.dateAndTime,
                initialDateTime: _selected,
                maximumYear: DateTime.now().year + 2,
                minimumYear: 2020,
                use24hFormat: true,
                onDateTimeChanged: (value) => setState(() => _selected = value),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _AppMark extends StatelessWidget {
  const _AppMark();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 58,
          height: 58,
          decoration: BoxDecoration(
            color: kPanelSoft,
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: kLine),
          ),
          child: const Icon(CupertinoIcons.person_2_fill, color: kCyan, size: 28),
        ),
        const SizedBox(width: 14),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('People iOS', style: titleStyle(18)),
            const SizedBox(height: 3),
            Text('Negro azulino', style: textStyle(13, color: kMuted)),
          ],
        ),
      ],
    );
  }
}

class _StatsHeader extends StatelessWidget {
  final int total;
  const _StatsHeader({required this.total});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: kPanel,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: kLine),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('$total', style: titleStyle(34, color: kCyan)),
                const SizedBox(height: 3),
                Text('registros activos', style: textStyle(13, color: kMuted)),
              ],
            ),
          ),
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: const Color(0x1A61D8FF),
              borderRadius: BorderRadius.circular(16),
            ),
            child: const Icon(CupertinoIcons.chart_bar_alt_fill, color: kCyan, size: 25),
          ),
        ],
      ),
    );
  }
}

class _ActionTile extends StatelessWidget {
  final IconData icon;
  final String label;
  final String subtitle;
  final Color tint;
  final VoidCallback onTap;

  const _ActionTile({
    required this.icon,
    required this.label,
    required this.subtitle,
    required this.tint,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return CupertinoButton(
      padding: EdgeInsets.zero,
      onPressed: onTap,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: kPanel,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: kLine),
        ),
        child: Row(
          children: [
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: tint.withAlpha(28),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Icon(icon, color: tint, size: 23),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(label, style: textStyle(15, weight: FontWeight.w700)),
                  const SizedBox(height: 4),
                  Text(subtitle, style: textStyle(13, color: kMuted)),
                ],
              ),
            ),
            const Icon(CupertinoIcons.chevron_forward, color: kMuted, size: 19),
          ],
        ),
      ),
    );
  }
}

class _PersonTile extends StatelessWidget {
  final Person person;
  final VoidCallback onOpen;
  final VoidCallback onEditDate;

  const _PersonTile({
    required this.person,
    required this.onOpen,
    required this.onEditDate,
  });

  @override
  Widget build(BuildContext context) {
    return CupertinoButton(
      padding: EdgeInsets.zero,
      onPressed: onOpen,
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: kPanel,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: kLine),
        ),
        child: Column(
          children: [
            Row(
              children: [
                _Avatar(initials: person.avatarInitials),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        person.name,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: textStyle(15, weight: FontWeight.w700),
                      ),
                      const SizedBox(height: 3),
                      Text(
                        '@${person.username}',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: textStyle(13, color: kMuted),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                _MiniBadge(label: '${person.age} anos'),
              ],
            ),
            const SizedBox(height: 12),
            CupertinoButton(
              padding: EdgeInsets.zero,
              minimumSize: Size.zero,
              onPressed: onEditDate,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                decoration: BoxDecoration(
                  color: kPanelSoft,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: const Color(0x66385272)),
                ),
                child: Row(
                  children: [
                    const Icon(CupertinoIcons.calendar, color: kCyan, size: 18),
                    const SizedBox(width: 9),
                    Expanded(
                      child: Text(
                        formatDateTime(person.loginDate),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: textStyle(13, color: kInk, weight: FontWeight.w600),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text('Editar', style: textStyle(13, color: kCyan, weight: FontWeight.w700)),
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

class _ProfileHeader extends StatelessWidget {
  final Person person;
  const _ProfileHeader({required this.person});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(18, 22, 18, 20),
      decoration: BoxDecoration(
        color: kPanel,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: kLine),
      ),
      child: Column(
        children: [
          Container(
            width: 86,
            height: 86,
            decoration: BoxDecoration(
              color: const Color(0x1A61D8FF),
              shape: BoxShape.circle,
              border: Border.all(color: const Color(0x6661D8FF)),
            ),
            alignment: Alignment.center,
            child: Text(
              person.avatarInitials,
              style: titleStyle(30, color: kCyan),
            ),
          ),
          const SizedBox(height: 14),
          Text(
            person.name,
            textAlign: TextAlign.center,
            style: titleStyle(23),
          ),
          const SizedBox(height: 5),
          Text('@${person.username}', style: textStyle(14, color: kMuted)),
        ],
      ),
    );
  }
}

class _Section extends StatelessWidget {
  final String title;
  final List<Widget> children;

  const _Section({required this.title, required this.children});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 4, bottom: 8),
          child: Text(title, style: textStyle(13, color: kMuted, weight: FontWeight.w600)),
        ),
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: kPanel,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: kLine),
          ),
          child: Column(children: children),
        ),
      ],
    );
  }
}

class _InfoRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const _InfoRow({required this.icon, required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 13),
      child: Row(
        children: [
          Icon(icon, color: kCyan, size: 21),
          const SizedBox(width: 13),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label, style: textStyle(12, color: kMuted)),
                const SizedBox(height: 4),
                Text(
                  value,
                  style: textStyle(15, weight: FontWeight.w600),
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _IosField extends StatelessWidget {
  final TextEditingController controller;
  final String placeholder;
  final IconData icon;
  final Widget? suffix;
  final bool obscureText;
  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;
  final List<TextInputFormatter>? inputFormatters;
  final ValueChanged<String>? onSubmitted;

  const _IosField({
    required this.controller,
    required this.placeholder,
    required this.icon,
    this.suffix,
    this.obscureText = false,
    this.keyboardType,
    this.textInputAction,
    this.inputFormatters,
    this.onSubmitted,
  });

  @override
  Widget build(BuildContext context) {
    return CupertinoTextField(
      controller: controller,
      obscureText: obscureText,
      keyboardType: keyboardType,
      textInputAction: textInputAction,
      inputFormatters: inputFormatters,
      onSubmitted: onSubmitted,
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 15),
      style: textStyle(15),
      placeholder: placeholder,
      placeholderStyle: textStyle(15, color: kMuted),
      cursorColor: kCyan,
      prefix: Padding(
        padding: const EdgeInsets.only(left: 13, right: 8),
        child: Icon(icon, color: kMuted, size: 20),
      ),
      suffix: suffix == null
          ? null
          : Padding(
              padding: const EdgeInsets.only(right: 12),
              child: suffix,
            ),
      decoration: BoxDecoration(
        color: kPanelSoft,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: kLine),
      ),
    );
  }
}

class _PrimaryButton extends StatelessWidget {
  final String label;
  final VoidCallback onPressed;

  const _PrimaryButton({required this.label, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return CupertinoButton(
      padding: EdgeInsets.zero,
      onPressed: onPressed,
      child: Container(
        height: 52,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: kBlue,
          borderRadius: BorderRadius.circular(16),
          boxShadow: const [
            BoxShadow(
              color: Color(0x332F80ED),
              blurRadius: 18,
              offset: Offset(0, 10),
            ),
          ],
        ),
        child: Text(label, style: textStyle(16, weight: FontWeight.w700)),
      ),
    );
  }
}

class _GhostButton extends StatelessWidget {
  final String label;
  final IconData icon;
  final VoidCallback onPressed;
  final Color color;

  const _GhostButton({
    required this.label,
    required this.icon,
    required this.onPressed,
    this.color = kCyan,
  });

  @override
  Widget build(BuildContext context) {
    return CupertinoButton(
      padding: EdgeInsets.zero,
      onPressed: onPressed,
      child: Container(
        height: 50,
        decoration: BoxDecoration(
          color: color.withAlpha(18),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: color.withAlpha(70)),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: color, size: 19),
            const SizedBox(width: 9),
            Text(label, style: textStyle(15, color: color, weight: FontWeight.w700)),
          ],
        ),
      ),
    );
  }
}

class _SoftBanner extends StatelessWidget {
  final IconData icon;
  final String text;

  const _SoftBanner({required this.icon, required this.text});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: const Color(0x162F80ED),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0x442F80ED)),
      ),
      child: Row(
        children: [
          Icon(icon, color: kCyan, size: 18),
          const SizedBox(width: 10),
          Expanded(child: Text(text, style: textStyle(13, color: kMuted))),
        ],
      ),
    );
  }
}

class _Avatar extends StatelessWidget {
  final String initials;

  const _Avatar({required this.initials});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 46,
      height: 46,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: const Color(0x1A61D8FF),
        shape: BoxShape.circle,
        border: Border.all(color: const Color(0x4D61D8FF)),
      ),
      child: Text(initials, style: textStyle(15, color: kCyan, weight: FontWeight.w800)),
    );
  }
}

class _MiniBadge extends StatelessWidget {
  final IconData? icon;
  final String label;

  const _MiniBadge({this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 5),
      decoration: BoxDecoration(
        color: kPanelSoft,
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: kLine),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(icon, color: kMuted, size: 13),
            const SizedBox(width: 4),
          ],
          Text(label, style: textStyle(11, color: kMuted, weight: FontWeight.w700)),
        ],
      ),
    );
  }
}

class _DividerLine extends StatelessWidget {
  const _DividerLine();

  @override
  Widget build(BuildContext context) {
    return Container(height: 1, color: kLine.withAlpha(150));
  }
}

ObstructingPreferredSizeWidget _navBar(BuildContext context, String title) {
  return CupertinoNavigationBar(
    middle: Text(title),
    backgroundColor: const Color(0xEE07111F),
    border: const Border(bottom: BorderSide(color: kLine, width: 0.4)),
    leading: CupertinoButton(
      padding: EdgeInsets.zero,
      minimumSize: Size.zero,
      onPressed: () => Navigator.maybePop(context),
      child: const Icon(CupertinoIcons.chevron_back, size: 24),
    ),
  );
}

String formatDateTime(DateTime date) {
  const months = ['ene', 'feb', 'mar', 'abr', 'may', 'jun', 'jul', 'ago', 'sep', 'oct', 'nov', 'dic'];
  final day = date.day.toString().padLeft(2, '0');
  final hour = date.hour.toString().padLeft(2, '0');
  final minute = date.minute.toString().padLeft(2, '0');
  return '$day ${months[date.month - 1]} ${date.year}  $hour:$minute';
}
