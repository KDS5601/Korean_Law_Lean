import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 부정청탁 및 금품등 수수의 금지에 관한 법률 -/

namespace KoreanLaw.ImproperSolicitation

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«공공기관» : LegalTerm .improperSolicitation :=
  ⟨"공공기관", "제2조제1호", "“공공기관”이란 다음 각 목의 어느 하나에 해당하는 기관ㆍ단체를 말한다.\n가. 국회, 법원, 헌법재판소, 선거관리위원회, 감사원, 국가인권위원회, 고위공직자범죄수사처, 중앙행정기관(대통령 소속 기관과 국무총리 소속 기관을 포함한다)과 그 소속 기관 및 지방자치단체\n나. 「공직자윤리법」 제3조의2에 따른 공직유관단체\n다. 「공공기관의 운영에 관한 법률」 제4조에 따른 기관\n라. 「초ㆍ중등교육법」, 「고등교육법」, 「유아교육법」 및 그 밖의 다른 법령에 따라 설치된 각급 학교 및 「사립학교법」에 따른 학교법인\n마. 「언론중재 및 피해구제 등에 관한 법률」 제2조제12호에 따른 언론사"⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«공직자등» : LegalTerm .improperSolicitation :=
  ⟨"공직자등", "제2조제2호", "“공직자등”이란 다음 각 목의 어느 하나에 해당하는 공직자 또는 공적 업무 종사자를 말한다.\n가. 「국가공무원법」 또는 「지방공무원법」에 따른 공무원과 그 밖에 다른 법률에 따라 그 자격ㆍ임용ㆍ교육훈련ㆍ복무ㆍ보수ㆍ신분보장 등에 있어서 공무원으로 인정된 사람\n나. 제1호나목 및 다목에 따른 공직유관단체 및 기관의 장과 그 임직원\n다. 제1호라목에 따른 각급 학교의 장과 교직원 및 학교법인의 임직원\n라. 제1호마목에 따른 언론사의 대표자와 그 임직원"⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«금품등» : LegalTerm .improperSolicitation :=
  ⟨"금품등", "제2조제3호", "“금품등”이란 다음 각 목의 어느 하나에 해당하는 것을 말한다.\n가. 금전, 유가증권, 부동산, 물품, 숙박권, 회원권, 입장권, 할인권, 초대권, 관람권, 부동산 등의 사용권 등 일체의 재산적 이익\n나. 음식물ㆍ주류ㆍ골프 등의 접대ㆍ향응 또는 교통ㆍ숙박 등의 편의 제공\n다. 채무 면제, 취업 제공, 이권(利權) 부여 등 그 밖의 유형ㆍ무형의 경제적 이익"⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«소속기관장» : LegalTerm .improperSolicitation :=
  ⟨"소속기관장", "제2조제4호", "“소속기관장”이란 공직자등이 소속된 공공기관의 장을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제10조제2항. 공직자등의 유상 외부강의 요청 명세 신고와 국가·지자체 요청 예외. -/
abbrev lectureReport (paid state localGov writtenToHead : Prop) (daysFromEnd : Nat) : Prop :=
  paid ∧ ¬state ∧ ¬localGov → writtenToHead ∧ daysFromEnd ≤ 10

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제1항. 부정청탁의 금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem5p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 item13 item14 item15 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12 ∨ item13 ∨ item14 ∨ item15

/-- 제5조제2항. 부정청탁의 금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem5p2 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제7조제5항. 부정청탁의 신고 및 처리 중 각 호의 결합(어느 하나). -/
abbrev anyItem7p5 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제8조제3항. 금품등의 수수 금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem8p3 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제9조제1항. 수수 금지 금품등의 신고 및 처리 중 각 호의 결합(어느 하나). -/
abbrev anyItem9p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제10조제2항. 외부강의등의 사례금 수수 제한 중 ‘10일 이내’. -/
abbrev bound10p2 (days : Nat) : Prop :=
  days ≤ 10

/-- 제11조제1항. 공무수행사인의 공무 수행과 관련된 행위제한 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem11p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제13조제1항. 위반행위의 신고 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem13p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제13조제2항. 위반행위의 신고 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem13p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제14조제3항. 신고의 처리 중 ‘10일 이내’. -/
abbrev bound14p3 (days : Nat) : Prop :=
  days ≤ 10

/-- 제14조제6항. 신고의 처리 중 ‘30일 이내’. -/
abbrev bound14p6 (days : Nat) : Prop :=
  days ≤ 30

/-- 제14조제7항. 신고의 처리 중 ‘7일 이내’. -/
abbrev bound14p7 (days : Nat) : Prop :=
  days ≤ 7

/-- 제15조제1항. 신고자등의 보호ㆍ보상 중 각 호의 결합(어느 하나). -/
abbrev anyItem15p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제15조제7항. 신고자등의 보호ㆍ보상 중 각 호의 결합(어느 하나). -/
abbrev anyItem15p7 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제15조의2제1항. 이행강제금 중 ‘3천만원 이하’(원 단위). -/
abbrev amount15s2p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제18조. 비밀누설 금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem18 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제22조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem22p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제22조제1항. 벌칙 중 ‘3년 이하’. -/
abbrev bound22p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제22조제1항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount22p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제22조제2항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem22p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제22조제2항. 벌칙 중 ‘2년 이하’. -/
abbrev bound22p2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제22조제2항. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount22p2 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제22조제3항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem22p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제22조제3항. 벌칙 중 ‘1년 이하’. -/
abbrev bound22p3 (years : Nat) : Prop :=
  years ≤ 1

/-- 제22조제3항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount22p3 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제23조제1항. 과태료 부과 중 각 호의 결합(어느 하나). -/
abbrev anyItem23p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제23조제1항. 과태료 부과 중 ‘3천만원 이하’(원 단위). -/
abbrev amount23p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제23조제2항. 과태료 부과 중 각 호의 결합(어느 하나). -/
abbrev anyItem23p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제23조제2항. 과태료 부과 중 ‘2천만원 이하’(원 단위). -/
abbrev amount23p2 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제23조제3항. 과태료 부과 중 ‘1천만원 이하’(원 단위). -/
abbrev amount23p3 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제23조제4항. 과태료 부과 중 ‘500만원 이하’(원 단위). -/
abbrev amount23p4 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제23조제5항. 과태료 부과 중 각 호의 결합(어느 하나). -/
abbrev anyItem23p5 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제23조제5항. 과태료 부과 중 ‘2배 이상 5배 이하’. -/
abbrev bound23p5 (multiple : Nat) : Prop :=
  multiple ≥ 2 ∧ multiple ≤ 5

/-- 제24조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare24 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

end KoreanLaw.ImproperSolicitation
