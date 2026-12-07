enum DayStatus { good, neutral, avoid }

class NakshatraInfo {
  final int index; // 1 to 27
  final String nameEn;
  final String nameTe;
  final int rashiIndex; // 1 to 12
  final String rashiEn;
  final String rashiTe;
  final List<String> syllablesEn;
  final List<String> syllablesTe;

  const NakshatraInfo({
    required this.index,
    required this.nameEn,
    required this.nameTe,
    required this.rashiIndex,
    required this.rashiEn,
    required this.rashiTe,
    required this.syllablesEn,
    required this.syllablesTe,
  });
}

class DayEvaluation {
  final int scorePercentage;
  final DayStatus status;
  final String taraNameEn;
  final String taraNameTe;
  final bool isChandrashtama;

  DayEvaluation({
    required this.scorePercentage,
    required this.status,
    required this.taraNameEn,
    required this.taraNameTe,
    required this.isChandrashtama,
  });
}

class SubhaDinamEngine {
  static const List<NakshatraInfo> nakshatras = [
    NakshatraInfo(index: 1, nameEn: 'Ashwini', nameTe: 'అశ్విని', rashiIndex: 1, rashiEn: 'Mesha', rashiTe: 'మేషం', syllablesEn: ['chu', 'che', 'cho', 'la'], syllablesTe: ['చు', 'చె', 'చో', 'ల']),
    NakshatraInfo(index: 2, nameEn: 'Bharani', nameTe: 'భరణి', rashiIndex: 1, rashiEn: 'Mesha', rashiTe: 'మేషం', syllablesEn: ['li', 'lu', 'le', 'lo'], syllablesTe: ['లి', 'లు', 'లె', 'లో']),
    NakshatraInfo(index: 3, nameEn: 'Krittika', nameTe: 'కృత్తిక', rashiIndex: 2, rashiEn: 'Vrishabha', rashiTe: 'వృషభం', syllablesEn: ['a', 'i', 'u', 'e'], syllablesTe: ['అ', 'ఆ', 'ఇ', 'ఈ', 'ఉ', 'ఊ', 'ఎ', 'ఏ']),
    NakshatraInfo(index: 4, nameEn: 'Rohini', nameTe: 'రోహిణి', rashiIndex: 2, rashiEn: 'Vrishabha', rashiTe: 'వృషభం', syllablesEn: ['o', 'va', 'vi', 'vu', 'ba', 'bi', 'bu'], syllablesTe: ['ఒ', 'ఓ', 'వా', 'వి', 'వు', 'బా', 'బి', 'బు']),
    NakshatraInfo(index: 5, nameEn: 'Mrigashira', nameTe: 'మృగశిర', rashiIndex: 3, rashiEn: 'Mithuna', rashiTe: 'మిథునం', syllablesEn: ['ve', 'vo', 'ka', 'ki', 'be', 'bo'], syllablesTe: ['వె', 'వో', 'కా', 'కి', 'బె', 'బో']),
    NakshatraInfo(index: 6, nameEn: 'Ardra', nameTe: 'ఆరుద్ర', rashiIndex: 3, rashiEn: 'Mithuna', rashiTe: 'మిథునం', syllablesEn: ['ku', 'gha', 'ng', 'chha'], syllablesTe: ['కు', 'ఘ', 'ఙ', 'ఛ']),
    NakshatraInfo(index: 7, nameEn: 'Punarvasu', nameTe: 'పునర్వసు', rashiIndex: 4, rashiEn: 'Karkataka', rashiTe: 'కర్కాటకం', syllablesEn: ['ke', 'ko', 'ha', 'hi'], syllablesTe: ['కె', 'కో', 'హా', 'హి']),
    NakshatraInfo(index: 8, nameEn: 'Pushyami', nameTe: 'పుష్యమి', rashiIndex: 4, rashiEn: 'Karkataka', rashiTe: 'కర్కాటకం', syllablesEn: ['hu', 'he', 'ho', 'da'], syllablesTe: ['హు', 'హె', 'హో', 'డా']),
    NakshatraInfo(index: 9, nameEn: 'Ashlesha', nameTe: 'ఆశ్లేష', rashiIndex: 4, rashiEn: 'Karkataka', rashiTe: 'కర్కాటకం', syllablesEn: ['di', 'du', 'de', 'do'], syllablesTe: ['డి', 'డు', 'డె', 'డో']),
    NakshatraInfo(index: 10, nameEn: 'Magha', nameTe: 'మఖ', rashiIndex: 5, rashiEn: 'Simha', rashiTe: 'సింహం', syllablesEn: ['ma', 'mi', 'mu', 'me'], syllablesTe: ['మా', 'మి', 'ము', 'మె']),
    NakshatraInfo(index: 11, nameEn: 'Pubba', nameTe: 'పుబ్బ', rashiIndex: 5, rashiEn: 'Simha', rashiTe: 'సింహం', syllablesEn: ['mo', 'ta', 'ti', 'tu'], syllablesTe: ['మో', 'టా', 'టి', 'టు']),
    NakshatraInfo(index: 12, nameEn: 'Uttara', nameTe: 'ఉత్తర', rashiIndex: 6, rashiEn: 'Kanya', rashiTe: 'కన్య', syllablesEn: ['te', 'to', 'pa', 'pi'], syllablesTe: ['టె', 'టో', 'పా', 'పి']),
    NakshatraInfo(index: 13, nameEn: 'Hasta', nameTe: 'హస్త', rashiIndex: 6, rashiEn: 'Kanya', rashiTe: 'కన్య', syllablesEn: ['pu', 'sha', 'na', 'tha'], syllablesTe: ['పు', 'ష', 'ణ', 'ఠ']),
    NakshatraInfo(index: 14, nameEn: 'Chitta', nameTe: 'చిత్త', rashiIndex: 7, rashiEn: 'Tula', rashiTe: 'తుల', syllablesEn: ['pe', 'po', 'ra', 'ri'], syllablesTe: ['పె', 'పో', 'రా', 'రి']),
    NakshatraInfo(index: 15, nameEn: 'Swati', nameTe: 'స్వాతి', rashiIndex: 7, rashiEn: 'Tula', rashiTe: 'తుల', syllablesEn: ['ru', 're', 'ro', 'tha'], syllablesTe: ['రు', 'రె', 'రో', 'తా']),
    NakshatraInfo(index: 16, nameEn: 'Vishakha', nameTe: 'విశాఖ', rashiIndex: 8, rashiEn: 'Vrischika', rashiTe: 'వృశ్చికం', syllablesEn: ['ti', 'tu', 'te', 'to'], syllablesTe: ['తి', 'తు', 'తె', 'తో']),
    NakshatraInfo(index: 17, nameEn: 'Anuradha', nameTe: 'అనూరాధ', rashiIndex: 8, rashiEn: 'Vrischika', rashiTe: 'వృశ్చికం', syllablesEn: ['na', 'ni', 'nu', 'ne'], syllablesTe: ['నా', 'ని', 'ను', 'నె']),
    NakshatraInfo(index: 18, nameEn: 'Jyeshtha', nameTe: 'జ్యేష్ఠ', rashiIndex: 8, rashiEn: 'Vrischika', rashiTe: 'వృశ్చికం', syllablesEn: ['no', 'ya', 'yi', 'yu'], syllablesTe: ['నో', 'యా', 'యి', 'యు']),
    NakshatraInfo(index: 19, nameEn: 'Moola', nameTe: 'మూల', rashiIndex: 9, rashiEn: 'Dhanu', rashiTe: 'ధనుస్సు', syllablesEn: ['ye', 'yo', 'bha', 'bhi'], syllablesTe: ['యె', 'యో', 'భా', 'భి']),
    NakshatraInfo(index: 20, nameEn: 'Purvashadha', nameTe: 'పూర్వాషాఢ', rashiIndex: 9, rashiEn: 'Dhanu', rashiTe: 'ధనుస్సు', syllablesEn: ['bhu', 'dha', 'pha', 'da'], syllablesTe: ['భు', 'ధా', 'ఫ', 'ఢ']),
    NakshatraInfo(index: 21, nameEn: 'Uttarashadha', nameTe: 'ఉత్తరాషాఢ', rashiIndex: 10, rashiEn: 'Makara', rashiTe: 'మకరం', syllablesEn: ['bhe', 'bho', 'ja', 'ji'], syllablesTe: ['భె', 'భో', 'జా', 'జి']),
    NakshatraInfo(index: 22, nameEn: 'Shravana', nameTe: 'శ్రవణం', rashiIndex: 10, rashiEn: 'Makara', rashiTe: 'మకరం', syllablesEn: ['ju', 'je', 'jo', 'kha', 'khi', 'khu', 'khe', 'kho'], syllablesTe: ['జు', 'జె', 'జో', 'ఖ', 'షి']),
    NakshatraInfo(index: 23, nameEn: 'Dhanishta', nameTe: 'ధనిష్ఠ', rashiIndex: 11, rashiEn: 'Kumbha', rashiTe: 'కుంభం', syllablesEn: ['ga', 'gi', 'gu', 'ge', 'go'], syllablesTe: ['గా', 'గి', 'గు', 'గె', 'గో']),
    NakshatraInfo(index: 24, nameEn: 'Shatabhisha', nameTe: 'శతభిషం', rashiIndex: 11, rashiEn: 'Kumbha', rashiTe: 'కుంభం', syllablesEn: ['sa', 'si', 'su', 'se', 'so'], syllablesTe: ['సా', 'సి', 'సు', 'సె', 'సో']),
    NakshatraInfo(index: 25, nameEn: 'Purvabhadra', nameTe: 'పూర్వాభాద్ర', rashiIndex: 12, rashiEn: 'Meena', rashiTe: 'మీనం', syllablesEn: ['di', 'du', 'tha', 'jha', 'da'], syllablesTe: ['ది', 'దు', 'థ', 'ఝ', 'ద']),
    NakshatraInfo(index: 26, nameEn: 'Uttarabhadra', nameTe: 'ఉత్తరాభాద్ర', rashiIndex: 12, rashiEn: 'Meena', rashiTe: 'మీనం', syllablesEn: ['du', 'tha', 'jha', 'na'], syllablesTe: ['దూ', 'శం', 'ఞ', 'థ']),
    NakshatraInfo(index: 27, nameEn: 'Revati', nameTe: 'రేవతి', rashiIndex: 12, rashiEn: 'Meena', rashiTe: 'మీనం', syllablesEn: ['de', 'do', 'cha', 'chi'], syllablesTe: ['దె', 'దో', 'చా', 'చి']),
  ];

  static NakshatraInfo detectFromName(String inputName) {
    final cleaned = inputName.trim().toLowerCase();
    if (cleaned.isEmpty) return nakshatras.first;

    NakshatraInfo? bestMatch;
    int longestMatchLen = 0;

    for (final nakshatra in nakshatras) {
      for (final syl in [...nakshatra.syllablesEn, ...nakshatra.syllablesTe]) {
        if (cleaned.startsWith(syl) && syl.length > longestMatchLen) {
          longestMatchLen = syl.length;
          bestMatch = nakshatra;
        }
      }
    }
    return bestMatch ?? nakshatras.first;
  }

  static DayEvaluation evaluateDay({
    required int userNakshatraIndex,
    required int userRashiIndex,
    required int dayNakshatraIndex,
    required int dayMoonRashiIndex,
  }) {
    final taraNum = ((dayNakshatraIndex - userNakshatraIndex + 27) % 27) % 9 + 1;
    final chandraHouse = ((dayMoonRashiIndex - userRashiIndex + 12) % 12) + 1;
    final isChandrashtama = (chandraHouse == 8);

    const taraNamesEn = ['', 'Janma', 'Sampat', 'Vipat', 'Kshema', 'Pratyari', 'Sadhana', 'Naidhana', 'Mitra', 'Parama Mitra'];
    const taraNamesTe = ['', 'జన్మ తార', 'సంపత్ తార', 'విపత్ తార', 'క్షేమ తార', 'ప్రత్యరి తార', 'సాధన తార', 'నైధన తార', 'మిత్ర తార', 'పరమ మిత్ర తార'];

    int baseScore = 50;
    if ([2, 4, 6, 8, 9].contains(taraNum)) baseScore += 30;
    if ([3, 5, 7].contains(taraNum)) baseScore -= 30;

    if ([1, 3, 6, 7, 10, 11].contains(chandraHouse)) baseScore += 15;
    if (isChandrashtama) baseScore -= 40;

    final clampedScore = baseScore.clamp(10, 98);

    DayStatus status;
    if (isChandrashtama || [3, 5, 7].contains(taraNum)) {
      status = DayStatus.avoid;
    } else if ([2, 4, 6, 8, 9].contains(taraNum)) {
      status = DayStatus.good;
    } else {
      status = DayStatus.neutral;
    }

    return DayEvaluation(
      scorePercentage: clampedScore,
      status: status,
      taraNameEn: taraNamesEn[taraNum],
      taraNameTe: taraNamesTe[taraNum],
      isChandrashtama: isChandrashtama,
    );
  }
}
