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
  String get selectSlot => '点击一个空位将其选中，再点击一个符号。也可以把符号拖到空位中。把符号拖出面板即可移除。';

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
      '你会按顺序得到四个数字。在第一个数字之前、数字之间以及最后一个数字之后的空位放入符号，直到 = 两边相等。\n\n• 点击空位将其选中（会高亮显示），再点击符号放入。也可以直接把符号拖进空位。\n• 表达式一开始是空的。= 不会固定在中间：请把它放在能让等式成立的位置。\n• 空位会把数字连在一起。3 和 4 相邻就是 34。\n• 要移除符号，把它拖出表达式。撤销会取消你上一步的操作。\n• 简单难度加入平方根、立方根、阶乘、乘方、绝对值、向下取整和向上取整。只有这个难度允许非整数除法。\n• 中等难度去掉向下取整和向上取整。进阶保留平方根、阶乘和绝对值。困难保留 +、−、×、÷、括号和绝对值。\n• 跳过会换一个数字。已解出的数字不会再出现。\n• 无需账号即可游玩。在“账号”标签页登录，即可把进度保存到云端。';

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
}
