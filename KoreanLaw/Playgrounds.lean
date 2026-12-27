import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 어린이놀이시설 안전관리법 -/

namespace KoreanLaw.Playgrounds

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«어린이놀이기구» : LegalTerm .playgrounds :=
  ⟨"어린이놀이기구", "제2조제1호", "“어린이놀이기구”란 어린이가 놀이를 위하여 사용할 수 있도록 제조된 그네, 미끄럼틀, 공중놀이기구, 회전놀이기구 등으로서 「어린이제품 안전 특별법」 제2조제9호에 따른 안전인증대상어린이제품을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«어린이놀이시설» : LegalTerm .playgrounds :=
  ⟨"어린이놀이시설", "제2조제2호", "“어린이놀이시설”이라 함은 어린이놀이기구가 설치된 실내 또는 실외의 놀이터 또는 어린이놀이기구가 설치되지 아니하였으나 어린이에게 놀이활동을 제공하는 장소로서 대통령령으로 정하는 것을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«관리감독기관의 장» : LegalTerm .playgrounds :=
  ⟨"관리감독기관의 장", "제2조제3호", "“관리감독기관의 장”이란 어린이놀이시설의 안전한 유지관리를 위하여 다음 각 목의 구분에 따라 어린이놀이시설을 관리ㆍ감독하는 행정기관의 장을 말한다.\n가. 교육장: 어린이놀이시설이 「초ㆍ중등교육법」 제2조 각 호에 따른 학교와 「유아교육법」 제2조제2호에 따른 유치원, 같은 법 제6조에 따른 유아교육진흥원 및 「학원의 설립ㆍ운영 및 과외교습에 관한 법률」 제2조제1호에 따른 학원에 소재하는 경우\n나. 특별자치시장ㆍ특별자치도지사ㆍ시장ㆍ군수ㆍ구청장(자치구의 구청장을 말한다): 가목 외의 어린이놀이시설의 경우"⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«관리주체» : LegalTerm .playgrounds :=
  ⟨"관리주체", "제2조제5호", "“관리주체”라 함은 어린이놀이시설의 소유자로서 관리책임이 있는 자, 다른 법령에 의하여 어린이놀이시설의 관리자로 규정된 자 또는 그 밖에 계약에 의하여 어린이놀이시설의 관리책임을 진 자를 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«설치검사» : LegalTerm .playgrounds :=
  ⟨"설치검사", "제2조제6호", "“설치검사”란 어린이놀이기구가 설치된 어린이놀이시설의 안전성 유지를 위하여 행정안전부장관이 정하여 고시하는 어린이놀이시설의 시설기준 및 기술기준에 따라 설치한 후에 안전검사기관으로부터 받아야 하는 검사를 말한다."⟩

/-- 제2조제6호의2. 정의 선언. -/
def «정의».«정기시설검사» : LegalTerm .playgrounds :=
  ⟨"정기시설검사", "제2조제6호의2", "“정기시설검사”란 설치검사를 받은 어린이놀이시설이 행정안전부장관이 정하여 고시하는 시설기준 및 기술기준에 따른 적합성을 유지하고 있는지를 확인하기 위하여 안전검사기관으로부터 받아야 하는 검사를 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«안전점검» : LegalTerm .playgrounds :=
  ⟨"안전점검", "제2조제7호", "“안전점검”이란 어린이놀이기구가 설치된 어린이놀이시설의 관리주체 또는 관리주체로부터 해당 어린이놀이시설의 안전관리를 위임받은 자가 육안 또는 점검기구 등에 의하여 검사를 하여 어린이놀이시설의 시설 결함에 의한 위험요인을 조사하는 행위를 말한다."⟩

/-- 제2조제7호의2. 정의 선언. -/
def «정의».«안전성평가» : LegalTerm .playgrounds :=
  ⟨"안전성평가", "제2조제7호의2", "“안전성평가”란 어린이놀이기구가 설치되지 아니한 어린이놀이시설을 설치하는 자 및 해당 어린이놀이시설의 관리주체 또는 관리주체로부터 어린이놀이시설의 안전관리를 위임받은 자가 어린이놀이시설에서 발생 가능한 안전사고 유형을 식별하고 해당 사고를 유발하는 위험요소를 찾아내어 개선하는 일련의 활동을 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«안전진단» : LegalTerm .playgrounds :=
  ⟨"안전진단", "제2조제8호", "“안전진단”이라 함은 제4조의 안전검사기관이 어린이놀이시설에 대하여 조사ㆍ측정ㆍ안전성 평가 등을 하여 해당 어린이놀이시설의 물리적ㆍ기능적 결함을 발견하고 그에 대한 신속하고 적절한 조치를 하기 위하여 수리ㆍ개선 등의 방법을 제시하는 행위를 말한다."⟩

/-- 제2조제9호. 정의 선언. -/
def «정의».«유지관리» : LegalTerm .playgrounds :=
  ⟨"유지관리", "제2조제9호", "“유지관리”란 설치된 어린이놀이시설이 기능 및 안전성을 유지할 수 있도록 정비ㆍ보수 및 개량 등을 행하는 것을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제12조제2항. 설치검사를 받은 어린이놀이시설의 2년간 정기시설검사 최소 횟수. -/
abbrev periodicChecks (installationChecked : Prop) (inspectionsInTwoYears : Nat) : Prop :=
  installationChecked → 1 ≤ inspectionsInTwoYears

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조제3항. 안전검사기관의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem4p3 (item1 item2 item3 item3s2 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item3s2 ∨ item4 ∨ item5

/-- 제5조제1항. 안전검사기관의 지정취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem5p1 (item1 item2 item3 item4 item5 item5s2 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item5s2 ∨ item6 ∨ item7

/-- 제5조제1항. 안전검사기관의 지정취소 등 중 ‘1년 이내’. -/
abbrev bound5p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제12조제2항. 어린이놀이시설의 설치검사 등 중 ‘1회 이상’. -/
abbrev bound12p2 (times : Nat) : Prop :=
  times ≥ 1

/-- 제13조제1항. 검사 불합격 시설 등의 이용금지 및 개선 중 각 호의 결합(어느 하나). -/
abbrev anyItem13p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제13조제2항. 검사 불합격 시설 등의 이용금지 및 개선 중 ‘2개월 이내’. -/
abbrev bound13p2 (months : Nat) : Prop :=
  months ≤ 2

/-- 제13조제2항. 검사 불합격 시설 등의 이용금지 및 개선 중 ‘2개월 이내’. -/
abbrev bound13p2n2 (months : Nat) : Prop :=
  months ≤ 2

/-- 제15조제3항. 안전점검 실시 중 ‘1개월 이내’. -/
abbrev bound15p3 (months : Nat) : Prop :=
  months ≤ 1

/-- 제17조의2제1항. 어린이놀이시설의 지도ㆍ감독 등 중 ‘매년’의 주기. -/
abbrev annual17s2p1 (years : Nat) : Prop :=
  years = 1

/-- 제17조의3제1항. 어린이놀이시설에서의 행위제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem17s3p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제20조제2항. 안전교육 중 ‘15일 이내’. -/
abbrev bound20p2 (days : Nat) : Prop :=
  days ≤ 15

/-- 제22조의2제2항. 사고기록대장의 작성ㆍ배부 등 중 ‘매년’의 주기. -/
abbrev annual22s2p2 (years : Nat) : Prop :=
  years = 1

/-- 제28조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem28 (item1 item2 item3 item4 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item6

/-- 제28조. 벌칙 중 ‘3년 이하’. -/
abbrev bound28 (years : Nat) : Prop :=
  years ≤ 3

/-- 제28조. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount28 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제29조. 벌칙 중 ‘1년 이하’. -/
abbrev bound29 (years : Nat) : Prop :=
  years ≤ 1

/-- 제29조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount29 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제30조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare30 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제31조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem31p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제31조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount31p1 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제31조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem31p2 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제31조제2항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount31p2 (won : Nat) : Prop :=
  won ≤ 3000000

/-- 제31조제3항. 과태료 중 ‘200만원 이하’(원 단위). -/
abbrev amount31p3 (won : Nat) : Prop :=
  won ≤ 2000000

end KoreanLaw.Playgrounds
