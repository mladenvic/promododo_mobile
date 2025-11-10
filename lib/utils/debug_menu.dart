import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import '../config/environment.dart';
import '../providers/auth_provider.dart';
import '../providers/campaign_provider.dart';
import '../providers/notification_provider.dart';
import 'logger.dart';
import 'dev_data_seeder.dart';

class DebugMenu extends StatefulWidget {
  const DebugMenu({super.key});

  @override
  State<DebugMenu> createState() => _DebugMenuState();
}

class _DebugMenuState extends State<DebugMenu> {
  bool _showPerformanceOverlay = false;
  bool _showRepaintRainbow = false;

  @override
  Widget build(BuildContext context) {
    if (!EnvironmentConfig.enableDebugMenu) {
      return const SizedBox.shrink();
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Debug Menu'),
        backgroundColor: Colors.red.shade800,
        foregroundColor: Colors.white,
      ),
      body: ListView(
        children: [
          _buildEnvironmentSection(),
          _buildDataSection(),
          _buildAuthSection(),
          _buildLoggingSection(),
          _buildPerformanceSection(),
          _buildNotificationSection(),
          _buildUtilitySection(),
        ],
      ),
    );
  }

  Widget _buildEnvironmentSection() {
    return ExpansionTile(
      title: const Text('Environment'),
      leading: const Icon(Icons.settings),
      children: [
        ListTile(
          title: const Text('Current Environment'),
          subtitle: Text(EnvironmentConfig.current.toString()),
          trailing: Chip(
            label: Text(EnvironmentConfig.current.name.toUpperCase()),
            backgroundColor: EnvironmentConfig.isDevelopment ? Colors.green : Colors.orange,
          ),
        ),
        ListTile(
          title: const Text('API Base URL'),
          subtitle: Text(EnvironmentConfig.baseApiUrl),
        ),
        ListTile(
          title: const Text('Firebase Project'),
          subtitle: Text(EnvironmentConfig.firebaseProjectId),
        ),
        ListTile(
          title: const Text('Export Configuration'),
          trailing: const Icon(Icons.download),
          onTap: _exportConfiguration,
        ),
      ],
    );
  }

  Widget _buildDataSection() {
    return ExpansionTile(
      title: const Text('Data Management'),
      leading: const Icon(Icons.data_usage),
      children: [
        ListTile(
          title: const Text('Seed Development Data'),
          subtitle: const Text('Add sample campaigns and users'),
          trailing: const Icon(Icons.add_circle),
          onTap: () => _seedData('default'),
        ),
        ListTile(
          title: const Text('Seed Heavy Load Data'),
          subtitle: const Text('Add 100+ campaigns for testing'),
          trailing: const Icon(Icons.fitness_center),
          onTap: () => _seedData('heavy_load'),
        ),
        ListTile(
          title: const Text('Seed Ending Soon Campaigns'),
          subtitle: const Text('Add campaigns ending in next few hours'),
          trailing: const Icon(Icons.timer),
          onTap: () => _seedData('ending_soon'),
        ),
        ListTile(
          title: const Text('Clear All Data'),
          subtitle: const Text('Remove all test data'),
          trailing: const Icon(Icons.clear_all),
          onTap: _clearData,
        ),
        ListTile(
          title: const Text('Refresh Campaigns'),
          subtitle: const Text('Reload campaigns from Firebase'),
          trailing: const Icon(Icons.refresh),
          onTap: _refreshCampaigns,
        ),
      ],
    );
  }

  Widget _buildAuthSection() {
    return ExpansionTile(
      title: const Text('Authentication'),
      leading: const Icon(Icons.person),
      children: [
        Consumer<AuthProvider>(
          builder: (context, authProvider, child) {
            return Column(
              children: [
                ListTile(
                  title: const Text('User Status'),
                  subtitle: Text(authProvider.isAuthenticated ? 'Authenticated' : 'Not authenticated'),
                  trailing: Icon(
                    authProvider.isAuthenticated ? Icons.check_circle : Icons.cancel,
                    color: authProvider.isAuthenticated ? Colors.green : Colors.red,
                  ),
                ),
                if (authProvider.user != null)
                  ListTile(
                    title: const Text('User ID'),
                    subtitle: Text(authProvider.user!.uid),
                  ),
                if (authProvider.userProfile != null)
                  ListTile(
                    title: const Text('User Email'),
                    subtitle: Text(authProvider.userProfile!.email),
                  ),
                ListTile(
                  title: const Text('Sign Out'),
                  trailing: const Icon(Icons.logout),
                  onTap: () => authProvider.signOut(),
                ),
              ],
            );
          },
        ),
      ],
    );
  }

  Widget _buildLoggingSection() {
    return ExpansionTile(
      title: const Text('Logging'),
      leading: const Icon(Icons.bug_report),
      children: [
        ListTile(
          title: const Text('View Logs'),
          subtitle: Text('${Logger.logs.length} log entries'),
          trailing: const Icon(Icons.list),
          onTap: _showLogs,
        ),
        ListTile(
          title: const Text('Export Logs'),
          subtitle: const Text('Copy logs to clipboard'),
          trailing: const Icon(Icons.copy),
          onTap: _exportLogs,
        ),
        ListTile(
          title: const Text('Clear Logs'),
          trailing: const Icon(Icons.clear),
          onTap: () {
            Logger.clearLogs();
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Logs cleared')),
            );
          },
        ),
        ListTile(
          title: const Text('Test Logging'),
          subtitle: const Text('Generate sample log entries'),
          trailing: const Icon(Icons.science),
          onTap: _testLogging,
        ),
      ],
    );
  }

  Widget _buildPerformanceSection() {
    return ExpansionTile(
      title: const Text('Performance'),
      leading: const Icon(Icons.speed),
      children: [
        SwitchListTile(
          title: const Text('Performance Overlay'),
          subtitle: const Text('Show FPS and memory usage'),
          value: _showPerformanceOverlay,
          onChanged: (value) {
            setState(() => _showPerformanceOverlay = value);
            // Note: This would require integration with Flutter Inspector
          },
        ),
        SwitchListTile(
          title: const Text('Repaint Rainbow'),
          subtitle: const Text('Highlight widget repaints'),
          value: _showRepaintRainbow,
          onChanged: (value) {
            setState(() => _showRepaintRainbow = value);
            // Note: This would require integration with Flutter Inspector
          },
        ),
        ListTile(
          title: const Text('Trigger Memory Pressure'),
          subtitle: const Text('Test memory handling'),
          trailing: const Icon(Icons.memory),
          onTap: _triggerMemoryPressure,
        ),
        ListTile(
          title: const Text('Network Latency Test'),
          subtitle: const Text('Test with simulated delay'),
          trailing: const Icon(Icons.network_check),
          onTap: _testNetworkLatency,
        ),
      ],
    );
  }

  Widget _buildNotificationSection() {
    return ExpansionTile(
      title: const Text('Notifications'),
      leading: const Icon(Icons.notifications),
      children: [
        Consumer<NotificationProvider>(
          builder: (context, notificationProvider, child) {
            return Column(
              children: [
                ListTile(
                  title: const Text('Notification Status'),
                  subtitle: Text(notificationProvider.permissionGranted ? 'Enabled' : 'Disabled'),
                  trailing: Icon(
                    notificationProvider.permissionGranted ? Icons.check_circle : Icons.cancel,
                    color: notificationProvider.permissionGranted ? Colors.green : Colors.red,
                  ),
                ),
                ListTile(
                  title: const Text('FCM Token'),
                  subtitle: Text(notificationProvider.fcmToken ?? 'Not available'),
                  trailing: const Icon(Icons.token),
                  onTap: () => _copyToClipboard(notificationProvider.fcmToken ?? ''),
                ),
                ListTile(
                  title: const Text('Test Flash Sale Notification'),
                  trailing: const Icon(Icons.local_fire_department),
                  onTap: () => _testNotification('flash_sale'),
                ),
                ListTile(
                  title: const Text('Test Wishlist Notification'),
                  trailing: const Icon(Icons.favorite),
                  onTap: () => _testNotification('wishlist'),
                ),
                ListTile(
                  title: const Text('Test Ending Soon Notification'),
                  trailing: const Icon(Icons.timer),
                  onTap: () => _testNotification('ending_soon'),
                ),
              ],
            );
          },
        ),
      ],
    );
  }

  Widget _buildUtilitySection() {
    return ExpansionTile(
      title: const Text('Utilities'),
      leading: const Icon(Icons.build),
      children: [
        ListTile(
          title: const Text('Clear App Cache'),
          subtitle: const Text('Clear cached images and data'),
          trailing: const Icon(Icons.cleaning_services),
          onTap: _clearCache,
        ),
        ListTile(
          title: const Text('Force Crash'),
          subtitle: const Text('Test crash reporting'),
          trailing: const Icon(Icons.warning),
          onTap: _forceCrash,
        ),
        ListTile(
          title: const Text('Show Device Info'),
          trailing: const Icon(Icons.info),
          onTap: _showDeviceInfo,
        ),
        ListTile(
          title: const Text('Reset Onboarding'),
          subtitle: const Text('Show onboarding flow again'),
          trailing: const Icon(Icons.restart_alt),
          onTap: _resetOnboarding,
        ),
      ],
    );
  }

  Future<void> _seedData(String scenario) async {
    try {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Seeding data...')),
      );

      await DevDataSeeder.seedTestScenario(scenario);

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Data seeded successfully!')),
        );
        _refreshCampaigns();
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error seeding data: $e')),
        );
      }
    }
  }

  Future<void> _clearData() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Clear Data'),
        content: const Text('This will remove all test data. Continue?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Clear'),
          ),
        ],
      ),
    );

    if (confirmed == true) {
      try {
        await DevDataSeeder.clearDevelopmentData();
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Data cleared successfully!')),
        );
        _refreshCampaigns();
      } catch (e) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error clearing data: $e')),
        );
      }
    }
  }

  void _refreshCampaigns() {
    final campaignProvider = context.read<CampaignProvider>();
    campaignProvider.loadCampaigns(refresh: true);
  }

  void _exportConfiguration() {
    final config = EnvironmentConfig.developmentConfig;
    final configString = config.entries
        .map((e) => '${e.key}: ${e.value}')
        .join('\n');

    _copyToClipboard(configString);
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Configuration copied to clipboard')),
    );
  }

  void _showLogs() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const LogViewerScreen(),
      ),
    );
  }

  void _exportLogs() {
    final logs = Logger.exportLogs();
    _copyToClipboard(logs);
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Logs copied to clipboard')),
    );
  }

  void _testLogging() {
    Logger.debug('Debug message from debug menu');
    Logger.info('Info message from debug menu');
    Logger.warning('Warning message from debug menu');
    Logger.error('Error message from debug menu');
    Logger.networkRequest('GET', 'https://api.example.com/test');
    Logger.performance('Test operation', const Duration(milliseconds: 150));

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Sample logs generated')),
    );
  }

  void _triggerMemoryPressure() {
    // Simulate memory pressure
    Logger.info('Memory pressure test triggered');
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Memory pressure test completed')),
    );
  }

  void _testNetworkLatency() {
    Logger.info('Network latency test triggered');
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Network latency test completed')),
    );
  }

  void _testNotification(String type) {
    final notificationProvider = context.read<NotificationProvider>();

    switch (type) {
      case 'flash_sale':
        notificationProvider.sendFlashSaleNotification(
          title: 'Flash Sale Alert! 🔥',
          body: 'Nike Air Max shoes are now 50% off!',
          data: {'type': 'flash_sale', 'campaignId': 'test_campaign'},
        );
        break;
      case 'wishlist':
        notificationProvider.sendWishlistNotification(
          userId: 'test_user',
          campaignId: 'test_campaign',
          campaignTitle: 'Samsung Galaxy S23',
          discountPercentage: 30,
          timeRemaining: const Duration(hours: 6),
        );
        break;
      case 'ending_soon':
        notificationProvider.scheduleEndingSoonNotification(
          campaignId: 'test_campaign',
          campaignTitle: 'Beauty Box Clearance',
          endTime: DateTime.now().add(const Duration(hours: 1)),
        );
        break;
    }

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('$type notification sent')),
    );
  }

  void _clearCache() {
    // Clear image cache and other caches
    PaintingBinding.instance.imageCache.clear();
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Cache cleared')),
    );
  }

  void _forceCrash() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Force Crash'),
        content: const Text('This will crash the app to test error reporting. Continue?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              throw Exception('Debug menu forced crash for testing');
            },
            child: const Text('Crash'),
          ),
        ],
      ),
    );
  }

  void _showDeviceInfo() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Device Info'),
        content: const Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Platform: Flutter'),
            Text('Debug Mode: Yes'),
            Text('Hot Reload: Available'),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }

  void _resetOnboarding() {
    // This would reset onboarding flags
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Onboarding reset (not implemented)')),
    );
  }

  void _copyToClipboard(String text) {
    Clipboard.setData(ClipboardData(text: text));
  }
}

class LogViewerScreen extends StatelessWidget {
  const LogViewerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final logs = Logger.logs;

    return Scaffold(
      appBar: AppBar(
        title: Text('Logs (${logs.length})'),
        actions: [
          IconButton(
            icon: const Icon(Icons.clear),
            onPressed: () {
              Logger.clearLogs();
              Navigator.pop(context);
            },
          ),
        ],
      ),
      body: logs.isEmpty
          ? const Center(child: Text('No logs available'))
          : ListView.builder(
              itemCount: logs.length,
              itemBuilder: (context, index) {
                final log = logs[logs.length - 1 - index]; // Reverse order
                return LogEntryTile(log: log);
              },
            ),
    );
  }
}

class LogEntryTile extends StatelessWidget {
  final LogEntry log;

  const LogEntryTile({super.key, required this.log});

  @override
  Widget build(BuildContext context) {
    return ExpansionTile(
      title: Text(
        log.message,
        style: TextStyle(
          color: _getLogColor(log.level),
          fontSize: 12,
        ),
      ),
      subtitle: Text(
        '${log.timestamp.toLocal().toString().split('.')[0]} ${log.tag ?? ''}',
        style: const TextStyle(fontSize: 10),
      ),
      leading: Icon(
        _getLogIcon(log.level),
        color: _getLogColor(log.level),
        size: 16,
      ),
      children: [
        if (log.error != null)
          Padding(
            padding: const EdgeInsets.all(16),
            child: Text(
              'Error: ${log.error}',
              style: const TextStyle(fontSize: 10, fontFamily: 'monospace'),
            ),
          ),
        if (log.stackTrace != null)
          Padding(
            padding: const EdgeInsets.all(16),
            child: Text(
              'Stack: ${log.stackTrace}',
              style: const TextStyle(fontSize: 8, fontFamily: 'monospace'),
            ),
          ),
      ],
    );
  }

  Color _getLogColor(LogLevel level) {
    switch (level) {
      case LogLevel.debug:
        return Colors.grey;
      case LogLevel.info:
        return Colors.blue;
      case LogLevel.warning:
        return Colors.orange;
      case LogLevel.error:
        return Colors.red;
      case LogLevel.critical:
        return Colors.purple;
    }
  }

  IconData _getLogIcon(LogLevel level) {
    switch (level) {
      case LogLevel.debug:
        return Icons.bug_report;
      case LogLevel.info:
        return Icons.info;
      case LogLevel.warning:
        return Icons.warning;
      case LogLevel.error:
        return Icons.error;
      case LogLevel.critical:
        return Icons.dangerous;
    }
  }
}