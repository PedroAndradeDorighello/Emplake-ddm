// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Chinese (`zh`).
class AppLocalizationsZh extends AppLocalizations {
  AppLocalizationsZh([String locale = 'zh']) : super(locale);

  @override
  String get appTitle => 'Emplake';

  @override
  String get teamMembers => 'Pedro & 伙伴';

  @override
  String get loginSubtitle => '用四个数字组成成立的等式';

  @override
  String get signInEmail => '使用邮箱登录';

  @override
  String get signIn => '登录';

  @override
  String get register => '注册';

  @override
  String get orSignInWith => '或使用以下方式登录';

  @override
  String get signInGoogle => '使用 Google 登录';

  @override
  String get signOut => '退出登录';

  @override
  String get continueAsGuest => '免登录游玩';

  @override
  String get authFieldsRequired => '请输入邮箱和密码。';

  @override
  String get passwordTooShort => '密码至少需要 6 个字符。';

  @override
  String get email => '邮箱';

  @override
  String get password => '密码';

  @override
  String get language => '语言';

  @override
  String get navGame => '游戏';

  @override
  String get navProgress => '进度';

  @override
  String get navHelp => '帮助';

  @override
  String get navSettings => '设置';

  @override
  String get difficulty => '难度';

  @override
  String get easy => '简单';

  @override
  String get intermediate => '中等';

  @override
  String get advanced => '进阶';

  @override
  String get hard => '困难';

  @override
  String get verify => '检查';

  @override
  String get skip => '跳过';

  @override
  String get clear => '清除';

  @override
  String get nextPuzzle => '下一题';

  @override
  String get showSolutionSteps => '显示步骤';

  @override
  String get hideSolutionSteps => '隐藏步骤';

  @override
  String get correct => '正确！等式成立。';

  @override
  String get incorrect => '两边不相等，再试一次。';

  @override
  String get nonIntegerDivision => '只有简单难度允许非整数除法。';

  @override
  String get invalidExpression => '表达式无效。';

  @override
  String get missingEquals => '请恰好放置一个等号（=）。';

  @override
  String get selectSlot => '点击一个空位将其选中，再点击一个符号。也可以把符号拖到空位中。要移除符号，双击它或把它拖出面板。';

  @override
  String get latexPreview => 'LaTeX 预览';

  @override
  String get copyLatex => '复制 LaTeX';

  @override
  String get latexCopied => '已复制 LaTeX';

  @override
  String get score => '得分';

  @override
  String get solvedCount => '已解出';

  @override
  String get skippedCount => '已跳过';

  @override
  String get noSolvedYet => '还没有解出任何题目。';

  @override
  String get yourSolution => '你的解法';

  @override
  String get noSolutionSaved => '这个数字没有保存的解法。';

  @override
  String get tapSolvedHint => '点击已解出的数字，查看你的解法。';

  @override
  String get loadingProgress => '正在加载进度…';

  @override
  String get settingsTitle => '设置';

  @override
  String get themeMode => '主题';

  @override
  String get themeSystem => '跟随系统';

  @override
  String get themeLight => '浅色';

  @override
  String get themeDark => '深色';

  @override
  String get fontSize => '字号';

  @override
  String get fontFamily => '字体';

  @override
  String get seedColor => '种子色';

  @override
  String get presetTheme => '预设主题';

  @override
  String get schemeStyle => '配色风格';

  @override
  String get moreThemeOptions => '更多主题选项';

  @override
  String get schemeTonalSpot => '色调点缀';

  @override
  String get schemeFidelity => '保真';

  @override
  String get schemeMonochrome => '单色';

  @override
  String get schemeNeutral => '中性';

  @override
  String get schemeVibrant => '鲜艳';

  @override
  String get schemeExpressive => '表现力';

  @override
  String get schemeContent => '内容';

  @override
  String get schemeRainbow => '彩虹';

  @override
  String get schemeFruitSalad => '水果沙拉';

  @override
  String get sound => '声音';

  @override
  String get soundOn => '开';

  @override
  String get soundOff => '关';

  @override
  String get soundVolume => '音量';

  @override
  String get helpTitle => '玩法说明';

  @override
  String get helpBody =>
      '你会按顺序得到四个数字。在第一个数字之前、数字之间以及最后一个数字之后的空位放入符号，直到 = 两边相等。\n\n• 点击空位将其选中（会高亮显示），再点击符号放入。也可以直接把符号拖进空位。\n• 表达式一开始是空的。= 不会固定在中间：请把它放在能让等式成立的位置。\n• 空位会把数字连在一起。3 和 4 相邻就是 34。\n• 要移除符号，把它拖出表达式。撤销会取消你上一步的操作。\n• 简单难度加入平方根、立方根、阶乘、乘方、绝对值、向下取整和向上取整。只有这个难度允许非整数除法。\n• 中等难度去掉向下取整和向上取整。进阶保留平方根、阶乘和绝对值。困难保留 +、−、×、÷、括号和绝对值。\n• 跳过会换一个数字。已解出的数字不会再出现。\n• 无需账号即可游玩。在“账号”标签页登录，即可把进度保存到云端。\n• 卡住了？灯泡最多可提供 3 条提示；每条提示会让这个数字扣 1 分。\n• 在电脑上可以直接输入符号，用 ← → 选择空位，Backspace 删除，Ctrl+Z 撤销，Enter 检查。\n• 有两种等级：工具（可以使用哪些符号）和数字（数字有多难，依据教授的复杂度列表）。每个数字都会显示难度徽章，越难的数字奖励分越多。\n• 双击算式中的符号即可移除。\n• 最佳解模式：每个符号都有代价（+ − 1；× ÷ 2；** ! √ ∛ 和括号 3）。总和越低，就越接近最简解，得分也越多。';

  @override
  String get operatorsForLevel => '本难度可用运算符';

  @override
  String get puzzleNumber => '数字';

  @override
  String get guestBanner => '正在以游客身份游玩——进度保存在本设备上，登录后会转移到你的账号。';

  @override
  String get firebaseMissing => '未配置 Firebase，正在使用离线游客模式。';

  @override
  String get fontRoboto => 'Roboto';

  @override
  String get fontGaramond => 'Garamond';

  @override
  String get fontHelvetica => '类 Helvetica';

  @override
  String get fontMono => 'Courier';

  @override
  String get presetOcean => '海洋熔炉';

  @override
  String get presetEmber => '余烬';

  @override
  String get presetForest => '森林';

  @override
  String get presetSlate => '石板';

  @override
  String get presetCustom => '自定义种子色';

  @override
  String get navAccount => '账号';

  @override
  String get accountTitle => '账号';

  @override
  String get signedInAs => '当前登录';

  @override
  String get guestAccount => '游客';

  @override
  String get guestAccountBody => '你正在免登录游玩。登录后可将进度保存到云端，并在任何设备上继续。';

  @override
  String get signInOrRegister => '登录或创建账号';

  @override
  String get signOutConfirmTitle => '退出登录？';

  @override
  String get signOutConfirmBody => '你的进度已保存在云端。退出后将以游客身份继续游玩。';

  @override
  String get cancel => '取消';

  @override
  String get undo => '撤销';

  @override
  String get back => '返回';

  @override
  String get chooseLanguage => '选择语言';

  @override
  String get signInMethod => '登录方式';

  @override
  String get methodGoogle => 'Google';

  @override
  String get methodEmail => '邮箱和密码';

  @override
  String get loginOptional => '登录是可选的。创建账号即可把进度保存在云端。';

  @override
  String notEqualValues(String left, String right) {
    return '还不相等：左边是 $left，右边是 $right。';
  }

  @override
  String get errorDivByZero => '不能除以零。';

  @override
  String get errorNegativeRoot => '出现了负数的平方根。';

  @override
  String get errorFactorial => '阶乘（!）只能用于 0 到 20 的整数。';

  @override
  String get errorUnbalanced => '检查括号和 | 竖线：每个打开的都必须关闭。';

  @override
  String get errorMissingNumber => '有个符号旁边缺少数字。';

  @override
  String get hint => '提示';

  @override
  String hintTitle(int level, int total) {
    return '提示 $level/$total';
  }

  @override
  String get moreHint => '再来一条提示';

  @override
  String get hintCostNote => '每条提示会让这个数字扣 1 分。';

  @override
  String get hintNoMore => '这就是完整答案。把它摆出来，然后点击检查。';

  @override
  String get hintUnavailable => '这个数字没有可用的提示。';

  @override
  String pointsGained(int points) {
    return '+$points 分';
  }

  @override
  String get tutorialStep1Title => '你的四个数字';

  @override
  String get tutorialStep1Body => '这些数字的顺序始终不变。你只需在它们之间的空位放入符号。';

  @override
  String get tutorialStep2Title => '先选空位，再选符号';

  @override
  String get tutorialStep2Body => '点击一个空位（会高亮显示），再点击下方的符号。也可以直接把符号拖进空位。';

  @override
  String get tutorialStep3Title => '让等式成立';

  @override
  String get tutorialStep3Body => '放一个 =，让两边的值相等，然后点击检查。卡住了？使用提示或跳过。';

  @override
  String get tutorialNext => '下一步';

  @override
  String get tutorialDone => '开始游戏！';

  @override
  String get tutorialSkip => '跳过教程';

  @override
  String get showTutorial => '显示教程';

  @override
  String get progressByLevel => '各难度已解出';

  @override
  String progressLevelCount(int solved, int total) {
    return '$solved/$total';
  }

  @override
  String get progressMapTitle => '数字 1000–9999 地图';

  @override
  String get progressMapHint => '每个方块代表一个数字。点击已解出的方块查看你的答案。';

  @override
  String get legendNotYet => '未解出';

  @override
  String get appearance => '外观';

  @override
  String get palette => '配色';

  @override
  String get presetChalk => '黑板';

  @override
  String get fontHandwritten => '手写体';

  @override
  String get customColorHint => '在色轮上拖动以选择颜色。下方的滑块用于调整深浅。';

  @override
  String get fontSizePreview => '文字将会是这个样子。';

  @override
  String get soundEffects => '音效';

  @override
  String get music => '音乐';

  @override
  String get musicOn => '开启音乐';

  @override
  String get musicOff => '关闭音乐';

  @override
  String get modeTitle => '游戏模式';

  @override
  String get modeClassic => '经典';

  @override
  String get modeClassicDesc => '按你的难度随机出题。每次解出都得分。';

  @override
  String get modeDaily => '每日挑战';

  @override
  String get modeDailyDesc => '今天所有人都是同一个数字。解得越快，排名越高。';

  @override
  String get modeTimeAttack => '限时挑战';

  @override
  String get modeTimeAttackDesc => '3 分钟：尽可能多地解出数字。';

  @override
  String get modeZen => '禅';

  @override
  String get modeZenDesc => '没有分数，没有压力，提示随便用。只为练习。';

  @override
  String get modeChosen => '自选数字';

  @override
  String get modeChosenDesc => '输入 1000 到 9999 之间的任意数字，试着解出它。';

  @override
  String get modeStreak => '连胜';

  @override
  String get modeStreakDesc => '连续解出，不跳过、不用提示：每连续 3 次，得分倍数提升。';

  @override
  String get timeLeft => '剩余时间';

  @override
  String runSolved(int count) {
    return '已解出：$count';
  }

  @override
  String get timeUp => '时间到！';

  @override
  String timeAttackResult(int count) {
    return '你在 3 分钟内解出了 $count 个数字。';
  }

  @override
  String bestRun(int count) {
    return '纪录：$count';
  }

  @override
  String get playAgain => '再玩一次';

  @override
  String get backToClassic => '返回经典模式';

  @override
  String streakLabel(int count, int mult) {
    return '连胜 $count · ×$mult';
  }

  @override
  String streakBest(int count) {
    return '最佳：$count';
  }

  @override
  String get zenLabel => '禅模式：不计分，提示随便用。';

  @override
  String dailyLabel(String date) {
    return '每日挑战 · $date';
  }

  @override
  String dailyTimer(String time) {
    return '用时：$time';
  }

  @override
  String get dailyDoneTitle => '挑战完成！';

  @override
  String dailyDoneBody(String time) {
    return '你今天的用时：$time。明天再来挑战新数字。';
  }

  @override
  String get dailyRanking => '今日排名';

  @override
  String get dailyEmpty => '还没有人解出。来做第一个吧！';

  @override
  String get dailyGuest => '登录后即可进入排名。';

  @override
  String get dailyHintPenalty => '每条提示会给你的用时加 30 秒。';

  @override
  String get rankingError => '无法加载排名。请检查网络连接。';

  @override
  String get dailyYou => '你';

  @override
  String get chosenTitle => '选择数字';

  @override
  String get chosenField => '1000 到 9999 之间的数字';

  @override
  String get chosenInvalid => '请输入 1000 到 9999 之间的数字。';

  @override
  String get chosenUnsolvable => '这个数字在当前难度下无解。试试更简单的难度。';

  @override
  String get chosenPlay => '开始';

  @override
  String get chosenAgain => '换一个';

  @override
  String get alreadySolvedNoPoints => '你已经解出过这个数字，不再得分。';

  @override
  String pointsMultiplier(int points, int mult) {
    return '+$points 分（×$mult）';
  }

  @override
  String get hintsOff => '此模式下没有提示。';

  @override
  String get toolsLevel => '工具';

  @override
  String get numberLevelTitle => '数字';

  @override
  String get toolsLevelHelp => '你可以使用哪些符号。';

  @override
  String get numberLevelHelp => '数字本身有多难，按复杂度划分。';

  @override
  String get numberAny => '任意';

  @override
  String get numberEasy => '简单';

  @override
  String get numberIntermediate => '中等';

  @override
  String get numberHard => '困难';

  @override
  String get numberVeryHard => '很难';

  @override
  String get numberHardest => '最难';

  @override
  String complexityRange(int from, int to) {
    return '复杂度 $from–$to';
  }

  @override
  String complexityValue(int value) {
    return '复杂度 $value';
  }

  @override
  String get hardestDesc => '不在已知简单解法列表中';

  @override
  String get anyDesc => '任意数字；徽章会显示它的难度。';

  @override
  String numbersCount(int count) {
    return '$count 个数字';
  }

  @override
  String get noneForTools => '这些工具下没有可用数字';

  @override
  String numberBonus(int points) {
    return '奖励：+$points 分';
  }

  @override
  String get modeBest => '最佳解';

  @override
  String get modeBestDesc => '用代价最低的符号解题。越接近最简解，得分越多（最多 10 分）。';

  @override
  String bestTarget(int target) {
    return '目标：复杂度 $target';
  }

  @override
  String bestCurrent(int value) {
    return '你的：$value';
  }

  @override
  String get costLabel => '每个符号的代价';

  @override
  String get bestOptimal => '最优解！';

  @override
  String bestResult(int value, int target) {
    return '你的复杂度为 $value；最佳可能为 $target。';
  }

  @override
  String get tryImprove => '尝试改进';
}
