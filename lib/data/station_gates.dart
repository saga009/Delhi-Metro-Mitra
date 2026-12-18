/// Entry / exit gates of metro stations.
///
/// Gate numbers, what each gate leads to, step-free access and open/closed
/// status come from DMRC's official station pages (delhimetrorail.com),
/// retrieved 2026-11-16. [GateInfo.side] (compass side of the station) comes
/// from OpenStreetMap `railway=subway_entrance` nodes (© OpenStreetMap
/// contributors, ODbL) where the gate number matches. Stations missing here
/// have no published gate list.
library;

/// Compass side of the station a gate opens onto.
enum GateSide { n, ne, e, se, s, sw, w, nw }

class GateInfo {
  /// Gate number as signed at the station, e.g. "1", "1A", "Subway", "All".
  final String number;

  /// Qualifier shown next to the number, e.g. "Pink Line" or "Exit only".
  final String? note;
  final String? noteHi;

  /// Areas, roads and landmarks the gate leads to (DMRC wording).
  final String? exitTo;
  final String? exitToHi;
  final GateSide? side;

  /// Step-free ("Divyang friendly") gate, per DMRC.
  final bool stepFree;

  /// False when DMRC lists the gate as closed.
  final bool open;

  const GateInfo(
    this.number, {
    this.note,
    this.noteHi,
    this.exitTo,
    this.exitToHi,
    this.side,
    this.stepFree = false,
    this.open = true,
  });
}

const Map<String, List<GateInfo>> stationGates = {
  'AIIMS': [
    GateInfo(
      '1',
      exitTo: 'AIIMSHospital, Kidwai Nagar',
      exitToHi: 'एम्स अस्पताल/किदवई नगर',
      side: GateSide.ne,
      stepFree: true,
    ),
    GateInfo(
      '2',
      exitTo: 'AIIMS Hospital, Ansari Nagar East, Yusuf Sarai',
      exitToHi: 'एम्स अस्पताल / अंसारी नगर पूर्व / यूसुफ सराय',
      side: GateSide.e,
      stepFree: true,
    ),
    GateInfo(
      '3',
      exitTo:
          'Ansari Nagar West, Post Office, Vardhman Mahavir Medical College & Safdarjung Hospital',
      exitToHi:
          'अंसारी नगर पश्चिम / डाकघर / वर्धमान महावीर मेडिकल कॉलेज और सफदरजंग अस्पताल',
      side: GateSide.w,
      stepFree: true,
    ),
    GateInfo(
      '4',
      exitTo:
          'Ring Road, Vardhman Mahavir Medical College & Safdarjung Hospital',
      exitToHi:
          'नौरोजी नगर / मोती बाग / रिंग रोड / वर्धमान महावीर मेडिकल कॉलेज और सफदरजंग अस्पताल / एम्स ट्रॉमा सेंटर',
      side: GateSide.n,
    ),
  ],
  'Adarsh Nagar': [
    GateInfo(
      '1',
      exitTo: 'Rajan Babu Road, Adarsh Nagar',
      exitToHi: 'राजन बाबू रोड, आदर्श नगर',
      side: GateSide.n,
    ),
    GateInfo(
      '2',
      exitTo: 'Moolchand Colony',
      exitToHi: 'मूलचंद कॉलोनी',
      side: GateSide.se,
      stepFree: true,
    ),
    GateInfo(
      '3',
      exitTo: 'Bharola Village',
      exitToHi: 'भरोला गाँव',
      side: GateSide.s,
    ),
    GateInfo(
      '4',
      exitTo: 'Sarai Pipal Thala',
      exitToHi: 'सराय पीपल थला',
      side: GateSide.nw,
      stepFree: true,
    ),
  ],
  'Akshardham': [
    GateInfo(
      '1',
      exitTo: 'East Aproach Road',
      exitToHi: 'ईस्ट अप्रोच रोड',
      stepFree: true,
    ),
    GateInfo(
      '2',
      exitTo: 'Parking Side',
      exitToHi: 'पार्किंग साइड',
      stepFree: true,
    ),
    GateInfo('3', exitTo: 'Foot Over Bridge', exitToHi: 'फुट ओवर ब्रिज'),
  ],
  'Anand Vihar ISBT': [
    GateInfo(
      '1',
      note: 'Pink Line',
      noteHi: 'पिंक लाइन',
      exitTo: 'Towards Anand Vihar ISBT',
      exitToHi: 'आनंद विहार आईएसबीटी की ओर',
      stepFree: true,
    ),
    GateInfo(
      '2',
      exitTo: 'In Front Of Anand Vihar ISBT',
      exitToHi: 'आनंद विहार आईएसबीटी के सामने',
      side: GateSide.sw,
    ),
    GateInfo(
      '3',
      exitTo: 'Between Anand Vihar ISBT and Railway station',
      exitToHi: 'आनंद विहार आई एस बी टी एवं रेलवे स्टेशन के मध्य',
      side: GateSide.nw,
      stepFree: true,
    ),
  ],
  'Arjan Garh': [
    GateInfo(
      '1',
      exitTo: 'Mehrauli Gurugram Road Aya- Nagar',
      exitToHi: 'महरौली गुरुग्राम रोड आया-नगरी',
      side: GateSide.s,
    ),
    GateInfo(
      '2',
      exitTo: 'Gurugram Mehrauli Road Indian Metrological Department',
      exitToHi: 'गुरुग्राम महरौली रोड भारतीय मौसम विज्ञान विभाग',
      side: GateSide.n,
      stepFree: true,
    ),
  ],
  'Arthala': [
    GateInfo(
      '1',
      exitTo: 'Parsvnath Exotica, Arthala Peer, Commercial Tax Office',
      exitToHi: 'पार्श्वनाथ एक्सोटिका, अर्थला पीर, वाणिज्यिक कर कार्यालय',
      stepFree: true,
    ),
    GateInfo(
      '2',
      exitTo: 'ITS College, Arthala Village',
      exitToHi: 'आई टी एस कॉलेज, अर्थला गांव',
      stepFree: true,
    ),
  ],
  'Ashok Park Main': [
    GateInfo(
      '1',
      exitTo: 'Manohar Park, Channamal Park, Ashoka Park Extension',
      exitToHi: 'मनोहर पार्क, छन्नामल पार्क, अशोका पार्क एक्सटैन्शन',
    ),
    GateInfo(
      '2',
      exitTo: 'SDM Office Rampura, Golden Park, Tri Nagar',
      exitToHi: 'एस. डी. एम. कार्यालय रामपुरा , गोल्डन पार्क, त्री नगर',
    ),
  ],
  'Ashram': [
    GateInfo(
      '1',
      exitTo: 'Harinagar Ashram, TVM and RCTM',
      exitToHi: 'हरिनगर आश्रम, टीवीएम और आरसीटीएम',
      side: GateSide.w,
    ),
    GateInfo(
      '2',
      exitTo: 'NAFED',
      exitToHi: 'नेफेड',
      side: GateSide.n,
      stepFree: true,
    ),
    GateInfo(
      '3',
      exitTo: 'Maharani Bagh',
      exitToHi: 'महारानी बाग',
      stepFree: true,
    ),
  ],
  'Azadpur': [
    GateInfo(
      '1',
      exitTo: 'MCD Flats',
      exitToHi: 'एमसीडी फ्लैट्स',
      stepFree: true,
    ),
    GateInfo(
      '2',
      exitTo: 'Azadpur Bus Terminal',
      exitToHi: 'आजादपुर बस टर्मिनल',
      side: GateSide.nw,
    ),
    GateInfo(
      '3',
      exitTo: 'Lal Bagh, GT Karnal Road',
      exitToHi: 'लाल बाग, जी.टी. करनाल रोड',
      side: GateSide.s,
      stepFree: true,
    ),
    GateInfo(
      '4',
      exitTo: 'Model Town 3',
      exitToHi: 'मॉडल टाउन 3',
      side: GateSide.se,
      stepFree: true,
    ),
  ],
  'Badarpur Border': [
    GateInfo(
      '1',
      exitTo: 'Faridabad Toll Plaza',
      exitToHi: 'फरीदाबाद टोल प्लाजा',
      stepFree: true,
    ),
    GateInfo(
      '2',
      exitTo: 'IIHM Badarpur, Mohan Cooperative',
      exitToHi: 'आईआईएचएम बदरपुर, मोहन सहकारी',
      stepFree: true,
    ),
  ],
  'Badkal Mor': [
    GateInfo(
      '1',
      exitTo: 'Mathura Road towards Ballabhgarh',
      exitToHi: 'मथुरा रोड बल्लभगढ़ की तरफ',
      stepFree: true,
    ),
    GateInfo(
      '2',
      exitTo: 'Mahindra Chlaris Apartment',
      exitToHi: 'महिंद्रा क्लेरिस अपार्टमेंट मथुरा रोड पर',
      stepFree: true,
    ),
    GateInfo(
      '3',
      exitTo: 'Mathura Road towards Delhi',
      exitToHi: 'मथुरा रोड दिल्ली की तरफ',
    ),
  ],
  'Bahadurgarh City': [
    GateInfo(
      '1',
      exitTo: 'Old Bus Stand',
      exitToHi: 'पुराना बस स्टैंड',
      stepFree: true,
    ),
    GateInfo(
      '2',
      exitTo: 'Parnala Road',
      exitToHi: 'परनाला रोड',
      stepFree: true,
    ),
  ],
  'Barakhamba Road': [
    GateInfo(
      '1',
      exitTo: 'Nirmal Tower',
      exitToHi: 'निर्मल टावर',
      side: GateSide.nw,
      stepFree: true,
    ),
    GateInfo(
      '2',
      exitTo: 'Kunchanjangha Building',
      exitToHi: 'कुंचनजंघा बिल्डिंग',
      side: GateSide.nw,
      stepFree: true,
    ),
    GateInfo(
      '3',
      exitTo: 'DCM/ HDFC Building',
      exitToHi: 'डीसीएम/एचडीएफसी बिल्डिंग',
      side: GateSide.e,
    ),
    GateInfo(
      '4',
      exitTo: 'Indra Prakash Building',
      exitToHi: 'इंद्र प्रकाश बिल्डिंग',
      side: GateSide.w,
    ),
    GateInfo(
      '5',
      exitTo: 'Narayan Manzil',
      exitToHi: 'नारायण मंजिल',
      side: GateSide.w,
    ),
    GateInfo(
      '6',
      exitTo: 'New Delhi House',
      exitToHi: 'नई दिल्ली हाउस',
      side: GateSide.nw,
    ),
  ],
  'Bata Chowk': [
    GateInfo(
      '1',
      exitTo: 'Eldeco Mall',
      exitToHi: 'एल्डेको मॉल',
      stepFree: true,
    ),
    GateInfo('2', exitTo: 'Silvercity Mall', exitToHi: 'सिल्वरसिटी मॉल'),
    GateInfo(
      '3',
      exitTo: 'Radisson Blue Hotel',
      exitToHi: 'रेडिसन ब्लू होटल',
      stepFree: true,
    ),
  ],
  'Bhikaji Cama Place': [
    GateInfo(
      '1',
      exitTo: 'Subway Towards GAIL India',
      exitToHi: 'गेल इंडिया की ओर सबवे',
      side: GateSide.w,
    ),
    GateInfo(
      '1',
      exitTo: 'Palika Bhawan',
      exitToHi: 'गेल इंडिया की ओर सबवे',
      side: GateSide.w,
      stepFree: true,
    ),
    GateInfo(
      '2',
      exitTo: 'DTC Sarojini Nagar Depot',
      exitToHi: 'डीटीसी सरोजिनी नगर डिपो',
      side: GateSide.e,
    ),
    GateInfo(
      '3',
      exitTo: 'EIL Office',
      exitToHi: 'ईआईएल कार्यालय',
      side: GateSide.se,
      stepFree: true,
    ),
  ],
  'Botanical Garden': [
    GateInfo(
      '1',
      exitTo: 'Captain Vijayat Thapar Marg',
      exitToHi: 'कैप्टन विजयत थापर मार्ग',
      stepFree: true,
    ),
    GateInfo(
      '2',
      exitTo: 'Capt. Vijyant thapar Marg',
      exitToHi: 'कैप्टन विजयंत थापर मार्गो',
      stepFree: true,
    ),
    GateInfo(
      '3',
      exitTo: 'Capt. Vijyant thapar Marg',
      exitToHi: 'कैप्टन विजयंत थापर मार्गो',
      stepFree: true,
    ),
    GateInfo(
      '4',
      exitTo: 'Multilevel parking',
      exitToHi: 'मल्टीलेवल पार्किंग',
      side: GateSide.nw,
      stepFree: true,
    ),
  ],
  'Brigadier Hoshiyar Singh': [
    GateInfo(
      '1',
      exitTo: 'Ch. Devilal Park',
      exitToHi: 'चौ. देवीलाल पार्क',
      stepFree: true,
    ),
    GateInfo(
      '2',
      exitTo: 'Iocl Petrol Pump',
      exitToHi: 'आईओसीएल पेट्रोल पंप',
      stepFree: true,
    ),
  ],
  'Central Secretariat': [
    GateInfo(
      '1',
      exitTo: 'Red Cross Building',
      exitToHi: 'रेड क्रॉस बिल्डिंग',
      side: GateSide.n,
    ),
    GateInfo(
      '2',
      exitTo: 'Krishi Bhawan',
      exitToHi: 'कृषि भवन',
      side: GateSide.ne,
    ),
    GateInfo(
      '3',
      exitTo: 'India Gate',
      exitToHi: 'इंडिया गेट',
      side: GateSide.s,
      stepFree: true,
    ),
    GateInfo(
      '4',
      exitTo: 'Rastrapati Bhawan',
      exitToHi: 'राष्ट्रपति भवन',
      side: GateSide.s,
    ),
    GateInfo(
      '5',
      exitTo: 'Rail Bhawan',
      exitToHi: 'रेल भवन',
      side: GateSide.nw,
      stepFree: true,
    ),
  ],
  'Chandni Chowk': [
    GateInfo(
      '1',
      exitTo: 'Town Hall, Hardayal Library',
      exitToHi: 'टाउन हॉल',
      side: GateSide.s,
    ),
    GateInfo(
      '2',
      exitTo: 'S P Mukherjee Road, Delhi Public Library',
      exitToHi: 'एसपी मुखर्जी मार्ग, दिल्ली पब्लिक लाइब्रेरी',
      side: GateSide.n,
      stepFree: true,
    ),
    GateInfo(
      '3',
      exitTo: 'Delhi Railway Station',
      exitToHi: 'दिल्ली रेलवे स्टेशन',
      side: GateSide.n,
    ),
    GateInfo(
      '5',
      exitTo: 'Chandni Chowk Market, Khari Baoli, Sadar Bazar',
      exitToHi: 'चाँदनी चौक, खारी बावली, सदर बाजार',
      side: GateSide.s,
    ),
  ],
  'Chawri Bazar': [
    GateInfo(
      '1',
      exitTo: 'Ajmeri Gate',
      exitToHi: 'अजमेरी गेट',
      side: GateSide.sw,
      stepFree: true,
    ),
    GateInfo(
      '3',
      exitTo: 'Hauz Qazi, Nai Sadak',
      exitToHi: 'हौज़ क़ाज़ी, नई सड़क:',
    ),
  ],
  'Chhattarpur': [
    GateInfo(
      '1',
      exitTo: 'Mg Road',
      exitToHi: 'एमजी रोड',
      side: GateSide.ne,
      stepFree: true,
    ),
    GateInfo(
      '2',
      exitTo: 'South West Delhi',
      exitToHi: 'दक्षिण पश्चिम दिल्ली',
      side: GateSide.w,
      open: false,
    ),
    GateInfo('3', exitTo: 'Mg Road', exitToHi: 'एमजी रोड', side: GateSide.sw),
  ],
  'Chirag Delhi': [
    GateInfo(
      '1',
      exitTo: 'Chirag Delhi Village',
      exitToHi: 'चिराग दिल्ली गांव',
      side: GateSide.nw,
    ),
    GateInfo(
      '2',
      exitTo: 'Rockland hotel',
      exitToHi: 'रॉकलैंड होटल',
      side: GateSide.n,
      stepFree: true,
    ),
    GateInfo(
      '3',
      exitTo: 'DDA flats Masjid Moth(Ph-1&2)',
      exitToHi: 'डीडीए फ्लैट्स मस्जिद मोठ (Ph-1 और 2)',
      side: GateSide.e,
      stepFree: true,
    ),
    GateInfo(
      '4',
      exitTo: 'Ambedkar nagar, Khanpur',
      exitToHi: 'अम्बेडकर नगर, खानपुर',
      side: GateSide.e,
    ),
    GateInfo(
      '5',
      exitTo: 'Chirag Delhi Village, Jahapanah city forest',
      exitToHi: 'चिराग दिल्ली गांव, जहांपनाह शहर का जंगल',
      side: GateSide.e,
      stepFree: true,
    ),
  ],
  'Civil Lines': [
    GateInfo(
      '1',
      exitTo: 'Sant Parmanand Hospital',
      exitToHi: 'संत परमानंद अस्पताल',
      side: GateSide.w,
    ),
    GateInfo(
      '2',
      exitTo: 'Yulu Bikes, IP College',
      exitToHi: 'युलु बाइक्स, आईपी कॉलेज',
      side: GateSide.n,
    ),
    GateInfo(
      '3',
      exitTo: 'Punjab National Bank',
      exitToHi: 'पंजाब नेशनल बैंक',
      stepFree: true,
    ),
  ],
  'Dabri Mor - Janakpuri South': [
    GateInfo(
      '1',
      exitTo: 'Towards Pankha Road, Outer Ring Road',
      exitToHi: 'पंखा रोड की ओर, आउटर रिंग रोड',
      side: GateSide.sw,
      stepFree: true,
    ),
    GateInfo(
      '2',
      exitTo: 'Towards Jankapuri C-2',
      exitToHi: 'जनकपुरी सी-2 की ओर',
      side: GateSide.n,
    ),
    GateInfo(
      '3',
      exitTo: 'Towards Pankha Road',
      exitToHi: 'पंखा रोड की ओर',
      side: GateSide.s,
      stepFree: true,
    ),
  ],
  'Dashrath Puri': [
    GateInfo(
      '1',
      exitTo: 'Nasirpur Village',
      exitToHi: 'नसीरपुर गांव',
      side: GateSide.ne,
      stepFree: true,
    ),
    GateInfo(
      '2',
      exitTo: 'Sulabh International',
      exitToHi: 'सुलभ इंटरनेशनल',
      side: GateSide.s,
    ),
    GateInfo(
      '3',
      exitTo: 'Vijay Enclave',
      exitToHi: 'विजय एन्क्लेव',
      stepFree: true,
    ),
  ],
  'Delhi Aerocity': [
    GateInfo(
      '1',
      exitTo: 'Mahipalpur Side',
      exitToHi: 'महिपालपुर साइड',
      stepFree: true,
    ),
    GateInfo(
      '2',
      exitTo: 'Aerocity Side',
      exitToHi: 'एरोसिटी साइड',
      stepFree: true,
    ),
  ],
  'Delhi Cantt': [
    GateInfo(
      '1',
      exitTo: 'Army Medical College',
      exitToHi: 'आर्मी मेडिकल कॉलेज',
      side: GateSide.sw,
      stepFree: true,
    ),
    GateInfo(
      '2',
      exitTo: 'Brar Square, Air Force Station, Naraina',
      exitToHi: 'बरार स्क्वायर, वायु सेना स्टेशन, नारायण',
      side: GateSide.ne,
      stepFree: true,
    ),
  ],
  'Delhi Gate': [
    GateInfo(
      '1',
      exitTo: 'Mulana Azad Medical College',
      exitToHi: 'मुलाना आजाद मेडिकल कॉलेज',
      side: GateSide.s,
    ),
    GateInfo(
      '2',
      exitTo: 'G.B.Pant Hospital',
      exitToHi: 'जीबीपंत अस्पताल',
      side: GateSide.nw,
      stepFree: true,
    ),
    GateInfo('3', exitTo: 'Daryaganj', exitToHi: 'दरियागंज', side: GateSide.nw),
    GateInfo(
      '4',
      exitTo: 'Ambedkar stadium',
      exitToHi: 'अम्बेडकर स्टेडियम',
      side: GateSide.se,
      stepFree: true,
    ),
    GateInfo(
      '5',
      exitTo: 'Arun Jaitley Stadium',
      exitToHi: 'अरुण जेटली स्टेडियम',
      side: GateSide.se,
      stepFree: true,
    ),
  ],
  'Dhansa Bus Stand': [
    GateInfo(
      '1',
      exitTo: 'Fire Station Side',
      exitToHi: 'फायर स्टेशन साइड',
      side: GateSide.w,
      stepFree: true,
    ),
    GateInfo(
      '2',
      exitTo: 'MCD Office',
      exitToHi: 'फायर स्टेशन साइड',
      side: GateSide.w,
      stepFree: true,
    ),
    GateInfo(
      '3',
      exitTo: 'Dhansa Bus Stop',
      exitToHi: 'फायर स्टेशन साइड',
      side: GateSide.s,
      stepFree: true,
    ),
  ],
  'Dhaula Kuan': [
    GateInfo(
      '1',
      exitTo: 'NH-8 Side',
      exitToHi: 'एनएच-8 साइड',
      side: GateSide.ne,
      stepFree: true,
    ),
    GateInfo('2', exitTo: 'Jheel Side', exitToHi: 'झेल साइड', stepFree: true),
  ],
  'Dilli Haat - INA': [
    GateInfo(
      '1',
      exitTo: 'Towards Dilli Haat',
      exitToHi: 'दिल्ली हाटी की ओर',
      side: GateSide.sw,
      stepFree: true,
    ),
    GateInfo(
      '2',
      exitTo: 'Towards INA Market',
      exitToHi: 'आईएनए बाजार की ओर',
      side: GateSide.se,
      stepFree: true,
    ),
    GateInfo(
      '3',
      exitTo: 'Towards West Kidwai Nagar',
      exitToHi: 'पश्चिम किदवई नगर की ओर',
      side: GateSide.n,
    ),
    GateInfo(
      '4',
      exitTo: 'Towards Laxmibai Nagar, Sanjay Lake',
      exitToHi: 'लक्ष्मीबाई नगर, संजय झील की ओर',
      side: GateSide.w,
      stepFree: true,
    ),
    GateInfo(
      '5',
      exitTo: 'Towards Dilli Haat',
      exitToHi: 'दिल्ली हाटी की ओर',
      side: GateSide.s,
      stepFree: true,
    ),
    GateInfo(
      '6',
      exitTo: 'Towards INA Market',
      exitToHi: 'आईएनए बाजार की ओर',
      side: GateSide.se,
    ),
  ],
  'Dilshad Garden': [
    GateInfo(
      '1',
      exitTo: 'Towards Parking',
      exitToHi: 'पार्किंग की ओर',
      stepFree: true,
    ),
    GateInfo(
      '2',
      exitTo: 'Towards Dilshad Colony',
      exitToHi: 'दिलशाद कॉलोनी की ओर',
    ),
  ],
  'Durgabai Deshmukh South Campus': [
    GateInfo(
      '1',
      exitTo: 'Sh. Venkateswar College, Satya Niketan',
      exitToHi: 'श्री वेंकटेश्वर कॉलेज, सत्य निकेतन',
      side: GateSide.nw,
      stepFree: true,
    ),
    GateInfo(
      '2',
      exitTo: 'Smriti vatika, San Martin park, Northern railway eco park',
      exitToHi: 'स्मृति वाटिका, सैन मार्टिन पार्क, उत्तरी रेलवे इको पार्क',
      side: GateSide.se,
      stepFree: true,
    ),
  ],
  'Dwarka': [
    GateInfo(
      '1',
      exitTo: 'CRPF Quarters, Kakrola Gaon',
      exitToHi: 'सीआरपीएफ क्वार्टर्स, ककरोला गाओं',
      stepFree: true,
    ),
    GateInfo(
      '2',
      exitTo: 'CRPF Quarters, Vipin Garden, Nand Vihar',
      exitToHi: 'सीआरपीएफ क्वार्टर्स, विपिन गार्डन, नंद विहार',
      stepFree: true,
    ),
    GateInfo(
      '3',
      exitTo: 'CRPF Quarters, Vipin Garden, Nand Vihar',
      exitToHi: 'सीआरपीएफ क्वार्टर्स, विपिन गार्डन, नंद विहार',
      stepFree: true,
    ),
    GateInfo(
      '4',
      exitTo: 'CRPF Quarters, Vipin Garden, Nand Vihar',
      exitToHi: 'सीआरपीएफ क्वार्टर्स, विपिन गार्डन, नंद विहार',
    ),
  ],
  'Dwarka Mor': [
    GateInfo(
      '1',
      exitTo: 'Rama Park Side',
      exitToHi: 'रामा पार्क साइड पार्क साइड',
      side: GateSide.n,
      stepFree: true,
    ),
    GateInfo(
      '2',
      exitTo: 'Sewak Park Side',
      exitToHi: 'सेवक पार्क साइड',
      side: GateSide.s,
    ),
  ],
  'Dwarka Sector 10': [
    GateInfo(
      '1',
      note: 'Entry',
      noteHi: 'प्रवेश',
      exitTo: 'Welcome Hotel, PNB Corporate Office',
      exitToHi: 'वेलकम होटल, पीएनबी कॉर्पोरेट ऑफिस',
      side: GateSide.w,
      stepFree: true,
    ),
    GateInfo(
      '2',
      note: 'Entry',
      noteHi: 'प्रवेश',
      exitTo: 'Dwarka Court',
      exitToHi: 'द्वारका कोर्ट',
      side: GateSide.nw,
      stepFree: true,
    ),
    GateInfo(
      '3',
      note: 'Exit',
      noteHi: 'निकास',
      exitTo: 'District court, Indira Gandhi Hospital',
      exitToHi: 'जिला न्यायालय, इंदिरा गांधी अस्पताल',
    ),
    GateInfo(
      '4',
      note: 'Exit',
      noteHi: 'निकास',
      exitTo: 'NB, Welcome Hotel, NHAI, NCTE',
      exitToHi: 'एनबी, वेलकम होटल, एनएचएआई, एनसीटीई',
    ),
  ],
  'Dwarka Sector 11': [
    GateInfo(
      '1',
      exitTo: 'Ambrahi Village',
      exitToHi: 'अंबराही गांव',
      side: GateSide.w,
      stepFree: true,
    ),
    GateInfo(
      '2',
      exitTo: 'St. Gregorious School',
      exitToHi: 'सेंट ग्रेगोरियस स्कूल',
      side: GateSide.nw,
      stepFree: true,
    ),
  ],
  'Dwarka Sector 12': [
    GateInfo(
      '1',
      exitTo: 'Service Road',
      exitToHi: 'सर्विस रोड',
      side: GateSide.w,
      stepFree: true,
    ),
    GateInfo(
      '2',
      exitTo: 'City Centre Mall',
      exitToHi: 'सिटी सेंटर मॉल',
      side: GateSide.nw,
      stepFree: true,
    ),
  ],
  'Dwarka Sector 13': [
    GateInfo(
      '1',
      exitTo: 'Abhinav Globel School',
      exitToHi: 'अभिनव ग्लोबल स्कूल',
      side: GateSide.nw,
      stepFree: true,
    ),
    GateInfo(
      '2',
      exitTo: 'Reliance Shopping Mall',
      exitToHi: 'रिलायंस शॉपिंग मॉल',
      side: GateSide.nw,
      stepFree: true,
    ),
  ],
  'Dwarka Sector 14': [
    GateInfo(
      '1',
      exitTo: 'National Law University, IP University',
      exitToHi: 'राष्ट्रीय कानून विश्वविद्यालय, आईपी विश्वविद्यालय',
      side: GateSide.nw,
      stepFree: true,
    ),
    GateInfo(
      '2',
      exitTo: 'Bharat Vihar',
      exitToHi: 'भारत विहार',
      side: GateSide.nw,
      stepFree: true,
    ),
  ],
  'Dwarka Sector 21': [
    GateInfo(
      '1',
      exitTo: 'Dwarka Sector 21 Pick & Drop Area',
      exitToHi: 'द्वारका सेक्टर 21 पिक एंड ड्रॉप एरिया',
      stepFree: true,
      open: false,
    ),
    GateInfo(
      '2',
      exitTo: 'Dwarka Sector 21 Pick & Drop Area',
      exitToHi: 'द्वारका सेक्टर 21 पिक एंड ड्रॉप एरिया',
      stepFree: true,
    ),
    GateInfo(
      '3',
      exitTo: 'Dwarka Sector 21 Pick & Drop Area',
      exitToHi: 'द्वारका सेक्टर 21 पिक एंड ड्रॉप एरिया',
      stepFree: true,
    ),
    GateInfo(
      '4',
      exitTo: 'Dwarka Sector 21 Pick & Drop Area',
      exitToHi: 'द्वारका सेक्टर 21 पिक एंड ड्रॉप एरिया',
      stepFree: true,
    ),
    GateInfo(
      '5',
      exitTo: 'Dwarka Sector 21 Pick & Drop Area',
      exitToHi: 'द्वारका सेक्टर 21 पिक एंड ड्रॉप एरिया',
      stepFree: true,
    ),
  ],
  'Dwarka Sector 8': [
    GateInfo(
      '1',
      exitTo:
          'Special Protection Group staff quarters, Dwarka Sec-21 Airport express line depot',
      exitToHi:
          'स्पेशल प्रोटेक्शन ग्रुप स्टाफ क्वार्टर, द्वारका सेक्टर-21 एयरपोर्ट एक्सप्रेस लाइन डिपो',
      side: GateSide.n,
      stepFree: true,
    ),
  ],
  'Dwarka Sector 9': [
    GateInfo(
      '1',
      exitTo: 'Sector - 23 Marble Market',
      exitToHi: 'सेक्टर - 23 मार्बल मार्केट',
      side: GateSide.nw,
      stepFree: true,
    ),
    GateInfo(
      '2',
      exitTo: 'Gas Agency',
      exitToHi: 'गैस एजेंसी',
      side: GateSide.n,
      stepFree: true,
    ),
  ],
  'ESI Hospital': [
    GateInfo(
      '1',
      exitTo:
          'Rajdhani college, Shivaji college, Basaidarapur, Rajouri garden, Tagore garden EXT., Director Gen. of Home guards',
      exitToHi:
          'राजधानी कॉलेज, शिवाजी कॉलेज, बसैदरापुर, राजौरी गार्डन, टैगोर गार्डन EXT।, होमगार्ड्स के डायरेक्टर जनरल',
      side: GateSide.s,
      stepFree: true,
    ),
    GateInfo(
      '2',
      exitTo:
          'ESI Hospital, ISCKON Punjabi Bagh, Sudarshan park, Bali nagar, ESI colony, Punjabi Bagh club',
      exitToHi:
          'ईएसआई अस्पताल, इस्कॉन पंजाबी बाग, सुदर्शन पार्क, बाली नगर, ईएसआई कॉलोनी, पंजाबी बाग क्लब',
      side: GateSide.ne,
    ),
  ],
  'East Azad Nagar': [
    GateInfo(
      '1',
      exitTo: 'East Azad Nagar',
      exitToHi: 'पूर्वी आजाद नगर',
      side: GateSide.nw,
      stepFree: true,
    ),
    GateInfo(
      '2',
      exitTo: 'Bhola Nath Nagar',
      exitToHi: 'भोला नाथ नगरी',
      side: GateSide.n,
      stepFree: true,
    ),
  ],
  'East Vinod Nagar - Mayur Vihar-II': [
    GateInfo(
      '1',
      exitTo: 'Pocket C, East Vinod Nagar',
      exitToHi: 'पॉकेट सी, पूर्व विनोद नगर',
      side: GateSide.s,
      stepFree: true,
    ),
    GateInfo(
      '2',
      exitTo: 'Sports Complex, East Vinod Nagar',
      exitToHi: 'खेल परिसर, पूर्व विनोद नगर',
      side: GateSide.nw,
      stepFree: true,
    ),
  ],
  'Escorts Mujesar': [
    GateInfo('1', exitTo: 'Main Mathura Road', exitToHi: 'मुख्य मथुरा रोड'),
    GateInfo(
      '2',
      exitTo: 'Main Mathura Road',
      exitToHi: 'मुख्य मथुरा रोड',
      stepFree: true,
    ),
    GateInfo(
      '3',
      exitTo: 'Motor Repair Market',
      exitToHi: 'मोटर रिपेयर मार्किट',
      stepFree: true,
    ),
  ],
  'GTB Nagar': [
    GateInfo(
      '1',
      exitTo: 'Outram Lines',
      exitToHi: 'आउट्रम लाइंस',
      side: GateSide.nw,
      stepFree: true,
    ),
    GateInfo(
      '2',
      exitTo: 'Batra Cinema',
      exitToHi: 'बत्रा सिनेमा',
      side: GateSide.e,
    ),
    GateInfo(
      '3',
      exitTo: 'Hudson Lane',
      exitToHi: 'हडसन लेन',
      side: GateSide.se,
    ),
    GateInfo(
      '4',
      exitTo: 'Kingsway Camp Chowk',
      exitToHi: 'किंग्सवे कैंप चौक',
      side: GateSide.w,
    ),
    GateInfo(
      '5',
      exitTo: 'New Police Line',
      exitToHi: 'नई पुलिस लाइन',
      side: GateSide.nw,
    ),
  ],
  'Ghevra': [
    GateInfo(
      '1',
      exitTo: 'Shri Vaishno Devi Mandir, Neelwal Gaon',
      exitToHi: 'श्री वैष्णो देवी मंदिर, नीलवाल गांव',
      stepFree: true,
    ),
    GateInfo(
      '2',
      exitTo: 'Ghevra Railway Station, Sawda Colony',
      exitToHi: 'घेवरा रेलवे स्टेशन, सावदा कॉलोनी',
      stepFree: true,
    ),
  ],
  'Ghitorni': [
    GateInfo(
      '1',
      exitTo: 'Gadaipur, DLF Farms',
      exitToHi: 'गदाईपुर, डीएलएफ फार्म्स',
      stepFree: true,
    ),
    GateInfo(
      '2',
      exitTo: 'Ghitorni Village',
      exitToHi: 'घिटोरनी गांव',
      side: GateSide.nw,
      stepFree: true,
    ),
  ],
  'Gokulpuri': [
    GateInfo(
      '1',
      exitTo: 'Ganga vihar, Gokulpuri village',
      exitToHi: 'गंगा विहार, गोकुलपुरी गांव',
      stepFree: true,
    ),
    GateInfo(
      '2',
      exitTo: 'Ambedkar College, Dayalpur police station',
      exitToHi: 'अंबेडकर कॉलेज, दयालपुर थाना।',
      side: GateSide.s,
      stepFree: true,
    ),
  ],
  'Golf Course': [
    GateInfo(
      '1',
      exitTo: 'Arun Vihar Sector 37',
      exitToHi: 'अरुण विहार सेक्टर 37',
      stepFree: true,
    ),
    GateInfo(
      '2',
      exitTo: 'Noida golf Course',
      exitToHi: 'नोएडा गोल्फ कोर्स',
      stepFree: true,
    ),
  ],
  'Govind Puri': [
    GateInfo(
      '1',
      exitTo:
          'B.D Chandiwala Hospital, G.B Pant Institute of Technology, Okhla Phase I, II & III, IIIT Delhi, NSIC Exibition Ground',
      exitToHi:
          'बी.डी चांदीवाला अस्पताल, जी.बी. पंत प्रौद्योगिकी संस्थान, ओखला चरण I, II और III, IIIT दिल्ली, एनएसआईसी प्रदर्शनी मैदान',
      stepFree: true,
    ),
    GateInfo(
      '2',
      exitTo:
          'Govindpuri & Alaknanda, CR Park, Kalkaji Mandir, Desh Bandhu College',
      exitToHi:
          'गोविंदपुरी और अलकनंदा, सीआर पार्क, कालकाजी मंदिर, देश बंधु कॉलेज।',
      stepFree: true,
    ),
  ],
  'Greater Kailash': [
    GateInfo(
      '1',
      exitTo: 'Masjid Moth, DDA Flats, BSES Office',
      exitToHi: 'मस्जिद मोठ, डीडीए फ्लैट्स, बीएसईएस कार्यालय',
      side: GateSide.sw,
    ),
    GateInfo(
      '2',
      exitTo: 'Pumposh Enclave, TCIL Building, Greater Kailash Enclave 1',
      exitToHi: 'पम्पोश एन्क्लेव, टीसीआईएल बिल्डिंग, ग्रेटर कैलाश एन्क्लेव 1',
      side: GateSide.e,
      stepFree: true,
    ),
    GateInfo(
      '3',
      exitTo: 'CR Park, Greater Kailash Enclave 2, Savitri Cinema Complex',
      exitToHi:
          'सीआर पार्क, ग्रेटर कैलाश एन्क्लेव 2, सावित्री सिनेमा कॉम्प्लेक्स',
      side: GateSide.e,
      stepFree: true,
    ),
  ],
  'Green Park': [
    GateInfo(
      '1',
      exitTo: 'Yusuf Sarai, Indian Oil Building',
      exitToHi: 'यूसुफ सराय, इंडियन ऑयल बिल्डिंग',
      side: GateSide.n,
    ),
    GateInfo(
      '2',
      exitTo:
          'Sirifort Auditorium, Nift, Hauz Khas Market, Gulmohar Enclave, Indian Oil Building',
      exitToHi:
          'सिरीफोर्ट ऑडिटोरियम, निफ्ट, हौज खास मार्केट, गुलमोहर एन्क्लेव, इंडियन ऑयल बिल्डिंग',
      stepFree: true,
    ),
    GateInfo(
      '3',
      exitTo:
          'Deer Park, Hauz Khas Village, Uphar Cinema, Gurudwara, Green Park Extension',
      exitToHi:
          'हिरण पार्क, हौज खास गांव, उपहार सिनेमा, गुरुद्वारा, ग्रीन पार्क एक्सटेंशन',
      side: GateSide.n,
      stepFree: true,
    ),
    GateInfo(
      '4',
      exitTo:
          'Safdarganj Enclave, Gurudwara, Arjun Nagar, Green Park Extension',
      exitToHi:
          'सफदरगंज एन्क्लेव, गुरुद्वारा, अर्जुन नगर, ग्रीन पार्क एक्सटेंशन',
      side: GateSide.n,
    ),
  ],
  'Guru Dronacharya': [
    GateInfo(
      '1',
      exitTo: 'Global Business Park',
      exitToHi: 'ग्लोबल बिजनेस पार्क',
      side: GateSide.s,
      stepFree: true,
    ),
    GateInfo(
      '2',
      exitTo: 'HP Petrol Pump',
      exitToHi: 'एचपी पेट्रोल पंप',
      side: GateSide.ne,
      stepFree: true,
    ),
  ],
  'Haiderpur Badli Mor': [
    GateInfo(
      '1',
      exitTo: 'Badli Village',
      exitToHi: 'बादली गाँव',
      side: GateSide.s,
    ),
    GateInfo(
      '2',
      exitTo: 'Max Hospital, Shalimar Bagh Delhi',
      exitToHi: 'मैक्स अस्पताल, शालीमार बाग',
      side: GateSide.e,
      stepFree: true,
    ),
    GateInfo(
      '3',
      exitTo: 'Max Hospital, Shalimar Bagh',
      exitToHi: 'मैक्स अस्पताल, शालीमार बाग',
    ),
  ],
  'Harkesh Nagar Okhla': [
    GateInfo(
      '1',
      exitTo: 'Shamshaan Ghat, IIIT Delhi',
      exitToHi: 'शमशान घाट, आईआईआईटी दिल्ली',
      side: GateSide.w,
      stepFree: true,
    ),
    GateInfo(
      '2',
      exitTo: 'Harkesh Nagar, Sanjay Colony, Okhla Phase 1, 2&3',
      exitToHi: 'हरकेश नगर, संजय कॉलोनी, ओखला चरण 1,2 और 3',
      side: GateSide.ne,
    ),
    GateInfo(
      '3',
      exitTo: 'Harkesh Nagar, Sanjay Colony, Okhla Phase 1, 2&3',
      exitToHi: 'हरकेश नगर, संजय कॉलोनी, ओखला चरण 1,2 और 3',
      side: GateSide.e,
      stepFree: true,
    ),
    GateInfo(
      '4',
      exitTo: 'Harkesh Nagar, Sanjay Colony, Okhla Phase 1, 2&3',
      exitToHi: 'हरकेश नगर, संजय कॉलोनी, ओखला चरण 1,2 और 3',
      side: GateSide.w,
    ),
  ],
  'Hauz Khas': [
    GateInfo(
      '1',
      exitTo: 'Outer Ring Road Towards Iit',
      exitToHi: 'आईआईटी की ओर बाहरी रिंग रोड',
      side: GateSide.sw,
      stepFree: true,
    ),
    GateInfo(
      '2',
      exitTo: 'Laxman Public School',
      exitToHi: 'लक्ष्मण पब्लिक स्कूल',
      side: GateSide.sw,
    ),
    GateInfo(
      '3',
      exitTo: 'Shri Krishna Chaitanya Mahaprabhu marg',
      exitToHi: 'श्री कृष्ण चैतन्य महाप्रभु मार्ग',
      side: GateSide.ne,
      stepFree: true,
    ),
    GateInfo(
      '4',
      exitTo: 'Kalu Sarai',
      exitToHi: 'कालू सराय',
      side: GateSide.w,
      stepFree: true,
    ),
  ],
  'Hindon River': [
    GateInfo(
      '1',
      exitTo: 'Hindon Vihar, Nandgram',
      exitToHi: 'हिंडन विहार, नंदग्राम',
      stepFree: true,
    ),
    GateInfo(
      '2',
      exitTo: 'Sai Upvan Temple, Hindon Ghat',
      exitToHi: 'साई उपवन मंदिर, हिंडन घाट',
      stepFree: true,
    ),
  ],
  'IFFCO Chowk': [
    GateInfo(
      '1',
      exitTo: 'Bus Stand Towards M.G. Road',
      exitToHi: 'एम.जी. की ओर बस स्टैंड सड़क',
      side: GateSide.e,
    ),
    GateInfo(
      '2',
      exitTo: 'Iffco Tower',
      exitToHi: 'इफको टावर',
      side: GateSide.s,
      stepFree: true,
    ),
    GateInfo(
      '3',
      exitTo: 'Umkal Hospital',
      exitToHi: 'उमकल अस्पताल',
      side: GateSide.se,
    ),
  ],
  'IGI Airport (T3)': [
    GateInfo(
      'All',
      exitTo:
          'At Airport there are multiple entries which connects Airport(T-3) to metro station',
      exitToHi:
          'हवाई अड्डे पर कई प्रविष्टियाँ हैं जो हवाई अड्डे (T-3) को मेट्रो स्टेशन से जोड़ती हैं।',
      stepFree: true,
    ),
  ],
  'IIT Delhi': [
    GateInfo(
      '1',
      exitTo: 'Rose Garden',
      exitToHi: 'गुलाब बाडी',
      side: GateSide.w,
    ),
    GateInfo(
      '2',
      exitTo: 'Sda Market',
      exitToHi: 'एसडीए बाजार',
      side: GateSide.se,
      stepFree: true,
    ),
    GateInfo(
      '3',
      exitTo: 'IIT Institute',
      exitToHi: 'आईआईटी संस्थान',
      side: GateSide.se,
      stepFree: true,
    ),
  ],
  'IP Extension': [
    GateInfo(
      '1',
      exitTo: 'Max Hospital',
      exitToHi: 'मैक्स अस्पताल',
      side: GateSide.s,
      stepFree: true,
    ),
    GateInfo(
      '2',
      exitTo: 'National Victor Public School',
      exitToHi: 'नेशनल विक्टर पब्लिक स्कूल',
      side: GateSide.n,
      stepFree: true,
    ),
  ],
  'ITO': [
    GateInfo(
      '1',
      exitTo: 'Andhara School, Gandhi Peace Foundation',
      exitToHi: 'आंध्रा स्कूल, गांधी शांति फाउंडेशन',
      side: GateSide.sw,
      stepFree: true,
    ),
    GateInfo(
      '2',
      exitTo: 'Mata Sundari College',
      exitToHi: 'माता सुंदरी कॉलेज',
      side: GateSide.sw,
    ),
    GateInfo(
      '3',
      exitTo: 'Ugc, Foreign Post Office',
      exitToHi: 'यूजीसी,विदेशी डाकघर',
      side: GateSide.n,
      stepFree: true,
    ),
    GateInfo(
      '4',
      exitTo: 'Passport Office',
      exitToHi: 'पासपोर्ट कार्यालय',
      side: GateSide.n,
    ),
    GateInfo(
      '5',
      exitTo: 'Police Head Quarter',
      exitToHi: 'पुलिस मुख्यालय',
      side: GateSide.se,
      stepFree: true,
    ),
    GateInfo(
      '6',
      exitTo: 'Cr Building',
      exitToHi: 'सीआर बिल्डिंग',
      side: GateSide.se,
      stepFree: true,
    ),
  ],
  'Inderlok': [
    GateInfo('1', exitTo: 'Aadhaar Centre', stepFree: true),
    GateInfo('2', exitTo: 'D.D.A Park Shastri Nagar'),
    GateInfo('3', exitTo: 'Aadhaar Centre'),
    GateInfo('4', exitTo: 'Cooler Market'),
    GateInfo('5', exitTo: 'Nirankari Bhawan', stepFree: true),
    GateInfo('6', exitTo: 'CISF Dog Training Area'),
  ],
  'Indraprastha': [
    GateInfo(
      '1',
      exitTo: 'Mahatma Gandhi Marg, Ip Estate',
      exitToHi: 'महात्मा गांधी मार्ग, आईपी एस्टेट',
      stepFree: true,
    ),
    GateInfo(
      '2',
      exitTo: 'Near DTC headquarters',
      exitToHi: 'डीटीसी मुख्यालय के निकट',
    ),
  ],
  'JLN Stadium': [
    GateInfo(
      '1',
      exitTo: 'Delhi Transco Office',
      exitToHi: 'दिल्ली ट्रांसको कार्यालय',
      side: GateSide.n,
      stepFree: true,
    ),
    GateInfo(
      '2',
      exitTo: 'CGO Complex',
      exitToHi: 'सीजीओ कॉम्प्लेक्स',
      side: GateSide.n,
    ),
    GateInfo(
      '3',
      exitTo: 'JLN Stadium Gate.no 02',
      exitToHi: 'जेएलएन स्टेडियम गेट नंबर 02',
    ),
    GateInfo(
      '4',
      exitTo: 'Lodhi road, NBCC',
      exitToHi: 'लोधी रोड, एनबीसीसी',
      side: GateSide.nw,
      stepFree: true,
    ),
    GateInfo(
      '5',
      exitTo: 'Dayal Singh College',
      exitToHi: 'दयाल सिंह कॉलेज',
      side: GateSide.n,
    ),
  ],
  'Jaffrabad': [
    GateInfo(
      '1',
      exitTo: 'Zeenat Mahal School, Jafrabad',
      exitToHi: 'जीनत महल स्कूल, जाफराबाद',
      stepFree: true,
    ),
    GateInfo(
      '2',
      exitTo: 'Janta Colony, BSES Office',
      exitToHi: 'जनता कॉलोनी, बीएसईएस कार्यालय',
      stepFree: true,
    ),
  ],
  'Jahangirpuri': [
    GateInfo(
      '1',
      exitTo: 'Jahangirpuri Ram Garh, DDA Flat & A Block',
      exitToHi: 'जहांगीरपुरी राम गढ़ , डीडीए फ्लैटऔर ए ब्लॉक',
      side: GateSide.n,
    ),
    GateInfo(
      '2',
      exitTo: 'Jahangirpuri Mahendra Park, DDA Flat & A Block',
      exitToHi: 'जहांगीरपुरी महेंद्र पार्क , डीडीए फ्लैटऔर ए ब्लॉक',
      side: GateSide.se,
      stepFree: true,
    ),
    GateInfo(
      '3',
      exitTo: 'Rajasthan Udyog Nagar',
      exitToHi: 'राजस्थान उद्योग नगर',
      side: GateSide.s,
    ),
    GateInfo(
      '4',
      exitTo: 'Jahangirpuri Industrial Area',
      exitToHi: 'जहांगीरपुरी औद्योगिक क्षेत्र',
      side: GateSide.nw,
      stepFree: true,
    ),
  ],
  'Jama Masjid': [
    GateInfo(
      '1',
      exitTo: 'Kasturba Hospital',
      exitToHi: 'कस्तूरबा अस्पताल',
      side: GateSide.s,
      stepFree: true,
    ),
    GateInfo(
      '2',
      exitTo: 'Jama Masjid',
      exitToHi: 'जामा मस्जिद',
      side: GateSide.nw,
    ),
    GateInfo(
      '3',
      exitTo: 'Lal Quila',
      exitToHi: 'लाल किला',
      side: GateSide.n,
      stepFree: true,
    ),
    GateInfo(
      '4',
      exitTo: 'Subhash Marg',
      exitToHi: 'सुभाष मार्ग',
      side: GateSide.ne,
      stepFree: true,
    ),
  ],
  'Jamia Millia Islamia': [
    GateInfo(
      '1',
      exitTo: 'Jamia Millia Islamia University',
      exitToHi: 'जामिया मिलिया इस्लामिया विश्वविद्यालय',
      stepFree: true,
    ),
    GateInfo('2', exitTo: 'Batla House', exitToHi: 'बाटला हाउस'),
    GateInfo(
      '3',
      exitTo: 'Tikona Park',
      exitToHi: 'तिकोना पार्क',
      stepFree: true,
    ),
  ],
  'Janakpuri East': [
    GateInfo(
      '1',
      exitTo: 'Mahaveer Nagar and Vikas Puri',
      exitToHi: 'महावीर नगर और विकास पुरी',
      stepFree: true,
    ),
    GateInfo(
      '2',
      exitTo: 'Amarleela Hospital and Bharti college',
      exitToHi: 'अमरलीला अस्पताल और भारती कॉलेज',
      stepFree: true,
    ),
    GateInfo(
      '3',
      exitTo: 'Village Nangli Jalib and Janakpuri B1, B2 Block',
      exitToHi: 'ग्राम नंगली जालिब एवं जनकपुरी बी1,बी2 ब्लॉक',
    ),
  ],
  'Janakpuri West': [
    GateInfo(
      '1',
      exitTo: 'Vikaspuri',
      exitToHi: 'विकासपुरी',
      side: GateSide.nw,
      stepFree: true,
    ),
    GateInfo(
      '2',
      exitTo: 'Shivaji Marg, Najafgarh Road',
      exitToHi: 'शिवाजी मार्ग, नजफगढ़ रोड',
      side: GateSide.w,
      stepFree: true,
    ),
    GateInfo(
      '3',
      exitTo: 'District Center, Auto Licencing office',
      exitToHi: 'जिला केंद्र, ऑटो लाइसेंसिंग कार्यालय',
      side: GateSide.se,
      stepFree: true,
    ),
  ],
  'Jangpura': [
    GateInfo(
      '1',
      exitTo: 'Electronic Niketan, Scope Complex, Soochna Bhawan',
      exitToHi: 'इलेक्ट्रॉनिक निकेतन, स्कोप कॉम्प्लेक्स, सूचना भवन',
      side: GateSide.n,
      stepFree: true,
    ),
    GateInfo(
      '2',
      exitTo:
          'Jangpura Extension, Bhogal, Nizamuddin Railway Station, Pant Nagar, Eros',
      exitToHi:
          'जंगपुरा एक्सटेंशन, भोगल, निजामुद्दीन रेलवे स्टेशन, पंत नगर, इरोस',
      side: GateSide.ne,
      stepFree: true,
    ),
    GateInfo(
      '3',
      exitTo: 'MTNL Building, JLN Stadium',
      exitToHi: 'एमटीएनएल बिल्डिंग, जेएलएन स्टेडियम',
      side: GateSide.nw,
    ),
  ],
  'Janpath': [
    GateInfo('1', exitTo: 'Western Court', exitToHi: 'पश्चिमी न्यायालय'),
    GateInfo(
      '2',
      exitTo: 'Janpath Market',
      exitToHi: 'जनपथ बाजार',
      side: GateSide.n,
      stepFree: true,
    ),
    GateInfo(
      '3',
      exitTo: 'Cottage Emporium, Kg Marg',
      exitToHi: 'कॉटेज एम्पोरियम, केजी मार्ग',
      side: GateSide.n,
      stepFree: true,
    ),
    GateInfo(
      '4',
      exitTo: 'Eastern Court',
      exitToHi: 'पूर्वी कोर्ट',
      side: GateSide.nw,
    ),
  ],
  'Jasola Apollo': [
    GateInfo(
      '1',
      exitTo:
          'Indraprasth Apollo Hospital, Jasola District Park, Netaji Subhash Sports Complex',
      exitToHi:
          'इंद्रप्रस्थ अपोलो हॉस्पिटल, जसोला जिला पार्क, नेताजी सुभाष खेल परिसर।',
      stepFree: true,
    ),
    GateInfo(
      '2',
      exitTo:
          'Container Corporation of India (CONCOR), Pacific Premium Outlets, Office of DCP South East District',
      exitToHi:
          'कंटेनर कॉरपोरेशन ऑफ इंडिया (CONCOR), पेसिफिक प्रीमियम आउटलेट्स, डीसीपी साउथ ईस्ट डिस्ट्रिक्ट का कार्यालय',
      stepFree: true,
    ),
  ],
  'Jasola Vihar Shaheen Bagh': [
    GateInfo(
      '1',
      exitTo:
          'Working Women\'s Hostel(YWCA), Good Samaritan School, HIG Flats, Sec-9A, Jasola Vihar(DDA), DDA Marriage Hall, Govt. Boys/Girls Senior Secondary School(Shaheen Bagh/ Jasola), Sanjeevni Hospital, Jasola Village, Shaheen Bagh Police station, Abdul Fazal Encl',
      exitToHi:
          'कामकाजी महिला छात्रावास (वाईडब्ल्यूसीए), गुड सेमेरिटन स्कूल, एचआईजी फ्लैट्स, सेक्टर-9ए, जसोला विहार (डीडीए), डीडीए मैरिज हॉल, सरकार। बॉयज/गर्ल्स सीनियर सेकेंडरी स्कूल (शाहीन बाग/जसोला), संजीवनी अस्पताल, जसोला गांव, शाहीन बाग पुलिस स्टेशन, अब्दुल फजल एन्क्',
      side: GateSide.nw,
    ),
    GateInfo(
      '2',
      exitTo: 'Shaheen Bagh Police station, Grave Yard, Okhla Vihar',
      exitToHi: 'शाहीन बाग पुलिस थाना, ग्रेव यार्ड, ओखला विहार',
      side: GateSide.n,
    ),
    GateInfo(
      '3',
      exitTo:
          'Choudhary Charan Singh Udyan, Delhi Rides, Sarita Vihar, Madanpur Khadar',
      exitToHi:
          'चौधरी चरण सिंह उद्यान, दिल्ली राइड्स, सरिता विहार, मदनपुर खादरी',
      side: GateSide.se,
    ),
    GateInfo(
      '4',
      exitTo:
          'DAV School, Living Style Mall, SFS Flats, Sector 7 & 8, Jasola Vihar DDA, Jasola Pocket 1 & 2',
      exitToHi:
          'डीएवी स्कूल, लिविंग स्टाइल मॉल, एसएफएस फ्लैट्स, सेक्टर 7 और 8, जसोला विहार डीडीए, जसोला पॉकेट 1 और 2',
      side: GateSide.s,
    ),
    GateInfo(
      '5',
      exitTo: 'FOB Shaheen Bagh, Allama Shibli Nomani Marg',
      exitToHi: 'एफओबी शाहीन बाग, अल्लामा शिबली नोमानी मार्ग',
      side: GateSide.se,
    ),
  ],
  'Jhandewalan': [
    GateInfo(
      '1',
      exitTo: 'Jhandewalan Devi Mandir',
      exitToHi: 'झंडेवालान देवी मंदिर',
      side: GateSide.nw,
    ),
    GateInfo(
      '1A',
      exitTo:
          'Jhandewalan Devi Mandir, Bhartiya Sanskritik Academy, Jhulelal Mandir',
      exitToHi: 'झंडेवालान देवी मंदिर, भारतीय संस्कृति अकादमी, झूलेलाल मंदिर',
    ),
    GateInfo(
      '2',
      exitTo: 'Videocon Tower',
      exitToHi: 'वीडियोकॉन टावर',
      side: GateSide.e,
      stepFree: true,
    ),
    GateInfo(
      '3',
      exitTo: 'Hanuman Mandir, Baba Lal Mandir',
      exitToHi: 'हनुमान मंदिर, बाबा लाल मंदिर',
      side: GateSide.w,
      stepFree: true,
    ),
    GateInfo(
      '4',
      exitTo: 'Meghdoot Bhawan',
      exitToHi: 'मेघदूत भवन',
      side: GateSide.se,
      stepFree: true,
    ),
  ],
  'Jhilmil': [
    GateInfo(
      '1',
      exitTo: 'Jhilmil Industrial Area',
      exitToHi: 'झिलमिल औद्योगिक क्षेत्र',
      stepFree: true,
    ),
    GateInfo(
      '2',
      exitTo: 'Towards GT Road',
      exitToHi: 'जीटी रोड की ओर',
      stepFree: true,
    ),
  ],
  'Johri Enclave': [
    GateInfo(
      '1',
      exitTo: 'Near Arora Restaurant on Loni Road',
      exitToHi: 'लोनी रोड पर अरोड़ा रेस्टोरेंट के पास',
      stepFree: true,
    ),
    GateInfo(
      '2',
      exitTo: 'Near Samrat TVS Show room on Loni Road',
      exitToHi: 'लोनी रोड पर सम्राट टीवीएस शो रूम के पास',
      stepFree: true,
    ),
  ],
  'Jor Bagh': [
    GateInfo(
      '1',
      exitTo:
          'Jor Bagh Road, Lodhi Colony, Safdarjung Fire Station, Karbala Lane',
      exitToHi: 'जोर बाग',
      side: GateSide.s,
      stepFree: true,
    ),
    GateInfo(
      '2',
      exitTo: 'Rajiv Gandhi Bhawan',
      exitToHi: 'राजीव गांधी भवन',
      side: GateSide.sw,
    ),
    GateInfo(
      '3',
      exitTo: 'AAI Office, Safdarjung Airport',
      exitToHi: 'एएआई कार्यालय',
      side: GateSide.s,
      stepFree: true,
    ),
  ],
  'Kailash Colony': [
    GateInfo(
      '1',
      exitTo: 'Café Coffee Day',
      exitToHi: 'कैफे कॉफी डे',
      stepFree: true,
    ),
    GateInfo(
      '2',
      exitTo: 'Lal Path Lab',
      exitToHi: 'लाल पथ लैब',
      stepFree: true,
    ),
  ],
  'Kalindi Kunj': [
    GateInfo(
      '1',
      exitTo: 'South-West side towards kalindi kunj mithapur road',
      exitToHi: 'कालिंदी कुंज मीठापुर रोड की ओर दक्षिण-पश्चिम की ओर',
    ),
  ],
  'Kalkaji Mandir': [
    GateInfo(
      '1',
      exitTo: 'Block 9, Kalkaji, New Delhi, Delhi-110019',
      exitToHi: 'ब्लॉक 9, कालकाजी, नई दिल्ली, दिल्ली-110019',
      side: GateSide.se,
      stepFree: true,
    ),
    GateInfo(
      '2',
      exitTo: 'Lotus Temple, Kalkaji Mandir',
      exitToHi: 'कमल मंदिर, कालकाजी मंदिर',
      side: GateSide.w,
      stepFree: true,
    ),
    GateInfo(
      '3',
      exitTo: 'MTNL Building',
      exitToHi: 'एमटीएनएल भवन',
      side: GateSide.w,
    ),
    GateInfo(
      '4',
      exitTo: 'Bhairav Mandir',
      exitToHi: 'भैरव मंदिर',
      side: GateSide.sw,
      stepFree: true,
    ),
  ],
  'Kanhaiya Nagar': [
    GateInfo(
      '1',
      exitTo: 'Towards Tota Ram Bazaar',
      exitToHi: 'तोता राम बाजार की ओर',
    ),
    GateInfo('2', exitTo: 'Towards Tri Nagar', exitToHi: 'त्रि नगरी की ओर'),
    GateInfo('3', exitTo: 'Towards JJ Colony', exitToHi: 'जे जे कॉलोनी की ओर'),
    GateInfo(
      '4',
      exitTo: 'Towards MDC Complex',
      exitToHi: 'एमडीसी कॉम्प्लेक्स की ओर',
      stepFree: true,
    ),
  ],
  'Karkarduma': [
    GateInfo(
      '1',
      exitTo: 'Karkardooma Village, Diamond Banquet Hall',
      exitToHi: 'कड़कड़डूमा गांव, डायमंड बैंक्वेट हॉल',
      stepFree: true,
    ),
    GateInfo(
      '2',
      exitTo: 'Shanti Mukund',
      exitToHi: 'शांति मुकुंद',
      stepFree: true,
    ),
    GateInfo(
      '3',
      note: 'Pink Line',
      noteHi: 'पिंक लाइन',
      exitTo: 'Towards Karkardooma Village',
      exitToHi: 'कड़कड़डूमा गांव की ओर',
      stepFree: true,
    ),
    GateInfo(
      '4',
      note: 'Pink Line',
      noteHi: 'पिंक लाइन',
      exitTo: 'Towards Karkardooma Village',
      exitToHi: 'कड़कड़डूमा गांव की ओर',
    ),
  ],
  'Karkarduma Court': [
    GateInfo(
      '1',
      exitTo: 'Garg hospital',
      exitToHi: 'गर्ग अस्पताल',
      stepFree: true,
    ),
    GateInfo(
      '2',
      exitTo: 'Towards Karkarduma Court',
      exitToHi: 'कड़कड़डूमा कोर्ट की ओर',
      stepFree: true,
    ),
  ],
  'Karol Bagh': [
    GateInfo(
      '1',
      exitTo: 'Ajmal Khan Road',
      exitToHi: 'अजमल खान रोड',
      stepFree: true,
    ),
    GateInfo('2', exitTo: 'Pusa Road', exitToHi: 'पूसा रोड'),
    GateInfo('3', exitTo: 'Pusa Road', exitToHi: 'पूसा रोड', stepFree: true),
    GateInfo('4', exitTo: 'Pusa Road', exitToHi: 'पूसा रोड'),
    GateInfo('5', exitTo: 'Pusa Road', exitToHi: 'पूसा रोड', side: GateSide.e),
    GateInfo('6', exitTo: 'Pusa Road', exitToHi: 'पूसा रोड', side: GateSide.se),
    GateInfo(
      '7',
      exitTo: 'Rajendra Nagar Block-C',
      exitToHi: 'राजेंद्र नगर ब्लॉक-सी',
      side: GateSide.s,
    ),
    GateInfo('8', exitTo: 'Pusa Road', exitToHi: 'पूसा रोड', side: GateSide.s),
  ],
  'Kashmere Gate': [
    GateInfo(
      '1',
      exitTo:
          'Intercity Smart Bus, Flix Bus, Laxmi Holidays, R S Yadav Smart Bus Pvt. Ltd., Raj Kalpana Travels Pvt. Ltd. and Nuego Travels',
      exitToHi: 'मोरी गेट की ओर',
      side: GateSide.s,
      stepFree: true,
    ),
    GateInfo(
      '3',
      exitTo: 'Lala Hardev Sahai Marg',
      exitToHi: 'लाला हरदेव सहाय मार्ग',
      side: GateSide.w,
    ),
    GateInfo(
      '4',
      exitTo: 'Lala Hardev Sahai Marg',
      exitToHi: 'लाला हरदेव सहाय मार्ग',
      side: GateSide.nw,
    ),
    GateInfo(
      '5',
      exitTo: 'Lala Hardev Sahai Marg',
      exitToHi: 'लाला हरदेव सहाय मार्ग',
      side: GateSide.n,
    ),
    GateInfo(
      '6',
      exitTo: 'Lala Hardev Sahai Marg',
      exitToHi: 'लाला हरदेव सहाय मार्ग',
      side: GateSide.n,
      stepFree: true,
    ),
    GateInfo(
      '7',
      exitTo: 'Maharana Pratap Inter State Bus Terminal, KASHMERE GATE',
      exitToHi: 'महारणा प्रताप अंतर्राज्यीय बस अड्डा , कश्मीरी गेट',
      side: GateSide.e,
      stepFree: true,
    ),
    GateInfo(
      '8',
      exitTo: 'Maharana Pratap Inter State Bus Terminal, KASHMERE GATE',
      exitToHi: 'महारणा प्रताप अंतर्राज्यीय बस अड्डा , कश्मीरी गेट',
      side: GateSide.e,
    ),
  ],
  'Kaushambi': [
    GateInfo(
      '1',
      exitTo: 'Towards Mohan Nagar Anand Vihar Road',
      exitToHi: 'मोहन नगर आनंद विहार रोड की ओर',
      stepFree: true,
    ),
    GateInfo(
      '2',
      exitTo: 'Towards Yashoda Hospital and wave cinema',
      exitToHi: 'यशोदा अस्पताल और वेव सिनेमा की ओर',
    ),
    GateInfo('3', exitTo: 'Passport office', exitToHi: 'पासपोर्ट कार्यालय'),
  ],
  'Keshav Puram': [
    GateInfo(
      '1',
      exitTo: 'Towards Dispensary, Chotu Ram Dharamshala',
      exitToHi: 'औषधालय की ओर, छोटू राम धर्मशाला',
    ),
    GateInfo(
      '2',
      exitTo: 'Towards Keshav Puram Residential Area',
      exitToHi: 'केशव पुरम आवासीय कॉलोनी की ओर',
    ),
    GateInfo('3', exitTo: 'Adjacent to parking', exitToHi: 'पार्किंग के पास'),
    GateInfo('4', exitTo: 'Towards Ashok Vihar', exitToHi: 'अशोक विहार की ओर'),
  ],
  'Khan Market': [
    GateInfo(
      '1',
      exitTo: 'R.S. Junior Modern School, Shahjahan Road',
      exitToHi: 'आरएस जूनियर मॉडर्न स्कूल, शाहजहां रोड',
      side: GateSide.nw,
    ),
    GateInfo(
      '2',
      exitTo: 'Pandara Road, Golf Link',
      exitToHi: 'पंडारा रोड, गोल्फ लिंक',
      side: GateSide.ne,
      stepFree: true,
    ),
    GateInfo('3', exitTo: 'The Ambassador Hotel', exitToHi: 'राजदूत होटल'),
    GateInfo(
      '4',
      exitTo: 'Lok Nayak Bhawan',
      exitToHi: 'लोक नायक भवन',
      side: GateSide.w,
      stepFree: true,
    ),
  ],
  'Kirti Nagar': [
    GateInfo(
      '1',
      exitTo: 'Furniture Market',
      exitToHi: 'फर्नीचर बाजार, मोमेंट्स मॉल',
      stepFree: true,
    ),
  ],
  'Kohat Enclave': [
    GateInfo(
      '1',
      exitTo: 'Maurya Enclave',
      exitToHi: 'मोरया एन्क्लेव',
      stepFree: true,
    ),
    GateInfo(
      '2',
      exitTo: 'Kohat Enclave',
      exitToHi: 'कोहट एन्क्लेव',
      stepFree: true,
    ),
    GateInfo('3', exitTo: 'Kapil Vihar', exitToHi: 'कपिल विहार'),
  ],
  'Krishna Nagar': [
    GateInfo(
      '1',
      exitTo: 'Krishna Nagar Market',
      exitToHi: 'कृष्णा नगर मार्केट',
      stepFree: true,
    ),
    GateInfo(
      '2',
      exitTo: 'Vishwas Nagar',
      exitToHi: 'विश्वास नगर',
      side: GateSide.n,
      stepFree: true,
    ),
  ],
  'Lajpat Nagar': [
    GateInfo(
      '1',
      exitTo: 'Parking side-Lajpat Nagar Market',
      exitToHi: 'पार्किंग साइड-लाजपत नगर मार्केट',
      side: GateSide.ne,
      stepFree: true,
    ),
    GateInfo(
      '2',
      exitTo: 'Lajpat Nagar Market',
      exitToHi: 'लाजपत नगर मार्केट',
      side: GateSide.se,
    ),
    GateInfo(
      '3',
      exitTo: 'Defence Colony',
      exitToHi: 'डिफेंस कॉलोनी',
      side: GateSide.w,
      stepFree: true,
    ),
    GateInfo(
      '5',
      note: 'Pink Line',
      noteHi: 'पिंक लाइन',
      exitTo: 'Block 1 Lajpat Nagar Iii',
      exitToHi: 'ब्लॉक 1 लाजपत नगर III',
      stepFree: true,
    ),
  ],
  'Lal Qila': [
    GateInfo(
      '1',
      exitTo: 'Netaji Subhash Marg, Gauri Shankar Mandir',
      exitToHi: 'नेताजी सुभाष मार्ग,गौरी शंकर मंदिर',
      side: GateSide.ne,
    ),
    GateInfo(
      '2',
      exitTo: 'Old Lajpat Rai Market',
      exitToHi: 'पुराना लाजपत राय बाजार',
      stepFree: true,
    ),
    GateInfo(
      '3',
      exitTo: 'Netaji Subhash Marg, Yamuna Bazar',
      exitToHi: 'नेताजी सुभाष मार्ग, यमुना बाजार',
      side: GateSide.n,
      stepFree: true,
    ),
    GateInfo('4', exitTo: 'Red Fort', exitToHi: 'लाल किला', side: GateSide.se),
  ],
  'Laxmi Nagar': [
    GateInfo(
      '1',
      exitTo: 'Near CGHS Dispensery',
      exitToHi: 'सीजीएचएस डिस्पेंसरी के पास',
      side: GateSide.w,
      stepFree: true,
    ),
    GateInfo(
      '2',
      exitTo: 'Near Ganesh Kachuari Red Light',
      exitToHi: 'गणेश कचौरी लाल बत्ती के पास',
      side: GateSide.sw,
      stepFree: true,
    ),
    GateInfo(
      '3',
      exitTo: 'Near Patel Hospital',
      exitToHi: 'पटेल अस्पताल के पास',
    ),
    GateInfo(
      '4',
      exitTo: 'Near Patel Hospital',
      exitToHi: 'पटेल अस्पताल के पास',
      side: GateSide.e,
    ),
    GateInfo(
      '5',
      exitTo: 'Near Indusind Bank ATM',
      exitToHi: 'इंडसइंड बैंक एटीएम के पास',
    ),
  ],
  'Lok Kalyan Marg': [
    GateInfo(
      '1',
      exitTo: 'Nagaland House',
      exitToHi: 'नागालैंड हाउस',
      side: GateSide.ne,
    ),
    GateInfo(
      '2',
      exitTo: 'Apj Abdul Kalam Road',
      exitToHi: 'एपीजे अब्दुल कलाम रोड',
      stepFree: true,
    ),
  ],
  'MG Road': [
    GateInfo(
      '1',
      exitTo: 'Dt City Centre Mall',
      exitToHi: 'डीटी सिटी सेंटर मॉल',
      side: GateSide.se,
      stepFree: true,
    ),
    GateInfo(
      '2',
      exitTo: 'Mgf Metropoliton Mall',
      exitToHi: 'एमजीएफ मेट्रोपोलिटन मॉल',
      side: GateSide.ne,
      stepFree: true,
    ),
  ],
  'Madipur': [
    GateInfo('1', exitTo: 'Madipur Village', exitToHi: 'मादीपुर गांव'),
    GateInfo(
      '2',
      exitTo: 'Railways Reservation Counter',
      exitToHi: 'रेलवे आरक्षण काउंटर',
      stepFree: true,
    ),
  ],
  'Maharaja Surajmal Stadium': [
    GateInfo('1', exitTo: 'Rail Neer Plant', exitToHi: 'रेल नीर प्लांट'),
    GateInfo(
      '2',
      exitTo: 'Maharaja Surajmal Stadium',
      exitToHi: 'महाराजा सूरजमल स्टेडियम',
      stepFree: true,
    ),
  ],
  'Majlis Park': [
    GateInfo(
      '1',
      exitTo: 'Entry From Arihant Marg',
      exitToHi: 'अरिहंत मार्ग से प्रवेश',
      stepFree: true,
    ),
    GateInfo(
      '2',
      exitTo: 'Exit Towards Arihant Marg',
      exitToHi: 'अरिहंत मार्ग की तरफ निकास',
      stepFree: true,
    ),
  ],
  'Major Mohit Sharma Rajendra Nagar': [
    GateInfo(
      '1',
      exitTo: 'Near Bikanervala',
      exitToHi: 'बीकानेरवाला के पास',
      stepFree: true,
    ),
    GateInfo(
      '2',
      exitTo: 'Near Durga Industrial Park',
      exitToHi: 'दुर्गा औद्योगिक पार्क के पास',
      stepFree: true,
    ),
  ],
  'Malviya Nagar': [
    GateInfo(
      '1',
      exitTo: 'Mvnr Ps, Geetanjali Enclave',
      exitToHi: 'एमवीएनआर पीएस, गीतांजलि एन्क्लेव',
      side: GateSide.nw,
      stepFree: true,
    ),
    GateInfo(
      '3',
      exitTo: 'Select City Walk Mall, Max Hospital, Saket Court',
      exitToHi: 'सिटी वॉक मॉल, मैक्स अस्पताल, साकेत कोर्ट चुनें',
      side: GateSide.se,
      stepFree: true,
    ),
    GateInfo(
      '4',
      exitTo: 'PVR Anupam Saket',
      exitToHi: 'पीवीआर अनुपम साकेत',
      side: GateSide.se,
    ),
  ],
  'Mandawali - West Vinod Nagar': [
    GateInfo(
      '1',
      exitTo: 'Delhi Jal Board',
      exitToHi: 'दिल्ली जल बोर्ड',
      side: GateSide.se,
      stepFree: true,
    ),
  ],
  'Mandi House': [
    GateInfo(
      '1',
      exitTo: 'Himachal Bhawan',
      exitToHi: 'हिमाचल भवन',
      side: GateSide.nw,
    ),
    GateInfo(
      '2',
      exitTo: 'Sikandara Road',
      exitToHi: 'सिकंदरा रोड',
      side: GateSide.ne,
      stepFree: true,
    ),
    GateInfo(
      '3',
      exitTo: 'National School Of Drama',
      exitToHi: 'नेशनल स्कूल ऑफ़ ड्रामा',
      side: GateSide.se,
      stepFree: true,
    ),
    GateInfo(
      '4',
      exitTo: 'National School Of Drama',
      exitToHi: 'नेशनल स्कूल ऑफ़ ड्रामा',
      side: GateSide.sw,
      stepFree: true,
    ),
  ],
  'Mansarovar Park': [
    GateInfo(
      '1',
      exitTo: 'Jhilmil Industrial Area',
      exitToHi: 'झिलमिल औद्योगिक क्षेत्र',
      stepFree: true,
    ),
    GateInfo(
      '2',
      exitTo: 'GT Road Flyover, Swami Dayanand Hospital, IHBAS, GTB Hospital',
      exitToHi:
          'जीटी रोड फ्लाईओवर, स्वामी दयानंद अस्पताल, आईएचबीएएस, जीटीबी अस्पताल',
      stepFree: true,
    ),
  ],
  'Maujpur - Babarpur': [
    GateInfo(
      '1',
      exitTo: 'Mujpur Chowk, Ghonda',
      exitToHi: 'मौजपुर चौक, घोंडा',
      stepFree: true,
    ),
    GateInfo(
      '2',
      exitTo: 'Vijay Park, Yamuna Vihar',
      exitToHi: 'विजय पार्क, यमुना विहार',
      stepFree: true,
    ),
    GateInfo(
      '3',
      exitTo: 'Kabir Nagar, Kardam Puri',
      exitToHi: 'कबीर नगर, कर्दम पुरी',
    ),
    GateInfo(
      '4',
      exitTo: 'Babarpur, Jyoti Colony, Durgapuri',
      exitToHi: 'बाबरपुर, ज्योति कॉलोनी, दुर्गापुरी',
      side: GateSide.sw,
    ),
    GateInfo(
      '5',
      exitTo: 'Babarpur, Durgapuri',
      exitToHi: 'बाबरपुर, दुर्गापुरी',
      stepFree: true,
    ),
  ],
  'Mayapuri': [
    GateInfo(
      '1',
      exitTo: 'Priyadarshni Park',
      exitToHi: 'प्रियदर्शनी पार्क',
      side: GateSide.nw,
      stepFree: true,
    ),
    GateInfo(
      '2',
      exitTo: 'DTC Mayapuri Depot',
      exitToHi: 'डीटीसी मायापुरी डिपो',
      side: GateSide.sw,
      stepFree: true,
    ),
  ],
  'Mayur Vihar Extension': [
    GateInfo(
      '1',
      exitTo: 'Service lane to Sahkarita Marg',
      exitToHi: 'सर्विस लेन से सहकारिता मार्ग',
    ),
    GateInfo(
      '2',
      exitTo: 'Club Avenue Road',
      exitToHi: 'क्लब एवेन्यू रोड',
      stepFree: true,
    ),
  ],
  'Mayur Vihar-I': [
    GateInfo(
      '1',
      exitTo: 'IFS Apartment',
      exitToHi: 'MVP1 आवासीय क्षेत्र',
      side: GateSide.n,
    ),
    GateInfo(
      '2',
      exitTo: 'Noida Link Road',
      exitToHi: 'नोएडा लिंक रोड',
      side: GateSide.se,
      stepFree: true,
    ),
    GateInfo(
      '3',
      note: 'Pink Line',
      noteHi: 'पिंक लाइन',
      exitTo: 'Mayur Vihar Phase 1 Infront Of Gate No 02',
      exitToHi: 'मयूर विहार फेज 1 गेट नंबर 02 के सामने',
      stepFree: true,
    ),
    GateInfo(
      '4',
      note: 'Pink Line',
      noteHi: 'पिंक लाइन',
      exitTo: 'Transport Authority',
      exitToHi: 'परिवहन प्राधिकरण',
      stepFree: true,
    ),
  ],
  'Mewala Maharajpur': [
    GateInfo(
      '1',
      exitTo: 'Havells chowk, Sec-30, Sec-31, Spring Field Colony',
      exitToHi: 'हैवेल्स चौक, सेक्टर-30, सेक-31, स्प्रिंग फील्ड कॉलोनी',
      stepFree: true,
    ),
    GateInfo(
      '2',
      exitTo: 'S.R.S. IT Park, Mitra',
      exitToHi: 'एसआरएस आईटी पार्क, मित्रा',
    ),
    GateInfo(
      '3',
      exitTo: 'Sec-43, 44, 45, Pooja Forge',
      exitToHi: 'सेक-43, 44, 45, पूजा फोर्ज',
      stepFree: true,
    ),
  ],
  'Millennium City Centre Gurugram': [
    GateInfo(
      '1',
      exitTo: 'Fortis Hospital',
      exitToHi: 'फोर्टिस अस्पताल',
      stepFree: true,
    ),
    GateInfo('2', exitTo: 'Fortis Hospital', exitToHi: 'फोर्टिस अस्पताल'),
    GateInfo(
      '3',
      exitTo: 'Unitech Buisiness Park',
      exitToHi: 'यूनिटेक बिजनेस पार्क',
      side: GateSide.sw,
      stepFree: true,
    ),
    GateInfo(
      '4',
      exitTo: 'Max Hospital',
      exitToHi: 'मैक्स अस्पताल',
      side: GateSide.ne,
      stepFree: true,
    ),
  ],
  'Model Town': [
    GateInfo(
      '1',
      exitTo: 'Alpana Cinema',
      exitToHi: 'अल्पना सिनेमा',
      side: GateSide.nw,
    ),
    GateInfo(
      '2',
      exitTo: 'Tagore Park',
      exitToHi: 'टैगोर पार्क',
      side: GateSide.ne,
    ),
    GateInfo('3', exitTo: 'Kirpal Bagh', exitToHi: 'कृपाल बाग'),
    GateInfo(
      '4',
      exitTo: 'Gujranwala Town',
      exitToHi: 'गुजरांवाला टाउन',
      side: GateSide.w,
      stepFree: true,
    ),
  ],
  'Mohan Estate': [
    GateInfo('1', exitTo: 'Haldiram', exitToHi: 'हल्दीराम', stepFree: true),
    GateInfo(
      '2',
      exitTo: 'DMRC Staff Qtr',
      exitToHi: 'डीएमआरसी स्टाफ क्वार्टर',
      stepFree: true,
    ),
  ],
  'Mohan Nagar': [
    GateInfo(
      '1',
      exitTo:
          'Narendra Mohan Hospital, World Square Mall, Inter-State Bus Stand',
      exitToHi:
          'नरेंद्र मोहन अस्पताल, वर्ल्ड स्क्वायर मॉल, अन्तर-रजिया बस स्टैंड',
      stepFree: true,
    ),
    GateInfo(
      '2',
      exitTo: 'ITS College, Mohan Nagar Bus Stand, Mohan Meakin',
      exitToHi: 'आई टी एस कॉलेज, मोहन नगर बस स्टैंड, मोहन मेकिन',
      stepFree: true,
    ),
  ],
  'Moolchand': [
    GateInfo(
      '1',
      exitTo: 'Moolchand Hospital, Andrews Ganj',
      exitToHi: 'मूलचंद अस्पताल, एंड्रयू गंज',
      stepFree: true,
    ),
  ],
  'Moti Bagh': [
    GateInfo(
      '1',
      exitTo: 'Sector 12 RK Puram',
      exitToHi: 'सेक्टर 12 आरके पुरम',
      side: GateSide.s,
      stepFree: true,
    ),
    GateInfo(
      '2',
      exitTo: 'Sector -3 Shanti Niketan, Charak Palika Hospital',
      exitToHi: 'सेक्टर -3 शांति निकेतन, चरक पालिका अस्पताल',
      side: GateSide.nw,
    ),
    GateInfo(
      'Subway',
      exitTo: 'Aradhna Enclave',
      exitToHi: 'आराधना एन्क्लेव',
      stepFree: true,
    ),
  ],
  'Moti Nagar': [
    GateInfo(
      '1',
      exitTo: 'Moti Nagar Market',
      exitToHi: 'मोती नगर मार्केट',
      stepFree: true,
    ),
    GateInfo('2', exitTo: 'Fun Cinema', exitToHi: 'फन सिनेमा', stepFree: true),
    GateInfo('3', exitTo: 'Kalra Hospital', exitToHi: 'कालरा हॉस्पिटल'),
    GateInfo('4', exitTo: 'Kirti Nagar', exitToHi: 'कीर्ति नगर'),
  ],
  'Mundka': [
    GateInfo('1', exitTo: 'Rohtak Road', exitToHi: 'रोहतक रोड'),
    GateInfo(
      '2',
      exitTo: 'Metro Parking',
      exitToHi: 'मेट्रो पार्किंग',
      stepFree: true,
    ),
  ],
  'Mundka Industrial Area': [
    GateInfo('1', exitTo: 'Bakkarwala', exitToHi: 'बक्करवाला', stepFree: true),
    GateInfo('2', exitTo: 'Bakkarwala', exitToHi: 'बक्करवाला', stepFree: true),
    GateInfo('3', exitTo: 'Mundka Depot', exitToHi: 'मुंडका डिपो'),
  ],
  'Munirka': [
    GateInfo(
      '1',
      exitTo: 'CPWD Colony, Vivekanand Marg',
      exitToHi: 'सीपीडब्ल्यूडी कॉलोनी, विवेकानंद मार्ग',
      side: GateSide.nw,
      stepFree: true,
    ),
    GateInfo(
      '2',
      exitTo: 'CPWD Colony, Jain Mandir',
      exitToHi: 'सीपीडब्ल्यूडी कॉलोनी, जैन मंदिर',
      side: GateSide.se,
    ),
    GateInfo(
      '3',
      exitTo:
          'Munirka Market, Capital Court, DDA Market, Vasant Vihar Police Station',
      exitToHi:
          'मुनिरका मार्केट, कैपिटल कोर्ट, डीडीए मार्केट, वसंत विहार पुलिस स्टेशन',
      side: GateSide.sw,
      stepFree: true,
    ),
    GateInfo(
      'Subway',
      exitTo:
          'Munirka Village, Munirka Market, Capital Court, DDA Market, Vasant Vihar Police Station, DTC Depot Vasant Vihar',
      exitToHi:
          'मुनिरका गांव, मुनिरका मार्केट, कैपिटल कोर्ट, डीडीए मार्केट, वसंत विहार पुलिस स्टेशन, डीटीसी डिपो वसंत विहार',
    ),
  ],
  'NHPC Chowk': [
    GateInfo('1', exitTo: 'Kia Motors', exitToHi: 'किआ मोटर्स'),
    GateInfo(
      '2',
      exitTo: 'Jiva Ayurveda',
      exitToHi: 'जीवा आयुर्वेद',
      stepFree: true,
    ),
    GateInfo(
      '3',
      exitTo: 'Motor 1 (Luxury Automotive Workshop)',
      exitToHi: 'मोटर 1 (लक्जरी ऑटोमोटिव वर्कशॉप)',
      stepFree: true,
    ),
  ],
  'Najafgarh': [
    GateInfo(
      '1',
      exitTo: 'Near OPD Primary Health Care',
      exitToHi: 'ओपीडी प्राथमिक स्वास्थ्य देखभाल के पास',
      side: GateSide.n,
    ),
    GateInfo(
      '2',
      exitTo: 'Govt Boys Sr. Sec School',
      exitToHi: 'गवर्नमेंट बॉयज़ सीनियर सेकेंडरी स्कूल',
      stepFree: true,
    ),
    GateInfo(
      '3',
      exitTo: 'Jyoti Memorial Hospital',
      exitToHi: 'ज्योति मेमोरियल अस्पताल',
      side: GateSide.e,
    ),
  ],
  'Nangli': [
    GateInfo(
      '1',
      exitTo: 'Arjun Park, Indira Park, Anand Vihar, Nangli Sakrawati',
      exitToHi: 'अर्जुन पार्क, इंदिरा पार्क, आनंद विहार, नंगली सकरावती',
      stepFree: true,
    ),
    GateInfo(
      '2',
      exitTo: 'Ranaji Enclave, Sainik Enclave',
      exitToHi: 'राणाजी एन्क्लेव, सैनिक एन्क्लेव',
      stepFree: true,
    ),
  ],
  'Nangloi': [
    GateInfo(
      '1',
      exitTo: 'Kirari Mor, Delhi Police Staff Quarter',
      exitToHi: 'किरारी मोड़, दिल्ली पुलिस स्टाफ क्वार्टर',
      stepFree: true,
    ),
    GateInfo(
      '2',
      exitTo:
          'Govt. Sarvodya Bal / Kanya Vidhalaya Nangloi, Govt Girls Sr. Sec School Nangloi',
      exitToHi:
          'राजकीय सर्वोदय बाल/ कन्या विद्यालय नांगलोई, राजकीय बालिका सीनियर सेकेंडरी स्कूल नांगलोई',
    ),
  ],
  'Nangloi Railway Station': [
    GateInfo(
      '1',
      exitTo: 'Blooming Dales School',
      exitToHi: 'ब्लूमिंग डेल्स स्कूल',
      stepFree: true,
    ),
    GateInfo(
      '2',
      exitTo:
          'Nangloi Railway Station Of Indian Railway, Govt. Boys Senior Secondary School',
      exitToHi:
          'भारतीय रेलवे का नांगलोई रेलवे स्टेशन, राजकीय बॉयज सीनियर सेकेंडरी स्कूल',
    ),
  ],
  'Naraina Vihar': [
    GateInfo(
      '1',
      exitTo: 'Road to Ring Road, DDA Market Complex',
      exitToHi: 'रोड टू रिंग रोड, डीडीए मार्केट कॉम्प्लेक्स',
      side: GateSide.nw,
    ),
    GateInfo(
      '2',
      exitTo: 'Naraina Village',
      exitToHi: 'नारायणा गांव',
      side: GateSide.s,
      stepFree: true,
    ),
  ],
  'Nawada': [
    GateInfo('1', exitTo: 'Shyam Park', exitToHi: 'श्याम पार्क'),
    GateInfo('2', exitTo: 'Nawada Gaon', exitToHi: 'नवादा गांव'),
    GateInfo('3', exitTo: 'Kiran Garden', exitToHi: 'किरण गार्डन'),
    GateInfo('4', exitTo: 'Matiyala Gaon', exitToHi: 'मटियाला गांव'),
    GateInfo('5', exitTo: 'Matiyala Gaon', exitToHi: 'मटियाला गांव'),
  ],
  'Neelam Chowk Ajronda': [
    GateInfo(
      '1',
      exitTo: 'Lakhani Armaan, Neelam Chowk, Ajraonda, Mathura Road',
      exitToHi: 'लखनी अरमान, नीलम चौक अजरौंदा, मथुरा रोड',
    ),
    GateInfo(
      '2',
      exitTo: 'LG04, Crown Plaza Mall, Azad Colony',
      exitToHi: 'LG04, क्राउन प्लाजा मॉल, आजाद कॉलोनी',
    ),
    GateInfo(
      '3',
      exitTo: '18/1 Mathura Road (Opposite Neelam Chowk Ajronda)',
      exitToHi: '18/1 मथुरा रोड (नीलम चौक अजरौंदा के सामने)',
      stepFree: true,
    ),
  ],
  'Nehru Enclave': [
    GateInfo(
      '1',
      exitTo:
          'Chirag Enclave, pamposh Enclave, Eros Intercontinental, Devika Tower, Fortis C-DAC Hospital',
      exitToHi:
          'चिराग एन्क्लेव, पंपोश एन्क्लेव, इरोस इंटरकांटिनेंटल, देविका टॉवर, फोर्टिस सी-डैक अस्पताल',
      side: GateSide.w,
      stepFree: true,
    ),
    GateInfo(
      '2',
      exitTo:
          'Paras Cinema, Nehru Place Market, Modi Tower, International Trade Tower, Paharpur Business Centre',
      exitToHi:
          'पारस सिनेमा, नेहरू प्लेस मार्केट, मोदी टॉवर, इंटरनेशनल ट्रेड टॉवर, पहाड़पुर बिजनेस सेंटर',
      side: GateSide.ne,
      stepFree: true,
    ),
    GateInfo(
      '3',
      exitTo:
          'Kalkaji Extention, JIMS Kalkaji, Bhairav Mandir, Kalkaji Police Station',
      exitToHi:
          'कालकाजी एक्सटेंशन, जिम्स कालकाजी, भैरव मंदिर, कालकाजी पुलिस स्टेशन',
      side: GateSide.sw,
      stepFree: true,
    ),
    GateInfo(
      '4',
      exitTo:
          'Kalkaji, Veer Savarkar Govt. Sarvodaya Kanya Vidyalaya, CR Park, Deshbandhu College, Ramanujan College, Apollo Cradle Royale Hospital',
      exitToHi:
          'कालकाजी, वीर सावरकर सरकार। सर्वोदय कन्या विद्यालय, सीआर पार्क, देशबंधु कॉलेज, रामानुजन कॉलेज, अपोलो क्रैडल रोयाल अस्पताल',
      side: GateSide.sw,
    ),
    GateInfo(
      '5',
      exitTo:
          'Kalkaji, Veer Savarkar Govt. Sarvodaya Kanya Vidyalaya, CR Park, Deshbandhu College, Ramanujan College, Apollo Cradle Royale Hospital',
      exitToHi:
          'कालकाजी, वीर सावरकर सरकार। सर्वोदय कन्या विद्यालय, सीआर पार्क, देशबंधु कॉलेज, रामानुजन कॉलेज, अपोलो क्रैडल रोयाल अस्पताल',
      side: GateSide.n,
      stepFree: true,
    ),
  ],
  'Nehru Place': [
    GateInfo(
      '2',
      exitTo: 'Nehru Place Market, Eros Corporate Tower',
      exitToHi: 'नेहरू प्लेस मार्केट, इरोज कॉर्पोरेट टावर',
      stepFree: true,
    ),
  ],
  'Netaji Subhash Place': [
    GateInfo(
      '1',
      exitTo: 'Towards LOTS entry',
      exitToHi: 'लॉट एंट्री की ओर',
      stepFree: true,
    ),
    GateInfo(
      '1',
      note: 'Pink Line',
      noteHi: 'पिंक लाइन',
      exitTo: 'Towards Punjab Kesari, Ring Road',
      exitToHi: 'पंजाब केसरी, रिंग रोड की ओर',
      stepFree: true,
    ),
    GateInfo(
      '2',
      exitTo: 'Towards Service Road',
      exitToHi: 'सर्विस रोड की ओर',
      side: GateSide.s,
    ),
    GateInfo(
      '2',
      note: 'Pink Line',
      noteHi: 'पिंक लाइन',
      exitTo: 'D-Mall',
      exitToHi: 'सर्विस रोड की ओर',
      stepFree: true,
    ),
    GateInfo(
      '3',
      exitTo: 'Towards LOTS entry',
      exitToHi: 'लॉट एंट्री की ओर',
      open: false,
    ),
  ],
  'New Ashok Nagar': [
    GateInfo(
      '1',
      exitTo: 'East End Appartment, Chilla Gaon, Nagarjun Appartment',
      exitToHi: 'ईस्ट एंड अपार्टमेंट, चिल्ला गांव, नागार्जुन अपार्टमेंट',
    ),
  ],
  'New Delhi': [
    GateInfo(
      '1',
      exitTo: 'New Delhi Railway Station',
      exitToHi: 'नई दिल्ली रेलवे स्टेशन',
      side: GateSide.sw,
    ),
    GateInfo(
      '2',
      exitTo: 'New Delhi Railway Station',
      exitToHi: 'नई दिल्ली रेलवे स्टेशन',
      side: GateSide.w,
    ),
    GateInfo(
      '3',
      exitTo: 'Kamla Market',
      exitToHi: 'कमला मार्केट',
      side: GateSide.ne,
      stepFree: true,
    ),
    GateInfo(
      '4',
      exitTo: 'Airport line, Civic center',
      exitToHi: 'एयरपोर्ट लाइन, सिविक सेंटर',
      side: GateSide.e,
    ),
    GateInfo(
      '5',
      note: 'Airport Express',
      noteHi: 'एयरपोर्ट एक्सप्रेस',
      exitTo: 'New Delhi Railway Station Road',
      exitToHi: 'नई दिल्ली रेलवे स्टेशन रोड',
      stepFree: true,
    ),
    GateInfo(
      '6',
      note: 'Airport Express',
      noteHi: 'एयरपोर्ट एक्सप्रेस',
      exitTo: 'Pathway connecting to New Delhi Railway Station',
      exitToHi: 'नई दिल्ली रेलवे स्टेशन को जोड़ने वाला मार्ग',
      stepFree: true,
    ),
    GateInfo(
      '7',
      note: 'Airport Express',
      noteHi: 'एयरपोर्ट एक्सप्रेस',
      exitTo: 'Bhavbhuti Marg',
      exitToHi: 'भवभूति मार्ग',
      stepFree: true,
    ),
  ],
  'Nirman Vihar': [
    GateInfo(
      '1',
      exitTo: 'V3S Mall',
      exitToHi: 'V3S मॉल',
      side: GateSide.n,
      stepFree: true,
    ),
    GateInfo(
      '2',
      exitTo: 'Towards Mandawli',
      exitToHi: 'V3S मॉल',
      side: GateSide.sw,
    ),
    GateInfo(
      '3',
      exitTo: 'Nirman Vihar Colony Gate',
      exitToHi: 'निर्माण विहार कॉलोनी गेट',
    ),
    GateInfo(
      '4',
      exitTo: 'Nirman Vihar Colony Gate',
      exitToHi: 'निर्माण विहार कॉलोनी गेट',
    ),
    GateInfo('5', exitTo: 'V3S Mall', exitToHi: 'V3S मॉल', side: GateSide.n),
  ],
  'Noida City Centre': [
    GateInfo(
      '1',
      exitTo: 'DMRC parking side',
      exitToHi: 'डीएमआरसी पार्किंग साइड',
      stepFree: true,
    ),
    GateInfo(
      '2',
      exitTo: 'Sector 39.41, 50 & 51',
      exitToHi: 'सेक्टर 39.41,50 और 51',
      side: GateSide.e,
      stepFree: true,
    ),
    GateInfo('3', exitTo: 'Logix mall side', exitToHi: 'लॉजिक्स मॉल साइड'),
    GateInfo(
      '4',
      exitTo: 'Sector 39, 41, 50 & 51',
      exitToHi: 'सेक्टर 39, 41, 50 और 51',
    ),
  ],
  'Noida Electronic City': [
    GateInfo(
      '1',
      exitTo: 'Near DMRC Parking',
      exitToHi: 'डीएमआरसी पार्किंग के पास',
      side: GateSide.sw,
      stepFree: true,
    ),
    GateInfo(
      '2',
      exitTo:
          'Sect-63, H-Block Noida, SBI, PNB, HDFC Bank, Haldiram restaurant, Ginjer Hotel, Domino\'s',
      exitToHi:
          'सेक्टर-63, एच-ब्लॉक नोएडा, एसबीआई, पीएनबी, एचडीएफसी बैंक, हल्दीराम रेस्टोरेंट, गिंजर होटल, डोमिनोज',
      stepFree: true,
    ),
    GateInfo(
      '3',
      exitTo:
          'Highway Tower, I-Thumb Tower, Graphics Tower, Gol Chakkar sect-62',
      exitToHi:
          'हाईवे टॉवर, आई-थंब टॉवर, ग्राफिक्स टॉवर, गोल चक्कर संप्रदाय-62',
      side: GateSide.sw,
    ),
  ],
  'Noida Sector 15': [
    GateInfo('1', exitTo: 'Indian Oil Office', exitToHi: 'भारतीय तेल कार्यालय'),
    GateInfo(
      '2',
      exitTo: 'Traffic Police Authority',
      exitToHi: 'यातायात पुलिस प्राधिकरण',
      stepFree: true,
    ),
    GateInfo('3', exitTo: 'Noida Sec-2/4/6', exitToHi: 'नोएडा सेक्टर-2/4/6'),
    GateInfo(
      '4',
      exitTo: 'Nya Bans, Noida Sec-14/15',
      exitToHi: 'न्याय प्रतिबंध, नोएडा सेक्टर-14/15',
    ),
  ],
  'Noida Sector 16': [
    GateInfo(
      '1',
      exitTo: 'Rajnigandha Factory',
      exitToHi: 'रजनीगंधा फैक्टरी',
      stepFree: true,
    ),
    GateInfo(
      '2',
      exitTo: 'World Trade Tower',
      exitToHi: 'वर्ल्ड ट्रेड टॉवर',
      stepFree: true,
    ),
    GateInfo('3', exitTo: 'HCL Technology', exitToHi: 'एचसीएल टेक्नोलॉजी'),
    GateInfo(
      '4',
      exitTo: 'Bluedart Express Ltd, Noida Post Office, Mcdonald\'S',
      exitToHi: 'ब्लूडार्ट एक्सप्रेस एलटीडी, नोएडा डाकघर, मैकडॉनल्ड्स',
    ),
  ],
  'Noida Sector 18': [
    GateInfo(
      '1',
      exitTo: 'Atta Market',
      exitToHi: 'आटा बाजार',
      side: GateSide.e,
      stepFree: true,
    ),
    GateInfo(
      '2',
      exitTo: 'GIP, DLF Mall',
      exitToHi: 'जीआईपी, डीएलएफ मॉल',
      side: GateSide.s,
      stepFree: true,
    ),
  ],
  'Noida Sector 34': [
    GateInfo(
      '1',
      exitTo: 'Sector 34 Side',
      exitToHi: 'सेक्टर 34 की ओर',
      stepFree: true,
    ),
    GateInfo(
      '2',
      exitTo: 'Sector 50, 51 Side',
      exitToHi: 'सेक्टर 50, 51 की ओर',
      side: GateSide.s,
      stepFree: true,
    ),
  ],
  'Noida Sector 52': [
    GateInfo(
      '1',
      exitTo: '52 Avenue Mall',
      exitToHi: '52 एवेन्यू मॉल',
      stepFree: true,
    ),
    GateInfo(
      '2',
      exitTo: 'Noida Sector 51',
      exitToHi: 'नोएडा सेक्टर 51',
      stepFree: true,
    ),
    GateInfo(
      '3',
      exitTo: 'Hosiyaar Pur, VDS Market, Sector 52',
      exitToHi: 'होसियार पुर, वीडीएस मार्केट, सेक्टर 52',
      stepFree: true,
    ),
  ],
  'Noida Sector 59': [
    GateInfo('1', exitTo: 'U-flex', exitToHi: 'यूफ्लेक्स', stepFree: true),
    GateInfo(
      '2',
      exitTo: 'Mamura Village',
      exitToHi: 'ममुरा गांव',
      stepFree: true,
    ),
  ],
  'Noida Sector 61': [
    GateInfo(
      '1',
      exitTo: 'Park View Apartment',
      exitToHi: 'पार्क व्यू अपार्टमेंट',
      stepFree: true,
    ),
    GateInfo(
      '2',
      exitTo: 'Towards Sec 71 Thana',
      exitToHi: 'धारा ७१ थाना की ओर',
      stepFree: true,
    ),
  ],
  'Noida Sector 62': [
    GateInfo(
      '1',
      exitTo: 'Towards Fortis Hospital',
      exitToHi: 'फोर्टिस अस्पताल की ओर',
      side: GateSide.n,
      stepFree: true,
    ),
    GateInfo(
      '2',
      exitTo: 'Towards Noida Sec-63',
      exitToHi: 'नोएडा सेक्टर-63 की ओर',
      side: GateSide.e,
      stepFree: true,
    ),
  ],
  'Okhla Bird Sanctuary': [
    GateInfo(
      '1',
      exitTo: 'Okhla Bird Sanctuary',
      exitToHi: 'ओखला पक्षी अभ्यारण्य',
      stepFree: true,
    ),
    GateInfo('2', exitTo: 'Supertech Supernova', exitToHi: 'सुपरटेक सुपरनोवा'),
    GateInfo(
      '3',
      exitTo: 'Mahamaya Flyover',
      exitToHi: 'महामाया फ्लाईओवर',
      stepFree: true,
    ),
  ],
  'Okhla NSIC': [
    GateInfo(
      '1',
      exitTo:
          'NSIC, Okhla Phase-3, Okhla Railway Station, Shambhu Dayal Bagh, Captain Gaur Marg',
      exitToHi:
          'एनएसआईसी, ओखला फेज-3, ओखला रेलवे स्टेशन, शंभू दयाल बाग, कैप्टन गौर मार्ग',
    ),
    GateInfo(
      '2',
      exitTo: 'NSIC Exhibition Complex, Lotus Temple, Kalkaji Mandir',
      exitToHi: 'एनएसआईसी प्रदर्शनी परिसर, लोटस टेम्पल, कालकाजी मंदिर',
      side: GateSide.s,
      stepFree: true,
    ),
    GateInfo(
      '3',
      exitTo:
          'NSIC, Okhla Phase-3, Okhla Railway Station, Shambhu Dayal Bagh, Captain Gaur Marg',
      exitToHi:
          'एनएसआईसी, ओखला फेज-3, ओखला रेलवे स्टेशन, शंभू दयाल बाग, कैप्टन गौर मार्ग',
    ),
  ],
  'Okhla Vihar': [
    GateInfo(
      '1',
      exitTo: 'Jamia Nagar Police station, Okhla Head',
      exitToHi: 'जामिया नगर थाना, ओखला हेड',
      stepFree: true,
    ),
    GateInfo(
      '2',
      exitTo: 'Okhla Head, Canal Colony',
      exitToHi: 'ओखला हेड, कैनाल कॉलोनी',
      stepFree: true,
    ),
    GateInfo(
      '3',
      exitTo: 'Abul Fazal Enclave, Hari Kothi Road',
      exitToHi: 'अबुल फजल एन्क्लेव, हरि कोठी रोड',
    ),
  ],
  'Old Faridabad': [
    GateInfo(
      '1',
      exitTo: 'Sec 16 Faridabad',
      exitToHi: 'सेक्टर 16 फरीदाबाद',
      side: GateSide.n,
      stepFree: true,
    ),
    GateInfo(
      '2',
      exitTo: 'Main Mathura Road',
      exitToHi: 'मुख्य मथुरा रोड',
      side: GateSide.s,
    ),
    GateInfo('3', exitTo: 'EF3 Mall', exitToHi: 'EF3 मॉल', stepFree: true),
  ],
  'Palam': [
    GateInfo(
      '1',
      exitTo: 'Manglapuri Bus Terminal',
      exitToHi: 'मंगलापुरी बस टर्मिनल',
      side: GateSide.n,
    ),
    GateInfo(
      '2',
      exitTo: 'Palam Colony',
      exitToHi: 'पालम कॉलोनी',
      side: GateSide.se,
      stepFree: true,
    ),
    GateInfo(
      '3',
      exitTo: 'Palam Village',
      exitToHi: 'पालम गांव',
      side: GateSide.s,
      stepFree: true,
    ),
  ],
  'Panchsheel Park': [
    GateInfo(
      '1',
      exitTo: 'Panchsheel Park S-block, Savitri Nagar',
      exitToHi: 'पंचशील पार्क एस-ब्लॉक, सावित्री नगर',
      side: GateSide.w,
      stepFree: true,
    ),
    GateInfo(
      '2',
      exitTo: 'Panchsheel Enclave, Max Hospital',
      exitToHi: 'पंचशील एन्क्लेव, मैक्स हॉस्पिटल',
      side: GateSide.n,
      stepFree: true,
    ),
    GateInfo(
      '3',
      exitTo: 'Soami Nagar (south)',
      exitToHi: 'स्वामी नगर (दक्षिण)',
      side: GateSide.e,
    ),
  ],
  'Pandit Shree Ram Sharma': [
    GateInfo(
      '1',
      exitTo: 'MIE Part B',
      exitToHi: 'एम.आई.ई (भाग बी)',
      stepFree: true,
    ),
    GateInfo(
      '2',
      exitTo: 'MIE Part A',
      exitToHi: 'एम.आई.ई (भाग ए)',
      stepFree: true,
    ),
  ],
  'Paschim Vihar East': [
    GateInfo(
      '1',
      exitTo: 'Bharti Vidyapeeth College',
      exitToHi: 'भारती विद्यापीठ कॉलेज',
      stepFree: true,
    ),
    GateInfo('2', exitTo: 'Ordnance Depot', exitToHi: 'आयुध भंडार'),
  ],
  'Paschim Vihar West': [
    GateInfo(
      '1',
      exitTo: 'Shanti Kunj Apartment',
      exitToHi: 'शांति कुंज अपार्टमेंट',
      stepFree: true,
    ),
    GateInfo('2', exitTo: 'PWD Office', exitToHi: 'पीडब्ल्यूडी कार्यालय'),
  ],
  'Patel Chowk': [
    GateInfo(
      '1',
      exitTo: 'Jeevan Tara Building',
      exitToHi: 'जीवन तारा बिल्डिंग',
      stepFree: true,
    ),
    GateInfo(
      '2',
      exitTo: 'Jantar Mantar, State Bank of India',
      exitToHi: 'जंतर मंतर, स्टेट बैंक ऑफ इंडिया',
      stepFree: true,
    ),
    GateInfo(
      '3',
      exitTo: 'Dak Bhawan, Sanchar Bhawan, NITI Bhawan',
      exitToHi: 'डाक भवन, संचार भवन, नीति भवन',
      side: GateSide.sw,
    ),
  ],
  'Patel Nagar': [
    GateInfo('1', exitTo: 'IDFC First Bank', exitToHi: 'आईडीएफसी फर्स्ट बैंक'),
    GateInfo(
      '2',
      exitTo: 'Shivaji Marg, Najafgarh Road',
      exitToHi: 'शिवाजी मार्ग, नजफगढ़ रोड',
      stepFree: true,
    ),
    GateInfo('3', exitTo: 'Domino\'s', exitToHi: 'डोमिनोज'),
    GateInfo(
      '4',
      exitTo: 'Shivaji Marg, Najafgarh Road',
      exitToHi: 'शिवाजी मार्ग, नजफगढ़ रोड',
    ),
    GateInfo(
      '5',
      exitTo: 'Near Parking',
      exitToHi: 'पार्किंग के पास',
      stepFree: true,
    ),
    GateInfo(
      '6',
      exitTo: 'Kailash Nursing Home',
      exitToHi: 'कैलाश नर्सिंग होम',
    ),
  ],
  'Peeragarhi': [
    GateInfo(
      '1',
      exitTo: 'Ekta Enclave',
      exitToHi: 'एकता एन्क्लेव',
      stepFree: true,
    ),
    GateInfo(
      '2',
      exitTo: 'Udyog Nagar Industrial Area',
      exitToHi: 'उद्योग नगर औद्योगिक क्षेत्र',
    ),
  ],
  'Pitampura': [
    GateInfo(
      '1',
      exitTo: 'Rohini Sector 8',
      exitToHi: 'मधुबन अपार्टमेंट की ओर',
      side: GateSide.w,
    ),
    GateInfo(
      '2',
      note: 'Under Construction',
      noteHi: 'निर्माणाधीन',
      exitTo: 'Rohini Court',
      exitToHi: 'शिवा मार्किट की ओर, रामा मार्किट की ओर',
    ),
    GateInfo(
      '3',
      exitTo: 'South Pitampura, Vishakha Enclave',
      exitToHi: 'दक्षिण पीतमपुरा',
      side: GateSide.e,
    ),
    GateInfo('4', exitTo: 'Rohini Court', exitToHi: 'रोहिणी कोर्ट'),
  ],
  'Pratap Nagar': [
    GateInfo(
      '1',
      exitTo: 'Towards Kishanganj Railway Station',
      exitToHi: 'किशनगंज रेलवे स्टेशन की ओर',
    ),
    GateInfo(
      '2',
      exitTo: 'Towards Sabzi Mandi Railway Station',
      exitToHi: 'सब्जी मंडी रेलवे स्टेशन की ओर',
      stepFree: true,
    ),
  ],
  'Preet Vihar': [
    GateInfo(
      '1',
      exitTo: 'Towards Sharp Sight Centre',
      exitToHi: 'टुवर्ड्स शार्प साईट सेंटर',
      side: GateSide.w,
    ),
    GateInfo(
      '2',
      exitTo: 'Towards Centre For Sight',
      exitToHi: 'टुवर्डस सेंटर फॉर साईट',
      side: GateSide.sw,
      stepFree: true,
    ),
    GateInfo(
      '3',
      exitTo: 'Towards SBI Bank',
      exitToHi: 'एसबीआई बैंक की ओर',
      side: GateSide.n,
    ),
    GateInfo('4', exitTo: 'Towards PNB Bank', exitToHi: 'पीएनबी बैंक की ओर'),
  ],
  'Pulbangash': [
    GateInfo(
      '1',
      exitTo: 'Towards Roshanara Road',
      exitToHi: 'रोशनआरा रोड की ओर',
      stepFree: true,
    ),
  ],
  'Punjabi Bagh': [
    GateInfo(
      '1',
      exitTo: 'Punjabi Bagh Railway Colony, Jaidev Park, Bhagwan Das Nagar',
      exitToHi: 'पंजाबी बाग रेलवे कॉलोनी, जयदेव पार्क, भगवान दास नगर',
      stepFree: true,
    ),
    GateInfo(
      '2',
      exitTo: 'Punjabi Bagh Transport Nagar, Post Office, Power House',
      exitToHi: 'पंजाबी बाग ट्रांसपोर्ट नगर, पोस्ट ऑफिस, पावर हाउस',
      stepFree: true,
    ),
  ],
  'Punjabi Bagh West': [
    GateInfo(
      '1',
      exitTo:
          'Punjabi bagh Club, Traffic training park, Jaidev Park, Karampura, Iskon Punjabi Bagh, Gurudwara Tikana Sahib',
      exitToHi:
          'पंजाबी बाग क्लब, ट्रैफिक ट्रेनिंग पार्क, जयदेव पार्क, करमपुरा, इस्कॉन पंजाबी बाग, गुरुद्वारा टिकाना साहिब',
      side: GateSide.s,
    ),
    GateInfo(
      '2',
      exitTo:
          'Rohtak Road, Punjabi bagh chauk, Maharaja agarsen Hospital, Shi Hans Satsang bhawan',
      exitToHi:
          'रोहतक रोड, पंजाबी बाग चौक, महाराजा अग्रसेन अस्पताल, शि हंस सत्संग भवन',
      side: GateSide.n,
      stepFree: true,
    ),
  ],
  'Qutab Minar': [
    GateInfo(
      '1',
      exitTo: 'Anuvart Marg',
      exitToHi: 'अनुवर्त मार्ग',
      stepFree: true,
    ),
    GateInfo(
      '2',
      exitTo: 'Anuvart Marg',
      exitToHi: 'अनुवर्त मार्ग',
      stepFree: true,
    ),
  ],
  'RK Ashram Marg': [
    GateInfo(
      '2',
      exitTo: 'Rama Krishan Mission, New Delhi Railway Station, Paharganj',
      exitToHi: 'राम कृष्ण मिशन, नई दिल्ली रेलवे स्टेशन, पहाड़गंज',
      side: GateSide.n,
    ),
    GateInfo(
      '3',
      exitTo: 'Goal Market',
      exitToHi: 'गोयल बाजार',
      side: GateSide.ne,
    ),
    GateInfo(
      '4',
      exitTo: 'Lady Harding Hospital',
      exitToHi: 'लेडी हार्डिंग हॉस्पिटल',
      side: GateSide.sw,
    ),
    GateInfo('5', exitTo: 'Parking', exitToHi: 'पार्किंग', side: GateSide.s),
  ],
  'RK Puram': [
    GateInfo(
      '1',
      exitTo: 'Entry/exit For R .k.puram Sec. 3, & R K Khanna Tennis Statdium',
      exitToHi:
          'आर.के.पुरम सेक के लिए प्रवेश/निकास। 3, और आरके खन्ना टेनिस स्टेडियम',
      side: GateSide.nw,
      stepFree: true,
    ),
    GateInfo(
      '2',
      exitTo: 'Entry/exit For R .k.puram Sec. 3, & R K Khanna Tennis Statdium',
      exitToHi:
          'आर.के.पुरम सेक के लिए प्रवेश/निकास। 3, और आरके खन्ना टेनिस स्टेडियम',
      side: GateSide.nw,
      stepFree: true,
    ),
    GateInfo(
      '3',
      exitTo: 'Entry/exit For DDA Sports Complex Ground',
      exitToHi: 'डीडीए खेल परिसर के लिए प्रवेश/निकास',
      stepFree: true,
    ),
    GateInfo(
      '4',
      exitTo: 'Entry/exit For Rose Garden & IIT',
      exitToHi: 'रोज गार्डन और आईआईटी के लिए प्रवेश/निकास',
      side: GateSide.se,
    ),
    GateInfo(
      '5',
      exitTo:
          'Entry/exit For IIT Hostel, Ber Sarai, Central Soil & Material Research Station, Institute Of Secritariat Training And Management',
      exitToHi:
          'आईआईटी छात्रावास, बेर सराय, केंद्रीय मृदा एवं सामग्री अनुसंधान केंद्र, सचिवालय प्रशिक्षण एवं प्रबंधन संस्थान के लिए प्रवेश/निकास',
      side: GateSide.se,
      stepFree: true,
    ),
  ],
  'Raj Bagh': [
    GateInfo(
      '1',
      exitTo: 'Shalimar Garden, East India Udyog Limited',
      exitToHi: 'शालीमार गार्डन, ईस्ट इंडिया उद्योग लिमिटेड',
      stepFree: true,
    ),
    GateInfo(
      '2',
      exitTo: 'Pipe Market',
      exitToHi: 'पाइप बाजार',
      stepFree: true,
    ),
  ],
  'Raja Nahar Singh (Ballabhgarh)': [
    GateInfo(
      '1',
      exitTo: 'Ballabgarh Bus Stand',
      exitToHi: 'बल्लभगढ़ बस स्टैंड',
      stepFree: true,
    ),
    GateInfo(
      '2',
      exitTo: 'Govt. Hospital',
      exitToHi: 'सरकार अस्पताल',
      stepFree: true,
    ),
    GateInfo('3', exitTo: 'Railway Station', exitToHi: 'रेलवे स्टेशन'),
  ],
  'Rajdhani Park': [
    GateInfo(
      '1',
      exitTo: 'Timber Market',
      exitToHi: 'लकड़ी बाजार',
      stepFree: true,
    ),
    GateInfo(
      '2',
      exitTo: 'Mafinga Exam Centre',
      exitToHi: 'माफिंगा परीक्षा केंद्र',
    ),
    GateInfo(
      '3',
      exitTo: 'MG Global Exam Centre',
      exitToHi: 'एमजी ग्लोबल परीक्षा केंद्र',
    ),
  ],
  'Rajendra Place': [
    GateInfo('1', exitTo: 'Rajendra Bhawan', exitToHi: 'राजेंद्र भवन'),
    GateInfo('2', exitTo: 'BLK Hospital', exitToHi: 'बीएलके अस्पताल'),
    GateInfo(
      '3',
      exitTo: 'Old Rajender Nagar',
      exitToHi: 'पुराना राजेंद्र नगर',
    ),
    GateInfo(
      '4',
      exitTo: 'Krishi Kunj',
      exitToHi: 'कृषि कुन्जी',
      side: GateSide.sw,
    ),
  ],
  'Rajiv Chowk': [
    GateInfo(
      '1',
      exitTo: 'Radial Road-3, Panchkuian Road, B Block, Minto Road',
      exitToHi: 'रेडियल रोड-3/पंचकुइयां रोड, बी-ब्लॉक, मिंटो रोड',
      side: GateSide.nw,
      stepFree: true,
    ),
    GateInfo(
      '2',
      exitTo: 'PVR Plaza',
      exitToHi: 'बी ब्लॉक, पीवीआर प्लाजा',
      side: GateSide.n,
      stepFree: true,
    ),
    GateInfo(
      '3',
      exitTo: 'D Block, Carnival Cinema(Odean)',
      exitToHi: 'डी ब्लॉक, कार्निवाल सिनेमा (ओडियन)',
      side: GateSide.ne,
    ),
    GateInfo(
      '4',
      exitTo: 'E Block, Barakhamba Road, Kasturba Gandhi Road',
      exitToHi: 'ई ब्लॉक, बाराखम्बा रोड, कस्तूरबा गांधी मार्ग',
      side: GateSide.w,
    ),
    GateInfo(
      '5',
      exitTo: 'Radial Road-1, Janpath Road, F Block',
      exitToHi: 'रेडियल रोड-1, जनपथ रोड, एफ ब्लॉक',
      side: GateSide.se,
    ),
    GateInfo(
      '6',
      exitTo: 'Radial Road-1, Janpath Road, Palika Bazar',
      exitToHi: 'रेडियल रोड-1, जनपथ रोड, पालिका बाजार',
      side: GateSide.s,
    ),
    GateInfo(
      '7',
      exitTo: 'Radial Road -2, Baba Kharak Singh Marg, A Block',
      exitToHi: 'रेडियल रोड -2 , बाबा खड़क सिंह मार्ग, ए ब्लॉक',
      side: GateSide.w,
      stepFree: true,
    ),
    GateInfo(
      '8',
      exitTo: 'Radial Road-3, Panchkuian Road, A Block',
      exitToHi: 'रेडियल रोड-3, पंचकुइयां रोड, ए ब्लॉक',
      side: GateSide.w,
      stepFree: true,
    ),
  ],
  'Rajouri Garden': [
    GateInfo(
      '1',
      exitTo: 'Rajouri Garden',
      exitToHi: 'राजौरी गार्डन',
      stepFree: true,
    ),
    GateInfo(
      '1',
      note: 'Pink Line',
      noteHi: 'पिंक लाइन',
      exitTo: 'Ring Road',
      exitToHi: 'राजौरी गार्डन',
      stepFree: true,
    ),
    GateInfo(
      '2',
      exitTo: 'Rajouri Garden',
      exitToHi: 'राजौरी गार्डन',
      stepFree: true,
    ),
    GateInfo(
      '2',
      note: 'Pink Line',
      noteHi: 'पिंक लाइन',
      exitTo: 'Dc Office',
      exitToHi: 'राजौरी गार्डन',
    ),
    GateInfo('3', exitTo: 'Towards Parking', exitToHi: 'पार्किंग की ओर'),
    GateInfo('4', exitTo: 'Tdi Mall', exitToHi: 'टीडीआई मॉल'),
    GateInfo(
      '5',
      exitTo: 'Nazafgarh Road',
      exitToHi: 'नजफगढ़ रोड',
      side: GateSide.s,
    ),
    GateInfo('6', exitTo: 'Nazafgarh Road', exitToHi: 'नजफगढ़ रोड'),
    GateInfo('7', exitTo: 'Nazafgarh Road', exitToHi: 'नजफगढ़ रोड'),
    GateInfo(
      '8',
      exitTo: 'Janta Market, Rajouri',
      exitToHi: 'जनता मार्केट, राजौरी',
    ),
  ],
  'Ramesh Nagar': [
    GateInfo('1', exitTo: 'Bali Nagar', exitToHi: 'बाली नगर', stepFree: true),
    GateInfo(
      '2',
      exitTo: 'Basai Darapur',
      exitToHi: 'बसई धारापुर',
      stepFree: true,
    ),
    GateInfo('3', exitTo: 'Raja Garden', exitToHi: 'राजा गार्डन'),
    GateInfo('4', exitTo: 'Namdhari Colony', exitToHi: 'नामधारी कॉलोनी'),
    GateInfo('5', exitTo: 'Ramesh Nagar', exitToHi: 'रमेश नगर'),
  ],
  'Rithala': [
    GateInfo(
      '1',
      exitTo: 'Towards SEC-5 ROHINI',
      exitToHi: 'सेक्टर-5 रोहिणी की ओर',
      side: GateSide.se,
    ),
    GateInfo(
      '2',
      exitTo: 'Towards SEC-24 ROHINI',
      exitToHi: 'सेक्टर-24 रोहिणी की ओर',
    ),
    GateInfo(
      '3',
      exitTo: 'Towards SEC-11 ROHINI',
      exitToHi: 'सेक्टर-11 रोहिणी की ओर',
      side: GateSide.e,
      stepFree: true,
    ),
  ],
  'Rohini East': [
    GateInfo(
      '1',
      exitTo: 'Sec.7 & 8 Rohini',
      exitToHi: 'सेक्टर 7 और 8 रोहिणी',
      side: GateSide.s,
    ),
    GateInfo(
      '2',
      exitTo: 'Sec.7 & 8 Rohini',
      exitToHi: 'सेक्टर 7 और 8 रोहिणी',
      side: GateSide.s,
    ),
    GateInfo(
      '3',
      exitTo: 'Sec.9, Rohini Court, Fire Station',
      exitToHi: 'सेक्टर 9, रोहिणी कोर्ट, फायर स्टेशन',
      side: GateSide.e,
      stepFree: true,
    ),
  ],
  'Rohini Sector 18-19': [
    GateInfo(
      '1',
      exitTo: 'Divyajyoti Apartments',
      exitToHi: 'दिव्यज्योति अपार्टमेन्ट्स',
      side: GateSide.ne,
      stepFree: true,
    ),
    GateInfo(
      '2',
      exitTo: 'Paradise Apartments',
      exitToHi: 'पैराडाइज अपार्टमेंट्स',
      side: GateSide.n,
      stepFree: true,
    ),
  ],
  'Sadar Bazar Cantonment': [
    GateInfo(
      '1',
      exitTo: 'Prahalad Pur Village',
      exitToHi: 'प्रहलाद पुर गांव',
      side: GateSide.se,
      stepFree: true,
    ),
    GateInfo(
      '2',
      exitTo: 'Dhruv Auditorium',
      exitToHi: 'ध्रुव सभागार',
      side: GateSide.e,
    ),
  ],
  'Saket': [
    GateInfo(
      '1',
      exitTo: 'Vidya Niketan',
      exitToHi: 'विद्या निकेतन',
      side: GateSide.se,
      stepFree: true,
    ),
    GateInfo(
      '2',
      exitTo: 'Garden Of Five Senses',
      exitToHi: 'पांच इंद्रियों का बगीचा',
      side: GateSide.sw,
      stepFree: true,
    ),
    GateInfo(
      '3',
      exitTo: 'Cisf Camp, Saket D Block',
      exitToHi: 'सीआईएसएफ कैंप साकेत डी ब्लॉक',
      side: GateSide.ne,
    ),
  ],
  'Samaypur Badli': [
    GateInfo(
      '1',
      exitTo: 'Badli Railway Station',
      exitToHi: 'बादली रेलवे स्टेशन',
      side: GateSide.nw,
      stepFree: true,
    ),
    GateInfo(
      '3',
      exitTo: 'FOB Badli Railway Station',
      exitToHi: 'एफओबी बादली रेलवे स्टेशन',
      stepFree: true,
    ),
  ],
  'Sant Surdas (Sihi)': [
    GateInfo('1', exitTo: 'Main Mathura Road', exitToHi: 'मुख्य मथुरा रोड'),
    GateInfo(
      '2',
      exitTo: 'Main Mathura Road',
      exitToHi: 'मुख्य मथुरा रोड',
      stepFree: true,
    ),
    GateInfo(
      '3',
      exitTo: 'Goodyear Company',
      exitToHi: 'गुडइयर कंपनी',
      stepFree: true,
    ),
  ],
  'Sarai': [
    GateInfo('1', exitTo: 'Vatika towers', exitToHi: 'वाटिका टावर्स'),
    GateInfo('2', exitTo: 'L&t', exitToHi: 'एल एंड टी', stepFree: true),
    GateInfo(
      '3',
      exitTo: 'Near Crown Interiorz Mall',
      exitToHi: 'नियर क्राउन इंटिरियरज़ मॉल',
      stepFree: true,
    ),
  ],
  'Sarai Kale Khan - Nizamuddin': [
    GateInfo(
      '1',
      exitTo: 'Sarai Kale Khan Bus Stand',
      exitToHi: 'सराय काले खां बस स्टैंड',
      side: GateSide.n,
    ),
    GateInfo(
      '2',
      exitTo: 'Hazrat Nizamuddin Railway Station',
      exitToHi: 'हजरत निजामुद्दीन रेलवे स्टेशन',
      side: GateSide.n,
      stepFree: true,
    ),
    GateInfo(
      '3',
      exitTo: 'Hazrat Nizamuddin Railway Station',
      exitToHi: 'हजरत निजामुद्दीन रेलवे स्टेशन',
      side: GateSide.nw,
      stepFree: true,
    ),
  ],
  'Sarita Vihar': [
    GateInfo(
      '1',
      exitTo: 'Vodafone Office',
      exitToHi: 'वोडाफोन कार्यालय',
      stepFree: true,
    ),
    GateInfo(
      '2',
      exitTo: 'Sarita Vihar Residential Area',
      exitToHi: 'सरिता विहार आवासीय क्षेत्र',
      stepFree: true,
    ),
  ],
  'Sarojini Nagar': [
    GateInfo(
      '1',
      note: 'Entry only',
      noteHi: 'केवल प्रवेश',
      exitTo: 'Sarojini Nagar Market',
      exitToHi: 'सरोजिनी नगर मार्केट',
      stepFree: true,
    ),
    GateInfo(
      '2',
      note: 'Exit only',
      noteHi: 'केवल निकास',
      exitTo: 'Pilanji Gaon',
      exitToHi: 'पिलांजी गांव',
    ),
  ],
  'Satguru Ram Singh Marg': [
    GateInfo(
      '1',
      exitTo: 'Patel Nagar Railway Station, Prem Nagar',
      stepFree: true,
    ),
  ],
  'Sector 28 Faridabad': [
    GateInfo(
      '1',
      exitTo: 'Sector-28, Sector-30 Police Line',
      exitToHi: 'सेक्टर-28, सेक्टर-30 पुलिस लाइन',
      stepFree: true,
    ),
    GateInfo(
      '2',
      exitTo: 'Maruti Workshop, Tarang Orchid Apartments',
      exitToHi: 'मारुति कार्यशाला, तरंग आर्किड अपार्टमेंट',
      stepFree: true,
    ),
    GateInfo(
      '3',
      exitTo: 'Sector-27, Escorts Corp. Centre',
      exitToHi: 'सेक्टर-27, एस्कॉर्ट्स कार्पोरेशन सेंटर',
    ),
  ],
  'Seelampur': [
    GateInfo(
      '1',
      exitTo: 'Towards GT Road',
      exitToHi: 'जीटी रोड की ओर',
      stepFree: true,
    ),
  ],
  'Shadipur': [
    GateInfo(
      '1',
      exitTo: 'Towards DMS Depot & DTC Bus Depot',
      exitToHi: 'डी एम एस डिपो और डीटीसी बस डिपो की ओर',
      side: GateSide.nw,
      stepFree: true,
    ),
    GateInfo(
      '2',
      exitTo: 'Baljeet Nagar',
      exitToHi: 'बलजीत नगर',
      stepFree: true,
    ),
    GateInfo(
      '3',
      exitTo: 'Patel Nagar Police Station',
      exitToHi: 'पटेल नगर पुलिस स्टेशन',
      stepFree: true,
    ),
    GateInfo(
      '4',
      exitTo: 'Patel Nagar',
      exitToHi: 'पटेल नगर',
      side: GateSide.ne,
      stepFree: true,
    ),
    GateInfo('5', exitTo: 'Ranjeet Nagar', exitToHi: 'रंजीत नगर'),
    GateInfo('6', exitTo: 'Pandav Nagar', exitToHi: 'पांडव नगर'),
    GateInfo(
      '7',
      exitTo: 'Towards Parking',
      exitToHi: 'पार्किंग की ओर',
      side: GateSide.s,
    ),
  ],
  'Shahdara': [
    GateInfo(
      '1',
      exitTo: 'West End (Facing GT Road), Parsavnath Mall, Vikas Cinema Mall',
      exitToHi: 'वेस्ट एंड (जीटी रोड के सामने),परसावनाथ मॉल, विकास सिनेमा मॉल',
      stepFree: true,
    ),
    GateInfo(
      '2',
      exitTo: 'East End (Indian Railways Side)',
      exitToHi: 'पूर्वी छोर (भारतीय रेलवे की ओर)',
    ),
  ],
  'Shaheed Nagar': [
    GateInfo(
      '1',
      exitTo: 'Opp. Shani Dev Mandir',
      exitToHi: 'शनि देव मंदिर के सामने',
      stepFree: true,
    ),
    GateInfo(
      '2',
      exitTo: 'Near Shani Dev Mandir',
      exitToHi: 'शनि देव मंदिर के पास',
      stepFree: true,
    ),
  ],
  'Shaheed Sthal (New Bus Adda)': [
    GateInfo(
      '1',
      exitTo: 'Meerut Mod, Pelican Hotel, Dewan Diagnostics',
      exitToHi: 'मेरठ मोड़, पेलिकन होटल, दीवान डायग्नोस्टिक्स',
      side: GateSide.e,
      stepFree: true,
    ),
    GateInfo(
      '2',
      exitTo: 'Red Mall, GT Road towards Moahan Nagar',
      exitToHi: 'रेड मॉल, जीटी रोड मोहन नगर की ओर',
      side: GateSide.se,
      stepFree: true,
    ),
  ],
  'Shakurpur': [
    GateInfo(
      '1',
      exitTo:
          'Indira Gandhi Polyclinic, Wazirpur, Prachin Shiv Mandir, Gurudwara Guru Singh Sabha',
      exitToHi:
          'इंदिरा गांधी पालीक्लिनिक, वज़ीरपुर, प्राचीन शिव मंदिर, गुरुद्वारा गुरु सिंह सभा',
      stepFree: true,
    ),
    GateInfo(
      '2',
      exitTo:
          'JJ Colony Shakurpur, Shakurpur Village, Shakurpur Crossing & Brittania Chowk',
      exitToHi:
          'जे जे कॉलोनी शकूरपुर, शकूरपुर गांव, शकूरपुर क्रॉसिंग और ब्रिटानिया चौक',
    ),
  ],
  'Shalimar Bagh': [
    GateInfo(
      '1',
      exitTo: 'AG Block Shalimar Bagh',
      exitToHi: 'एजी ब्लॉक शालीमार बाग',
      side: GateSide.sw,
      stepFree: true,
    ),
    GateInfo(
      '2',
      exitTo: 'AG Block Shalimar Bagh',
      exitToHi: 'एजी ब्लॉक शालीमार बाग',
      side: GateSide.e,
      stepFree: true,
    ),
    GateInfo(
      '3',
      exitTo: 'Ashok Vihar',
      exitToHi: 'अशोक विहार',
      side: GateSide.se,
    ),
    GateInfo(
      '4',
      exitTo: 'Computer Market',
      exitToHi: 'कंप्यूटर बाजार',
      side: GateSide.e,
      stepFree: true,
    ),
    GateInfo(
      '5',
      exitTo: 'EPFO Office',
      exitToHi: 'ईपीएफओ कार्यालय',
      side: GateSide.e,
    ),
  ],
  'Shankar Vihar': [
    GateInfo(
      '1',
      exitTo: 'Army Public School',
      exitToHi: 'आर्मी पब्लिक स्कूल',
      stepFree: true,
    ),
    GateInfo(
      '2',
      exitTo: 'Army Residential Area',
      exitToHi: 'सेना आवासीय क्षेत्र',
      stepFree: true,
    ),
  ],
  'Shastri Nagar': [
    GateInfo(
      '1',
      exitTo: 'Towards Sarai Rohilla Railway Station',
      exitToHi: 'दिल्ली सराय रोहिल्ला रेल्वे स्टेशन',
    ),
    GateInfo(
      '2',
      exitTo: 'Towards Shastri Nagar Market',
      exitToHi: 'शास्त्री नगर मार्केट की ओर',
      stepFree: true,
    ),
  ],
  'Shastri Park': [
    GateInfo(
      '1',
      exitTo: 'Towards Gandhi Nagar market',
      exitToHi: 'गांधी नगर मार्केट की ओर',
      stepFree: true,
    ),
    GateInfo('2', exitTo: 'Towards IT Park', exitToHi: 'आईटी पार्क की ओर'),
  ],
  'Shiv Vihar': [
    GateInfo(
      '1',
      exitTo: 'on Loni Road',
      exitToHi: 'लोनी रोड पर',
      stepFree: true,
    ),
    GateInfo(
      '2',
      exitTo: 'on Loni Road',
      exitToHi: 'लोनी रोड पर',
      stepFree: true,
    ),
  ],
  'Shivaji Park': [
    GateInfo(
      '1',
      exitTo: 'Maharaja Agrasen Hospital',
      exitToHi: 'महाराजा अग्रसेन अस्पताल',
      stepFree: true,
    ),
    GateInfo(
      '2',
      exitTo: 'Sakur Basti Railway Satation',
      exitToHi: 'सकुर बस्ती रेलवे सतना',
    ),
  ],
  'Shivaji Stadium': [
    GateInfo(
      '1',
      exitTo: 'BABA KHARAK SINGH MARG (Back side) Entry Gate',
      exitToHi: 'बाबा खड़क सिंह मार्ग (पीछे की ओर) एंट्री गेट',
      stepFree: true,
    ),
    GateInfo(
      '2',
      exitTo: 'BABA KHARAK SINGH MARG (Main Road Side) Exit Gate',
      exitToHi: 'बाबा खड़क सिंह मार्ग (मेन रोड साइड) एग्जिट गेट',
      stepFree: true,
    ),
  ],
  'Shree Ram Mandir Mayur Vihar': [
    GateInfo(
      '1',
      exitTo: 'Mayur Vihar Pocket 1&2',
      exitToHi: 'मयूर विहार पॉकेट 1 और 2',
      side: GateSide.w,
      stepFree: true,
    ),
    GateInfo(
      '2',
      exitTo: 'Mayur Vihar Pocket 3&4',
      exitToHi: 'मयूर विहार पॉकेट 3 और 4',
      side: GateSide.sw,
      stepFree: true,
    ),
  ],
  'Shyam Park': [
    GateInfo(
      '1',
      exitTo: 'Ambey Hospital, Shahibabad Police Station, Lajpat Nagar',
      exitToHi: 'अम्बे अस्पताल, साहिबाबाद पुलिस स्टेशन, लाजपत नगर',
      stepFree: true,
    ),
    GateInfo(
      '2',
      exitTo: 'LR College, Shyam Park, Diwakar Model School',
      exitToHi: 'एलआर कॉलेज, श्याम पार्क, दिवाकर मॉडल स्कूल',
      stepFree: true,
    ),
    GateInfo(
      '3',
      exitTo: 'LR College, Shyam Park, Diwakar Model School',
      exitToHi: 'एलआर कॉलेज, श्याम पार्क, दिवाकर मॉडल स्कूल',
    ),
  ],
  'Sikanderpur': [
    GateInfo(
      '1',
      exitTo: 'Sahara Mall, Bristal Hotel',
      exitToHi: 'सहारा मॉल, ब्रिस्टल होटल',
      stepFree: true,
    ),
    GateInfo(
      '2',
      exitTo: 'DLF City Court',
      exitToHi: 'सिकंदरपुर गांव साइड',
      stepFree: true,
    ),
    GateInfo(
      '2',
      note: 'Rapid Metro',
      noteHi: 'रैपिड मेट्रो',
      exitTo: 'Sikanderpur Village Side',
      exitToHi: 'सिकंदरपुर गांव साइड',
      stepFree: true,
    ),
    GateInfo(
      '3',
      note: 'Rapid Metro',
      noteHi: 'रैपिड मेट्रो',
      exitTo: 'Sikanderpur Main Road',
      exitToHi: 'सिकंदरपुर मेन रोड',
      stepFree: true,
    ),
    GateInfo(
      '4',
      note: 'Rapid Metro',
      noteHi: 'रैपिड मेट्रो',
      exitTo: 'Sikanderpur Main Road',
      exitToHi: 'सिकंदरपुर मेन रोड',
      stepFree: true,
    ),
    GateInfo(
      '5',
      note: 'Rapid Metro',
      noteHi: 'रैपिड मेट्रो',
      exitTo: 'EMAAR Bussiness Park Side',
      exitToHi: 'एमआर बिजनेस पार्क साइड',
      stepFree: true,
    ),
    GateInfo(
      '6',
      note: 'Rapid Metro',
      noteHi: 'रैपिड मेट्रो',
      exitTo: 'EMAAR Bussiness Park Side',
      exitToHi: 'एमआर बिजनेस पार्क साइड',
      stepFree: true,
    ),
  ],
  'South Extension': [
    GateInfo(
      '1',
      exitTo: 'South Extention 1',
      exitToHi: 'साउथ एक्सटैन्शन-1',
      side: GateSide.w,
    ),
    GateInfo(
      '2',
      exitTo: 'South Extention 1',
      exitToHi: 'साउथ एक्सटैन्शन-1',
      stepFree: true,
    ),
    GateInfo('3', exitTo: 'South Extention 2', exitToHi: 'साउथ एक्सटैन्शन-2'),
    GateInfo(
      '4',
      exitTo: 'South Extention 2',
      exitToHi: 'साउथ एक्सटैन्शन-2',
      side: GateSide.w,
      stepFree: true,
    ),
  ],
  'Subhash Nagar': [
    GateInfo(
      '1',
      exitTo: 'SBI, Tilak Nagar',
      exitToHi: 'एसबीआई, तिलक नगर',
      side: GateSide.w,
      stepFree: true,
    ),
    GateInfo(
      '2',
      exitTo: 'Pacific Mall',
      exitToHi: 'पैसिफिक मॉल',
      side: GateSide.nw,
      stepFree: true,
    ),
    GateInfo(
      '3',
      exitTo: 'Meenakshi Garden',
      exitToHi: 'मीनाक्षी गार्डेन',
      stepFree: true,
    ),
    GateInfo(
      '4',
      exitTo: 'Police Station, Tilak Nagar',
      exitToHi: 'पुलिस थाना, तिलक नगर',
      stepFree: true,
    ),
  ],
  'Sukhdev Vihar': [
    GateInfo(
      '1',
      exitTo: 'Fortis Escort Hospital IPD',
      exitToHi: 'फोर्टिस एस्कॉर्ट हॉस्पिटल आईपीडी',
      side: GateSide.w,
      stepFree: true,
    ),
    GateInfo(
      '2',
      exitTo: 'Fortis Escort Hospital OPD',
      exitToHi: 'फोर्टिस एस्कॉर्ट अस्पताल ओपीडी',
      side: GateSide.sw,
      stepFree: true,
    ),
    GateInfo(
      '3',
      exitTo: 'Ardee School',
      exitToHi: 'अर्डी स्कूल',
      side: GateSide.ne,
    ),
    GateInfo(
      '4',
      exitTo: 'Don Bosco School',
      exitToHi: 'डॉन बॉस्को स्कूल',
      side: GateSide.e,
    ),
  ],
  'Sultanpur': [
    GateInfo(
      '1',
      exitTo: 'Sultanpur',
      exitToHi: 'सुल्तानपुर',
      side: GateSide.sw,
      stepFree: true,
    ),
    GateInfo(
      '2',
      exitTo: 'Mg Road',
      exitToHi: 'एमजी रोड',
      side: GateSide.w,
      stepFree: true,
    ),
  ],
  'Supreme Court': [
    GateInfo(
      '1',
      exitTo: 'Supreme Court',
      exitToHi: 'उच्चतम न्यायालय',
      open: false,
    ),
    GateInfo(
      '2',
      exitTo: 'Mathura Road',
      exitToHi: 'मथुरा रोड',
      stepFree: true,
    ),
    GateInfo(
      '3',
      exitTo:
          'Open (08:00 hrs-17:00 hrs) for exit only towards Bharat Mandapam Gate No-10',
      exitToHi: 'आईटीपीओ गेट नंबर-10',
    ),
    GateInfo('4', exitTo: 'Skywalk', exitToHi: 'स्काईवॉक', stepFree: true),
  ],
  'Tagore Garden': [
    GateInfo(
      '1',
      exitTo: 'Kendriya Vidyalaya, Khyala',
      exitToHi: 'केन्द्रीय विद्यालय, ख्याला',
    ),
    GateInfo(
      '2',
      exitTo: 'Guru Govind Singh Hospital',
      exitToHi: 'गुरु गोविंद सिंह अस्पताल',
    ),
    GateInfo(
      '3',
      exitTo: 'Cambridge School, Dda Flats',
      exitToHi: 'कैम्ब्रिज स्कूल, डीडीए फ्लैट्स',
      stepFree: true,
    ),
    GateInfo(
      '4',
      exitTo: 'J-Block Rajori Garden, Green Flats',
      exitToHi: 'जे-ब्लॉक राजोरी गार्डन, हरित फ्लैट',
      stepFree: true,
    ),
  ],
  'Terminal 1 IGI Airport': [
    GateInfo(
      '1',
      exitTo: 'Mehram Nagar West, Dhaula Kuan',
      exitToHi: 'मेहरम नगर पश्चिम, धौला कुआं',
      side: GateSide.n,
      stepFree: true,
    ),
    GateInfo(
      '2',
      exitTo:
          'T-1 Parking, Mehram Nagar East, Domestic Departures, Dr. Bhimrao Ambedkar School',
      exitToHi:
          'टी-1 पार्किंग, मेहराम नगर पूर्व, घरेलू प्रस्थान, डॉ. भीमराव अंबेडकर स्कूल',
      side: GateSide.s,
      stepFree: true,
    ),
    GateInfo(
      '3',
      exitTo:
          'Domestic Arrivals, Domestic Airport Police Station, G-5 Building',
      exitToHi: 'घरेलू आगमन, घरेलू हवाई अड्डा पुलिस स्टेशन, जी-5 भवन-5',
      side: GateSide.w,
      stepFree: true,
    ),
    GateInfo(
      '4',
      exitTo: 'T-1 IGI Airport, Feeder Bus available',
      side: GateSide.sw,
    ),
    GateInfo('5', exitTo: 'T-1 IGI Airport', side: GateSide.w),
  ],
  'Tikri Border': [
    GateInfo(
      '1',
      exitTo: 'Govt. Sarvodaya Kanya Vidayla',
      exitToHi: 'गवर्नमेंट सर्वोदय कन्या विद्यालय',
      stepFree: true,
    ),
    GateInfo(
      '1',
      exitTo: 'Govt. Boys Sr. Sec. School',
      exitToHi: 'गवर्नमेंट सर्वोदय कन्या विद्यालय',
      stepFree: true,
    ),
    GateInfo(
      '2',
      exitTo: 'Tikri Border Toll Tax',
      exitToHi: 'टिकरी बॉर्डर टोल टैक्स',
      stepFree: true,
    ),
  ],
  'Tikri Kalan': [
    GateInfo(
      '1',
      exitTo: 'Tikri Kalan Village, Shirdi Sai Temple, Prince Public School',
      exitToHi: 'टिकरी कलां गांव, शिरडी साईं मंदिर, प्रिंस पब्लिक स्कूल',
      stepFree: true,
    ),
    GateInfo(
      '2',
      exitTo: 'HP Delhi Terminal and Receiving Station, Azad Hind Gram',
      exitToHi: 'एचपी दिल्ली टर्मिनल और रिसीविंग स्टेशन, आजाद हिंद ग्राम',
      stepFree: true,
    ),
  ],
  'Tilak Nagar': [
    GateInfo('1', exitTo: 'Central Market', exitToHi: 'केंद्रीय बाजार'),
    GateInfo(
      '2',
      exitTo: 'Saatmanjila Temple, Central Market',
      exitToHi: 'सातमंजिला मंदिर, केंद्रीय बाजार',
    ),
    GateInfo(
      '3',
      exitTo: 'Ashok Nagar, Fateh Nagar, Jail Road',
      exitToHi: 'अशोक नगर, फतेह नगर, जेल रोड',
      stepFree: true,
    ),
    GateInfo(
      '4',
      exitTo: 'Prem Nagar, DMRC Authorised Parking',
      exitToHi: 'प्रेम नगर, डीएमआरसी अधिकृत पार्किंग',
      side: GateSide.s,
    ),
  ],
  'Tis Hazari': [
    GateInfo(
      '1',
      exitTo:
          'Towards St. Stephen Hospital, Tis Hazari Court, Sadar bazar, Dept. of Animal Husbandary',
      exitToHi:
          'सेंट स्टीफन अस्पताल, तीस हजारी कोर्ट, सदर बाजार, पशुपालन विभाग की ओर',
      stepFree: true,
    ),
    GateInfo(
      '2',
      exitTo:
          'Towards Lala Hardev Sahai marg, St. Stephen Hospital, Tis Hazari Court, Sadar bazar',
      exitToHi:
          'लाला हरदेव सहाई मार्ग , सेंट स्टीफन अस्पताल, तीस हजारी कोर्ट, सदर बाजार की ओर',
      stepFree: true,
    ),
    GateInfo(
      '3',
      exitTo:
          'Towards Metro parking, Lt. Governor Secretariat, Aruna Asaf Ali Hospital, Rajpur Road, Boulevard Road',
      exitToHi:
          'मेट्रो पार्किंग, लेफ्टिनेंट गवर्नर सचिवालय, अरुणा आसफ अली अस्पताल, राजपुर रोड, बुलेवार्ड रोड की ओर',
      stepFree: true,
    ),
  ],
  'Trilokpuri Sanjay Lake': [
    GateInfo(
      '1',
      exitTo: 'Chand Cinema & Sanjay Lake',
      exitToHi: 'चांद सिनेमा & संजय झील',
      stepFree: true,
    ),
    GateInfo(
      '2',
      exitTo: 'Chand Cinema & Sanjay Lake',
      exitToHi: 'चांद सिनेमा & संजय झील',
      side: GateSide.s,
      stepFree: true,
    ),
  ],
  'Tughlakabad Station': [
    GateInfo(
      '1',
      exitTo: 'Tughlakabad Railway Station',
      exitToHi: 'तुगलकाबाद रेलवे स्टेशन',
      stepFree: true,
    ),
  ],
  'Udyog Bhawan': [
    GateInfo(
      '1',
      exitTo: 'Rafi Marg Adjacent To Udyog Bhawan',
      exitToHi: 'उद्योग भवन से सटे रफी मार्ग',
      side: GateSide.n,
      stepFree: true,
    ),
    GateInfo(
      '2',
      exitTo: 'Maulana Azad Road',
      exitToHi: 'मौलाना आजाद रोड',
      side: GateSide.ne,
      stepFree: true,
    ),
    GateInfo(
      '3',
      exitTo: 'K Kamraj Marg',
      exitToHi: 'के कामराज मार्ग',
      side: GateSide.n,
    ),
    GateInfo(
      '4',
      exitTo: 'K Kamraj Marg',
      exitToHi: 'के कामराज मार्ग',
      side: GateSide.nw,
      stepFree: true,
    ),
  ],
  'Udyog Nagar': [
    GateInfo(
      '1',
      exitTo: 'Jwala Puri /Inder Enclave',
      exitToHi: 'ज्वाला पुरी /इंदर एन्क्लेव',
    ),
    GateInfo(
      '2',
      exitTo: 'Udyog Nagar Industrial Area',
      exitToHi: 'उद्योग नगर औद्योगिक क्षेत्र',
      stepFree: true,
    ),
  ],
  'Uttam Nagar East': [
    GateInfo(
      '1',
      exitTo: 'Towards Dtc Bus Terminal',
      exitToHi: 'डीटीसी बस टर्मिनल की ओर',
      side: GateSide.ne,
      stepFree: true,
    ),
    GateInfo('2', exitTo: 'Pankha Road', exitToHi: 'पंखा रोड', stepFree: true),
    GateInfo('3', exitTo: 'Pankha Road', exitToHi: 'पंखा रोड'),
  ],
  'Uttam Nagar West': [
    GateInfo('1', exitTo: 'Dal Mil Road', exitToHi: 'दाल मिल रोड'),
    GateInfo('2', exitTo: 'Dal Mil Road', exitToHi: 'दाल मिल रोड'),
    GateInfo(
      '3',
      exitTo: 'Dyalsar Road',
      exitToHi: 'दयालसर रोड',
      stepFree: true,
    ),
    GateInfo(
      '4',
      exitTo: 'Aarya Samaj',
      exitToHi: 'आर्य समाज रोड',
      stepFree: true,
    ),
  ],
  'Vaishali': [
    GateInfo(
      '1',
      exitTo: 'Towards Mohan Nagar Anand Vihar Road',
      exitToHi: 'मोहन नगर आनंद विहार रोड की ओर',
      stepFree: true,
    ),
    GateInfo(
      '2',
      exitTo: 'Towards Vaishali Sector 3, 4',
      exitToHi: 'वैशाली सेक्टर 3,4 . की ओर',
      stepFree: true,
    ),
    GateInfo(
      '3',
      exitTo: 'Todards FOB',
      exitToHi: 'टोडर्ड एफओबी',
      stepFree: true,
    ),
  ],
  'Vasant Vihar': [
    GateInfo(
      '1',
      exitTo: 'Gurudwara, JP continental Hotel',
      exitToHi: 'गुरुद्वारा',
      side: GateSide.ne,
    ),
    GateInfo(
      '2',
      exitTo: 'Munirka Marg, JP continental Hotel',
      exitToHi: 'मुनिरका मार्गो',
      side: GateSide.e,
      stepFree: true,
    ),
    GateInfo(
      '3',
      exitTo: 'Embassy of Togo, Vasant lok Market, JP continental Hotel',
      exitToHi: 'टोगो दूतावास, वसंत लोक मार्केट',
      side: GateSide.e,
    ),
    GateInfo(
      '4',
      exitTo: 'Jharkhand Bhawan Embassy of EL Salvador',
      exitToHi: 'अल सल्वाडोर का झारखंड भवन दूतावास',
      stepFree: true,
    ),
  ],
  'Vidhan Sabha': [
    GateInfo(
      '1',
      exitTo: 'DMRC Officer\'s Quarters',
      exitToHi: 'डीएमआरसी ऑफिसर आवास',
      stepFree: true,
    ),
    GateInfo(
      '2',
      exitTo: 'Police Station, Civil Lines',
      exitToHi: 'सिविल लाइन्स थाना',
      side: GateSide.n,
    ),
    GateInfo(
      '3',
      exitTo: 'MCD Office',
      exitToHi: 'एमसीडी कार्यालय',
      side: GateSide.n,
    ),
  ],
  'Vinobapuri': [
    GateInfo(
      '1',
      exitTo: 'Lajpat Nagar - II',
      exitToHi: 'लाजपत नगर -',
      side: GateSide.w,
      stepFree: true,
    ),
    GateInfo(
      '2',
      exitTo: 'Sriniwas Puri',
      exitToHi: 'श्रीनिवास पुरी',
      side: GateSide.e,
    ),
  ],
  'Vishwavidyalaya': [
    GateInfo(
      '1',
      exitTo: 'Riviera Apartments',
      exitToHi: 'रिवेरा अपार्टमेंट',
      side: GateSide.nw,
      stepFree: true,
    ),
    GateInfo(
      '2',
      exitTo: 'Timarpur',
      exitToHi: 'तिमारपुर',
      side: GateSide.ne,
      stepFree: true,
    ),
    GateInfo(
      '3',
      exitTo: 'Delhi University',
      exitToHi: 'दिल्ली विश्वविद्यालय',
      side: GateSide.s,
      stepFree: true,
    ),
    GateInfo(
      '4',
      exitTo: 'Delhi University',
      exitToHi: 'दिल्ली विश्वविद्यालय',
      side: GateSide.w,
      stepFree: true,
    ),
  ],
  'Welcome': [
    GateInfo(
      '1',
      exitTo: 'Towards GT Road',
      exitToHi: 'जीटी रोड की ओर',
      stepFree: true,
    ),
    GateInfo(
      '2',
      note: 'Pink Line',
      noteHi: 'पिंक लाइन',
      exitTo: 'Towards GT Road',
      exitToHi: 'जीटी रोड की ओर',
      stepFree: true,
    ),
  ],
  'Yamuna Bank': [
    GateInfo(
      '1',
      exitTo: 'Station Approch Road',
      exitToHi: 'स्टेशन एप्रोच रोड',
      stepFree: true,
    ),
  ],
  'Yashobhoomi Dwarka Sector 25': [
    GateInfo(
      '1',
      exitTo: 'Long subway gallery to Exhibition hall',
      exitToHi: 'प्रदर्शनी हॉल तक लंबी सबवे गैलरी',
      stepFree: true,
    ),
    GateInfo(
      '2',
      exitTo: 'Long subway gallery to Yashobhoomi Arina',
      exitToHi: 'यशोभूमि एरिना तक लंबी सबवे गैलरी',
      stepFree: true,
    ),
    GateInfo(
      '3',
      exitTo:
          'On Dwarka Gurgaon Expressway near Bharthal Village out side of Yashobhoomi',
      exitToHi:
          'द्वारका गुड़गांव एक्सप्रेसवे पर आईआईसीसी के बाहर भरथल गांव के पास',
      stepFree: true,
    ),
    GateInfo(
      '4',
      exitTo: 'unpaid concourse east side to Yashobhoomi convention centre',
      exitToHi: 'यशोभूमि कन्वेंशन सेंटर के पूर्व की ओर अवैतनिक कॉनकोर्स',
      stepFree: true,
    ),
    GateInfo(
      '5',
      exitTo: 'unpaid concourse east side to Yashobhoomi convention centre',
      exitToHi: 'यशोभूमि कन्वेंशन सेंटर के पूर्व की ओर अवैतनिक कॉनकोर्स',
    ),
    GateInfo(
      '6',
      exitTo: 'unpaid concourse west side to Yashobhoomi convention centre',
      exitToHi: 'यशोभूमि कन्वेंशन सेंटर के पश्चिम की ओर अवैतनिक कॉनकोर्स',
      stepFree: true,
    ),
    GateInfo(
      '7',
      exitTo: 'unpaid concourse west side to Yashobhoomi convention centre',
      exitToHi: 'यशोभूमि कन्वेंशन सेंटर के पश्चिम की ओर अवैतनिक कॉनकोर्स',
    ),
  ],
};
