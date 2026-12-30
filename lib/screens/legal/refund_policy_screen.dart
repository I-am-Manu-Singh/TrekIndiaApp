import 'package:flutter/material.dart';
import 'package:animate_do/animate_do.dart';

class RefundPolicyScreen extends StatelessWidget {
  const RefundPolicyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        title: const Text('REFUND POLICY', style: TextStyle(fontWeight: FontWeight.w900, letterSpacing: 2, fontSize: 13, color: Colors.white)),
        backgroundColor: const Color(0xFFD32F2F),
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(30),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            FadeInDown(
              child: Text('CANCELLATION & REFUND POLICY', style: TextStyle(fontSize: 24, fontWeight: FontWeight.w900, color: isDark ? Colors.white : Colors.black87, letterSpacing: 1)),
            ),
            const SizedBox(height: 6),
            FadeInDown(
              delay: const Duration(milliseconds: 80),
              child: const Text('Trek With Mussafirr', style: TextStyle(color: Color(0xFFD32F2F), fontSize: 14, fontWeight: FontWeight.bold)),
            ),
            const SizedBox(height: 10),
            FadeInDown(
              delay: const Duration(milliseconds: 100),
              child: const Text('At Trek With Mussafirr, we understand that travel plans can change. Our cancellation and refund policy is designed to ensure transparency and fairness for all participants.', style: TextStyle(color: Colors.grey, fontSize: 12, height: 1.5)),
            ),
            const Divider(height: 40, thickness: 1),
            _buildSection(context, '1. CANCELLATION BY PARTICIPANT', 'If a participant wishes to cancel a confirmed booking, the following refund terms will apply:\n\n• 7 days or more before departure: 100% refund\n• 3–6 days before departure: 50% refund\n• 24–48 hours before departure: 90% refund\n• Less than 24 hours before departure: No refund\n• No-show / Late arrival: No refund\n\nThe 3–6 day slab is a proposed addition and should be confirmed by the company before publishing.'),
            _buildSection(context, '2. CANCELLATION BY TREK WITH MUSSAFIRR', 'If Trek With Mussafirr cancels a trip before the designated departure point due to operational or unforeseen circumstances, participants may choose:\n\n- A full refund of the eligible amount paid.\n- An alternative trek or departure date.'),
            _buildSection(context, '3. WEATHER & FORCE MAJEURE', 'In situations involving extreme weather, landslides, heavy snowfall, roadblocks, government restrictions, natural disasters or other circumstances beyond our control:\n\n- Trek With Mussafirr may modify, postpone or cancel the itinerary for safety reasons.\n- Participants may be offered an alternative date or trip.\n- Refunds, where applicable, will be assessed based on services already delivered and non-recoverable expenses, subject to applicable law.'),
            _buildSection(context, '4. REFUND PROCESSING', '- Approved refunds will generally be processed within 7–10 working days.\n- Refunds will be made through the original payment method wherever possible.\n- Any applicable deductions will be communicated to the participant.'),
            _buildSection(context, '5. BOOKING TRANSFER', 'Participants may request a transfer of their booking to another available departure date or another person, subject to prior approval and availability. Any applicable price difference or non-recoverable costs will be communicated.'),
            _buildSection(context, '6. IMPORTANT NOTES', '- Cancellation requests must be submitted through our official email or WhatsApp.\n- The cancellation date will be considered the date on which the written request is received.\n- Participants are advised to read the cancellation policy before making payment.\n- Any exceptional circumstances will be reviewed by Trek With Mussafirr on a case-by-case basis.'),
            _buildSection(context, 'CONTACT FOR CANCELLATION & REFUND QUERIES', 'Email: trekwithmussafirr@gmail.com\nPhone: 9756399115 / 6399116915\nWebsite: www.trekwithmussafirr.com'),
            
            const SizedBox(height: 50),
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(color: const Color(0xFFD32F2F).withOpacity(0.1), borderRadius: BorderRadius.circular(20), border: Border.all(color: const Color(0xFFD32F2F).withOpacity(0.2))),
              child: const Row(
                children: [
                  Icon(Icons.monetization_on_outlined, color: Color(0xFFD32F2F), size: 30),
                  SizedBox(width: 20),
                  Expanded(child: Text('FISCAL STABILITY SECURED. Our refund protocols ensure trip viability while providing fair compensation for operational adjustments.', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 11, color: Color(0xFFD32F2F)))),
                ],
              ),
            ),
            const SizedBox(height: 100),
          ],
        ),
      ),
    );
  }

  Widget _buildSection(BuildContext context, String title, String content) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return FadeInUp(
      child: Padding(
        padding: const EdgeInsets.only(bottom: 32),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 14, color: Color(0xFFD32F2F), letterSpacing: 1.5)),
            const SizedBox(height: 12),
            Text(content, style: TextStyle(fontSize: 14, height: 1.6, color: isDark ? Colors.white70 : Colors.black54)),
          ],
        ),
      ),
    );
  }
}
