import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  int _selectedIndex = 0;

  static const List<Widget> _widgetOptions = <Widget>[
    ZonasCultivoView(),
    ParticipacionView(),
    PerfilView(),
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
            icon: Icon(Icons.person),
            label: 'Perfil',
          ),
        ],
        currentIndex: _selectedIndex,
        selectedItemColor: AppColors.primary,
        onTap: _onItemTapped,
      ),
    );
  }
}

class ZonasCultivoView extends StatelessWidget {
  const ZonasCultivoView({super.key});
  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16.0),
      children: [
        const Text('Zonas de Cultivo', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: AppColors.primary)),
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
  const ParticipacionView({super.key});
  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16.0),
      children: [
        const Text('Mi Participación y Tareas', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: AppColors.primary)),
        const SizedBox(height: 16),
        Card(
          color: AppColors.backgroundCard,
          child: const ListTile(
            leading: Icon(Icons.water_drop, color: AppColors.primary),
            title: Text('Riego Zona Norte', style: TextStyle(color: AppColors.primary)),
            subtitle: Text('Martes, 08:00 AM - 2 horas'),
            trailing: Icon(Icons.check_circle_outline),
          ),
        ),
        Card(
          color: AppColors.backgroundCard,
          child: const ListTile(
            leading: Icon(Icons.grass, color: AppColors.primary),
            title: Text('Poda Zona Sur', style: TextStyle(color: AppColors.primary)),
            subtitle: Text('Jueves, 10:00 AM - 3 horas'),
            trailing: Icon(Icons.circle_outlined),
          ),
        ),
      ],
    );
  }
}

class PerfilView extends StatelessWidget {
  const PerfilView({super.key});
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
          const Text('Usuario Voluntario', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: AppColors.primary)),
          const Text('Horas acumuladas: 45 hrs', style: TextStyle(fontSize: 16, color: AppColors.textSecondary)),
          const SizedBox(height: 32),
          ElevatedButton(
            onPressed: () {
              Navigator.pushReplacementNamed(context, '/');
            },
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red, foregroundColor: Colors.white),
            child: const Text('CERRAR SESIÓN'),
          ),
        ],
      ),
    );
  }
}