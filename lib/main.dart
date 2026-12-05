
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

void main() {
  runApp(const FireAlertApp());
}

// ================= APP =================

class FireAlertApp extends StatelessWidget {
  const FireAlertApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'FireAlert',
      locale: const Locale('th', 'TH'),
      supportedLocales: const [
        Locale('th', 'TH'),
        Locale('en', 'US'),
      ],
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF080D0A),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF36D879),
          brightness: Brightness.dark,
        ),
      ),
      home: const FireAlertHome(),
    );
  }
}

// ================= COLORS =================

const Color bg = Color(0xFF080D0A);
const Color card = Color(0xFF121A15);
const Color green = Color(0xFF36D879);
const Color muted = Color(0xFF91A096);
const Color red = Color(0xFFFF5555);
const Color orange = Color(0xFFFFB547);
const Color yellow = Color(0xFFE8D85A);

// ================= MAIN PAGE =================

class FireAlertHome extends StatefulWidget {
  const FireAlertHome({super.key});

  @override
  State<FireAlertHome> createState() => _FireAlertHomeState();
}

class _FireAlertHomeState extends State<FireAlertHome> {
  int currentIndex = 0;

  final pages = const [
    DashboardPage(),
    MapPage(),
    AlertsPage(),
    SettingsPage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            header(),
            Expanded(
              child: IndexedStack(
                index: currentIndex,
                children: pages,
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: NavigationBar(
        backgroundColor: card,
        indicatorColor: green.withOpacity(0.15),
        selectedIndex: currentIndex,
        onDestinationSelected: (index) {
          setState(() {
            currentIndex = index;
          });
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home, color: green),
            label: 'หน้าหลัก',
          ),
          NavigationDestination(
            icon: Icon(Icons.map_outlined),
            selectedIcon: Icon(Icons.map, color: green),
            label: 'แผนที่',
          ),
          NavigationDestination(
            icon: Icon(Icons.notifications_none),
            selectedIcon:
                Icon(Icons.notifications, color: green),
            label: 'แจ้งเตือน',
          ),
          NavigationDestination(
            icon: Icon(Icons.settings_outlined),
            selectedIcon: Icon(Icons.settings, color: green),
            label: 'ตั้งค่า',
          ),
        ],
      ),
    );
  }

  Widget header() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 14, 20, 12),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: green.withOpacity(0.12),
              borderRadius: BorderRadius.circular(14),
            ),
            child: const Icon(
              Icons.local_fire_department,
              color: green,
              size: 28,
            ),
          ),
          const SizedBox(width: 12),
          const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'FireAlert',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 0.5,
                ),
              ),
              Text(
                'ระบบเฝ้าระวังภัยไฟป่าประเทศไทย',
                style: TextStyle(fontSize: 11, color: muted),
              ),
            ],
          ),
          const Spacer(),
          IconButton(
            onPressed: () {
              setState(() => currentIndex = 2);
            },
            icon: const Icon(Icons.notifications_outlined),
          ),
        ],
      ),
    );
  }
}

// ================= DASHBOARD =================

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
      children: [
        const Text(
          'สวัสดี 👋',
          style: TextStyle(color: muted, fontSize: 14),
        ),
        const SizedBox(height: 5),
        const Text(
          'สถานการณ์วันนี้',
          style: TextStyle(
            fontSize: 26,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 18),

        // DEMO STATUS
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Color(0xFF142B1D), card],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(22),
            border: Border.all(
              color: green.withOpacity(0.25),
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Row(
                children: [
                  Icon(Icons.shield_outlined, color: green),
                  SizedBox(width: 8),
                  Text(
                    'ระดับความเสี่ยง',
                    style: TextStyle(color: muted),
                  ),
                  Spacer(),
                  DemoBadge(),
                ],
              ),
              const SizedBox(height: 18),
              const Row(
                children: [
                  Text(
                    'ต่ำ',
                    style: TextStyle(
                      color: green,
                      fontSize: 38,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Spacer(),
                  Icon(
                    Icons.verified_outlined,
                    color: green,
                    size: 45,
                  ),
                ],
              ),
              const SizedBox(height: 8),
              const Text(
                'ข้อมูลสถานการณ์จำลองสำหรับแสดงตัวอย่างแอป',
                style: TextStyle(color: muted, fontSize: 12),
              ),
            ],
          ),
        ),

        const SizedBox(height: 24),
        const SectionTitle(title: 'ข้อมูลสำคัญ'),

        Row(
          children: [
            Expanded(
              child: MetricCard(
                icon: Icons.local_fire_department_outlined,
                title: 'จุดความร้อน',
                value: '--',
                unit: 'รอข้อมูลจริง',
                color: orange,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: MetricCard(
                icon: Icons.air,
                title: 'PM2.5',
                value: '--',
                unit: 'µg/m³',
                color: green,
              ),
            ),
          ],
        ),

        const SizedBox(height: 24),
        const SectionTitle(title: 'ระดับการแจ้งเตือน'),

        const RiskRow(
          color: green,
          level: 'ระดับ 1',
          title: 'ปกติ',
          subtitle: 'เฝ้าระวังตามสถานการณ์',
        ),
        const RiskRow(
          color: yellow,
          level: 'ระดับ 2',
          title: 'เฝ้าระวัง',
          subtitle: 'ติดตามข้อมูลและเตรียมพร้อม',
        ),
        const RiskRow(
          color: orange,
          level: 'ระดับ 3',
          title: 'เสี่ยงสูง',
          subtitle: 'หลีกเลี่ยงพื้นที่เสี่ยง',
        ),
        const RiskRow(
          color: red,
          level: 'ระดับ 4',
          title: 'วิกฤต',
          subtitle: 'ปฏิบัติตามคำแนะนำเจ้าหน้าที่',
        ),

        const SizedBox(height: 24),

        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: card,
            borderRadius: BorderRadius.circular(18),
          ),
          child: const Row(
            children: [
              Icon(Icons.info_outline, color: green),
              SizedBox(width: 12),
              Expanded(
                child: Text(
                  'ข้อมูลในแอปเวอร์ชันนี้เป็นข้อมูลตัวอย่าง '
                  'โปรดติดตามประกาศจากหน่วยงานทางการ',
                  style: TextStyle(
                    color: muted,
                    fontSize: 12,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

// ================= MAP PAGE =================

class MapPage extends StatefulWidget {
  const MapPage({super.key});

  @override
  State<MapPage> createState() => _MapPageState();
}

class _MapPageState extends State<MapPage> {
  String province = 'เชียงใหม่';

  final provinces = [
    'เชียงใหม่',
    'เชียงราย',
    'แม่ฮ่องสอน',
    'ลำปาง',
    'น่าน',
    'กรุงเทพมหานคร',
    'ตาก',
  ];

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        const Text(
          'พื้นที่เฝ้าระวัง',
          style: TextStyle(
            fontSize: 26,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 18),

        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: card,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Column(
            children: [
              const Icon(
                Icons.map_outlined,
                size: 100,
                color: green,
              ),
              const SizedBox(height: 12),
              const Text(
                'แผนที่ประเทศไทย',
                style: TextStyle(fontSize: 20),
              ),
              const SizedBox(height: 8),
              const Text(
                'พื้นที่แสดงแผนที่ตัวอย่าง\n'
                'ยังไม่ได้เชื่อมต่อแผนที่จริง',
                textAlign: TextAlign.center,
                style: TextStyle(color: muted),
              ),
            ],
          ),
        ),

        const SizedBox(height: 24),
        const Text('เลือกจังหวัด'),
        const SizedBox(height: 10),

        DropdownButtonFormField<String>(
          value: province,
          decoration: InputDecoration(
            filled: true,
            fillColor: card,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
            ),
          ),
          items: provinces.map((p) {
            return DropdownMenuItem(
              value: p,
              child: Text(p),
            );
          }).toList(),
          onChanged: (value) {
            if (value != null) {
              setState(() => province = value);
            }
          },
        ),

        const SizedBox(height: 18),

        Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            color: card,
            borderRadius: BorderRadius.circular(18),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                province,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 12),
              const InfoLine(
                title: 'สถานการณ์',
                value: 'รอข้อมูลจากแหล่งทางการ',
              ),
              const InfoLine(
                title: 'จุดความร้อน',
                value: '--',
              ),
              const InfoLine(
                title: 'คุณภาพอากาศ',
                value: '--',
              ),
            ],
          ),
        ),
      ],
    );
  }
}

// ================= ALERT PAGE =================

class AlertsPage extends StatelessWidget {
  const AlertsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        const Text(
          'การแจ้งเตือน',
          style: TextStyle(
            fontSize: 26,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 8),
        const Text(
          'ติดตามประกาศและสถานการณ์ไฟป่า',
          style: TextStyle(color: muted),
        ),
        const SizedBox(height: 24),

        alertCard(
          icon: Icons.info_outline,
          color: green,
          title: 'ยินดีต้อนรับสู่ FireAlert',
          subtitle: 'ระบบตัวอย่างพร้อมแสดงหน้าจอ',
        ),

        alertCard(
          icon: Icons.local_fire_department,
          color: orange,
          title: 'ระบบจุดความร้อน',
          subtitle: 'ยังไม่ได้เชื่อมต่อข้อมูล Hotspot',
        ),

        alertCard(
          icon: Icons.air,
          color: yellow,
          title: 'ระบบคุณภาพอากาศ',
          subtitle: 'ยังไม่ได้เชื่อมต่อข้อมูล PM2.5',
        ),

        const SizedBox(height: 16),
        const Text(
          'เมื่อเชื่อมต่อระบบข้อมูลจริงแล้ว '
          'หน้านี้จะแสดงการแจ้งเตือนตามสถานการณ์',
          style: TextStyle(color: muted, fontSize: 12),
        ),
      ],
    );
  }

  Widget alertCard({
    required IconData icon,
    required Color color,
    required String title,
    required String subtitle,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: card,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: color.withOpacity(0.12),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(icon, color: color),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  subtitle,
                  style: const TextStyle(
                    color: muted,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ================= SETTINGS =================

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  bool notifications = true;
  bool pmNotifications = true;
  bool locationEnabled = false;

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        const Text(
          'ตั้งค่า',
          style: TextStyle(
            fontSize: 26,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 24),

        const SectionTitle(title: 'การแจ้งเตือน'),

        SwitchListTile(
          value: notifications,
          activeColor: green,
          title: const Text('แจ้งเตือนภัยไฟป่า'),
          subtitle: const Text('ประกาศและสถานการณ์สำคัญ'),
          onChanged: (v) {
            setState(() => notifications = v);
          },
        ),

        SwitchListTile(
          value: pmNotifications,
          activeColor: green,
          title: const Text('แจ้งเตือน PM2.5'),
          subtitle: const Text('เมื่อคุณภาพอากาศมีความเสี่ยง'),
          onChanged: (v) {
            setState(() => pmNotifications = v);
          },
        ),

        const Divider(color: card),

        const SectionTitle(title: 'พื้นที่'),

        SwitchListTile(
          value: locationEnabled,
          activeColor: green,
          title: const Text('ใช้ตำแหน่งของฉัน'),
          subtitle: const Text(
            'ตัวเลือกนี้ยังไม่เชื่อม GPS จริง',
          ),
          onChanged: (v) {
            setState(() => locationEnabled = v);
          },
        ),

        const Divider(color: card),

        const SectionTitle(title: 'เกี่ยวกับแอป'),

        const ListTile(
          leading: Icon(Icons.shield_outlined, color: green),
          title: Text('FireAlert'),
          subtitle: Text('ระบบเฝ้าระวังภัยไฟป่า'),
        ),

        const ListTile(
          leading: Icon(Icons.language, color: green),
          title: Text('ภาษา'),
          subtitle: Text('ภาษาไทย'),
        ),

        const ListTile(
          leading: Icon(Icons.info_outline, color: green),
          title: Text('เวอร์ชัน'),
          subtitle: Text('1.0.0 Demo'),
        ),
      ],
    );
  }
}

// ================= COMPONENTS =================

class DemoBadge extends StatelessWidget {
  const DemoBadge({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 10,
        vertical: 5,
      ),
      decoration: BoxDecoration(
        color: orange.withOpacity(0.12),
        borderRadius: BorderRadius.circular(20),
      ),
      child: const Text(
        'ข้อมูลตัวอย่าง',
        style: TextStyle(
          color: orange,
          fontSize: 10,
        ),
      ),
    );
  }
}

class SectionTitle extends StatelessWidget {
  final String title;

  const SectionTitle({
    super.key,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}

class MetricCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String value;
  final String unit;
  final Color color;

  const MetricCard({
    super.key,
    required this.icon,
    required this.title,
    required this.value,
    required this.unit,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(17),
      decoration: BoxDecoration(
        color: card,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: color, size: 28),
          const SizedBox(height: 15),
          Text(title, style: const TextStyle(color: muted)),
          const SizedBox(height: 8),
          Text(
            value,
            style: const TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 5),
          Text(
            unit,
            style: const TextStyle(
              color: muted,
              fontSize: 11,
            ),
          ),
        ],
      ),
    );
  }
}

class RiskRow extends StatelessWidget {
  final Color color;
  final String level;
  final String title;
  final String subtitle;

  const RiskRow({
    super.key,
    required this.color,
    required this.level,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: card,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Container(
            width: 5,
            height: 48,
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(5),
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '$level • $title',
                  style: TextStyle(
                    color: color,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  subtitle,
                  style: const TextStyle(
                    color: muted,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
          Icon(Icons.chevron_right, color: muted),
        ],
      ),
    );
  }
}

class InfoLine extends StatelessWidget {
  final String title;
  final String value;

  const InfoLine({
    super.key,
    required this.title,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Text(title, style: const TextStyle(color: muted)),
          const Spacer(),
          Flexible(
            child: Text(
              value,
              textAlign: TextAlign.end,
            ),
          ),
        ],
      ),
    );
  }
}
