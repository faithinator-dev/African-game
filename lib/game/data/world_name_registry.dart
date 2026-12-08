/// Fictional NPC name pools for procedural characters.
/// These are naming seeds, not a register of historical people. Historical figures
/// must be loaded from the sourced HistoricalPerson records instead.
class WorldNameRegistry {
  static const Map<String,List<String>> givenNames = {
    'yoruba': ['Aderonke','Adeyemi','Akinwale','Ayomide','Babatunde','Bolanle','Durojaiye','Eniola','Folasade','Ibidun','Kehinde','Morenike','Oluwatoyin','Sunkanmi','Yetunde'],
    'hausa': ['Amina','Bala','Binta','Danladi','Fatima','Hauwa','Ibrahim','Jamilu','Musa','Nafisa','Sani','Zainab'],
    'akan': ['Akosua','Akwasi','Ama','Yaw','Kofi','Abena','Kwame','Adwoa','Kojo','Efua','Nana','Yaa'],
    'kongo': ['Afonso','Beatriz','Diogo','Isabel','Kiala','Lukeni','Mabiala','Mafuta','Nzinga','Tumba','Vemba','Yala'],
    'ethiopian': ['Amata','Dawit','Eleni','Fasil','Gelawdewos','Mekdes','Naod','Sabla','Tewodros','Wolde','Yodit','Zara'],
    'swahili': ['Asha','Baraka','Hamisi','Jabari','Juma','Khadija','Mwanaidi','Nuru','Rehema','Salim','Zawadi'],
    'arabian': ['Aisha','Ali','Fatima','Hasan','Husayn','Khadija','Maryam','Omar','Salma','Yusuf','Zaynab'],
    'persian': ['Ardashir','Azadeh','Bahram','Darya','Farhad','Gulnar','Jahan','Mahin','Rostam','Shirin','Yasmin'],
    'turkic': ['Ayse','Bayezid','Cem','Dilara','Emine','Mehmed','Murad','Selim','Suleyman','Zehra'],
    'south_asian': ['Aarav','Ananya','Devika','Govinda','Jahanara','Kamal','Lakshmi','Mira','Raja','Rani','Vijaya'],
    'east_asian': ['Bao','Chun','Feng','Hua','Jing','Liang','Mei','Ming','Qiao','Shen','Wei','Yun'],
    'japanese': ['Aiko','Akira','Chiyo','Daichi','Haruto','Hana','Kenji','Ren','Sakura','Takeo','Yuki'],
    'european': ['Agnes','Alonso','Beatrice','Catherine','Edmund','Elena','Frederick','Isabella','Joan','Leonor','Matthias','Roderic'],
    'mesoamerican': ['Acamapichtli','Atl','Chimal','Citlali','Cuauhtli','Izel','Malinal','Metztli','Tecuich','Xochitl'],
    'andean': ['Amaru','Atawallpa','Chaska','Illari','Killa','Mayta','Pachacuti','Quilla','Rimac','Tupac','Urpi'],
  };

  static const Map<String,List<String>> familyNames = {
    'yoruba': ['Adebayo','Adekunle','Afolayan','Akinyemi','Alabi','Balogun','Fashola','Ogundipe','Ogunleye','Olowu'],
    'hausa': ['Abubakar','Bello','Garba','Ibrahim','Musa','Sule','Yusuf'],
    'akan': ['Agyeman','Asante','Boateng','Mensah','Osei','Owusu'],
    'kongo': ['Afonso','Kimpanzu','Kinzala','Lukeni','Mbala','Nzinga'],
    'ethiopian': ['Alemu','Bekele','Gebre','Haile','Mekonnen','Tesfaye'],
    'swahili': ['Bakari','Hassan','Juma','Mashauri','Mwakalinga','Salim'],
    'arabian': ['Al-Farsi','Al-Hakim','Al-Mansur','Al-Rashid','Al-Zahiri'],
    'persian': ['Ardabili','Farrokh','Isfahani','Kashani','Shirazi'],
    'turkic': ['Bayezid','Çelebi','Osmanoglu','Pasha','Yilmaz'],
    'south_asian': ['Chauhan','Desai','Iyer','Patel','Rao','Singh'],
    'east_asian': ['Chen','Li','Liu','Wang','Wu','Zhang'],
    'japanese': ['Fujiwara','Mori','Saito','Shimazu','Takeda','Yamamoto'],
    'european': ['Alvarez','Borgia','de Medici','Habsburg','Tudor','Valois'],
    'mesoamerican': ['Chimalpopoca','Itzcoatl','Motecuhzoma','Nezahual','Tlacaelel'],
    'andean': ['Ccapac','Inca','Rimachi','Yupanqui'],
  };

  static String fullNameFor(String culture,int index){
    final given=namesFor(culture);
    final family=familyNamesFor(culture);
    return '${given[index%given.length]} ${family[index%family.length]}';
  }
  static List<String> namesFor(String culture) => givenNames[_key(culture)] ?? const ['Ayo','Mara','Kofi','Amara','Tariq','Nia'];
  static List<String> familyNamesFor(String culture) => familyNames[_key(culture)] ?? const ['of the River','of the Market','of the Hills'];
  static String _key(String value) {
    final key=value.toLowerCase().replaceAll(RegExp(r'[^a-z]'), '_');
    return key=='arabic'?'arabian':key;
  }
}
