import 'dart:async';
import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class PreferencesService {
  static final PreferencesService _instance = PreferencesService._internal();
  factory PreferencesService() => _instance;
  PreferencesService._internal();

  static const String _savedTripsKey = 'saved_trips';
  
  // Trip Event Bus for Read Receipts
  final _readStreamController = StreamController<String>.broadcast();
  Stream<String> get readStream => _readStreamController.stream;

  Future<List<String>> getSavedTrips() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getStringList(_savedTripsKey) ?? [];
  }

  Future<void> toggleSavedTrip(String tripId) async {
    final prefs = await SharedPreferences.getInstance();
    final savedTrips = prefs.getStringList(_savedTripsKey) ?? [];
    
    if (savedTrips.contains(tripId)) {
      savedTrips.remove(tripId);
    } else {
      savedTrips.add(tripId);
    }
    
    await prefs.setStringList(_savedTripsKey, savedTrips);
  }

  Future<bool> isTripSaved(String tripId) async {
    final prefs = await SharedPreferences.getInstance();
    final savedTrips = prefs.getStringList(_savedTripsKey) ?? [];
    return savedTrips.contains(tripId);
  }

  Future<void> setLastRead(String roomId) async {
    final prefs = await SharedPreferences.getInstance();
    final now = DateTime.now().toIso8601String();
    await prefs.setString('last_read_$roomId', now);
    // Broadcast update to all details listen nodes
    _readStreamController.add(roomId);
  }

  Future<DateTime> getLastRead(String roomId) async {
    final prefs = await SharedPreferences.getInstance();
    final val = prefs.getString('last_read_$roomId');
    return val != null ? DateTime.parse(val) : DateTime.fromMillisecondsSinceEpoch(0);
  }

  Future<void> setTheme(bool isDark) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('is_dark', isDark);
  }

  Future<bool> getTheme() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool('is_dark') ?? false;
  }

  Future<void> setNotifications(bool enabled) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('notifications_enabled', enabled);
  }

  Future<bool> getNotifications() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool('notifications_enabled') ?? true;
  }

  Future<void> setCachedUserRole(String role) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('cached_user_role', role);
  }

  Future<String> getCachedUserRole() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString('cached_user_role') ?? 'user';
  }

  Future<bool> getLocationSharing() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool('location_sharing_enabled') ?? false;
  }

  // Admin Automated Dispatch Routing (Invoices, Declarations, Enquiries)
  Future<void> setAdminDispatchEmail(String email) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('admin_dispatch_email', email);
    try {
      await Supabase.instance.client.from('app_settings').upsert({
        'key': 'admin_dispatch_email',
        'value': email,
        'updated_at': DateTime.now().toIso8601String(),
      });
    } catch (e) {
      debugPrint('Error syncing admin dispatch email to DB: $e');
    }
  }

  Future<String> getAdminDispatchEmail() async {
    final prefs = await SharedPreferences.getInstance();
    try {
      final res = await Supabase.instance.client.from('app_settings').select('value').eq('key', 'admin_dispatch_email').maybeSingle();
      if (res != null && res['value'] != null) {
        final val = res['value'].toString();
        await prefs.setString('admin_dispatch_email', val);
        return val;
      }
    } catch (_) {}
    return prefs.getString('admin_dispatch_email') ?? 'trekwithmussafirr@gmail.com';
  }

  Future<void> setAdminDispatchPhone(String phone) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('admin_dispatch_phone', phone);
    try {
      await Supabase.instance.client.from('app_settings').upsert({
        'key': 'admin_dispatch_phone',
        'value': phone,
        'updated_at': DateTime.now().toIso8601String(),
      });
    } catch (e) {
      debugPrint('Error syncing admin dispatch phone to DB: $e');
    }
  }

  Future<String> getAdminDispatchPhone() async {
    final prefs = await SharedPreferences.getInstance();
    try {
      final res = await Supabase.instance.client.from('app_settings').select('value').eq('key', 'admin_dispatch_phone').maybeSingle();
      if (res != null && res['value'] != null) {
        final val = res['value'].toString();
        await prefs.setString('admin_dispatch_phone', val);
        return val;
      }
    } catch (_) {}
    return prefs.getString('admin_dispatch_phone') ?? '919756399115';
  }

  // ── Payment Gateway & Banking Details (Admin Configurable) ─────────────
  Future<String> getPaymentUpiId() async {
    final prefs = await SharedPreferences.getInstance();
    try {
      final res = await Supabase.instance.client.from('app_settings').select('value').eq('key', 'payment_upi_id').maybeSingle();
      if (res != null && res['value'] != null) {
        final val = res['value'].toString();
        await prefs.setString('payment_upi_id', val);
        return val;
      }
    } catch (_) {}
    return prefs.getString('payment_upi_id') ?? '9756399115@paytm';
  }

  Future<void> setPaymentUpiId(String upiId) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('payment_upi_id', upiId);
    try {
      await Supabase.instance.client.from('app_settings').upsert({
        'key': 'payment_upi_id',
        'value': upiId,
        'updated_at': DateTime.now().toIso8601String(),
      });
    } catch (e) {
      debugPrint('Error syncing UPI ID: $e');
    }
  }

  Future<String> getPaymentQrUrl() async {
    final prefs = await SharedPreferences.getInstance();
    try {
      final res = await Supabase.instance.client.from('app_settings').select('value').eq('key', 'payment_qr_url').maybeSingle();
      if (res != null && res['value'] != null) {
        final val = res['value'].toString();
        await prefs.setString('payment_qr_url', val);
        return val;
      }
    } catch (_) {}
    return prefs.getString('payment_qr_url') ?? '';
  }

  Future<void> setPaymentQrUrl(String qrUrl) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('payment_qr_url', qrUrl);
    try {
      await Supabase.instance.client.from('app_settings').upsert({
        'key': 'payment_qr_url',
        'value': qrUrl,
        'updated_at': DateTime.now().toIso8601String(),
      });
    } catch (e) {
      debugPrint('Error syncing QR URL: $e');
    }
  }

  Future<Map<String, String>> getBankTransferDetails() async {
    final prefs = await SharedPreferences.getInstance();
    try {
      final res = await Supabase.instance.client.from('app_settings').select('key, value').inFilter('key', [
        'bank_account_holder',
        'bank_account_number',
        'bank_ifsc',
        'bank_name',
        'bank_branch'
      ]);
      final map = <String, String>{};
      for (var r in (res as List)) {
        map[r['key'].toString()] = r['value'].toString();
      }
      if (map.isNotEmpty) {
        if (map.containsKey('bank_account_holder')) await prefs.setString('bank_account_holder', map['bank_account_holder']!);
        if (map.containsKey('bank_account_number')) await prefs.setString('bank_account_number', map['bank_account_number']!);
        if (map.containsKey('bank_ifsc')) await prefs.setString('bank_ifsc', map['bank_ifsc']!);
        if (map.containsKey('bank_name')) await prefs.setString('bank_name', map['bank_name']!);
        if (map.containsKey('bank_branch')) await prefs.setString('bank_branch', map['bank_branch']!);
        return {
          'account_holder': map['bank_account_holder'] ?? 'Trek With Mussafirr',
          'account_number': map['bank_account_number'] ?? '50200084729103',
          'ifsc': map['bank_ifsc'] ?? 'HDFC0000225',
          'bank_name': map['bank_name'] ?? 'HDFC Bank',
          'branch': map['bank_branch'] ?? 'Rajendra Nagar, Dehradun',
        };
      }
    } catch (_) {}

    return {
      'account_holder': prefs.getString('bank_account_holder') ?? 'Trek With Mussafirr',
      'account_number': prefs.getString('bank_account_number') ?? '50200084729103',
      'ifsc': prefs.getString('bank_ifsc') ?? 'HDFC0000225',
      'bank_name': prefs.getString('bank_name') ?? 'HDFC Bank',
      'branch': prefs.getString('bank_branch') ?? 'Rajendra Nagar, Dehradun',
    };
  }

  Future<void> setBankTransferDetails({
    required String accountHolder,
    required String accountNumber,
    required String ifsc,
    required String bankName,
    required String branch,
  }) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('bank_account_holder', accountHolder);
    await prefs.setString('bank_account_number', accountNumber);
    await prefs.setString('bank_ifsc', ifsc);
    await prefs.setString('bank_name', bankName);
    await prefs.setString('bank_branch', branch);

    try {
      final now = DateTime.now().toIso8601String();
      await Supabase.instance.client.from('app_settings').upsert([
        {'key': 'bank_account_holder', 'value': accountHolder, 'updated_at': now},
        {'key': 'bank_account_number', 'value': accountNumber, 'updated_at': now},
        {'key': 'bank_ifsc', 'value': ifsc, 'updated_at': now},
        {'key': 'bank_name', 'value': bankName, 'updated_at': now},
        {'key': 'bank_branch', 'value': branch, 'updated_at': now},
      ]);
    } catch (e) {
      debugPrint('Error syncing bank transfer details: $e');
    }
  }

  // Dynamic Declaration Form Settings (Admin Editable)
  static const String defaultMedicalDeclarationText =
      'Trek With Mussafirr treks take place in some remote and less-developed regions, without means of rapid evacuation, or medical supplies and facilities. In the event of an accident, illness, or other hazardous terrain, common and uncommon signs and symptoms of altitude sickness should be expected. These include, but are not limited to: sleeplessness, coughing, loss of appetite, nausea, vomiting, and muscle cramps. Severe cases of altitude sickness can include pulmonary and/or cerebral oedema. In addition, exposure to microorganisms unknown to our digestive system may cause symptoms from a wide array of gastrointestinal disorders despite the best efforts to treat drinking water and prepare food properly. A poor state of health can greatly increase the dangers and risks that can be incurred on these trips. Therefore, Trek With Mussafirr requires that all climbers and/or trekkers are examined by a physician, are properly immunized for the destination(s), and provide information.';

  static const String defaultDisclaimerDeclarationText =
      'The Trek/Expedition route in The Himalayas has its share of risks and dangers, especially in respect to the terrain, weather, high altitude, and desolate nature. Accidents on this trek can cause one to get injured, fall ill, and death too cannot be ruled out.\n\nI hereby declare that my participation in this trek is completely voluntary, and I am fully aware of the risks involved. I will not hold Trekwithmussafirr wholly or partly responsible in case of any accident, illness, injury, or death on the trek.';

  Future<String> getMedicalDeclarationText() async {
    final prefs = await SharedPreferences.getInstance();
    try {
      final res = await Supabase.instance.client.from('app_settings').select('value').eq('key', 'declaration_medical_text').maybeSingle();
      if (res != null && res['value'] != null) {
        final val = res['value'].toString();
        await prefs.setString('declaration_medical_text', val);
        return val;
      }
    } catch (_) {}
    return prefs.getString('declaration_medical_text') ?? defaultMedicalDeclarationText;
  }

  Future<void> setMedicalDeclarationText(String text) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('declaration_medical_text', text);
    try {
      await Supabase.instance.client.from('app_settings').upsert({
        'key': 'declaration_medical_text',
        'value': text,
        'updated_at': DateTime.now().toIso8601String(),
      });
    } catch (e) {
      debugPrint('Error syncing medical declaration text: $e');
    }
  }

  // Full 23 Legal Terms & Conditions Clauses (Admin Editable JSON)
  static const String defaultLegalPreamble =
      'This Agreement ("Agreement") is entered into by and between Trek With Mussafirr ("TWM"), having its registered office at 383 street no. 11 Rajendra Nagar, Shiv Complex cabin no. 4, 2nd floor, Dehradun-248001, Uttarakhand (hereinafter referred to as "TWM"), and the Client (hereinafter referred to as the "Participant"). The booking of any trekking, mountaineering, adventure activity ("Trip") or any trip with TWM, constitutes acceptance of the terms and conditions set forth herein and forms a legally binding contract between TWM and the Participant.';

  static const List<Map<String, String>> defaultLegalClauses = [
    {'number': '1', 'title': 'Acceptance of Risk and Participant Responsibility', 'body': 'The Participant acknowledges that participation in any Trip involves inherent risks, including but not limited to injury, illness, loss, or death, due to unpredictable weather, terrain, or other environmental and non-environmental conditions.\nThe Participant voluntarily assumes all such risks and agrees to be solely responsible for their personal safety, fitness, and decision to participate.\nThe Participant agrees to disclose any relevant medical, psychological, or physical conditions prior to booking and undertakes that they are fit and well-prepared for the selected Trip.\nTWM undertakes reasonable measures to minimize risks but cannot guarantee a risk-free experience.'},
    {'number': '2', 'title': 'Booking and Payments', 'body': 'Booking of a Trip constitutes unconditional acceptance of this Agreement by the Participant and all persons represented by the Participant.\nThe Participant is responsible for verifying the accuracy of all details, including Trip dates and personal documentation, at the time of booking.\nPayments must be made in accordance with the timelines and instructions provided by TWM. Late payments may result in cancellation of booking without refund.\nIn the event of a cash refund, only the portion of the payment made in cash shall be eligible for refund in cash. Any booking made using voucher, discounts, promotional codes, or through any non-cash mode of payment shall not be eligible for a cash refund under any circumstances.\nRefunds, if applicable, shall be processed within 15-30 working days of confirmation.\nVoucher Terms: Non-transferable; cannot be merged with other offers; valid for 1 year for trips booked directly in India using registered email/phone.'},
    {'number': '3', 'title': 'Minor Participation Policy', 'body': 'Participants under 15 years of age must be accompanied by a parent or legal guardian and must submit a signed consent form. Participants between 15 to 18 years can come solo with the disclaimer form signed by parent/guardian.'},
    {'number': '4', 'title': 'Promotional Material', 'body': 'Photographs and videos used on TWM\'s website, social media, or promotional content are illustrative and do not form part of the Trip package or service guarantee.'},
    {'number': '5', 'title': 'Documentation and Permits', 'body': 'All required documentation must be submitted by the Participant prior to the Trip. TWM is not liable for failure to provide services due to incomplete, incorrect, or missing documentation.'},
    {'number': '6', 'title': 'Communication', 'body': 'All official communication shall be made via the email ID submitted during registration. Participants must notify TWM at trekwithmussafirr@gmail.com of any changes. You consent to receive communications via email, phone calls, and SMS.'},
    {'number': '7', 'title': 'Insurance Advisory', 'body': 'TWM strongly encourages all Participants to obtain comprehensive travel insurance covering high-altitude trekking, illness, hospitalisation, evacuation, and trip cancellations. If not obtained, one is provided by default for Indian citizens as third-party insurance with zero liability on TWM.'},
    {'number': '8', 'title': 'Amenities and Conditions', 'body': 'Participants acknowledge that these regions offer limited amenities. Environmental and logistical constraints may affect comfort. TWM is not liable for discomfort arising therefrom.'},
    {'number': '9', 'title': 'Expenses, Rental Equipments and Exclusions', 'body': 'Excluded from Trip cost: Insurance, airfares, visa costs, evacuation expenses, personal expenses, gear rentals, and porter/mule fees. Shoes, poles, headlights, jackets, microspikes, gaiters, etc. are not included in packages. Any damage or loss to rented equipment must be fully paid and reimbursed by the Participant.'},
    {'number': '10', 'title': 'Luggage and Personal Belongings', 'body': 'All baggage and personal belongings are the sole responsibility of the Participant. TWM shall not be liable for loss, damage, or theft.'},
    {'number': '11', 'title': 'Optional Activities', 'body': 'Optional activities not included in the Trip package are undertaken at the Participant\'s own risk. TWM shall not be held liable for resulting loss, injury, or damage.'},
    {'number': '12', 'title': 'Force Majeure', 'body': 'TWM shall not be held liable for cancellation, delay, or service modification caused by events beyond its control including earthquakes, landslides, strikes, curfews, war, pandemic, government restrictions, heavy rainfall or snowfall, windstorms, road blockages, trail disruption, or permit withdrawals. No refunds, liability, or compensation arise from Force Majeure.'},
    {'number': '13', 'title': 'Itinerary and Modifications', 'body': 'TWM reserves the right to modify, shorten, or cancel any part of the Trip due to transport delays, weather, health emergencies, or Force Majeure. Additional expenses are borne by the Participant.'},
    {'number': '14', 'title': 'Cancellations and Refunds', 'body': 'No refunds or vouchers provided for voluntary withdrawal or removal. If TWM cancels before pick-up point arrival due to Force Majeure: alternate date, 1-year credit voucher, or trip transfer. Discontinuation due to health, AMS, or weather is strictly 100% non-refundable. En-route exits between Point A to Point B require participant to bear all transport, accommodation, meals, porter, and evacuation expenses entirely.'},
    {'number': '15', 'title': 'Conditions to Discontinue a Trip for a Participant', 'body': 'Condition 1: AMS Unconscious / Conscious / Ill critical / Injured.\nCondition 2: High Blood pressure, SpO2 below 80%, irregular heart rate.\nCondition 3: Symptoms like headache, nausea, dizziness, fatigue, confusion.\nCondition 4: Unable to meet group average speed.\nCondition 5: Use of alcohol, drugs, smoking on trails/camps, offensive language or disturbance.'},
    {'number': '16', 'title': 'Medical Emergencies and Evacuation', 'body': 'All hospitalisation, doctor fees, evacuation, or repatriation expenses are borne solely by the Participant.'},
    {'number': '17', 'title': 'Third Party Services and Manpower', 'body': 'Porters, guides, and mule operators are third-party vendor contractors. TWM is not liable for non-performance, illness, or departure of support staff.'},
    {'number': '18', 'title': 'Photography, Media, Data Privacy & Usage', 'body': 'Participant grants TWM a royalty-free license to use trip media for promotional purposes unless opted out in writing. Data is stored for operational and legal purposes only.'},
    {'number': '19', 'title': 'Blacklist Policy', 'body': 'TWM reserves the right to permanently blacklist any individual for misconduct, safety violations, defamation, or harassment without refund.'},
    {'number': '20', 'title': 'Implied Acceptance and Waiver of Objection', 'body': 'Concerns must be communicated immediately to trip leader. Continued utilization of services constitutes implied acceptance, waiving retrospective claims.'},
    {'number': '21', 'title': 'Complaints & Dispute Resolution', 'body': 'Complaints must be submitted via email within 7 days. Arbitration conducted in Dehradun under Indian law.'},
    {'number': '22', 'title': 'Governing Law & Jurisdiction', 'body': 'Governed by Indian law. All legal disputes fall under the exclusive jurisdiction of courts in Dehradun, Uttarakhand.'},
    {'number': '23', 'title': 'Miscellaneous', 'body': 'Trek With Mussafirr holds rights to add/remove any Terms without prior notice.'},
  ];

  Future<String> getLegalPreamble() async {
    final prefs = await SharedPreferences.getInstance();
    try {
      final res = await Supabase.instance.client.from('app_settings').select('value').eq('key', 'declaration_terms_preamble').maybeSingle();
      if (res != null && res['value'] != null) {
        final val = res['value'].toString();
        await prefs.setString('declaration_terms_preamble', val);
        return val;
      }
    } catch (_) {}
    return prefs.getString('declaration_terms_preamble') ?? defaultLegalPreamble;
  }

  Future<void> setLegalPreamble(String text) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('declaration_terms_preamble', text);
    try {
      await Supabase.instance.client.from('app_settings').upsert({
        'key': 'declaration_terms_preamble',
        'value': text,
        'updated_at': DateTime.now().toIso8601String(),
      });
    } catch (e) {
      debugPrint('Error syncing legal preamble: $e');
    }
  }

  Future<List<Map<String, String>>> getLegalClauses() async {
    final prefs = await SharedPreferences.getInstance();
    try {
      final res = await Supabase.instance.client.from('app_settings').select('value').eq('key', 'declaration_terms_clauses').maybeSingle();
      if (res != null && res['value'] != null) {
        final raw = res['value'].toString();
        final List decoded = jsonDecode(raw);
        final list = decoded.map((item) => Map<String, String>.from(item)).toList();
        await prefs.setString('declaration_terms_clauses', raw);
        return list;
      }
    } catch (_) {}

    final cached = prefs.getString('declaration_terms_clauses');
    if (cached != null) {
      try {
        final List decoded = jsonDecode(cached);
        return decoded.map((item) => Map<String, String>.from(item)).toList();
      } catch (_) {}
    }
    return defaultLegalClauses;
  }

  Future<void> setLegalClauses(List<Map<String, String>> clauses) async {
    final prefs = await SharedPreferences.getInstance();
    final jsonStr = jsonEncode(clauses);
    await prefs.setString('declaration_terms_clauses', jsonStr);
    try {
      await Supabase.instance.client.from('app_settings').upsert({
        'key': 'declaration_terms_clauses',
        'value': jsonStr,
        'updated_at': DateTime.now().toIso8601String(),
      });
    } catch (e) {
      debugPrint('Error syncing legal clauses: $e');
    }
  }

  Future<String> getDisclaimerDeclarationText() async {
    final prefs = await SharedPreferences.getInstance();
    try {
      final res = await Supabase.instance.client.from('app_settings').select('value').eq('key', 'declaration_disclaimer_text').maybeSingle();
      if (res != null && res['value'] != null) {
        final val = res['value'].toString();
        await prefs.setString('declaration_disclaimer_text', val);
        return val;
      }
    } catch (_) {}
    return prefs.getString('declaration_disclaimer_text') ?? defaultDisclaimerDeclarationText;
  }

  Future<void> setDisclaimerDeclarationText(String text) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('declaration_disclaimer_text', text);
    try {
      await Supabase.instance.client.from('app_settings').upsert({
        'key': 'declaration_disclaimer_text',
        'value': text,
        'updated_at': DateTime.now().toIso8601String(),
      });
    } catch (e) {
      debugPrint('Error syncing disclaimer declaration text: $e');
    }
  }

  Future<void> syncLastReadFromCloud(String userId) async {
    try {
      final client = Supabase.instance.client;
      final profile = await client.from('profiles').select('last_read_at, created_at, role').eq('id', userId).maybeSingle();
      if (profile != null) {
        final lastReadStr = profile['last_read_at'] ?? profile['created_at'];
        if (lastReadStr != null) {
          final lastReadTime = DateTime.parse(lastReadStr.toString());
          final prefs = await SharedPreferences.getInstance();
          
          final role = (profile['role'] ?? 'user').toString().toLowerCase();
          List<String> roomIds = [];
          if (role == 'admin') {
            final groups = await client.from('trip_groups').select('id');
            roomIds = (groups as List).map((g) => g['id'].toString()).toList();
          } else if (role == 'staff' || role == 'employee' || role == 'guide') {
            final staffDeployments = await client.from('trip_group_staff').select('trip_id, deployment_date').eq('user_id', userId);
            if ((staffDeployments as List).isNotEmpty) {
              final Set<String> tripIds = staffDeployments.map((s) => s['trip_id']?.toString() ?? '').toSet()..removeWhere((id) => id.isEmpty || id == 'null');
              if (tripIds.isNotEmpty) {
                final groups = await client.from('trip_groups').select('id, trip_id, departure_date').inFilter('trip_id', tripIds.toList());
                for (var d in staffDeployments) {
                  final dTripId = d['trip_id']?.toString();
                  final dDate = (d['deployment_date'] ?? '').toString().split('T')[0];
                  for (var g in groups) {
                    final gTripId = g['trip_id']?.toString();
                    final gDate = (g['departure_date'] ?? '').toString().split('T')[0];
                    if (dTripId == gTripId && dDate == gDate) {
                      roomIds.add(g['id'].toString());
                    }
                  }
                }
              }
            }
          } else {
            final bookings = await client.from('bookings').select('group_id').eq('user_id', userId).not('group_id', 'is', null);
            roomIds = (bookings as List).map((b) => b['group_id'].toString()).toSet().toList();
          }

          for (final roomId in roomIds) {
            final key = 'last_read_$roomId';
            if (!prefs.containsKey(key)) {
              await prefs.setString(key, lastReadTime.toIso8601String());
            }
          }
        }
      }
    } catch (e) {
      print('Error syncing last read from cloud: $e');
    }
  }
}
