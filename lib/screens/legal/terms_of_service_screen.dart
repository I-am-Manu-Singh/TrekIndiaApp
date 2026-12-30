import 'package:flutter/material.dart';
import 'package:animate_do/animate_do.dart';

class TermsOfServiceScreen extends StatelessWidget {
  const TermsOfServiceScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        title: const Text('TERMS OF SERVICE', style: TextStyle(fontWeight: FontWeight.w900, letterSpacing: 2, fontSize: 13, color: Colors.white)),
        backgroundColor: const Color(0xFFD32F2F),
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(30),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            FadeInDown(
              child: Text('TERMS & CONDITIONS', style: TextStyle(fontSize: 24, fontWeight: FontWeight.w900, color: isDark ? Colors.white : Colors.black87, letterSpacing: 1)),
            ),
            const SizedBox(height: 6),
            FadeInDown(
              delay: const Duration(milliseconds: 80),
              child: const Text('TREK WITH MUSSAFIRR — Terms of Service & Trip Participation Agreement', style: TextStyle(color: Color(0xFFD32F2F), fontSize: 13, fontWeight: FontWeight.bold)),
            ),
            const SizedBox(height: 10),
            FadeInDown(
              delay: const Duration(milliseconds: 100),
              child: const Text('By booking a trek, tour, expedition or adventure activity with Trek With Mussafirr (TWM), the participant agrees to the following Terms & Conditions.', style: TextStyle(color: Colors.grey, fontSize: 12, height: 1.5)),
            ),
            const Divider(height: 40, thickness: 1),
            _buildSection(context, '1. BOOKING & PAYMENT POLICY', '- Booking confirmation is subject to availability and receipt of the required payment.\n- Participants must verify all booking details, including trek dates, personal information and travel documents.\n- Payments must be made within the timelines communicated by Trek With Mussafirr.\n- Delayed payments may result in cancellation of the booking.\n- Discounts, promotional offers and vouchers are subject to their respective conditions.\n- Bookings are non-transferable unless approved by TWM.'),
            _buildSection(context, '2. RISK & PARTICIPANT RESPONSIBILITY', '- Trekking, mountaineering and adventure activities involve inherent risks, including injuries, illness, accidents and death.\n- Participants voluntarily undertake these activities at their own risk.\n- Participants must be physically and mentally fit for the selected trek.\n- Any relevant medical condition, allergy or physical limitation must be disclosed before the trip.\n- Trek With Mussafirr takes reasonable safety precautions but cannot guarantee a completely risk-free experience.'),
            _buildSection(context, '3. MEDICAL FITNESS & SAFETY', '- Participants are advised to undergo a medical examination before participating in high-altitude treks.\n- Participants must follow the instructions of trek leaders and guides.\n- Trek leaders reserve the right to restrict or discontinue participation if a person poses a safety risk to themselves or others.\n- Participants must carry prescribed medicines and necessary personal medical supplies.\n- Travel insurance covering high-altitude trekking, medical emergencies and evacuation is strongly recommended.'),
            _buildSection(context, '4. MINOR PARTICIPATION POLICY', '- Participants below 18 years must provide written consent from a parent or legal guardian.\n- Participants below 15 years must be accompanied by a parent or legal guardian.\n- TWM reserves the right to request age and identity proof.'),
            _buildSection(context, '5. DOCUMENTATION & PERMITS', '- Participants are responsible for providing valid identity documents and other required permits or certificates.\n- Any delay, cancellation or denial of service due to incorrect or incomplete documentation will be the participant\'s responsibility.'),
            _buildSection(context, '6. ITINERARY & SCHEDULE CHANGES', '- Trek With Mussafirr reserves the right to modify, shorten, postpone or cancel any part of the itinerary due to weather conditions, roadblocks, transportation delays, government restrictions, health emergencies or other unforeseen circumstances.\n- Additional expenses arising from such changes may be payable by participants.\n- The safety of participants and trek staff will always be given priority.'),
            _buildSection(context, '7. CANCELLATION & REFUND POLICY', '- Voluntary cancellation, withdrawal, non-utilisation of services or removal from a trip due to violation of safety rules will not qualify for a refund.\n- If Trek With Mussafirr cancels a trip before the designated pickup point due to unforeseen circumstances or Force Majeure, participants may choose:\n  - An alternative trip or date.\n  - A credit voucher valid for one year.\n- If a trip is abandoned after arrival at the designated pickup point, any alternative arrangement or credit voucher will be at the discretion of TWM.\n- In case of eligible cash refunds, only the amount originally paid in cash will be refundable in cash.\n- Payments made through vouchers, promotional codes, discounts or other non-cash methods are not eligible for cash refunds.\n- Approved refunds will generally be processed within 15–30 working days.'),
            _buildSection(context, '8. FORCE MAJEURE', 'Trek With Mussafirr shall not be held responsible for cancellations, delays or modifications caused by circumstances beyond its control, including:\n- Natural disasters, earthquakes and landslides.\n- Heavy snowfall, extreme weather and roadblocks.\n- Strikes, curfews and government restrictions.\n- Pandemics, political disturbances and other unforeseen emergencies.\n\nNo additional compensation or liability shall arise from such circumstances, subject to applicable law.'),
            _buildSection(context, '9. EXPENSES, RENTALS & EXCLUSIONS', 'Unless specifically mentioned in the selected package, the following are excluded:\n- Personal expenses, beverages and additional meals.\n- Travel insurance and medical expenses.\n- Emergency evacuation and rescue expenses.\n- Rental trekking equipment and personal gear.\n- Porter, mule and additional transportation services.\n- Any expenses arising from personal decisions or itinerary deviations.\n\nRental equipment must be returned in proper condition. Participants will be responsible for damage, loss or misuse of rented equipment.'),
            _buildSection(context, '10. LUGGAGE & PERSONAL BELONGINGS', 'All personal belongings, luggage, mobile phones, cameras and valuables are the sole responsibility of the participant. TWM shall not be responsible for loss, theft or damage.'),
            _buildSection(context, '11. OPTIONAL ACTIVITIES', 'Any optional activity not included in the selected package is undertaken at the participant\'s own risk and expense.'),
            _buildSection(context, '12. MEDICAL EMERGENCIES & EVACUATION', '- All expenses related to medical treatment, hospitalisation, evacuation or repatriation shall be borne by the participant.\n- Trek With Mussafirr may assist with coordination during emergencies but shall not be financially responsible for such expenses.'),
            _buildSection(context, '13. THIRD-PARTY SERVICES', '- Trek With Mussafirr may engage independent guides, porters, mule operators, drivers and other third-party service providers.\n- These individuals are not employees of TWM.\n- TWM shall not be responsible for independent acts, misconduct, non-performance or delays caused by third-party service providers, subject to applicable law.'),
            _buildSection(context, '14. PARTICIPANT CONDUCT & DISQUALIFICATION', 'Participants must maintain discipline and follow all safety instructions.\n\nTWM reserves the right to discontinue a participant\'s trip in cases involving:\n- Alcohol or illegal drug consumption.\n- Smoking where prohibited or unsafe.\n- Misconduct, harassment or abusive behaviour.\n- Disobedience of safety instructions.\n- Behaviour that endangers other participants, staff or the environment.\n\nNo refund shall be provided for removal due to such violations, subject to applicable law.'),
            _buildSection(context, '15. PHOTOGRAPHY, MEDIA & PRIVACY', '- By participating in a trip, participants grant TWM permission to use their photographs and videos for promotional and marketing purposes.\n- Participants who do not wish to be photographed or featured must inform TWM in writing at the time of booking.\n- Personal information will be collected and stored for operational and legal purposes and will not be sold to external parties.'),
            _buildSection(context, '16. COMPLAINTS & DISPUTE RESOLUTION', '- Any service-related complaint must be submitted through official email within 7 days of trip completion.\n- Both parties should attempt to resolve disputes amicably.\n- Unresolved disputes may be referred to arbitration in Dehradun, Uttarakhand, in accordance with applicable Indian law.'),
            _buildSection(context, '17. PARTICIPANT DECLARATION', 'By booking or participating in any trip organised by Trek With Mussafirr, the participant confirms that:\n- They have read and understood these Terms & Conditions.\n- Participation is voluntary.\n- They understand the risks associated with trekking and adventure activities.\n- They agree to follow the instructions of trek leaders and company representatives.'),
            _buildSection(context, '18. GOVERNING LAW & JURISDICTION', 'This agreement shall be governed by the laws of India. Subject to applicable law, courts having jurisdiction in Dehradun, Uttarakhand, shall have jurisdiction over disputes arising from this agreement.'),
            _buildSection(context, '19. AMENDMENT OF TERMS', 'Trek With Mussafirr reserves the right to update or modify these Terms & Conditions from time to time. Updated terms will be published on the official website.'),
            
            const SizedBox(height: 50),
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(color: const Color(0xFFD32F2F).withOpacity(0.1), borderRadius: BorderRadius.circular(20), border: Border.all(color: const Color(0xFFD32F2F).withOpacity(0.2))),
              child: const Row(
                children: [
                  Icon(Icons.gavel_outlined, color: Color(0xFFD32F2F), size: 30),
                  SizedBox(width: 20),
                  Expanded(child: Text('TRIP COMPLIANCE REQUIRED. By engaging in a trip, you acknowledge the inherent risks of high-altitude trips and agree to our trip guidelines.', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 11, color: Color(0xFFD32F2F)))),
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
