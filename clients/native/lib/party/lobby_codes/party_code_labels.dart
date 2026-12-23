// The words players put in front of a lobby code or a server address.
//
// This is detection data, not UI text: a player on an English client reads
// messages from friends who write German or Korean, so every language is
// checked whatever the app's language is. That is why it is not in the ARB.
//
// All lower case. A space stands for spaces, one hyphen or nothing at all,
// so 'lobby code' also finds "lobby-code" and "lobbycode".

/// Labels that make the token after them a lobby code.
const List<String> kLobbyCodeLabels = <String>[
  // English
  'lobby code',
  'party code',
  'room code',
  'game code',
  'match code',
  'session code',
  'squad code',
  'team code',
  'join code',
  'custom code',
  'map code',
  'island code',
  'replay code',
  'workshop code',
  // German
  'raumcode',
  'spielcode',
  'sitzungscode',
  // French
  'code du salon',
  'code de la salle',
  'code du lobby',
  'code de la partie',
  // Spanish, also as typed without accents
  'código de la sala',
  'codigo de la sala',
  'código de sala',
  'codigo de sala',
  'código del lobby',
  'codigo del lobby',
  'código de la partida',
  'codigo de la partida',
  // Portuguese, also as typed without accents
  'código da sala',
  'codigo da sala',
  'código do lobby',
  'codigo do lobby',
  'código da partida',
  'codigo da partida',
  // Italian
  'codice stanza',
  'codice della stanza',
  'codice lobby',
  'codice partita',
  // Polish
  'kod pokoju',
  'kod lobby',
  'kod do lobby',
  // Russian
  'код лобби',
  'код комнаты',
  'код от лобби',
  'код сессии',
  // Ukrainian
  'код лобі',
  'код кімнати',
  'код сесії',
  // Turkish
  'oda kodu',
  'lobi kodu',
  'parti kodu',
  // Korean
  '방 코드',
  '방 번호',
  '로비 코드',
  '파티 코드',
];

/// Lobby code labels in scripts written without spaces. They may touch the
/// words around them and the code itself: 房间号123456.
const List<String> kSpacelessLobbyCodeLabels = <String>[
  // Japanese
  'ルームコード',
  '部屋コード',
  'ロビーコード',
  '部屋番号',
  // Chinese, simplified and traditional
  '房间号',
  '房间码',
  '房间代码',
  '队伍码',
  '房號',
  '房間號',
  '房間碼',
  '房間代碼',
];

/// The one label that alone is weak evidence, so the token after it must
/// look much more like a code. English only: the bare word for "code" in
/// other languages is too ambiguous to guess.
const String kWeakCodeLabel = 'code';

/// Words that may stand directly before [kWeakCodeLabel] in a sentence.
const Set<String> kWeakCodeLeadIns = <String>{
  'the',
  'new',
  'our',
  'my',
  'this',
  "here's",
  'here’s',
};

/// Labels that, with ':' or '=', make the host or IP after them a server.
const List<String> kServerLabels = <String>[
  // English
  'server',
  'ip',
  'address',
  // German
  'serveradresse',
  'adresse',
  // French ('adresse' as in German)
  'serveur',
  'adresse ip',
  // Spanish and Portuguese
  'servidor',
  'dirección',
  'direccion',
  'endereço',
  'endereco',
  // Italian ('server' as in English)
  'indirizzo',
  'indirizzo ip',
  // Polish
  'serwer',
  'adres',
  'adres serwera',
  // Russian
  'сервер',
  'адрес',
  'адрес сервера',
  // Ukrainian ('сервер' as in Russian)
  'адреса',
  'адреса сервера',
  // Turkish ('adres' as in Polish)
  'sunucu',
  'sunucu adresi',
  // Korean
  '서버',
  '주소',
  '서버 주소',
];

/// Server labels in scripts written without spaces.
const List<String> kSpacelessServerLabels = <String>[
  // Japanese
  'サーバー',
  'サーバ',
  'アドレス',
  // Chinese, simplified and traditional
  '服务器',
  '地址',
  '伺服器',
  '位址',
];

/// Small words allowed between a label and its code ("the code is ...").
const Set<String> kCodeFillerWords = <String>{
  'is',
  'ist',
  'est',
  'es',
  'é',
  'è',
};

/// Words in capitals after a label that are talk, not a code.
const Set<String> kCodeStopWords = <String>{
  'PLEASE',
  'HERE',
  'BELOW',
  'ABOVE',
  'WANTED',
  'NEEDED',
  'NEED',
  'ASAP',
  'NOW',
  'JOIN',
  'SOON',
  'LATER',
  'TODAY',
  'TONIGHT',
  'DOWN',
  'DEAD',
  'GONE',
  'SENT',
  'FULL',
  'OPEN',
  'CLOSED',
  'CHANGED',
  'EXPIRED',
  'INVALID',
  'BROKEN',
  'WRONG',
  'WORKS',
  'WORKING',
  'UPDATED',
  'POSTED',
  'SEND',
  'SHARE',
  'GIVE',
  'POST',
  'WHERE',
  'WHAT',
  'WHEN',
  'WITH',
  'FROM',
  'THAT',
  'THIS',
  'NEXT',
  'AGAIN',
  'GUYS',
  'ANYONE',
  'EVERYONE',
  'SOMEONE',
  'THANKS',
  'BITTE',
  'HIER',
  'SVP',
};

/// Regions players write after a complete code ("lobby code ABCDEF EUW").
/// Two-letter ones (EU, NA) are too short to be the other half of a code and
/// need no entry.
const Set<String> kCodeRegionTags = <String>{
  'EUW',
  'EUNE',
  'EMEA',
  'MENA',
  'USA',
  'USE',
  'USW',
  'NAE',
  'NAW',
  'LATAM',
  'LAN',
  'LAS',
  'OCE',
  'APAC',
  'ASIA',
  'SEA',
  'CIS',
};

/// Beginnings of well-known identifiers that are not lobby codes: UTF-8,
/// CVE-2024-1234, SHA256, KB5034441.
const List<String> kCodeRejectedPrefixes = <String>[
  'UTF',
  'ISO',
  'CVE',
  'SHA',
  'RFC',
  'HTTP',
  'HTTPS',
  'KB',
  'COVID',
];
