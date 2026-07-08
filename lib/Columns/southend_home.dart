import 'package:flutter/material.dart';

/// Primary brand blue (Material Blue 500).
const Color _kPrimaryBlue = Color(0xFF2196F3);

/// Accent for "Due Back" labels.
const Color _kDueBackOrange = Color(0xFFFF7043);

class SouthendContractorsHome extends StatefulWidget {
  const SouthendContractorsHome({super.key});

  @override
  State<SouthendContractorsHome> createState() => _SouthendContractorsHomeState();
}

class _SouthendContractorsHomeState extends State<SouthendContractorsHome> {
  int _bottomIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFECEFF1),
      appBar: AppBar(
        backgroundColor: _kPrimaryBlue,
        foregroundColor: Colors.white,
        elevation: 0,
        centerTitle: false,
        title: const Text(
          'Southend Contractors',
          style: TextStyle(
            fontWeight: FontWeight.w600,
            fontSize: 18,
            color: Colors.white,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.search, color: Colors.white),
            onPressed: () {},
          ),
          IconButton(
            icon: const Icon(Icons.shopping_cart_outlined, color: Colors.white),
            onPressed: () {},
          ),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(16, 20, 16, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'My Assignments',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF263238),
                ),
              ),
              const SizedBox(height: 16),
              GridView.count(
                crossAxisCount: 2,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                mainAxisSpacing: 12,
                crossAxisSpacing: 12,
                childAspectRatio: 1.35,
                children: const [
                  _AssignmentCard(
                    title: 'My Items',
                    count: '3',
                    dueBackCount: '3',
                  ),
                  _AssignmentCard(
                    title: 'My Carts',
                    count: '3',
                    dueBackCount: '3',
                  ),
                  _AssignmentCard(
                    title: 'My Verification',
                    count: '3',
                    dueBackCount: '3',
                  ),
                  _AssignmentCard(
                    title: 'My Purchases',
                    count: '3',
                    dueBackCount: '3',
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: _SouthendBottomBar(
        selectedIndex: _bottomIndex,
        onTap: (i) => setState(() => _bottomIndex = i),
        onAddTap: () {},
      ),
    );
  }
}

class _AssignmentCard extends StatelessWidget {
  const _AssignmentCard({
    required this.title,
    required this.count,
    required this.dueBackCount,
  });

  final String title;
  final String count;
  final String dueBackCount;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: const Color(0xFFFAFAFA),
      borderRadius: BorderRadius.circular(12),
      elevation: 0.5,
      shadowColor: Colors.black26,
      child: InkWell(
        onTap: () {},
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Text(
                      title,
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF263238),
                      ),
                    ),
                  ),
                  Text(
                    count,
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF263238),
                    ),
                  ),
                ],
              ),
              const Spacer(),
              Row(
                children: [
                  const Text(
                    'Due Back',
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                      color: _kDueBackOrange,
                    ),
                  ),
                  const Spacer(),
                  Text(
                    dueBackCount,
                    style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: _kDueBackOrange,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SouthendBottomBar extends StatelessWidget {
  const _SouthendBottomBar({
    required this.selectedIndex,
    required this.onTap,
    required this.onAddTap,
  });

  final int selectedIndex;
  final ValueChanged<int> onTap;
  final VoidCallback onAddTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      elevation: 8,
      shadowColor: Colors.black26,
      child: SafeArea(
        top: false,
        child: SizedBox(
          height: 68,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Expanded(
                child: _BottomNavItem(
                  icon: Icons.grid_view_rounded,
                  label: 'Dashboard',
                  selected: selectedIndex == 0,
                  onTap: () => onTap(0),
                ),
              ),
              Expanded(
                child: _BottomNavItem(
                  icon: Icons.inventory_2_outlined,
                  label: 'Items',
                  selected: selectedIndex == 1,
                  onTap: () => onTap(1),
                ),
              ),
              Expanded(
                child: _BottomAddColumn(onTap: onAddTap),
              ),
              Expanded(
                child: _BottomNavItem(
                  icon: Icons.qr_code_scanner_outlined,
                  label: 'Scan',
                  selected: selectedIndex == 2,
                  onTap: () => onTap(2),
                ),
              ),
              Expanded(
                child: _BottomNavItem(
                  icon: Icons.menu,
                  label: 'More',
                  selected: selectedIndex == 3,
                  onTap: () => onTap(3),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _BottomAddColumn extends StatelessWidget {
  const _BottomAddColumn({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: _kPrimaryBlue,
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: _kPrimaryBlue.withValues(alpha: 0.35),
                  blurRadius: 8,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: const Icon(Icons.add, color: Colors.white, size: 28),
          ),
          const SizedBox(height: 2),
          const Text(
            'Add',
            style: TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.w500,
              color: Color(0xFF757575),
            ),
          ),
        ],
      ),
    );
  }
}

class _BottomNavItem extends StatelessWidget {
  const _BottomNavItem({
    required this.icon,
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final color = selected ? _kPrimaryBlue : const Color(0xFF757575);
    return InkWell(
      onTap: onTap,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: color, size: 22),
          const SizedBox(height: 2),
          Text(
            label,
            style: TextStyle(
              fontSize: 10,
              fontWeight: selected ? FontWeight.w600 : FontWeight.w400,
              color: color,
            ),
          ),
        ],
      ),
    );
  }
}
