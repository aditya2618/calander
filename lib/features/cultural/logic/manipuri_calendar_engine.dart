import 'package:manipuri_calendar/features/calendar/domain/calendar_date.dart';

class ManipuriCalendarEngine {
  // Mock methodology for prototype.
  // In real app, this would use an algorithmic converter or a database.
  
  static ManipuriDate getDayInfo(DateTime date, {String languageCode = 'en'}) {
    // Arbitrary rules for demo
    bool isThaban = date.day % 10 == 0; // Every 10th day is Thaban (Mock)
    
    String? festival;
    if (date.month == 11 && date.day == 3) {
      festival = languageCode == 'mni' ? "ꯅꯤꯉꯣꯜ ꯆꯥꯛꯀꯧꯕ" : "Ningol Chakouba";
    } else if (date.month == 4 && date.day == 13) {
      festival = languageCode == 'mni' ? "ꯆꯩꯔꯥꯑꯣꯕ" : "Cheiraoba";
    }
    
    // Simple mapping for day names
    const dayNamesEn = [
      "Nongmaipan", "Ningthoukaba", "Leibakpokpa", "Yumsakeisa", 
      "Sagolsen", "Erai", "Thangja"
    ];
    // Meitei Mayek script (Mock examples)
    const dayNamesMni = [
      "ꯅꯣꯡꯃꯥꯏꯄꯥꯟ", "ꯅꯤꯡꯊꯧꯀꯥꯕ", "ꯂꯩꯕꯥꯛꯄꯣꯛꯄ", "ꯌꯨꯝꯁꯀꯩꯁ", 
      "ꯁꯒꯣꯜꯁꯦꯟ", "ꯏꯔꯥꯏ", "ꯊꯥꯡꯖ"
    ];
    
    // Manipuri Months
    const manipuriMonthsEn = [
      "Wakching", "Fairen", "Lamta", "Sajibu", "Kalen", "Inga",
      "Ingen", "Thawan", "Langban", "Mera", "Hiyangei", "Poinu"
    ];
    const manipuriMonthsMni = [
      "ꯋꯥꯛꯆꯤꯡ", "ꯐꯥꯏꯔꯦꯟ", "ꯂꯝꯇꯥ", "ꯁꯖꯤꯕꯨ", "ꯀꯥꯂꯦꯟ", "ꯏꯉꯥ",
      "ꯏꯉꯦꯟ", "ꯊꯥꯋꯥꯟ", "ꯂꯥꯡꯕꯟ", "ꯃꯦꯔꯥ", "ꯍꯤꯌꯥꯡꯒꯩ", "ꯄꯣꯏꯅꯨ"
    ];

    // Mock Lunar Calculation (Simply offset logic for prototype)
    // Real logic requires an astronomical epoch.
    // Assuming 1st Jan is roughly mid-Wakching.
    
    // We'll treat the day of the month as the lunar day for simplicity in this prototype.
    // In reality, Lunar months are 29/30 days and offset from Gregorian.
    // Let's assume Gregorian Month N corresponds to Manipuri Month N-1 (wrapping around).
    
    int monthIndex = (date.month) % 12; // Jan(1) -> Fairen(1)? No, let's map roughly.
    // Let's map Jan -> Wakching (0), Feb -> Fairen (1)...
    // Actually standard: April is roughly Sajibu (New Year).
    // So Jan (1) is Wakching (Index 0).
    // Feb (2) is Fairen (Index 1).
    monthIndex = (date.month - 1) % 12;

    int lunarDay = date.day; // Mock: just match the gregorian day
    
    // Adjust logic if day > 30 (not possible in lunar, but ok for mock)
    if (lunarDay > 30) lunarDay = 1; 

    String lunarMonth = languageCode == 'mni' 
        ? manipuriMonthsMni[monthIndex] 
        : manipuriMonthsEn[monthIndex];

    return ManipuriDate(
      date: date,
      isThaban: isThaban,
      festivalName: festival,
      manipuriDayName: languageCode == 'mni' ? dayNamesMni[dayIndex] : dayNamesEn[dayIndex],
      lunarDay: lunarDay,
      lunarMonth: lunarMonth,
    );
  }
}

