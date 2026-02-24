import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

void main() {
  runApp(const AdaptableDashboardApp());
}

class AdaptableDashboardApp extends StatelessWidget {
  const AdaptableDashboardApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Dashboard Camaleón',
      
      // Tema Claro
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.deepPurple,
          brightness: Brightness.light,
        ),
      ),
      
      // Tema Oscuro
      darkTheme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.deepPurple,
          brightness: Brightness.dark,
        ),
      ),
      
      // Escucha al sistema operativo automáticamente
      themeMode: ThemeMode.system,
      
      home: const DashboardScreen(),
    );
  }
}

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // El color de fondo se adapta gracias a Theme.of(context)
      backgroundColor: Theme.of(context).colorScheme.surface,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          // LAYOUTBUILDER: El topógrafo que mide el espacio disponible
          child: LayoutBuilder(
            builder: (context, constraints) {
              // PUNTO DE QUIEBRE (BREAKPOINT): 
              // Si la pantalla es mayor a 600px (Tablet/Web)
              if (constraints.maxWidth > 600) {
                return _buildTabletLayout(context);
              }
              // Si es menor a 600px (Móvil)
              else {
                return _buildMobileLayout(context);
              }
            },
          ),
        ),
      ),
    );
  }

  // ==============================================================
  // DISEÑO PARA MÓVIL (Columna clásica)
  // ==============================================================
  Widget _buildMobileLayout(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const CustomHeader(),
          const SizedBox(height: 24),
          const BalanceCard(),
          const SizedBox(height: 24),
          const Text(
            'Acciones Rápidas',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 16),
          const QuickActions(),
          const SizedBox(height: 24),
          const Text(
            'Últimas Transacciones',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 16),
          const TransactionsList(),
        ],
      ),
    );
  }

  // ==============================================================
  // DISEÑO PARA TABLET/WEB (Fila con dos columnas)
  // ==============================================================
  Widget _buildTabletLayout(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Lado Izquierdo: 40% del espacio
        Expanded(
          flex: 4,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const CustomHeader(),
              const SizedBox(height: 24),
              const BalanceCard(),
              const SizedBox(height: 24),
              const Text(
                'Acciones Rápidas',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 16),
              const QuickActions(),
            ],
          ),
        ),
        const SizedBox(width: 40),
        // Lado Derecho: 60% del espacio
        Expanded(
          flex: 6,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Últimas Transacciones',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 16),
              const TransactionsList(),
            ],
          ),
        ),
      ],
    );
  }
}

// ==============================================================
// COMPONENTES MODULARES CON COLORES DINÁMICOS
// ==============================================================

class CustomHeader extends StatelessWidget {
  const CustomHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Bienvenido,',
              style: TextStyle(
                fontSize: 14,
                color: colorScheme.onSurface.withOpacity(0.6),
              ),
            ),
            const SizedBox(height: 4),
            Text(
              'Usuario',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: colorScheme.onSurface,
              ),
            ),
          ],
        ),
        CircleAvatar(
          radius: 24,
          backgroundColor: colorScheme.primaryContainer,
          child: Icon(
            Icons.person,
            color: colorScheme.onPrimaryContainer,
          ),
        ),
      ],
    );
  }
}

class BalanceCard extends StatelessWidget {
  const BalanceCard({super.key});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    
    return Container(
      width: double.infinity,
      height: 200,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        gradient: LinearGradient(
          colors: [
            colorScheme.primary,
            colorScheme.secondary,
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Balance Total',
              style: TextStyle(
                color: colorScheme.onPrimary.withOpacity(0.8),
                fontSize: 14,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              '\$ 12,580.00',
              style: TextStyle(
                color: colorScheme.onPrimary,
                fontSize: 32,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                _buildChip(context, Icons.trending_up, '+2.5%', Colors.green),
                const SizedBox(width: 12),
                _buildChip(context, Icons.trending_down, '-1.2%', Colors.red),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildChip(BuildContext context, IconData icon, String text, Color color) {
    final colorScheme = Theme.of(context).colorScheme;
    
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: colorScheme.onPrimary.withOpacity(0.15),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          Icon(icon, color: color, size: 16),
          const SizedBox(width: 4),
          Text(
            text,
            style: TextStyle(color: colorScheme.onPrimary, fontSize: 12),
          ),
        ],
      ),
    );
  }
}

class QuickActions extends StatelessWidget {
  const QuickActions({super.key});

  @override
  Widget build(BuildContext context) {
    return const Wrap(
      spacing: 20,
      runSpacing: 20,
      alignment: WrapAlignment.spaceEvenly,
      children: [
        ActionButton(
          iconPath: 'assets/icons/send.svg',
          label: 'Enviar',
          fallbackIcon: Icons.send,
        ),
        ActionButton(
          iconPath: 'assets/icons/qr.svg',
          label: 'Escanear',
          fallbackIcon: Icons.qr_code_scanner,
        ),
        ActionButton(
          iconPath: 'assets/icons/card.svg',
          label: 'Recargar',
          fallbackIcon: Icons.add_card,
        ),
        ActionButton(
          iconPath: 'assets/icons/receipt.svg',
          label: 'Facturas',
          fallbackIcon: Icons.receipt,
        ),
        ActionButton(
          iconPath: 'assets/icons/transfer.svg',
          label: 'Transferir',
          fallbackIcon: Icons.account_balance,
        ),
        ActionButton(
          iconPath: 'assets/icons/more.svg',
          label: 'Más',
          fallbackIcon: Icons.more_horiz,
        ),
      ],
    );
  }
}

class ActionButton extends StatelessWidget {
  final String iconPath;
  final String label;
  final IconData fallbackIcon;

  const ActionButton({
    super.key,
    required this.iconPath,
    required this.label,
    required this.fallbackIcon,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 60,
          height: 60,
          decoration: BoxDecoration(
            color: colorScheme.surfaceContainerHighest,
            shape: BoxShape.circle,
          ),
          child: _buildIcon(context),
        ),
        const SizedBox(height: 8),
        Text(
          label,
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w500,
            color: colorScheme.onSurface,
          ),
        ),
      ],
    );
  }

  Widget _buildIcon(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    
    try {
      return SvgPicture.asset(
        iconPath,
        width: 28,
        height: 28,
        colorFilter: ColorFilter.mode(
          colorScheme.primary,
          BlendMode.srcIn,
        ),
      );
    } catch (e) {
      return Icon(
        fallbackIcon,
        color: colorScheme.primary,
        size: 28,
      );
    }
  }
}

class TransactionsList extends StatelessWidget {
  const TransactionsList({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: const [
        TransactionItem(),
        TransactionItem(),
        TransactionItem(),
        TransactionItem(),
      ],
    );
  }
}

class TransactionItem extends StatelessWidget {
  const TransactionItem({super.key});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Container(
            width: 50,
            height: 50,
            decoration: BoxDecoration(
              color: colorScheme.primaryContainer,
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.shopping_bag,
              color: colorScheme.onPrimaryContainer,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Supermercado',
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 16,
                    color: colorScheme.onSurface,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Hoy, 10:30',
                  style: TextStyle(
                    fontSize: 12,
                    color: colorScheme.onSurface.withOpacity(0.6),
                  ),
                ),
              ],
            ),
          ),
          Text(
            '\$ 45.00',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 16,
              color: colorScheme.error,
            ),
          ),
        ],
      ),
    );
  }
}