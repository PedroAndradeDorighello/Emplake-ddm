// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Korean (`ko`).
class AppLocalizationsKo extends AppLocalizations {
  AppLocalizationsKo([String locale = 'ko']) : super(locale);

  @override
  String get appTitle => 'Emplake';

  @override
  String get teamMembers => 'Pedro & 파트너';

  @override
  String get loginSubtitle => '네 개의 숫자로 참인 등식을 만드세요';

  @override
  String get signInEmail => '이메일로 로그인';

  @override
  String get signIn => '로그인';

  @override
  String get register => '회원가입';

  @override
  String get orSignInWith => '또는 다음으로 로그인';

  @override
  String get signInGoogle => 'Google로 로그인';

  @override
  String get signOut => '로그아웃';

  @override
  String get continueAsGuest => '계정 없이 플레이';

  @override
  String get authFieldsRequired => '이메일과 비밀번호를 입력하세요.';

  @override
  String get passwordTooShort => '비밀번호는 6자 이상이어야 합니다.';

  @override
  String get email => '이메일';

  @override
  String get password => '비밀번호';

  @override
  String get language => '언어';

  @override
  String get navGame => '플레이';

  @override
  String get navProgress => '기록';

  @override
  String get navHelp => '도움말';

  @override
  String get navSettings => '설정';

  @override
  String get difficulty => '난이도';

  @override
  String get easy => '초급';

  @override
  String get intermediate => '중급';

  @override
  String get advanced => '고급';

  @override
  String get hard => '최상급';

  @override
  String get verify => '확인';

  @override
  String get skip => '건너뛰기';

  @override
  String get clear => '지우기';

  @override
  String get nextPuzzle => '다음';

  @override
  String get showSolutionSteps => '풀이 보기';

  @override
  String get hideSolutionSteps => '풀이 숨기기';

  @override
  String get correct => '정답! 등식이 성립합니다.';

  @override
  String get incorrect => '같지 않습니다. 다시 해 보세요.';

  @override
  String get nonIntegerDivision => '나누어떨어지지 않는 나눗셈은 초급에서만 가능합니다.';

  @override
  String get invalidExpression => '잘못된 식입니다.';

  @override
  String get missingEquals => '등호(=)를 정확히 하나 넣으세요.';

  @override
  String get selectSlot =>
      '빈칸을 탭해 선택한 다음 기호를 탭하세요. 기호를 빈칸으로 드래그할 수도 있습니다. 기호를 보드 밖으로 드래그하면 삭제됩니다.';

  @override
  String get latexPreview => 'LaTeX 미리보기';

  @override
  String get copyLatex => 'LaTeX 복사';

  @override
  String get latexCopied => 'LaTeX가 복사되었습니다';

  @override
  String get score => '점수';

  @override
  String get solvedCount => '해결';

  @override
  String get skippedCount => '건너뜀';

  @override
  String get noSolvedYet => '아직 푼 퍼즐이 없습니다.';

  @override
  String get yourSolution => '내 풀이';

  @override
  String get noSolutionSaved => '이 숫자에 저장된 풀이가 없습니다.';

  @override
  String get tapSolvedHint => '푼 숫자를 탭하면 내 풀이를 볼 수 있습니다.';

  @override
  String get loadingProgress => '진행 상황을 불러오는 중…';

  @override
  String get settingsTitle => '설정';

  @override
  String get themeMode => '테마';

  @override
  String get themeSystem => '시스템';

  @override
  String get themeLight => '라이트';

  @override
  String get themeDark => '다크';

  @override
  String get fontSize => '글자 크기';

  @override
  String get fontFamily => '글꼴';

  @override
  String get seedColor => '시드 색상';

  @override
  String get presetTheme => '프리셋 테마';

  @override
  String get schemeStyle => '색상 스타일';

  @override
  String get moreThemeOptions => '테마 옵션 더보기';

  @override
  String get schemeTonalSpot => '톤 스팟';

  @override
  String get schemeFidelity => '충실도';

  @override
  String get schemeMonochrome => '모노크롬';

  @override
  String get schemeNeutral => '뉴트럴';

  @override
  String get schemeVibrant => '비비드';

  @override
  String get schemeExpressive => '익스프레시브';

  @override
  String get schemeContent => '콘텐츠';

  @override
  String get schemeRainbow => '레인보우';

  @override
  String get schemeFruitSalad => '과일 샐러드';

  @override
  String get sound => '소리';

  @override
  String get soundOn => '켜기';

  @override
  String get soundOff => '끄기';

  @override
  String get soundVolume => '볼륨';

  @override
  String get helpTitle => '게임 방법';

  @override
  String get helpBody =>
      '네 개의 숫자가 이 순서대로 주어집니다. 첫 숫자 앞, 숫자 사이, 마지막 숫자 뒤의 빈칸에 기호를 넣어 = 양쪽이 같아지게 만드세요.\n\n• 빈칸을 탭해 선택하고(강조 표시됨) 기호를 탭하면 그 자리에 들어갑니다. 기호를 빈칸으로 바로 드래그해도 됩니다.\n• 식은 빈 상태로 시작합니다. =는 가운데에 고정되어 있지 않으니 등식이 성립하는 자리에 넣으세요.\n• 빈칸은 숫자를 이어 붙입니다. 3과 4가 나란히 있으면 34가 됩니다.\n• 기호를 지우려면 식 밖으로 드래그하세요. 실행 취소는 마지막 변경을 되돌립니다.\n• 초급에서는 제곱근, 세제곱근, 팩토리얼, 거듭제곱, 절댓값, 내림, 올림을 쓸 수 있습니다. 나누어떨어지지 않는 나눗셈도 이 난이도에서만 가능합니다.\n• 중급에서는 내림과 올림이 빠집니다. 고급에서는 제곱근, 팩토리얼, 절댓값이 남습니다. 최상급에서는 +, −, ×, ÷, 괄호, 절댓값만 쓸 수 있습니다.\n• 건너뛰기를 누르면 숫자가 바뀝니다. 이미 푼 숫자는 다시 나오지 않습니다.\n• 계정 없이도 플레이할 수 있습니다. 계정 탭에서 로그인하면 진행 상황을 클라우드에 저장합니다.';

  @override
  String get operatorsForLevel => '이 난이도의 연산자';

  @override
  String get puzzleNumber => '숫자';

  @override
  String get guestBanner => '게스트로 플레이 중 — 진행 상황은 이 기기에 저장되며 로그인하면 계정으로 옮겨집니다.';

  @override
  String get firebaseMissing => 'Firebase가 설정되지 않았습니다. 오프라인 게스트 모드를 사용합니다.';

  @override
  String get fontRoboto => 'Roboto';

  @override
  String get fontGaramond => 'Garamond';

  @override
  String get fontHelvetica => 'Helvetica 스타일';

  @override
  String get fontMono => 'Courier';

  @override
  String get presetOcean => '오션 포지';

  @override
  String get presetEmber => '잉걸불';

  @override
  String get presetForest => '숲';

  @override
  String get presetSlate => '슬레이트';

  @override
  String get presetCustom => '사용자 지정 시드';

  @override
  String get navAccount => '계정';

  @override
  String get accountTitle => '계정';

  @override
  String get signedInAs => '로그인 계정';

  @override
  String get guestAccount => '게스트';

  @override
  String get guestAccountBody =>
      '계정 없이 플레이하고 있습니다. 로그인하면 진행 상황을 클라우드에 저장하고 어느 기기에서든 이어서 할 수 있습니다.';

  @override
  String get signInOrRegister => '로그인 또는 계정 만들기';

  @override
  String get signOutConfirmTitle => '로그아웃할까요?';

  @override
  String get signOutConfirmBody =>
      '진행 상황은 클라우드에 저장되어 있습니다. 로그아웃하면 게스트로 계속 플레이합니다.';

  @override
  String get cancel => '취소';

  @override
  String get undo => '실행 취소';

  @override
  String get back => '뒤로';

  @override
  String get chooseLanguage => '언어 선택';

  @override
  String get signInMethod => '로그인 방법';

  @override
  String get methodGoogle => 'Google';

  @override
  String get methodEmail => '이메일과 비밀번호';

  @override
  String get loginOptional => '로그인은 선택 사항입니다. 계정을 만들면 진행 상황을 클라우드에 보관할 수 있습니다.';
}
