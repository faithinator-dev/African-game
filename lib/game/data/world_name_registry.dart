/// Fictional NPC name pools for procedural characters.
/// These are naming seeds, not a register of historical people. Historical figures
/// must be loaded from the sourced HistoricalPerson records instead.
class WorldNameRegistry {
  static const Map<String,List<String>> givenNames = {
    'nupe': ['Etsu','Musa','Mamman','Bako','Aisha','Hauwa','Jibrin','Sule','Mairo','Zubair','Yisa','Amina'],
    'kanuri': ['Idris','Dunama','Ali','Ibrahim','Amina','Fatima','Mai','Bukar','Zainab','Usman','Hajja','Abba'],
    'shona': ['Nyatsimba','Chikuyo','Mavura','Gatsi','Chivere','Munyoro','Nhamo','Rudo','Tendai','Tariro','Mutota','Natsai'],
    'thai': ['Ramathibodi','Borommaracha','Trailok','Intharacha','Suphankanlaya','Maha','Sri','Chai','Dao','Suda','Naresuan','Suriyothai'],
    'mande': ['Sunjata','Mansa','Kanku','Mari','Fanta','Samba','Tiramakhan','Musa','Sogolon','Niani','Balla','Diarra'],
    'edo': ['Ewuare','Ozolua','Esigie','Orhogbua','Osawe','Eghosa','Osarobo','Uyi','Efe','Ivie','Ighodaro','Omoregie'],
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
    'edo': ['Eweka','Akenzua','Igbinedion','Omoregie','Egharevba','Osagie','Ogiemwonyi','Eghaghe','Igbinovia','Osemwegie'],
    'yoruba': ['Adebayo','Adekunle','Afolayan','Akinyemi','Alabi','Balogun','Fashola','Ogundipe','Ogunleye','Olowu'],
    'hausa': ['Abubakar','Bello','Garba','Ibrahim','Musa','Sule','Yusuf','Danjuma','Sani','Balarabe','Gidado','Maikano'],
    'akan': ['Agyeman','Asante','Boateng','Mensah','Osei','Owusu','Appiah','Addo','Acheampong','Antwi','Frimpong','Darko'],
    'kongo': ['Afonso','Kimpanzu','Kinzala','Lukeni','Mbala','Nzinga','Mvemba','Nsaku','Nimi','Mpanzu','Mafuta','Mbanza'],
    'ethiopian': ['Alemu','Bekele','Gebre','Haile','Mekonnen','Tesfaye','Tadesse','Wolde','Ayele','Girma','Assefa','Mengistu'],
    'swahili': ['Bakari','Hassan','Juma','Mashauri','Mwakalinga','Salim','Mtemi','Mfaume','Mhando','Mushi','Kassim','Msuya'],
    'arabian': ['Al-Farsi','Al-Hakim','Al-Mansur','Al-Rashid','Al-Zahiri','Al-Qurashi','Al-Kindi','Al-Baghdadi','Al-Masri','Al-Andalusi'],
    'persian': ['Ardabili','Farrokh','Isfahani','Kashani','Shirazi','Tabrizi','Razi','Nishapuri','Qazvini','Marvazi'],
    'turkic': ['Bayezid','Çelebi','Osmanoglu','Pasha','Yilmaz','Karamanli','Aydinoglu','Saruhanli','Germiyanli','Candarli'],
    'south_asian': ['Chauhan','Desai','Iyer','Patel','Rao','Singh','Sharma','Reddy','Nair','Banerjee','Gupta','Kulkarni'],
    'east_asian': ['Chen','Li','Liu','Wang','Wu','Zhang','Zhao','Huang','Sun','Zhou','Yang','Xu'],
    'japanese': ['Fujiwara','Mori','Saito','Shimazu','Takeda','Yamamoto','Hosokawa','Uesugi','Imagawa','Ouchi','Hatakeyama','Asakura'],
    'european': ['Alvarez','Borgia','de Medici','Habsburg','Tudor','Valois','Trastamara','Lancaster','York','Wettin','Aragon','Savoy'],
    'mesoamerican': ['Chimalpopoca','Itzcoatl','Motecuhzoma','Nezahual','Tlacaelel','Xicotencatl','Cacamatzin','Ixtlilxochitl','Tzitzipandacuare','Cuitlahuac'],
    'andean': ['Ccapac','Inca','Rimachi','Yupanqui','Pachacuti','Amaru','Roca','Tupac','Chimpu','Sisa'],
  };

  /// Returns a deterministic, non-repeating name from a culture's procedural pool.
  /// Each culture is expanded to at least 100 combinations; these are fictional NPC
  /// names and must never be presented as documented historical people.
  static String fullNameFor(String culture,int index){
    final given=namesFor(culture);
    final family=familyNamesFor(culture);
    final safeIndex=index<0?0:index;
    final givenIndex=safeIndex%given.length;
    final familyIndex=(safeIndex~/given.length)%family.length;
    return '${given[givenIndex]} ${family[familyIndex]}';
  }

  static List<String> namesForPolity(String polityId) {
    final culture=polityCultures[_key(polityId)]??'yoruba';
    return List<String>.generate(100,(index)=>fullNameFor(culture,index),growable:false);
  }

  static String fullNameForPolity(String polityId,int index) {
    final culture=polityCultures[_key(polityId)]??'yoruba';
    return fullNameFor(culture,index);
  }

  static const Map<String,String> polityCultures={
    'oyo':'yoruba','benin':'edo','ile_ife':'yoruba','nupe':'nupe','songhai':'mande',
    'ethiopia':'ethiopian','kongo':'kongo','bornu':'kanuri','mutapa':'shona',
    'ottoman':'turkic','ming':'east_asian','vijayanagara':'south_asian','ayutthaya':'thai',
    'aztec':'mesoamerican','inca':'andean','spain':'european','france':'european',
    'england':'european','portugal':'european','muscovy':'european','venice':'european',
    'mamluk':'arabian','hafsid':'arabian','wattasid':'arabian','gujarat':'south_asian',
    'bengal':'south_asian','joseon':'east_asian','ashikaga':'japanese','malacca':'swahili',
    'tarascan':'mesoamerican','haudenosaunee':'mesoamerican','kiche':'mesoamerican',
    'akan':'akan','swahili':'swahili','hausa':'hausa','nupe_polity':'nupe'
  };

  static const Map<String,List<String>> _extraGiven={
    'edo':['Ewuare','Ozolua','Esigie','Orhogbua','Osawe','Eghosa','Osarobo','Uyi','Efe','Ivie'],
  };
  static List<String> namesFor(String culture) => givenNames[_key(culture)] ?? _extraGiven[_key(culture)] ?? const ['Ayo','Mara','Kofi','Amara','Tariq','Nia'];
  static List<String> familyNamesFor(String culture) => familyNames[_key(culture)] ?? const ['of the River','of the Market','of the Hills','of the Grove','of the Crossing','of the Palace','of the Valley','of the Coast','of the Plain','of the City'];
  static String _key(String value) {
    final key=value.toLowerCase().replaceAll(RegExp(r'[^a-z]'), '_');
    return key=='arabic'?'arabian':key;
  }
}
