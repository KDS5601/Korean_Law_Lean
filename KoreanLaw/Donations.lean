import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 기부금품의 모집ㆍ사용 및 기부문화 활성화에 관한 법률 -/

namespace KoreanLaw.Donations

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«기부» : LegalTerm .donations :=
  ⟨"기부", "제2조제1호", "“기부”란 다음 각 목에 따른 공익을 실현하기 위하여 반대급부 없이 재산을 출연(出捐)하는 것을 말한다.\n가. 불우이웃돕기 등 자선\n나. 천재지변이나 그 밖에 이에 준하는 재난(「재난 및 안전 관리기본법」 제3조제1호가목에 따른 자연재난은 제외한다)의 구휼(救恤)\n다. 국제적으로 행하여지는 구제\n라. 영리 또는 정치ㆍ종교 활동이 아닌 목적으로서 다음의 어느 하나에 해당하는 목적을 위한 출연\n1) 교육, 문화, 예술, 과학 등의 진흥\n2) 소비자 보호 등 건전한 경제활동\n3) 환경보전\n4) 사회적 약자의 권익 신장\n5) 보건ㆍ복지 증진\n6) 남북통일, 평화구축 등 국제교류ㆍ협력\n7) 시민참여, 자원봉사 등 건전한 시민사회 구축\n8) 그 밖에 대통령령으로 정하는 목적"⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«기부금품» : LegalTerm .donations :=
  ⟨"기부금품", "제2조제2호", "“기부금품”이란 환영금품, 축하금품, 찬조금품(贊助金品) 등 명칭이 어떠하든 반대급부 없이 취득하는 금전, 물품, 그 밖에 이와 유사한 금전적 가치를 갖는 물건 등 대통령령으로 정하는 것을 말한다. 다만, 다음 각 목의 어느 하나에 해당하는 것은 제외한다.\n가. 법인, 정당, 사회단체, 종친회(宗親會), 친목단체 등이 정관, 규약 또는 회칙 등에 따라 사원ㆍ당원 또는 회원 등으로 가입되어 있는 자로부터 모은 가입금, 일시금, 회비 또는 그 구성원의 공동이익을 위하여 모은 금품\n나. 사찰, 교회, 향교, 그 밖의 종교단체가 그 고유활동에 필요한 경비에 충당하기 위하여 신도(信徒)로부터 모은 금품\n다. 국가, 지방자치단체, 법인, 정당, 사회단체 또는 친목단체 등이 소속원이나 제3자에게 기부할 목적으로 그 소속원으로부터 모은 금품\n라. 학교기성회(學校期成會), 후원회, 장학회 또는 동창회 등이 학교의 설립이나 유지 등에 필요한 경비에 충당하기 위하여 그 구성원으로부터 모은 금품"⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«기부금품의 모집» : LegalTerm .donations :=
  ⟨"기부금품의 모집", "제2조제3호", "“기부금품의 모집”이란 서신, 광고, 정보통신망(「정보통신망 이용촉진 및 정보보호 등에 관한 법률」 제2조제1항제1호에 따른 정보통신망을 말한다. 이하 같다), 그 밖의 방법으로 기부금품의 출연을 타인에게 의뢰ㆍ권유 또는 요구하는 행위를 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«모집자» : LegalTerm .donations :=
  ⟨"모집자", "제2조제4호", "“모집자”란 제4조에 따라 기부금품의 모집을 등록한 자를 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«모집종사자» : LegalTerm .donations :=
  ⟨"모집종사자", "제2조제5호", "“모집종사자”란 모집자로부터 지시ㆍ의뢰를 받아 기부금품의 모집에 종사하는 자를 말한다."⟩

/-- 제5조제3항. 설치 선언. -/
def «설치».«기부심사위원회» : Institution .donations :=
  ⟨"기부심사위원회", "제5조제3항", .optional, "다음 각 호의 기관이나 지방자치단체의 장은 제2항에 따라 자발적으로 기탁하는 금품의 접수 여부를 심사하기 위하여 필요한 경우 기부심사위원회(이하 이 조에서 “위원회”라 한다)를 구성ㆍ운영할 수 있다.\n1. 국회, 대법원, 헌법재판소 및 중앙선거관리위원회\n2. 행정안전부 및 대통령령으로 정하는 기관"⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제12조제3항. 모집 기산일부터의 최초 사용기간과 필요에 따른 연장 및 대통령령상 추가 연장 요건을 월 단위로 구분. -/
abbrev usePeriod (needed extraByDecree : Prop) (initialMonths ordinaryExtraMonths furtherMonths :
    Nat) : Prop :=
  initialMonths ≤ 24 ∧ ordinaryExtraMonths ≤ 24 ∧ (ordinaryExtraMonths > 0 → needed) ∧
    (furtherMonths > 0 → extraByDecree)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조의3제1항. 기부의 날ㆍ기부주간 및 포상 등 중 ‘매년’의 주기. -/
abbrev annual3s3p1 (years : Nat) : Prop :=
  years = 1

/-- 제4조제1항. 기부금품의 모집등록 중 ‘1천만원 이상’(원 단위). -/
abbrev amount4p1 (won : Nat) : Prop :=
  won ≥ 10000000

/-- 제4조제1항제2호. 기부금품의 모집등록 중 ‘1년 이내’. -/
abbrev bound4p1i2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제4조제3항. 기부금품의 모집등록 중 각 호의 결합(어느 하나). -/
abbrev anyItem4p3 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제7조제3항. 기부금품의 접수방법 등 중 ‘5일 이내’. -/
abbrev bound7p3 (days : Nat) : Prop :=
  days ≤ 5

/-- 제9조제1항. 검사 등 중 ‘1회 이상’. -/
abbrev bound9p1 (times : Nat) : Prop :=
  times ≥ 1

/-- 제10조제1항. 등록의 말소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem10p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10

/-- 제10조제1항제4호. 등록의 말소 등 중 ‘3개월 이내’. -/
abbrev bound10p1i4 (months : Nat) : Prop :=
  months ≤ 3

/-- 제12조제3항. 기부금품의 사용 중 ‘2년 이내’. -/
abbrev bound12p3 (years : Nat) : Prop :=
  years ≤ 2

/-- 제12조제3항. 기부금품의 사용 중 ‘2년 이내’. -/
abbrev bound12p3n2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제13조. 모집비용 충당비율 중 ‘100분의 15 이내’. -/
abbrev ratio13 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≤ 15 * base

/-- 제16조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem16p1 (item1 item2 item3 item4 item5 item6 item6s2 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item6s2 ∨ item7

/-- 제16조제1항. 벌칙 중 ‘3년 이하’. -/
abbrev bound16p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제16조제1항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount16p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제16조제2항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem16p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제16조제2항. 벌칙 중 ‘1년 이하’. -/
abbrev bound16p2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제16조제2항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount16p2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제17조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare17 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제18조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem18p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제18조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount18p1 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.Donations
