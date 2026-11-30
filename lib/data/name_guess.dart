import 'companion.dart';

/// Addan arkadaş önerisi: yaygın Türkçe adlar listesinden Pace mi Paci mi
/// olduğunu tahmin eder. Yalnızca öneridir; tamamen cihazda çalışır, ad
/// hiçbir yere gönderilmez ve tahmin kaydedilmez.
///
/// İki cinste de kullanılan adlarda (Deniz, Ege, Umut …) ve listede
/// olmayan adlarda null döner: seçim kullanıcıya kalır.
Companion? guessCompanion(String name) {
  final first = _trLower(name.trim().split(RegExp(r'\s+')).first);
  if (first.length < 2 || _unisex.contains(first)) return null;
  if (_female.contains(first)) return Companion.paci;
  if (_male.contains(first)) return Companion.pace;
  return null;
}

String _trLower(String s) =>
    s.replaceAll('İ', 'i').replaceAll('I', 'ı').toLowerCase();

const _unisex = {
  'deniz', 'ege', 'umut', 'evren', 'aydın', 'bilge', 'derin', 'duru',
  'ilkay', 'ozan', 'özgür', 'yağmur', 'nur', 'barış', 'sevgi', 'çağ',
  'kıvanç', 'aras', 'deha', 'ilke', 'irmak', 'tuna', 'göktuğ', 'ada',
  'eylül', 'sema', 'ümit', 'yücel', 'erdem', 'gökay', 'arda', 'can', 'cihan',
  'devrim', 'hayal', 'rüzgar', 'ışık', 'taylan', 'tan', 'nevin', 'sezer',
  'sezgin', 'yüksel', 'bulut', 'güneş', 'kader', 'derya', 'mert',
};

const _female = {
  'ayşe', 'fatma', 'emine', 'hatice', 'zeynep', 'elif', 'meryem', 'şerife',
  'zehra', 'sultan', 'hanife', 'merve', 'havva', 'zeliha', 'esra', 'fadime',
  'özlem', 'hacer', 'yasemin', 'hülya', 'cennet', 'songül', 'büşra', 'kübra',
  'rabia', 'dilek', 'gül', 'gülsüm', 'hüsniye', 'leyla', 'melek', 'sevim',
  'tuğba', 'ebru', 'aysel', 'filiz', 'gamze', 'hande', 'esma', 'nurcan',
  'şeyma', 'sevda', 'derya', 'pınar', 'serap', 'arzu', 'aylin', 'ayla',
  'belgin', 'berna', 'betül', 'burcu', 'canan', 'cansu', 'ceren', 'çiğdem',
  'damla', 'demet', 'dilara', 'duygu', 'ece', 'eda', 'ela', 'elçin', 'emel',
  'esin', 'feride', 'gizem', 'gökçe', 'gülay', 'gülşen', 'güler', 'ilknur',
  'ipek', 'ışıl', 'kader', 'kevser', 'lale', 'melike', 'melis', 'melisa',
  'meltem', 'mine', 'neslihan', 'nihal', 'nilay', 'nilüfer', 'nisa', 'nur',
  'nurhan', 'nuray', 'özge', 'öykü', 'reyhan', 'saadet', 'selin', 'selma',
  'semra', 'seda', 'sena', 'serpil', 'sibel', 'simge', 'sinem', 'su', 'şule',
  'tuba', 'tülay', 'tülin', 'yeliz', 'yeşim', 'yıldız', 'zerrin', 'zübeyde',
  'asya', 'azra', 'beren', 'buse', 'defne', 'ecrin', 'elvan', 'eslem',
  'hira', 'irem', 'lina', 'mira', 'miray', 'nehir', 'nil', 'nisanur', 'rana',
  'sude', 'şevval', 'umay', 'zümra', 'beyza', 'buket', 'cemre', 'dila',
  'ezgi', 'figen', 'gonca', 'gülizar', 'hilal', 'ilayda', 'ayşegül', 'aslı',
  'aleyna', 'berfin', 'bengisu', 'beril', 'ceylin', 'didem', 'esila',
  'esmanur', 'gülnur', 'hazal', 'helin', 'ilkim', 'lara', 'mavi', 'medine',
  'naz', 'nazlı', 'pelin', 'rumeysa', 'sevgül', 'sıla', 'şebnem', 'tuana',
  'yaren', 'zuhal', 'ahsen', 'alara', 'almila', 'bahar', 'begüm', 'bilgesu',
  'cemile', 'elanur', 'feyza', 'gülcan', 'gülten', 'handan', 'hayriye',
  'kezban', 'makbule', 'nazife', 'nermin', 'perihan', 'saliha', 'semiha',
  'şükran', 'türkan', 'ümmühan', 'vildan', 'yurdagül', 'zahide', 'melda',
  'sedef', 'tuğçe', 'ezel', 'elisa', 'nergis', 'şeyda', 'rüya', 'mehtap',
  'nalan', 'oya', 'özden', 'safiye', 'sabriye', 'güldane', 'mary', 'anna',
  'maria', 'sarah', 'emma', 'sophia', 'olivia', 'emily',
};

const _male = {
  'mehmet', 'mustafa', 'ahmet', 'ali', 'hüseyin', 'hasan', 'ibrahim',
  'ismail', 'osman', 'yusuf', 'murat', 'ömer', 'ramazan', 'halil',
  'süleyman', 'abdullah', 'mahmut', 'recep', 'salih', 'fatih', 'kadir',
  'emre', 'hakan', 'adem', 'kemal', 'yaşar', 'bekir', 'musa', 'metin',
  'serkan', 'orhan', 'burak', 'yakup', 'cengiz', 'gökhan', 'erkan', 'volkan',
  'sinan', 'uğur', 'yavuz', 'tolga', 'onur', 'oğuz', 'oğuzhan', 'serdar',
  'tarık', 'tuncay', 'ufuk', 'yasin', 'yunus', 'zafer', 'alper', 'barış',
  'batuhan', 'berk', 'berkay', 'bora', 'cem', 'cemal', 'cenk', 'doğan',
  'doruk', 'efe', 'egemen', 'emir', 'emirhan', 'enes', 'eren', 'erhan',
  'erol', 'ersin', 'fırat', 'furkan', 'gürkan', 'hamza', 'harun', 'ilker',
  'ilhan', 'kaan', 'kerem', 'koray', 'levent', 'mert', 'mertcan', 'necati',
  'okan', 'ozan', 'polat', 'rıza', 'samet', 'selim', 'semih', 'sercan',
  'sertaç', 'sezai', 'şahin', 'şükrü', 'taha', 'talha', 'taner', 'tayfun',
  'timur', 'tunç', 'turgut', 'tuğrul', 'umut', 'ümit', 'utku', 'vedat',
  'yağız', 'yiğit', 'yılmaz', 'yücel', 'zeki', 'ziya', 'alp', 'alparslan',
  'arda', 'aslan', 'atakan', 'baran', 'batu', 'bulut', 'çağan', 'çağatay',
  'çınar', 'demir', 'eymen', 'göktuğ', 'kuzey', 'miraç', 'poyraz', 'rüzgar',
  'tuna', 'yiğitalp', 'aras', 'atlas', 'ayaz', 'aydın', 'baturalp', 'berat',
  'beyazıt', 'cihan', 'cihat', 'doğukan', 'ensar', 'erdem', 'erdoğan',
  'ertuğrul', 'gökay', 'hakkı', 'haydar', 'hikmet', 'ilyas', 'kâmil',
  'kamil', 'kenan', 'kubilay', 'mazlum', 'muhammed', 'muhammet', 'nail',
  'nihat', 'nuri', 'oktay', 'orçun', 'özcan', 'özkan', 'rahmi', 'rasim',
  'reşat', 'sabri', 'sadık', 'sami', 'sedat', 'sefa', 'selçuk', 'serhat',
  'sezgin', 'şaban', 'şenol', 'şeref', 'tahir', 'tamer', 'tekin', 'turan',
  'ulaş', 'veli', 'vural', 'yalçın', 'yunus emre', 'zekeriya', 'efecan',
  'ekrem', 'ercan', 'erkut', 'hüsnü', 'ilkan', 'kutay', 'mithat', 'nazım',
  'onurcan', 'ozgur', 'çetin', 'cüneyt', 'deniz', 'eray', 'eser', 'evren',
  'john', 'james', 'michael', 'david', 'daniel', 'thomas', 'jack', 'adam',
};
