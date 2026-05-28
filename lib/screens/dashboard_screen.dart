import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import 'package:firebase_auth/firebase_auth.dart';

class DashboardScreen extends StatefulWidget {
  final bool esAdmin;

  const DashboardScreen({super.key, required this.esAdmin});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  int _selectedIndex = 0;

  List<Widget> get _widgetOptions => [
    ZonasCultivoView(esAdmin: widget.esAdmin),
    ParticipacionView(esAdmin: widget.esAdmin),
    const EducacionView(),
    PerfilView(esAdmin: widget.esAdmin),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('HuertoApp Dashboard'),
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
      ),
      body: _widgetOptions.elementAt(_selectedIndex),
      bottomNavigationBar: BottomNavigationBar(
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(
            icon: Icon(Icons.park),
            label: 'Zonas de cultivo',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.handshake),
            label: 'Mi participación',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.park),
            label: 'Educación',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'Perfil',
          ),
        ],
        currentIndex: _selectedIndex,
        selectedItemColor: AppColors.primary,
        unselectedItemColor: const Color.fromARGB(255, 120, 120, 120),
        onTap: _onItemTapped,
      ),
    );
  }
}

class ZonasCultivoView extends StatelessWidget {
  final bool esAdmin;
  const ZonasCultivoView({super.key, required this.esAdmin});
  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16.0),
      children: [
        const Text('Zonas de Cultivo', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: AppColors.primary)),
        const SizedBox(height: 16),
        if (esAdmin) ElevatedButton.icon(
          icon: const Icon(Icons.add),
          label: const Text('Agregar Nueva Zona'),
          style:ElevatedButton.styleFrom(
            backgroundColor: AppColors.primary,
            foregroundColor: Colors.white,
          ),
          onPressed: () {},
        ),
        const SizedBox(height: 16),
        _buildZonaCard('Zona Norte', '150 m²', 'Tomates y Zanahorias', 'Activo'),
        _buildZonaCard('Zona Sur', '200 m²', 'Lechuga y Espinaca', 'En preparación'),
      ],
    );
  }

  Widget _buildZonaCard(String nombre, String tamano, String cultivo, String estado) {
    return Card(
      color: AppColors.backgroundCard,
      margin: const EdgeInsets.only(bottom: 16),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(nombre, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: AppColors.primary)),
            const Divider(color: AppColors.primaryLight),
            Text('Tamaño: $tamano', style: const TextStyle(color: AppColors.textSecondary)),
            Text('Cultivos: $cultivo', style: const TextStyle(color: AppColors.textSecondary)),
            Text('Estado: $estado', style: const TextStyle(color: AppColors.textSecondary)),
            const SizedBox(height: 8),
            ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(backgroundColor: AppColors.primaryLight, foregroundColor: Colors.white),
              child: const Text('Asignar Tarea / Responsable'),
            ),
          ],
        ),
      ),
    );
  }
}

class ParticipacionView extends StatelessWidget {
  final bool esAdmin;
  const ParticipacionView({super.key, required this.esAdmin});
  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16.0),
      children: [
        Text(
        esAdmin ? 'Participación de Voluntarios' : 'Mi Participación',
        style: const TextStyle(
          fontSize: 24,
          fontWeight: FontWeight.bold,
          color: AppColors.primary,
        ),
      ),
      const SizedBox(height: 16),
      if (esAdmin)
        const Card(
          child: ListTile(
            leading: Icon(Icons.people, color: AppColors.primary),
            title: Text('Ver todos los voluntarios'),
            trailing: Icon(Icons.arrow_forward_ios),
          ),
        ),
      if (!esAdmin)
        const Card(
          color: AppColors.backgroundCard,
          child: ListTile(
            leading: Icon(Icons.history, color: AppColors.primary),
            title: Text('Mi historial de actividades'),
            trailing: Icon(Icons.arrow_forward_ios),
          ),
        ),
    ],
    );
  }
}

class PerfilView extends StatelessWidget {
  final bool esAdmin;
  const PerfilView({super.key, required this.esAdmin});
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const CircleAvatar(
            radius: 50,
            backgroundColor: AppColors.primaryLight,
            child: Icon(Icons.person, size: 50, color: Colors.white),
          ),
          const SizedBox(height: 16),
          
          Text(esAdmin ? 'Usuario Administrador' : 'Usuario Voluntario', 
          style: const TextStyle
            (fontSize: 24, fontWeight: FontWeight.bold, color: AppColors.primary)),

          const SizedBox(height: 32),
          ElevatedButton(
            onPressed: () async{
              await FirebaseAuth.instance.signOut();
            if (context.mounted){
              Navigator.pushReplacementNamed(context, '/login');
              }
            },
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red, foregroundColor: Colors.white),
            child: const Text('CERRAR SESIÓN'),
          ),
        ],
      ),
    );
  }
}

  class EducacionView extends StatelessWidget {
    const EducacionView({super.key});

    @override
    Widget build(BuildContext context) {
      return ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          const Text(
            'Educación',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: AppColors.primary,
            ),
          ),
          const SizedBox(height: 16),
          Padding(
            padding: const EdgeInsets.only(left: 16),
            child: const Text(
              'Hacer click en cada tarjeta para aprender más',
              style: TextStyle(
                fontSize: 18,
                color: Colors.black54,
              ),
            ),
          ),
          const SizedBox(height: 16),
          Card(
            color: AppColors.backgroundCard,
            child: ListTile(
              leading: const Icon(Icons.eco, color: AppColors.primary),
              title: const Text('Prácticas sostenibles'),
              subtitle: const Text('Aprende sobre agricultura urbana'),
              trailing: const Icon(Icons.arrow_forward_ios),
              onTap: () => showDialog(
                context: context,
                builder: (ctx) => AlertDialog(
                  title: const Text('Prácticas sostenibles'),
                  content: const Text( 'La agricultura urbana sostenible busca producir alimentos '
                        'de forma ecológica en entornos urbanos. Usa compostaje para '
                        'enriquecer el suelo, evita pesticidas químicos y aprovecha '
                        'al máximo el espacio con técnicas como el cultivo vertical. '
                        'Cada pequeña acción contribuye a un ecosistema más sano.',),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.pop(ctx),
                      child: const Text('Cerrar'),
                    ),
                  ],
                ),
              ),
            ),
            
          ),
          const SizedBox(height: 20),
          Card(
            color: AppColors.backgroundCard,
            child: ListTile(
              leading: Icon(Icons.water_drop, color: AppColors.primary),
              title: Text('Técnicas de riego'),
              subtitle: Text('Optimiza el uso del agua'),
              trailing: Icon(Icons.arrow_forward_ios),
              onTap: () => showDialog(
                context: context,
                builder: (ctx) => AlertDialog(
                  title: Text('Técnicas de riego'),
                  content: Text('El riego eficiente es clave en el huerto urbano. El riego por goteo lleva el agua directamente a las raíces, reduciendo el desperdicio hasta un 50%. Riega temprano en la mañana para minimizar la evaporación y revisa siempre la humedad del suelo antes de regar — la mayoría de plantas prefieren tierra húmeda pero no encharcada.'), 
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.pop(ctx),
                      child: Text('Cerrar'),
                    ),
                  ],
                ),
              ),

            ),
          ),
          const SizedBox(height: 20),
          Card(
            color: AppColors.backgroundCard,
            child: ListTile(
              leading: Icon(Icons.grass, color: AppColors.primary),
              title: Text('Tipos de cultivo'),
              subtitle: Text('Conoce las variedades del huerto'),
              trailing: Icon(Icons.arrow_forward_ios),
              onTap: () => showDialog(
                context: context,
                builder: (ctx) => AlertDialog(
                  title: Text('Tipos de cultivo'),
                  content: Text('En un huerto urbano puedes cultivar hortalizas de hoja como lechuga y espinaca, que crecen rápido y necesitan poco espacio. Los tomates y pimentones son ideales para espacios medianos. Las hierbas aromáticas como cilantro, albahaca y menta son perfectas para principiantes. Conocer el ciclo de cada planta te ayuda a planificar mejor las siembras.'), 
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.pop(ctx),
                      child: Text('Cerrar'),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      );
    }
  }