// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Japanese (`ja`).
class AppLocalizationsJa extends AppLocalizations {
  AppLocalizationsJa([String locale = 'ja']) : super(locale);

  @override
  String get appTitle => 'Emplake';

  @override
  String get teamMembers => 'Pedro & パートナー';

  @override
  String get loginSubtitle => '4つの数字で正しい等式を作ろう';

  @override
  String get signInEmail => 'メールでログイン';

  @override
  String get signIn => 'ログイン';

  @override
  String get register => '新規登録';

  @override
  String get orSignInWith => 'または次の方法でログイン';

  @override
  String get signInGoogle => 'Google でログイン';

  @override
  String get signOut => 'ログアウト';

  @override
  String get continueAsGuest => 'アカウントなしでプレイ';

  @override
  String get authFieldsRequired => 'メールアドレスとパスワードを入力してください。';

  @override
  String get passwordTooShort => 'パスワードは6文字以上にしてください。';

  @override
  String get email => 'メールアドレス';

  @override
  String get password => 'パスワード';

  @override
  String get language => '言語';

  @override
  String get navGame => 'プレイ';

  @override
  String get navProgress => '進捗';

  @override
  String get navHelp => 'ヘルプ';

  @override
  String get navSettings => '設定';

  @override
  String get difficulty => '難易度';

  @override
  String get easy => '初級';

  @override
  String get intermediate => '中級';

  @override
  String get advanced => '上級';

  @override
  String get hard => '難関';

  @override
  String get verify => '判定';

  @override
  String get skip => 'スキップ';

  @override
  String get clear => 'リセット';

  @override
  String get nextPuzzle => '次へ';

  @override
  String get showSolutionSteps => '手順を表示';

  @override
  String get hideSolutionSteps => '手順を隠す';

  @override
  String get correct => '正解！等式が成り立っています。';

  @override
  String get incorrect => '等しくありません。もう一度挑戦しよう。';

  @override
  String get nonIntegerDivision => '割り切れない割り算は初級でのみ使えます。';

  @override
  String get invalidExpression => '無効な式です。';

  @override
  String get missingEquals => '等号（=）をちょうど1つ置いてください。';

  @override
  String get selectSlot =>
      'すき間をタップして選び、記号をタップします。記号をすき間にドラッグすることもできます。記号を削除するには、ダブルタップするか盤面の外へドラッグします。';

  @override
  String get latexPreview => 'LaTeX プレビュー';

  @override
  String get copyLatex => 'LaTeX をコピー';

  @override
  String get latexCopied => 'LaTeX をコピーしました';

  @override
  String get score => 'スコア';

  @override
  String get solvedCount => 'クリア';

  @override
  String get skippedCount => 'スキップ';

  @override
  String get noSolvedYet => 'まだ解いた問題はありません。';

  @override
  String get yourSolution => 'あなたの解答';

  @override
  String get noSolutionSaved => 'この数字の解答は保存されていません。';

  @override
  String get tapSolvedHint => '解いた数字をタップすると解答を表示します。';

  @override
  String get loadingProgress => '進捗を読み込み中…';

  @override
  String get settingsTitle => '設定';

  @override
  String get themeMode => 'テーマ';

  @override
  String get themeSystem => 'システム';

  @override
  String get themeLight => 'ライト';

  @override
  String get themeDark => 'ダーク';

  @override
  String get fontSize => '文字サイズ';

  @override
  String get fontFamily => 'フォント';

  @override
  String get seedColor => 'シードカラー';

  @override
  String get presetTheme => 'プリセットテーマ';

  @override
  String get schemeStyle => 'カラースタイル';

  @override
  String get moreThemeOptions => 'その他のテーマ設定';

  @override
  String get schemeTonalSpot => 'トーナルスポット';

  @override
  String get schemeFidelity => 'フィデリティ';

  @override
  String get schemeMonochrome => 'モノクローム';

  @override
  String get schemeNeutral => 'ニュートラル';

  @override
  String get schemeVibrant => 'ビビッド';

  @override
  String get schemeExpressive => 'エクスプレッシブ';

  @override
  String get schemeContent => 'コンテンツ';

  @override
  String get schemeRainbow => 'レインボー';

  @override
  String get schemeFruitSalad => 'フルーツサラダ';

  @override
  String get sound => 'サウンド';

  @override
  String get soundOn => 'オン';

  @override
  String get soundOff => 'オフ';

  @override
  String get soundVolume => '音量';

  @override
  String get helpTitle => '遊び方';

  @override
  String get helpBody =>
      '4つの数字がこの順番で出されます。最初の数字の前、数字の間、最後の数字の後のすき間に記号を置いて、= の両辺を等しくしましょう。\n\n• すき間をタップして選び（ハイライトされます）、記号をタップするとそこに置けます。記号を直接すき間にドラッグしてもかまいません。\n• 式は空の状態から始まります。= は真ん中に固定されていません。等式が成り立つ位置に置きましょう。\n• 空いたすき間は数字をつなげます。3 と 4 が並ぶと 34 になります。\n• 記号を消すには、式の外へドラッグします。「元に戻す」で直前の変更を取り消せます。\n• 初級では平方根、立方根、階乗、べき乗、絶対値、床関数、天井関数が使えます。割り切れない割り算もこのレベルでのみ使えます。\n• 中級では床関数と天井関数がなくなります。上級では平方根、階乗、絶対値が残ります。難関では +、−、×、÷、かっこ、絶対値のみです。\n• スキップすると数字が変わります。解いた数字は再び出ません。\n• アカウントなしでも遊べます。「アカウント」タブでログインすると、進捗をクラウドに保存できます。\n• 行き詰まったら、電球で最大 3 つのヒントが見られます。ヒント 1 つごとに、その数字で 1 ポイント減ります。\n• パソコンでは記号を直接入力でき、← → ですき間を選び、Backspace で消去、Ctrl+Z で元に戻す、Enter で判定できます。\n• レベルは2種類あります：ツール（使える記号）と数字（数字の難しさ。教授の複雑度リストに基づく）。どの数字にも難しさを示すバッジが付き、難しい数字ほどボーナスポイントがもらえます。\n• 式の中の記号をダブルタップすると削除できます。\n• 最良の解モード：記号にはそれぞれコストがあります（+ − 1、× ÷ 2、** ! √ ∛ とかっこ 3）。合計が低いほど最もシンプルな解に近く、もらえるポイントも増えます。';

  @override
  String get operatorsForLevel => 'このレベルの演算子';

  @override
  String get puzzleNumber => '数字';

  @override
  String get guestBanner => 'ゲストとしてプレイ中 — 進捗はこの端末に保存され、ログインするとアカウントに引き継がれます。';

  @override
  String get firebaseMissing => 'Firebase が設定されていません。オフラインのゲストモードを使用します。';

  @override
  String get fontRoboto => 'Roboto';

  @override
  String get fontGaramond => 'Garamond';

  @override
  String get fontHelvetica => 'Helvetica 風';

  @override
  String get fontMono => 'Courier';

  @override
  String get presetOcean => 'オーシャンフォージ';

  @override
  String get presetEmber => '残り火';

  @override
  String get presetForest => '森';

  @override
  String get presetSlate => 'スレート';

  @override
  String get presetCustom => 'カスタムシード';

  @override
  String get navAccount => 'アカウント';

  @override
  String get accountTitle => 'アカウント';

  @override
  String get signedInAs => 'ログイン中のアカウント';

  @override
  String get guestAccount => 'ゲスト';

  @override
  String get guestAccountBody =>
      'アカウントなしでプレイしています。ログインすると進捗をクラウドに保存し、どの端末でも続きから遊べます。';

  @override
  String get signInOrRegister => 'ログインまたはアカウント作成';

  @override
  String get signOutConfirmTitle => 'ログアウトしますか？';

  @override
  String get signOutConfirmBody => '進捗はクラウドに保存されています。ログアウト後はゲストとしてプレイを続けます。';

  @override
  String get cancel => 'キャンセル';

  @override
  String get undo => '元に戻す';

  @override
  String get back => '戻る';

  @override
  String get chooseLanguage => '言語を選択';

  @override
  String get signInMethod => 'ログイン方法';

  @override
  String get methodGoogle => 'Google';

  @override
  String get methodEmail => 'メールとパスワード';

  @override
  String get loginOptional => 'ログインは任意です。アカウントを作成すると、進捗をクラウドに保存できます。';

  @override
  String notEqualValues(String left, String right) {
    return 'まだ等しくありません：左辺は $left、右辺は $right です。';
  }

  @override
  String get errorDivByZero => '0 で割ることはできません。';

  @override
  String get errorNegativeRoot => '負の数の平方根があります。';

  @override
  String get errorFactorial => '階乗（!）は 0 から 20 までの整数にしか使えません。';

  @override
  String get errorUnbalanced => 'かっこと | を確認してください。開いたものは必ず閉じる必要があります。';

  @override
  String get errorMissingNumber => '隣に数字がない記号があります。';

  @override
  String get hint => 'ヒント';

  @override
  String hintTitle(int level, int total) {
    return 'ヒント $level/$total';
  }

  @override
  String get moreHint => '次のヒント';

  @override
  String get hintCostNote => 'ヒント 1 つごとに、この数字で 1 ポイント減ります。';

  @override
  String get hintNoMore => 'これが完全な答えです。式を組み立てて「判定」をタップしましょう。';

  @override
  String get hintUnavailable => 'この数字にはヒントがありません。';

  @override
  String pointsGained(int points) {
    return '+$points ポイント';
  }

  @override
  String get tutorialStep1Title => '4つの数字';

  @override
  String get tutorialStep1Body => '数字の順番は常に変わりません。数字の間のすき間に記号を置くだけです。';

  @override
  String get tutorialStep2Title => 'すき間を選んで、記号を選ぶ';

  @override
  String get tutorialStep2Body =>
      'すき間をタップし（ハイライトされます）、下の記号をタップします。記号を直接すき間にドラッグすることもできます。';

  @override
  String get tutorialStep3Title => '等式を成り立たせよう';

  @override
  String get tutorialStep3Body =>
      '= を 1 つ置いて両辺を同じ値にし、「判定」をタップします。行き詰まったらヒントかスキップを使いましょう。';

  @override
  String get tutorialNext => '次へ';

  @override
  String get tutorialDone => 'さあ、遊ぼう！';

  @override
  String get tutorialSkip => 'チュートリアルをスキップ';

  @override
  String get showTutorial => 'チュートリアルを表示';

  @override
  String get progressByLevel => 'レベル別クリア数';

  @override
  String progressLevelCount(int solved, int total) {
    return '$solved / $total';
  }

  @override
  String get progressMapTitle => '1000–9999 の数字マップ';

  @override
  String get progressMapHint => '各マスが 1 つの数字です。クリアしたマスをタップすると答えを見られます。';

  @override
  String get legendNotYet => '未クリア';

  @override
  String get appearance => '外観';

  @override
  String get palette => 'パレット';

  @override
  String get presetChalk => '黒板';

  @override
  String get fontHandwritten => '手書き';

  @override
  String get customColorHint => 'ホイールをドラッグして色を選びます。下のバーで暗さを調整できます。';

  @override
  String get fontSizePreview => 'テキストはこのように表示されます。';

  @override
  String get soundEffects => '効果音';

  @override
  String get music => '音楽';

  @override
  String get musicOn => '音楽をオン';

  @override
  String get musicOff => '音楽をオフ';

  @override
  String get modeTitle => 'ゲームモード';

  @override
  String get modeClassic => 'クラシック';

  @override
  String get modeClassicDesc => 'レベルに合わせたランダムな数字。解くたびにポイント獲得。';

  @override
  String get modeDaily => 'デイリーチャレンジ';

  @override
  String get modeDailyDesc => '今日は全員が同じ数字。早く解いてランキング上位を目指そう。';

  @override
  String get modeTimeAttack => 'タイムアタック';

  @override
  String get modeTimeAttackDesc => '3 分間：できるだけ多くの数字を解こう。';

  @override
  String get modeZen => '禅';

  @override
  String get modeZenDesc => 'ポイントなし、プレッシャーなし、ヒントは自由。練習用です。';

  @override
  String get modeChosen => '数字を選ぶ';

  @override
  String get modeChosenDesc => '1000〜9999 の好きな数字を入力して解いてみよう。';

  @override
  String get modeStreak => '連続正解';

  @override
  String get modeStreakDesc => 'スキップやヒントなしで連続で解こう：3 連続ごとにポイントが倍増。';

  @override
  String get timeLeft => '残り時間';

  @override
  String runSolved(int count) {
    return 'クリア：$count';
  }

  @override
  String get timeUp => 'タイムアップ！';

  @override
  String timeAttackResult(int count) {
    return '3 分間で $count 個の数字を解きました。';
  }

  @override
  String bestRun(int count) {
    return '記録：$count';
  }

  @override
  String get playAgain => 'もう一度プレイ';

  @override
  String get backToClassic => 'クラシックに戻る';

  @override
  String streakLabel(int count, int mult) {
    return '連続 $count · ×$mult';
  }

  @override
  String streakBest(int count) {
    return '最高：$count';
  }

  @override
  String get zenLabel => '禅モード：ポイントなし、ヒントは自由。';

  @override
  String dailyLabel(String date) {
    return 'デイリーチャレンジ · $date';
  }

  @override
  String dailyTimer(String time) {
    return 'タイム：$time';
  }

  @override
  String get dailyDoneTitle => 'チャレンジ達成！';

  @override
  String dailyDoneBody(String time) {
    return '今日のタイム：$time。明日また新しい数字に挑戦しよう。';
  }

  @override
  String get dailyRanking => '今日のランキング';

  @override
  String get dailyEmpty => 'まだ誰も解いていません。一番乗りを目指そう！';

  @override
  String get dailyGuest => 'ランキングに参加するにはログインしてください。';

  @override
  String get dailyHintPenalty => 'ヒント 1 つごとにタイムに 30 秒加算されます。';

  @override
  String get rankingError => 'ランキングを読み込めませんでした。接続を確認してください。';

  @override
  String get dailyYou => 'あなた';

  @override
  String get chosenTitle => '数字を選ぶ';

  @override
  String get chosenField => '1000〜9999 の数字';

  @override
  String get chosenInvalid => '1000〜9999 の数字を入力してください。';

  @override
  String get chosenUnsolvable => 'この数字はこのレベルでは解けません。もっと易しいレベルを試してください。';

  @override
  String get chosenPlay => 'プレイ';

  @override
  String get chosenAgain => '別の数字を選ぶ';

  @override
  String get alreadySolvedNoPoints => 'この数字はすでに解いているため、新しいポイントはありません。';

  @override
  String pointsMultiplier(int points, int mult) {
    return '+$points ポイント（×$mult）';
  }

  @override
  String get hintsOff => 'このモードではヒントは使えません。';

  @override
  String get toolsLevel => 'ツール';

  @override
  String get numberLevelTitle => '数字';

  @override
  String get toolsLevelHelp => '使える記号の種類。';

  @override
  String get numberLevelHelp => '数字そのものの難しさ（複雑度で判定）。';

  @override
  String get numberAny => 'すべて';

  @override
  String get numberEasy => 'やさしい';

  @override
  String get numberIntermediate => 'ふつう';

  @override
  String get numberHard => '難しい';

  @override
  String get numberVeryHard => 'とても難しい';

  @override
  String get numberHardest => '最難関';

  @override
  String complexityRange(int from, int to) {
    return '複雑度 $from–$to';
  }

  @override
  String complexityValue(int value) {
    return '複雑度 $value';
  }

  @override
  String get hardestDesc => '既知の簡単な解のリストにない';

  @override
  String get anyDesc => 'どの数字でも。バッジで難しさがわかります。';

  @override
  String numbersCount(int count) {
    return '$count 個の数字';
  }

  @override
  String get noneForTools => 'このツールでは該当なし';

  @override
  String numberBonus(int points) {
    return 'ボーナス：+$points ポイント';
  }

  @override
  String get modeBest => '最良の解';

  @override
  String get modeBestDesc => '最も安い記号で解きましょう。最もシンプルな解に近いほど、ポイントが増えます（最大 10）。';

  @override
  String bestTarget(int target) {
    return '目標：複雑度 $target';
  }

  @override
  String bestCurrent(int value) {
    return 'あなた：$value';
  }

  @override
  String get costLabel => '各記号のコスト';

  @override
  String get bestOptimal => '最適解！';

  @override
  String bestResult(int value, int target) {
    return 'あなたの複雑度は $value、最良は $target です。';
  }

  @override
  String get tryImprove => '改善してみる';
}
