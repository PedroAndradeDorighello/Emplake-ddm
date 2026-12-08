// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Vietnamese (`vi`).
class AppLocalizationsVi extends AppLocalizations {
  AppLocalizationsVi([String locale = 'vi']) : super(locale);

  @override
  String get appTitle => 'Emplake';

  @override
  String get teamMembers => 'Pedro & Cộng sự';

  @override
  String get loginSubtitle => 'Tạo đẳng thức đúng từ bốn chữ số';

  @override
  String get signInEmail => 'Đăng nhập bằng email';

  @override
  String get signIn => 'Đăng nhập';

  @override
  String get register => 'Đăng ký';

  @override
  String get orSignInWith => 'Hoặc đăng nhập bằng';

  @override
  String get signInGoogle => 'Đăng nhập bằng Google';

  @override
  String get signOut => 'Đăng xuất';

  @override
  String get continueAsGuest => 'Chơi không cần tài khoản';

  @override
  String get authFieldsRequired => 'Hãy nhập email và mật khẩu.';

  @override
  String get passwordTooShort => 'Mật khẩu phải có ít nhất 6 ký tự.';

  @override
  String get email => 'Email';

  @override
  String get password => 'Mật khẩu';

  @override
  String get language => 'Ngôn ngữ';

  @override
  String get navGame => 'Chơi';

  @override
  String get navProgress => 'Tiến độ';

  @override
  String get navHelp => 'Trợ giúp';

  @override
  String get navSettings => 'Cài đặt';

  @override
  String get difficulty => 'Độ khó';

  @override
  String get easy => 'Dễ';

  @override
  String get intermediate => 'Trung bình';

  @override
  String get advanced => 'Nâng cao';

  @override
  String get hard => 'Khó';

  @override
  String get verify => 'Kiểm tra';

  @override
  String get skip => 'Bỏ qua';

  @override
  String get clear => 'Xóa';

  @override
  String get nextPuzzle => 'Tiếp tục';

  @override
  String get showSolutionSteps => 'Xem các bước';

  @override
  String get hideSolutionSteps => 'Ẩn các bước';

  @override
  String get correct => 'Chính xác! Đẳng thức đúng.';

  @override
  String get incorrect => 'Chưa bằng nhau. Thử lại nhé.';

  @override
  String get nonIntegerDivision =>
      'Phép chia không ra số nguyên chỉ được dùng ở mức Dễ.';

  @override
  String get invalidExpression => 'Biểu thức không hợp lệ.';

  @override
  String get missingEquals => 'Hãy đặt đúng một dấu bằng (=).';

  @override
  String get selectSlot =>
      'Chạm vào một ô trống để chọn, rồi chạm vào một dấu. Bạn cũng có thể kéo dấu vào ô trống. Để xóa một dấu, chạm hai lần vào dấu đó hoặc kéo nó ra khỏi bảng.';

  @override
  String get latexPreview => 'Xem trước LaTeX';

  @override
  String get copyLatex => 'Sao chép LaTeX';

  @override
  String get latexCopied => 'Đã sao chép LaTeX';

  @override
  String get score => 'Điểm';

  @override
  String get solvedCount => 'Đã giải';

  @override
  String get skippedCount => 'Đã bỏ qua';

  @override
  String get noSolvedYet => 'Chưa giải được câu đố nào.';

  @override
  String get yourSolution => 'Lời giải của bạn';

  @override
  String get noSolutionSaved => 'Chưa có lời giải nào được lưu cho số này.';

  @override
  String get tapSolvedHint =>
      'Chạm vào một số đã giải để xem lời giải của bạn.';

  @override
  String get loadingProgress => 'Đang tải tiến độ…';

  @override
  String get settingsTitle => 'Cài đặt';

  @override
  String get themeMode => 'Giao diện';

  @override
  String get themeSystem => 'Theo hệ thống';

  @override
  String get themeLight => 'Sáng';

  @override
  String get themeDark => 'Tối';

  @override
  String get fontSize => 'Cỡ chữ';

  @override
  String get fontFamily => 'Phông chữ';

  @override
  String get seedColor => 'Màu gốc';

  @override
  String get presetTheme => 'Chủ đề có sẵn';

  @override
  String get schemeStyle => 'Kiểu màu';

  @override
  String get moreThemeOptions => 'Thêm tùy chọn chủ đề';

  @override
  String get schemeTonalSpot => 'Điểm tông';

  @override
  String get schemeFidelity => 'Trung thực';

  @override
  String get schemeMonochrome => 'Đơn sắc';

  @override
  String get schemeNeutral => 'Trung tính';

  @override
  String get schemeVibrant => 'Rực rỡ';

  @override
  String get schemeExpressive => 'Biểu cảm';

  @override
  String get schemeContent => 'Nội dung';

  @override
  String get schemeRainbow => 'Cầu vồng';

  @override
  String get schemeFruitSalad => 'Salad trái cây';

  @override
  String get sound => 'Âm thanh';

  @override
  String get soundOn => 'Bật';

  @override
  String get soundOff => 'Tắt';

  @override
  String get soundVolume => 'Âm lượng';

  @override
  String get helpTitle => 'Cách chơi';

  @override
  String get helpBody =>
      'Bạn nhận bốn chữ số theo đúng thứ tự này. Đặt các dấu vào ô trống trước chữ số đầu, giữa các chữ số và sau chữ số cuối, sao cho hai vế của = bằng nhau.\n\n• Chạm vào một ô trống để chọn (ô sẽ sáng lên), rồi chạm vào một dấu để đặt vào đó. Hoặc kéo dấu thẳng vào ô trống.\n• Biểu thức lúc đầu để trống. Dấu = không nằm sẵn ở giữa: hãy đặt nó ở chỗ giúp đẳng thức có nghĩa.\n• Ô trống sẽ nối các chữ số lại. 3 và 4 đứng cạnh nhau thành 34.\n• Để xóa một dấu, kéo nó ra khỏi biểu thức. Hoàn tác sẽ hủy thay đổi gần nhất của bạn.\n• Mức Dễ có thêm căn bậc hai, căn bậc ba, giai thừa, lũy thừa, giá trị tuyệt đối, làm tròn xuống và làm tròn lên. Chỉ mức này cho phép phép chia không ra số nguyên.\n• Mức Trung bình bỏ làm tròn xuống và làm tròn lên. Nâng cao giữ căn bậc hai, giai thừa và giá trị tuyệt đối. Khó chỉ giữ +, −, ×, ÷, dấu ngoặc và giá trị tuyệt đối.\n• Bỏ qua sẽ đổi sang số khác. Những số đã giải sẽ không xuất hiện lại.\n• Bạn có thể chơi mà không cần tài khoản. Đăng nhập ở thẻ Tài khoản để lưu tiến độ lên đám mây.\n• Bí rồi? Bóng đèn cho tối đa 3 gợi ý; mỗi gợi ý trừ 1 điểm ở số đó.\n• Trên máy tính, bạn có thể gõ các dấu, dùng ← → để chọn ô trống, Backspace để xóa, Ctrl+Z để hoàn tác và Enter để kiểm tra.\n• Có hai cấp độ: Công cụ (những dấu bạn được dùng) và Số (độ khó của con số, theo danh sách độ phức tạp của giáo sư). Mỗi số đều có huy hiệu độ khó, và số càng khó càng được thêm điểm thưởng.\n• Chạm hai lần vào một dấu trong phép tính để xóa nó.\n• Chế độ Lời giải tốt nhất: mỗi dấu có một chi phí (+ − 1; × ÷ 2; ** ! √ ∛ và dấu ngoặc 3). Tổng càng thấp, bạn càng gần lời giải đơn giản nhất và càng được nhiều điểm.';

  @override
  String get operatorsForLevel => 'Phép toán của mức này';

  @override
  String get puzzleNumber => 'Số';

  @override
  String get guestBanner =>
      'Đang chơi với tư cách khách — tiến độ được lưu trên thiết bị này và sẽ chuyển sang tài khoản khi bạn đăng nhập.';

  @override
  String get firebaseMissing =>
      'Chưa cấu hình Firebase. Đang dùng chế độ khách ngoại tuyến.';

  @override
  String get fontRoboto => 'Roboto';

  @override
  String get fontGaramond => 'Garamond';

  @override
  String get fontHelvetica => 'Kiểu Helvetica';

  @override
  String get fontMono => 'Courier';

  @override
  String get presetOcean => 'Lò rèn đại dương';

  @override
  String get presetEmber => 'Than hồng';

  @override
  String get presetForest => 'Rừng xanh';

  @override
  String get presetSlate => 'Đá phiến';

  @override
  String get presetCustom => 'Màu gốc tùy chỉnh';

  @override
  String get navAccount => 'Tài khoản';

  @override
  String get accountTitle => 'Tài khoản';

  @override
  String get signedInAs => 'Đã đăng nhập với';

  @override
  String get guestAccount => 'Khách';

  @override
  String get guestAccountBody =>
      'Bạn đang chơi mà không có tài khoản. Đăng nhập để lưu tiến độ lên đám mây và chơi tiếp trên mọi thiết bị.';

  @override
  String get signInOrRegister => 'Đăng nhập hoặc tạo tài khoản';

  @override
  String get signOutConfirmTitle => 'Đăng xuất?';

  @override
  String get signOutConfirmBody =>
      'Tiến độ của bạn đã được lưu trên đám mây. Sau khi đăng xuất, bạn vẫn chơi tiếp với tư cách khách.';

  @override
  String get cancel => 'Hủy';

  @override
  String get undo => 'Hoàn tác';

  @override
  String get back => 'Quay lại';

  @override
  String get chooseLanguage => 'Chọn ngôn ngữ';

  @override
  String get signInMethod => 'Phương thức đăng nhập';

  @override
  String get methodGoogle => 'Google';

  @override
  String get methodEmail => 'Email và mật khẩu';

  @override
  String get loginOptional =>
      'Đăng nhập là không bắt buộc. Tạo tài khoản để lưu tiến độ của bạn trên đám mây.';

  @override
  String notEqualValues(String left, String right) {
    return 'Chưa bằng nhau: vế trái là $left, vế phải là $right.';
  }

  @override
  String get errorDivByZero => 'Không được chia cho 0.';

  @override
  String get errorNegativeRoot => 'Có căn bậc hai của một số âm.';

  @override
  String get errorFactorial =>
      'Giai thừa (!) chỉ dùng được với số nguyên từ 0 đến 20.';

  @override
  String get errorUnbalanced =>
      'Kiểm tra dấu ngoặc và dấu |: dấu nào mở thì phải đóng.';

  @override
  String get errorMissingNumber => 'Có một dấu đang thiếu số bên cạnh.';

  @override
  String get hint => 'Gợi ý';

  @override
  String hintTitle(int level, int total) {
    return 'Gợi ý $level/$total';
  }

  @override
  String get moreHint => 'Gợi ý tiếp';

  @override
  String get hintCostNote => 'Mỗi gợi ý trừ 1 điểm ở số này.';

  @override
  String get hintNoMore =>
      'Đây là lời giải đầy đủ. Hãy xếp lại rồi chạm Kiểm tra.';

  @override
  String get hintUnavailable => 'Không có gợi ý cho số này.';

  @override
  String pointsGained(int points) {
    return '+$points điểm';
  }

  @override
  String get tutorialStep1Title => 'Bốn chữ số của bạn';

  @override
  String get tutorialStep1Body =>
      'Các chữ số luôn giữ nguyên thứ tự này. Bạn chỉ đặt dấu vào các ô trống giữa chúng.';

  @override
  String get tutorialStep2Title => 'Chọn ô trống, rồi chọn dấu';

  @override
  String get tutorialStep2Body =>
      'Chạm vào một ô trống (ô sẽ sáng lên) rồi chạm vào một dấu bên dưới. Bạn cũng có thể kéo dấu thẳng vào ô trống.';

  @override
  String get tutorialStep3Title => 'Làm cho đúng';

  @override
  String get tutorialStep3Body =>
      'Đặt một dấu = để hai vế có cùng giá trị, rồi chạm Kiểm tra. Bí rồi? Dùng gợi ý hoặc bỏ qua.';

  @override
  String get tutorialNext => 'Tiếp';

  @override
  String get tutorialDone => 'Chơi thôi!';

  @override
  String get tutorialSkip => 'Bỏ qua hướng dẫn';

  @override
  String get showTutorial => 'Xem hướng dẫn';

  @override
  String get progressByLevel => 'Đã giải theo mức';

  @override
  String progressLevelCount(int solved, int total) {
    return '$solved/$total';
  }

  @override
  String get progressMapTitle => 'Bản đồ các số 1000–9999';

  @override
  String get progressMapHint =>
      'Mỗi ô là một số. Chạm vào ô đã giải để xem lời giải của bạn.';

  @override
  String get legendNotYet => 'Chưa giải';

  @override
  String get appearance => 'Giao diện';

  @override
  String get palette => 'Bảng màu';

  @override
  String get presetChalk => 'Bảng phấn';

  @override
  String get fontHandwritten => 'Chữ viết tay';

  @override
  String get customColorHint =>
      'Kéo trên vòng màu để chọn màu. Thanh bên dưới chỉnh độ đậm nhạt.';

  @override
  String get fontSizePreview => 'Chữ sẽ trông như thế này.';

  @override
  String get soundEffects => 'Hiệu ứng âm thanh';

  @override
  String get music => 'Nhạc nền';

  @override
  String get musicOn => 'Bật nhạc';

  @override
  String get musicOff => 'Tắt nhạc';

  @override
  String get modeTitle => 'Chế độ chơi';

  @override
  String get modeClassic => 'Cổ điển';

  @override
  String get modeClassicDesc =>
      'Số ngẫu nhiên theo mức của bạn. Có điểm cho mỗi lời giải.';

  @override
  String get modeDaily => 'Thử thách hằng ngày';

  @override
  String get modeDailyDesc =>
      'Hôm nay mọi người cùng một số. Giải thật nhanh để leo bảng xếp hạng.';

  @override
  String get modeTimeAttack => 'Đua thời gian';

  @override
  String get modeTimeAttackDesc => '3 phút: giải càng nhiều số càng tốt.';

  @override
  String get modeZen => 'Zen';

  @override
  String get modeZenDesc =>
      'Không điểm, không áp lực và gợi ý tự do. Chỉ để luyện tập.';

  @override
  String get modeChosen => 'Tự chọn số';

  @override
  String get modeChosenDesc => 'Nhập số bất kỳ từ 1000 đến 9999 và thử giải.';

  @override
  String get modeStreak => 'Chuỗi';

  @override
  String get modeStreakDesc =>
      'Giải liên tiếp không bỏ qua hay dùng gợi ý: cứ 3 lần liên tiếp điểm của bạn được nhân lên.';

  @override
  String get timeLeft => 'Thời gian còn lại';

  @override
  String runSolved(int count) {
    return 'Đã giải: $count';
  }

  @override
  String get timeUp => 'Hết giờ!';

  @override
  String timeAttackResult(int count) {
    return 'Bạn đã giải $count số trong 3 phút.';
  }

  @override
  String bestRun(int count) {
    return 'Kỷ lục: $count';
  }

  @override
  String get playAgain => 'Chơi lại';

  @override
  String get backToClassic => 'Về chế độ cổ điển';

  @override
  String streakLabel(int count, int mult) {
    return 'Chuỗi $count · ×$mult';
  }

  @override
  String streakBest(int count) {
    return 'Cao nhất: $count';
  }

  @override
  String get zenLabel => 'Chế độ zen: không điểm và gợi ý tự do.';

  @override
  String dailyLabel(String date) {
    return 'Thử thách hằng ngày · $date';
  }

  @override
  String dailyTimer(String time) {
    return 'Thời gian: $time';
  }

  @override
  String get dailyDoneTitle => 'Hoàn thành thử thách!';

  @override
  String dailyDoneBody(String time) {
    return 'Thời gian hôm nay của bạn: $time. Quay lại ngày mai để có số mới.';
  }

  @override
  String get dailyRanking => 'Bảng xếp hạng hôm nay';

  @override
  String get dailyEmpty => 'Chưa ai giải được. Hãy là người đầu tiên!';

  @override
  String get dailyGuest => 'Đăng nhập để vào bảng xếp hạng.';

  @override
  String get dailyHintPenalty =>
      'Mỗi gợi ý cộng 30 giây vào thời gian của bạn.';

  @override
  String get rankingError =>
      'Không tải được bảng xếp hạng. Kiểm tra kết nối của bạn.';

  @override
  String get dailyYou => 'bạn';

  @override
  String get chosenTitle => 'Chọn một số';

  @override
  String get chosenField => 'Số từ 1000 đến 9999';

  @override
  String get chosenInvalid => 'Nhập một số từ 1000 đến 9999.';

  @override
  String get chosenUnsolvable =>
      'Số này không có lời giải ở mức này. Hãy thử mức dễ hơn.';

  @override
  String get chosenPlay => 'Chơi';

  @override
  String get chosenAgain => 'Chọn số khác';

  @override
  String get alreadySolvedNoPoints =>
      'Bạn đã giải số này rồi nên không có điểm mới.';

  @override
  String pointsMultiplier(int points, int mult) {
    return '+$points điểm (×$mult)';
  }

  @override
  String get hintsOff => 'Không có gợi ý ở chế độ này.';

  @override
  String get toolsLevel => 'Công cụ';

  @override
  String get numberLevelTitle => 'Số';

  @override
  String get toolsLevelHelp => 'Những dấu bạn được dùng.';

  @override
  String get numberLevelHelp => 'Độ khó của chính con số, theo độ phức tạp.';

  @override
  String get numberAny => 'Bất kỳ';

  @override
  String get numberEasy => 'Dễ';

  @override
  String get numberIntermediate => 'Trung bình';

  @override
  String get numberHard => 'Khó';

  @override
  String get numberVeryHard => 'Rất khó';

  @override
  String get numberHardest => 'Khó nhất';

  @override
  String complexityRange(int from, int to) {
    return 'Độ phức tạp $from–$to';
  }

  @override
  String complexityValue(int value) {
    return 'độ phức tạp $value';
  }

  @override
  String get hardestDesc =>
      'Không có trong danh sách lời giải đơn giản đã biết';

  @override
  String get anyDesc => 'Số bất kỳ; huy hiệu cho biết độ khó của nó.';

  @override
  String numbersCount(int count) {
    return '$count số';
  }

  @override
  String get noneForTools => 'Không có với các công cụ này';

  @override
  String numberBonus(int points) {
    return 'Thưởng: +$points điểm';
  }

  @override
  String get modeBest => 'Lời giải tốt nhất';

  @override
  String get modeBestDesc =>
      'Giải bằng các dấu rẻ nhất. Càng gần lời giải đơn giản nhất, càng được nhiều điểm (tối đa 10).';

  @override
  String bestTarget(int target) {
    return 'Mục tiêu: độ phức tạp $target';
  }

  @override
  String bestCurrent(int value) {
    return 'Của bạn: $value';
  }

  @override
  String get costLabel => 'Chi phí mỗi dấu';

  @override
  String get bestOptimal => 'Lời giải tối ưu!';

  @override
  String bestResult(int value, int target) {
    return 'Độ phức tạp của bạn là $value; tốt nhất có thể là $target.';
  }

  @override
  String get tryImprove => 'Thử cải thiện';
}
