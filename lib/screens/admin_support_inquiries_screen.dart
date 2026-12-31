import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:intl/intl.dart';
import 'package:url_launcher/url_launcher.dart';
import '../services/database_service.dart';

class AdminSupportInquiriesScreen extends StatefulWidget {
  const AdminSupportInquiriesScreen({super.key});

  @override
  State<AdminSupportInquiriesScreen> createState() => _AdminSupportInquiriesScreenState();
}

class _AdminSupportInquiriesScreenState extends State<AdminSupportInquiriesScreen> {
  final _client = Supabase.instance.client;
  bool _isLoading = true;
  List<dynamic> _inquiries = [];
  List<dynamic> _complaints = [];

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  Future<void> _loadData() async {
    setState(() => _isLoading = true);
    try {
      // Load inquiries without requiring a foreign-key join to profiles so
      // guest submissions and schemas without an explicit FK always display.
      final rawInquiries = await _client
          .from('support_inquiries')
          .select('*')
          .order('created_at', ascending: false);
      final iRes = List<Map<String, dynamic>>.from(rawInquiries);

      final userIds = iRes
          .map((e) => e['user_id']?.toString())
          .whereType<String>()
          .where((id) => id.isNotEmpty)
          .toSet()
          .toList();

      Map<String, Map<String, dynamic>> profileMap = {};
      if (userIds.isNotEmpty) {
        try {
          final pRes = await _client
              .from('profiles')
              .select('id, full_name, avatar_url, role, phone, email')
              .inFilter('id', userIds);
          for (final p in (pRes as List)) {
            final pid = p['id']?.toString();
            if (pid != null) {
              profileMap[pid] = Map<String, dynamic>.from(p);
            }
          }
        } catch (e) {
          debugPrint('Profile enrichment skipped: $e');
        }
      }

      for (final row in iRes) {
        final uid = row['user_id']?.toString();
        if (uid != null && profileMap.containsKey(uid)) {
          row['profiles'] = profileMap[uid];
        }
      }

      List<dynamic> cRes = [];
      try {
        cRes = await _client
            .from('complaints')
            .select('*, profiles(id, full_name, avatar_url, role)')
            .order('created_at', ascending: false);
      } catch (e) {
        debugPrint('Complaints fallback load: $e');
        cRes = await _client
            .from('complaints')
            .select('*')
            .order('created_at', ascending: false);
      }

      if (mounted) {
        setState(() {
          _inquiries = iRes;
          _complaints = cRes;
          _isLoading = false;
        });
      }
    } catch (e) {
      if (mounted) {
        debugPrint('trekwithmussafirr SUPPORT ERROR: $e');
        setState(() => _isLoading = false);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('UNABLE TO SYNC SUPPORT DATA: $e'),
            backgroundColor: Colors.redAccent,
            behavior: SnackBarBehavior.floating,
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        appBar: AppBar(
          title: const Text('SUPPORT', style: TextStyle(fontWeight: FontWeight.w900, fontSize: 13, color: Colors.white, letterSpacing: 2)),
          backgroundColor: const Color(0xFFD32F2F),
          elevation: 0,
          actions: [
            IconButton(icon: const Icon(Icons.refresh, color: Colors.white), onPressed: _loadData),
          ],
          bottom: const TabBar(
            labelColor: Colors.white,
            unselectedLabelColor: Colors.white70,
            indicatorColor: Colors.white,
            indicatorWeight: 3,
            tabs: [
              Tab(text: 'ENQUIRIES'),
              Tab(text: 'COMPLAINTS'),
            ],
            labelStyle: TextStyle(fontWeight: FontWeight.bold, fontSize: 10, letterSpacing: 1),
            unselectedLabelStyle: TextStyle(fontWeight: FontWeight.w600, fontSize: 10, letterSpacing: 1),
          ),
        ),
        body: _isLoading 
          ? const Center(child: CircularProgressIndicator(color: Colors.blueAccent))
          : TabBarView(
              children: [
                _buildInquiryView(),
                _buildComplaintView(),
              ],
            ),
      ),
    );
  }

  Widget _buildInquiryView() {
    final pendingList = _inquiries
        .where((i) => i['status']?.toString().toLowerCase() != 'resolved')
        .toList();
    final resolvedList = _inquiries
        .where((i) => i['status']?.toString().toLowerCase() == 'resolved')
        .toList();

    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 900),
        child: RefreshIndicator(
          onRefresh: _loadData,
          child: ListView(
            padding: const EdgeInsets.all(20),
            children: [
              _buildEnquiryAnalytics(),
              const SizedBox(height: 28),
              if (pendingList.isNotEmpty) ...[
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  decoration: BoxDecoration(
                    color: Colors.orange.withOpacity(0.12),
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: Colors.orange.withOpacity(0.4)),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.priority_high_rounded, color: Colors.orange, size: 18),
                      const SizedBox(width: 8),
                      Text(
                        'PENDING ENQUIRY REQUESTS (${pendingList.length}) — ACTION REQUIRED',
                        style: const TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.w900,
                          color: Colors.orange,
                          letterSpacing: 1.1,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 14),
                ...pendingList.map((q) => _buildEnquiryCard(q)),
                const SizedBox(height: 24),
              ],
              if (resolvedList.isNotEmpty) ...[
                Text(
                  'RESOLVED ENQUIRIES (${resolvedList.length})',
                  style: const TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                    color: Colors.grey,
                    letterSpacing: 1.2,
                  ),
                ),
                const SizedBox(height: 14),
                ...resolvedList.map((q) => _buildEnquiryCard(q)),
              ],
              if (_inquiries.isEmpty) _emptyState('NO ACTIVE ENQUIRIES'),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildComplaintView() {
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 900),
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            _buildComplaintAnalytics(),
            const SizedBox(height: 32),
            const Text('FIELD COMPLAINTS', style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: Colors.grey, letterSpacing: 1.2)),
            const SizedBox(height: 16),
            if (_complaints.isEmpty) _emptyState('NO ACTIVE COMPLAINTS')
            else ..._complaints.map((c) => _buildComplaintCard(c)).toList(),
          ],
        ),
      ),
    );
  }

  Widget _buildEnquiryAnalytics() {
    final pending = _inquiries.where((i) => i['status']?.toString().toLowerCase() != 'resolved').length;
    final resolved = _inquiries.length - pending;
    return GridView.count(
      crossAxisCount: 3,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      mainAxisSpacing: 12,
      crossAxisSpacing: 12,
      childAspectRatio: 1.2,
      children: [
        _statCard('$pending', 'AWAITING RESPONSE', Icons.mark_email_unread_outlined, Colors.orange),
        _statCard('$resolved', 'INQUIRIES RESOLVED', Icons.verified_outlined, Colors.green),
        _statCard('${_inquiries.length}', 'TOTAL ENQUIRIES', Icons.analytics_outlined, Colors.blue),
      ],
    );
  }

  Widget _buildComplaintAnalytics() {
    final unresolved = _complaints.where((c) => c['status']?.toString().toLowerCase() != 'resolved').length;
    final resolved = _complaints.length - unresolved;
    final gearIssues = _complaints.where((c) => (c['type'] ?? '').toString().toLowerCase().contains('gear')).length;
    final serviceIssues = _complaints.where((c) => (c['type'] ?? '').toString().toLowerCase().contains('service')).length;
    
    return GridView.count(
      crossAxisCount: 3,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      mainAxisSpacing: 10,
      crossAxisSpacing: 10,
      childAspectRatio: 1.1,
      children: [
        _statCard('$unresolved', 'PENDING ACTION', Icons.warning_amber_outlined, Colors.red),
        _statCard('$resolved', 'RESOLVED CASES', Icons.check_circle_outlined, Colors.green),
        _statCard('$gearIssues', 'GEAR FAILURES', Icons.shopping_bag_outlined, Colors.orange),
        _statCard('$serviceIssues', 'SERVICE REPORTS', Icons.assignment_outlined, Colors.blue),
        _statCard('${_complaints.length}', 'TOTAL REPORTS', Icons.analytics_outlined, Colors.teal),
        _statCard('${(resolved / (_complaints.isEmpty ? 1 : _complaints.length) * 100).toInt()}%', 'SUCCESS RATE', Icons.speed_outlined, Colors.indigo),
      ],
    );
  }

  Widget _statCard(String val, String label, IconData icon, Color color) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      decoration: BoxDecoration(color: color.withOpacity(0.05), borderRadius: BorderRadius.circular(15), border: Border.all(color: color.withOpacity(0.1))),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: color, size: 16),
          const SizedBox(height: 4),
          Text(val, style: TextStyle(fontWeight: FontWeight.w900, fontSize: 18, color: isDark ? Colors.white : Colors.black87)),
          Text(label, textAlign: TextAlign.center, style: const TextStyle(fontSize: 7, color: Colors.grey, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }

  Widget _emptyState(String text) {
    return Center(
      child: Column(
        children: [
          const SizedBox(height: 50),
          Icon(Icons.mark_email_read_outlined, size: 48, color: Colors.grey.shade200),
          const SizedBox(height: 16),
          Text(text, style: const TextStyle(color: Colors.grey, fontSize: 9, fontWeight: FontWeight.bold, letterSpacing: 1)),
        ],
      ),
    );
  }

  Map<String, String> _parseEnquiryDetails(dynamic q) {
    final profile = q['profiles'];
    final rawMsg = (q['message'] ?? '').toString();
    String body = rawMsg;
    String name = (q['contact_name'] ?? '').toString().trim();
    String phone = (q['contact_phone'] ?? '').toString().trim();
    String email = (q['contact_email'] ?? '').toString().trim();
    String enquiryType = (q['enquiry_type'] ?? '').toString().trim();

    final subject = (q['subject'] ?? '').toString();
    final typeMatch = RegExp(r'^\[([^\]]+)\]').firstMatch(subject);
    if (enquiryType.isEmpty && typeMatch != null) {
      enquiryType = typeMatch.group(1)?.trim() ?? '';
    }

    if (rawMsg.contains('Contact Details:')) {
      final parts = rawMsg.split('Contact Details:');
      body = parts.first.trim();
      final details = parts.sublist(1).join('Contact Details:');
      for (final line in details.split('\n')) {
        final trimmed = line.trim();
        if (name.isEmpty && trimmed.toLowerCase().startsWith('name:')) {
          name = trimmed.substring(5).trim();
        } else if (phone.isEmpty && trimmed.toLowerCase().startsWith('phone:')) {
          phone = trimmed.substring(6).trim();
        } else if (email.isEmpty && trimmed.toLowerCase().startsWith('email:')) {
          email = trimmed.substring(6).trim();
        }
      }
    }

    if (name.isEmpty) name = (profile?['full_name'] ?? '').toString().trim();
    if (name.isEmpty) name = 'Guest Explorer';
    if (phone.isEmpty) phone = (profile?['phone'] ?? '').toString().trim();
    if (email.isEmpty) email = (profile?['email'] ?? '').toString().trim();

    return {
      'name': name,
      'phone': phone,
      'email': email,
      'type': enquiryType,
      'body': body,
    };
  }

  Future<void> _launchAction(String url) async {
    try {
      await launchUrl(Uri.parse(url), mode: LaunchMode.externalApplication);
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Could not open link: $e')),
        );
      }
    }
  }

  String _normalizeWhatsappPhone(String raw) {
    final digits = raw.replaceAll(RegExp(r'[^0-9]'), '');
    if (digits.length == 10) return '91$digits';
    return digits;
  }

  Widget _buildEnquiryCard(dynamic q) {
    final bool isResolved = q['status']?.toString().toLowerCase() == 'resolved';
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final info = _parseEnquiryDetails(q);
    final displayName = info['name']!;
    final phone = info['phone']!;
    final email = info['email']!;
    final enquiryType = info['type']!;
    final bodyText = info['body']!;
    final String initial = displayName.isNotEmpty ? displayName[0].toUpperCase() : 'G';
    final subject = (q['subject'] ?? 'ENQUIRY').toString();

    return Container(
      margin: const EdgeInsets.only(bottom: 18),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: isResolved
            ? Theme.of(context).cardColor
            : (isDark ? const Color(0xFF231D15) : const Color(0xFFFFFAF2)),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: isResolved
              ? (isDark ? Colors.white10 : Colors.grey.shade200)
              : Colors.orange.withOpacity(0.6),
          width: isResolved ? 1 : 1.5,
        ),
        boxShadow: isResolved
            ? null
            : [
                BoxShadow(
                  color: Colors.orange.withOpacity(0.08),
                  blurRadius: 12,
                  offset: const Offset(0, 4),
                ),
              ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CircleAvatar(
                backgroundColor: (isResolved ? Colors.blue : Colors.orange).withOpacity(0.18),
                child: Text(
                  initial,
                  style: TextStyle(
                    color: isResolved ? Colors.blue : Colors.orange.shade800,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      displayName,
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                        color: isDark ? Colors.white : Colors.black87,
                      ),
                    ),
                    Text(
                      q['created_at'] != null
                          ? DateFormat('MMM dd, yyyy • hh:mm a').format(DateTime.parse(q['created_at']))
                          : 'Recent',
                      style: const TextStyle(fontSize: 10, color: Colors.grey),
                    ),
                  ],
                ),
              ),
              if (enquiryType.isNotEmpty) ...[
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  margin: const EdgeInsets.only(right: 6),
                  decoration: BoxDecoration(
                    color: const Color(0xFFD32F2F).withOpacity(0.12),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    enquiryType.toUpperCase(),
                    style: const TextStyle(
                      color: Color(0xFFD32F2F),
                      fontSize: 8,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                ),
              ],
              _statusBadge(isResolved),
            ],
          ),
          const SizedBox(height: 14),
          Text(
            subject,
            style: TextStyle(
              fontWeight: FontWeight.w900,
              fontSize: 15,
              color: isDark ? Colors.white : Colors.black87,
            ),
          ),
          const SizedBox(height: 8),
          ConstrainedBox(
            constraints: const BoxConstraints(maxHeight: 140),
            child: SingleChildScrollView(
              child: Text(
                bodyText,
                style: TextStyle(
                  fontSize: 13,
                  height: 1.45,
                  color: isDark ? Colors.white70 : Colors.black87,
                ),
              ),
            ),
          ),
          if (phone.isNotEmpty || email.isNotEmpty) ...[
            const SizedBox(height: 14),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: isDark ? Colors.black26 : Colors.white,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: isDark ? Colors.white12 : Colors.grey.shade200),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'USER CONTACT DETAILS',
                    style: TextStyle(fontSize: 9, fontWeight: FontWeight.w900, color: Colors.grey, letterSpacing: 1),
                  ),
                  const SizedBox(height: 6),
                  if (phone.isNotEmpty)
                    Row(
                      children: [
                        const Icon(Icons.phone_outlined, size: 14, color: Colors.green),
                        const SizedBox(width: 6),
                        SelectableText(phone, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600)),
                      ],
                    ),
                  if (phone.isNotEmpty && email.isNotEmpty) const SizedBox(height: 4),
                  if (email.isNotEmpty)
                    Row(
                      children: [
                        const Icon(Icons.email_outlined, size: 14, color: Colors.blueAccent),
                        const SizedBox(width: 6),
                        Expanded(
                          child: SelectableText(email, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600)),
                        ),
                      ],
                    ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                if (phone.isNotEmpty)
                  OutlinedButton.icon(
                    onPressed: () => _launchAction('tel:$phone'),
                    icon: const Icon(Icons.call, size: 15, color: Colors.green),
                    label: const Text('Call', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: Colors.green)),
                    style: OutlinedButton.styleFrom(side: const BorderSide(color: Colors.green)),
                  ),
                if (phone.isNotEmpty)
                  OutlinedButton.icon(
                    onPressed: () {
                      final waPhone = _normalizeWhatsappPhone(phone);
                      final msg = Uri.encodeComponent(
                        'Hi $displayName, this is Trek With Mussafirr regarding your enquiry: "$subject".',
                      );
                      _launchAction('https://wa.me/$waPhone?text=$msg');
                    },
                    icon: const Icon(Icons.chat, size: 15, color: Color(0xFF25D366)),
                    label: const Text('WhatsApp', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: Color(0xFF25D366))),
                    style: OutlinedButton.styleFrom(side: const BorderSide(color: Color(0xFF25D366))),
                  ),
                if (email.isNotEmpty)
                  OutlinedButton.icon(
                    onPressed: () {
                      final mailSubject = Uri.encodeComponent('Re: $subject - Trek With Mussafirr');
                      final mailBody = Uri.encodeComponent(
                        'Hi $displayName,\n\nThank you for reaching out to Trek With Mussafirr regarding "$subject".\n\n',
                      );
                      _launchAction('mailto:$email?subject=$mailSubject&body=$mailBody');
                    },
                    icon: const Icon(Icons.email, size: 15, color: Colors.blueAccent),
                    label: const Text('Email', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: Colors.blueAccent)),
                    style: OutlinedButton.styleFrom(side: const BorderSide(color: Colors.blueAccent)),
                  ),
              ],
            ),
          ],
          const SizedBox(height: 16),
          if (isResolved)
            _replyBox(q['admin_reply'] ?? 'Resolved.')
          else
            SizedBox(
              width: double.infinity,
              height: 45,
              child: ElevatedButton.icon(
                onPressed: () => _resolveEnquiry(q),
                icon: const Icon(Icons.reply, size: 16, color: Colors.white),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFD32F2F),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
                label: const Text('RESPOND & MARK RESOLVED', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12, color: Colors.white)),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildComplaintCard(dynamic c) {
    final profile = c['profiles'];
    final bool isResolved = c['status']?.toString().toLowerCase() == 'resolved';
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: isDark ? Colors.white10 : Colors.grey.shade100),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CircleAvatar(backgroundColor: Colors.red.withOpacity(0.2), child: Text(profile?['full_name']?[0]?.toUpperCase() ?? 'U', style: const TextStyle(color: Colors.red, fontWeight: FontWeight.bold))),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(profile?['full_name'] ?? 'Trip', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: isDark ? Colors.white : Colors.black87)),
                    Text(DateFormat('MMM dd, HH:mm').format(DateTime.parse(c['created_at'])), style: const TextStyle(fontSize: 10, color: Colors.grey)),
                  ],
                ),
              ),
              _statusBadge(isResolved),
            ],
          ),
          const SizedBox(height: 16),
          Container(
             padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
             decoration: BoxDecoration(color: Colors.red.withOpacity(0.1), borderRadius: BorderRadius.circular(4)),
             child: Text(c['type']?.toUpperCase() ?? 'FIELD ISSUE', style: const TextStyle(color: Colors.red, fontSize: 8, fontWeight: FontWeight.bold)),
          ),
          const SizedBox(height: 12),
          ConstrainedBox(
            constraints: const BoxConstraints(maxHeight: 150),
            child: SingleChildScrollView(
              child: Text(c['content'] ?? '', style: TextStyle(fontSize: 13, color: isDark ? Colors.white70 : Colors.black87)),
            ),
          ),
          const SizedBox(height: 24),
          if (isResolved)
            _replyBox(c['admin_reply'] ?? 'Field issue resolved.')
          else
            SizedBox(
              width: double.infinity, height: 45,
              child: ElevatedButton(
                onPressed: () => _resolveComplaint(c),
                style: ElevatedButton.styleFrom(backgroundColor: Colors.redAccent, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))),
                child: const Text('RESOLVE ISSUE', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12, color: Colors.white)),
              ),
            ),
        ],
      ),
    );
  }

  Widget _statusBadge(bool resolved) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(color: (resolved ? Colors.green : Colors.orange).withOpacity(0.1), borderRadius: BorderRadius.circular(10)),
      child: Text(resolved ? 'CLOSED' : 'OPEN', style: TextStyle(color: resolved ? Colors.green : Colors.orange, fontSize: 8, fontWeight: FontWeight.bold)),
    );
  }

  Widget _replyBox(String reply) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(color: Theme.of(context).scaffoldBackgroundColor, borderRadius: BorderRadius.circular(12)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('ADMIN RESPONSE:', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 8, color: Colors.grey)),
          const SizedBox(height: 4),
          ConstrainedBox(
            constraints: const BoxConstraints(maxHeight: 100),
            child: SingleChildScrollView(
              child: Text(reply, style: const TextStyle(fontSize: 12, fontStyle: FontStyle.italic)),
            ),
          ),
        ],
      ),
    );
  }

  void _resolveEnquiry(dynamic q) {
    final ctrl = TextEditingController();
    final info = _parseEnquiryDetails(q);
    final email = info['email']!;
    final displayName = info['name']!;
    final subject = (q['subject'] ?? 'ENQUIRY').toString();

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (ctx) {
         final isDark = Theme.of(context).brightness == Brightness.dark;
         return Container(
           padding: EdgeInsets.only(bottom: MediaQuery.of(ctx).viewInsets.bottom, left: 24, right: 24, top: 24),
           decoration: BoxDecoration(color: isDark ? const Color(0xFF18181B) : Colors.white, borderRadius: const BorderRadius.vertical(top: Radius.circular(30))),
           child: Column(
             mainAxisSize: MainAxisSize.min,
             crossAxisAlignment: CrossAxisAlignment.start,
             children: [
                const Center(child: Text('RESPOND TO ENQUIRY', style: TextStyle(fontWeight: FontWeight.w900, letterSpacing: 1.5))),
                const SizedBox(height: 8),
                Text('To: $displayName${email.isNotEmpty ? ' ($email)' : ''}', style: const TextStyle(fontSize: 12, color: Colors.grey)),
                const SizedBox(height: 16),
                TextField(controller: ctrl, maxLines: 4, decoration: const InputDecoration(hintText: 'Enter formal response...', border: OutlineInputBorder())),
                const SizedBox(height: 16),
                SizedBox(width: double.infinity, height: 48, child: ElevatedButton(
                  style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFFD32F2F)),
                  onPressed: () async {
                    final replyText = ctrl.text.trim();
                    if (replyText.isEmpty) return;
                    await _client.from('support_inquiries').update({'admin_reply': replyText, 'status': 'resolved'}).eq('id', q['id']);

                    final uid = q['user_id']?.toString();
                    if (uid != null && uid.isNotEmpty) {
                      try {
                        await DatabaseService().createNotification(
                          userId: uid,
                          title: 'Support Response Received',
                          body: 'An admin has replied to your inquiry: "$subject"',
                          category: 'support',
                        );
                      } catch (e) {
                        debugPrint('Enquiry notification error: $e');
                      }
                    }

                    if (ctx.mounted) Navigator.pop(ctx);
                    await _loadData();

                    if (email.isNotEmpty) {
                      final mailSubject = Uri.encodeComponent('Re: $subject - Trek With Mussafirr');
                      final mailBody = Uri.encodeComponent('Hi $displayName,\n\n$replyText\n\nBest regards,\nTrek With Mussafirr');
                      await _launchAction('mailto:$email?subject=$mailSubject&body=$mailBody');
                    }
                  },
                  child: Text(
                    email.isNotEmpty ? 'SAVE RESPONSE & EMAIL USER' : 'SAVE RESPONSE',
                    style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                  ),
                )),
                const SizedBox(height: 28),
             ],
           ),
         );
      }
    );
  }

  void _resolveComplaint(dynamic c) {
    final ctrl = TextEditingController();
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (ctx) {
         final isDark = Theme.of(context).brightness == Brightness.dark;
         return Container(
           padding: EdgeInsets.only(bottom: MediaQuery.of(ctx).viewInsets.bottom, left: 24, right: 24, top: 24),
           decoration: BoxDecoration(color: isDark ? const Color(0xFF18181B) : Colors.white, borderRadius: const BorderRadius.vertical(top: Radius.circular(30))),
           child: Column(
             mainAxisSize: MainAxisSize.min,
             children: [
                const Text('FIELD ISSUE RESOLUTION', style: TextStyle(fontWeight: FontWeight.w900, letterSpacing: 1.5)),
                const SizedBox(height: 20),
                TextField(controller: ctrl, maxLines: 4, decoration: const InputDecoration(hintText: 'Enter resolution details...', border: OutlineInputBorder())),
                const SizedBox(height: 20),
                SizedBox(width: double.infinity, height: 50, child: ElevatedButton(
                  onPressed: () async {
                    await _client.from('complaints').update({'admin_reply': ctrl.text, 'status': 'resolved'}).eq('id', c['id']);
                    
                    final db = DatabaseService();
                    await db.createNotification(
                      userId: c['user_id'],
                      title: 'Complaint Resolved',
                      body: 'Your field complaint has been addressed and resolved.',
                      category: 'support',
                    );

                    Navigator.pop(ctx);
                    _loadData();
                  },
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.redAccent),
                  child: const Text('SUBMIT RESOLUTION', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                )),
                const SizedBox(height: 30),
             ],
           ),
         );
      }
    );
  }
}
