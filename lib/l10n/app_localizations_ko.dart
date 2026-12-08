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
      '빈칸을 탭해 선택한 다음 기호를 탭하세요. 기호를 빈칸으로 드래그할 수도 있습니다. 기호를 삭제하려면 두 번 탭하거나 보드 밖으로 드래그하세요.';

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
      '네 개의 숫자가 이 순서대로 주어집니다. 첫 숫자 앞, 숫자 사이, 마지막 숫자 뒤의 빈칸에 기호를 넣어 = 양쪽이 같아지게 만드세요.\n\n• 빈칸을 탭해 선택하고(강조 표시됨) 기호를 탭하면 그 자리에 들어갑니다. 기호를 빈칸으로 바로 드래그해도 됩니다.\n• 식은 빈 상태로 시작합니다. =는 가운데에 고정되어 있지 않으니 등식이 성립하는 자리에 넣으세요.\n• 빈칸은 숫자를 이어 붙입니다. 3과 4가 나란히 있으면 34가 됩니다.\n• 기호를 지우려면 식 밖으로 드래그하세요. 실행 취소는 마지막 변경을 되돌립니다.\n• 초급에서는 제곱근, 세제곱근, 팩토리얼, 거듭제곱, 절댓값, 내림, 올림을 쓸 수 있습니다. 나누어떨어지지 않는 나눗셈도 이 난이도에서만 가능합니다.\n• 중급에서는 내림과 올림이 빠집니다. 고급에서는 제곱근, 팩토리얼, 절댓값이 남습니다. 최상급에서는 +, −, ×, ÷, 괄호, 절댓값만 쓸 수 있습니다.\n• 건너뛰기를 누르면 숫자가 바뀝니다. 이미 푼 숫자는 다시 나오지 않습니다.\n• 계정 없이도 플레이할 수 있습니다. 계정 탭에서 로그인하면 진행 상황을 클라우드에 저장합니다.\n• 막혔나요? 전구를 누르면 힌트를 최대 3개까지 볼 수 있습니다. 힌트 하나마다 그 숫자에서 1점이 차감됩니다.\n• 컴퓨터에서는 기호를 직접 입력하고, ← →로 빈칸을 고르고, Backspace로 지우고, Ctrl+Z로 실행 취소하고, Enter로 확인할 수 있습니다.\n• 레벨은 두 가지입니다: 도구(사용할 수 있는 기호)와 숫자(교수님의 복잡도 목록에 따른 숫자의 난이도). 모든 숫자에 난이도 배지가 표시되며, 어려운 숫자일수록 보너스 점수를 줍니다.\n• 식에 있는 기호를 두 번 탭하면 삭제됩니다.\n• 최선의 풀이 모드: 기호마다 비용이 있습니다(+ − 1; × ÷ 2; ** ! √ ∛ 및 괄호 3). 합계가 낮을수록 가장 간단한 풀이에 가까우며 점수를 더 많이 받습니다.';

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

  @override
  String notEqualValues(String left, String right) {
    return '아직 같지 않습니다: 왼쪽은 $left, 오른쪽은 $right입니다.';
  }

  @override
  String get errorDivByZero => '0으로 나눌 수 없습니다.';

  @override
  String get errorNegativeRoot => '음수의 제곱근이 있습니다.';

  @override
  String get errorFactorial => '팩토리얼(!)은 0부터 20까지의 정수에만 쓸 수 있습니다.';

  @override
  String get errorUnbalanced => '괄호와 | 기호를 확인하세요. 연 것은 모두 닫아야 합니다.';

  @override
  String get errorMissingNumber => '옆에 숫자가 없는 기호가 있습니다.';

  @override
  String get hint => '힌트';

  @override
  String hintTitle(int level, int total) {
    return '힌트 $level/$total';
  }

  @override
  String get moreHint => '힌트 더 보기';

  @override
  String get hintCostNote => '힌트 하나마다 이 숫자에서 1점이 차감됩니다.';

  @override
  String get hintNoMore => '이것이 전체 해답입니다. 식을 완성하고 확인을 탭하세요.';

  @override
  String get hintUnavailable => '이 숫자에는 힌트가 없습니다.';

  @override
  String pointsGained(int points) {
    return '+$points점';
  }

  @override
  String get tutorialStep1Title => '네 개의 숫자';

  @override
  String get tutorialStep1Body => '숫자의 순서는 항상 그대로입니다. 숫자 사이 빈칸에 기호만 넣으면 됩니다.';

  @override
  String get tutorialStep2Title => '빈칸을 고르고, 기호를 고르세요';

  @override
  String get tutorialStep2Body =>
      '빈칸을 탭하고(강조 표시됨) 아래 기호를 탭하세요. 기호를 빈칸으로 바로 드래그해도 됩니다.';

  @override
  String get tutorialStep3Title => '등식을 완성하세요';

  @override
  String get tutorialStep3Body =>
      '=를 하나 넣어 양쪽 값을 같게 만든 뒤 확인을 탭하세요. 막히면 힌트나 건너뛰기를 쓰세요.';

  @override
  String get tutorialNext => '다음';

  @override
  String get tutorialDone => '시작하기!';

  @override
  String get tutorialSkip => '튜토리얼 건너뛰기';

  @override
  String get showTutorial => '튜토리얼 보기';

  @override
  String get progressByLevel => '난이도별 해결';

  @override
  String progressLevelCount(int solved, int total) {
    return '$solved / $total';
  }

  @override
  String get progressMapTitle => '1000–9999 숫자 지도';

  @override
  String get progressMapHint => '각 칸은 하나의 숫자입니다. 해결한 칸을 탭하면 내 풀이를 볼 수 있습니다.';

  @override
  String get legendNotYet => '미해결';

  @override
  String get appearance => '화면 모드';

  @override
  String get palette => '팔레트';

  @override
  String get presetChalk => '칠판';

  @override
  String get fontHandwritten => '손글씨';

  @override
  String get customColorHint => '휠을 드래그해 색을 고르세요. 아래 막대로 어두운 정도를 정합니다.';

  @override
  String get fontSizePreview => '텍스트가 이렇게 보입니다.';

  @override
  String get soundEffects => '효과음';

  @override
  String get music => '음악';

  @override
  String get musicOn => '음악 켜기';

  @override
  String get musicOff => '음악 끄기';

  @override
  String get modeTitle => '게임 모드';

  @override
  String get modeClassic => '클래식';

  @override
  String get modeClassicDesc => '내 난이도에 맞는 무작위 숫자. 풀 때마다 점수를 얻습니다.';

  @override
  String get modeDaily => '일일 챌린지';

  @override
  String get modeDailyDesc => '오늘은 모두에게 같은 숫자. 빨리 풀어 순위를 올리세요.';

  @override
  String get modeTimeAttack => '타임 어택';

  @override
  String get modeTimeAttackDesc => '3분: 최대한 많은 숫자를 풀어 보세요.';

  @override
  String get modeZen => '젠';

  @override
  String get modeZenDesc => '점수도 압박도 없고 힌트는 자유롭게. 그냥 연습하세요.';

  @override
  String get modeChosen => '숫자 선택';

  @override
  String get modeChosenDesc => '1000부터 9999 사이의 숫자를 입력하고 풀어 보세요.';

  @override
  String get modeStreak => '연속 정답';

  @override
  String get modeStreakDesc => '건너뛰기나 힌트 없이 연속으로 풀기: 3연속마다 점수가 배로 늘어납니다.';

  @override
  String get timeLeft => '남은 시간';

  @override
  String runSolved(int count) {
    return '해결: $count';
  }

  @override
  String get timeUp => '시간 종료!';

  @override
  String timeAttackResult(int count) {
    return '3분 동안 $count개의 숫자를 풀었습니다.';
  }

  @override
  String bestRun(int count) {
    return '기록: $count';
  }

  @override
  String get playAgain => '다시 하기';

  @override
  String get backToClassic => '클래식으로 돌아가기';

  @override
  String streakLabel(int count, int mult) {
    return '연속 $count · ×$mult';
  }

  @override
  String streakBest(int count) {
    return '최고: $count';
  }

  @override
  String get zenLabel => '젠 모드: 점수 없음, 힌트 자유.';

  @override
  String dailyLabel(String date) {
    return '일일 챌린지 · $date';
  }

  @override
  String dailyTimer(String time) {
    return '시간: $time';
  }

  @override
  String get dailyDoneTitle => '챌린지 완료!';

  @override
  String dailyDoneBody(String time) {
    return '오늘 기록: $time. 내일 새로운 숫자로 다시 도전하세요.';
  }

  @override
  String get dailyRanking => '오늘의 순위';

  @override
  String get dailyEmpty => '아직 아무도 풀지 못했습니다. 첫 번째가 되어 보세요!';

  @override
  String get dailyGuest => '순위에 오르려면 로그인하세요.';

  @override
  String get dailyHintPenalty => '힌트 하나마다 시간에 30초가 더해집니다.';

  @override
  String get rankingError => '순위를 불러올 수 없습니다. 연결을 확인하세요.';

  @override
  String get dailyYou => '나';

  @override
  String get chosenTitle => '숫자 선택';

  @override
  String get chosenField => '1000~9999 사이 숫자';

  @override
  String get chosenInvalid => '1000부터 9999 사이의 숫자를 입력하세요.';

  @override
  String get chosenUnsolvable => '이 숫자는 이 난이도에서 해가 없습니다. 더 쉬운 난이도를 시도해 보세요.';

  @override
  String get chosenPlay => '플레이';

  @override
  String get chosenAgain => '다른 숫자 선택';

  @override
  String get alreadySolvedNoPoints => '이미 푼 숫자라서 새 점수는 없습니다.';

  @override
  String pointsMultiplier(int points, int mult) {
    return '+$points점 (×$mult)';
  }

  @override
  String get hintsOff => '이 모드에서는 힌트를 쓸 수 없습니다.';

  @override
  String get toolsLevel => '도구';

  @override
  String get numberLevelTitle => '숫자';

  @override
  String get toolsLevelHelp => '사용할 수 있는 기호.';

  @override
  String get numberLevelHelp => '복잡도로 본 숫자 자체의 난이도.';

  @override
  String get numberAny => '전체';

  @override
  String get numberEasy => '쉬움';

  @override
  String get numberIntermediate => '보통';

  @override
  String get numberHard => '어려움';

  @override
  String get numberVeryHard => '매우 어려움';

  @override
  String get numberHardest => '최고 난도';

  @override
  String complexityRange(int from, int to) {
    return '복잡도 $from–$to';
  }

  @override
  String complexityValue(int value) {
    return '복잡도 $value';
  }

  @override
  String get hardestDesc => '알려진 간단한 풀이 목록에 없음';

  @override
  String get anyDesc => '아무 숫자나 나옵니다. 배지로 난이도를 알 수 있어요.';

  @override
  String numbersCount(int count) {
    return '숫자 $count개';
  }

  @override
  String get noneForTools => '이 도구로는 없음';

  @override
  String numberBonus(int points) {
    return '보너스: +$points점';
  }

  @override
  String get modeBest => '최선의 풀이';

  @override
  String get modeBestDesc =>
      '가장 저렴한 기호로 푸세요. 가장 간단한 풀이에 가까울수록 점수가 많아집니다(최대 10점).';

  @override
  String bestTarget(int target) {
    return '목표: 복잡도 $target';
  }

  @override
  String bestCurrent(int value) {
    return '내 풀이: $value';
  }

  @override
  String get costLabel => '기호별 비용';

  @override
  String get bestOptimal => '최적의 풀이!';

  @override
  String bestResult(int value, int target) {
    return '내 복잡도는 $value, 가능한 최선은 $target입니다.';
  }

  @override
  String get tryImprove => '개선해 보기';
}
