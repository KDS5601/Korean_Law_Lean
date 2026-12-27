import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 주차장법 -/

namespace KoreanLaw.Parking

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«주차장» : LegalTerm .parking :=
  ⟨"주차장", "제2조제1호", "\"주차장\"이란 자동차의 주차를 위한 시설로서 다음 각 목의 어느 하나에 해당하는 종류의 것을 말한다.\n가. 노상주차장(路上駐車場): 도로의 노면 또는 교통광장(교차점광장만 해당한다. 이하 같다)의 일정한 구역에 설치된 주차장으로서 일반(一般)의 이용에 제공되는 것\n나. 노외주차장(路外駐車場): 도로의 노면 및 교통광장 외의 장소에 설치된 주차장으로서 일반의 이용에 제공되는 것\n다. 부설주차장: 제19조에 따라 건축물, 골프연습장, 그 밖에 주차수요를 유발하는 시설에 부대(附帶)하여 설치된 주차장으로서 해당 건축물ㆍ시설의 이용자 또는 일반의 이용에 제공되는 것"⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«기계식주차장치» : LegalTerm .parking :=
  ⟨"기계식주차장치", "제2조제2호", "\"기계식주차장치\"란 노외주차장 및 부설주차장에 설치하는 주차설비로서 기계장치에 의하여 자동차를 주차할 장소로 이동시키는 설비를 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«기계식주차장» : LegalTerm .parking :=
  ⟨"기계식주차장", "제2조제3호", "\"기계식주차장\"이란 기계식주차장치를 설치한 노외주차장 및 부설주차장을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«도로» : LegalTerm .parking :=
  ⟨"도로", "제2조제4호", "\"도로\"란 「건축법」 제2조제1항제11호에 따른 도로로서 자동차가 통행할 수 있는 도로를 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«자동차» : LegalTerm .parking :=
  ⟨"자동차", "제2조제5호", "\"자동차\"란 「도로교통법」 제2조제18호에 따른 자동차 및 같은 법 제2조제19호에 따른 원동기장치자전거를 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«주차» : LegalTerm .parking :=
  ⟨"주차", "제2조제6호", "\"주차\"란 「도로교통법」 제2조제24호에 따른 주차를 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«주차단위구획» : LegalTerm .parking :=
  ⟨"주차단위구획", "제2조제7호", "\"주차단위구획\"이란 자동차 1대를 주차할 수 있는 구획을 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«주차구획» : LegalTerm .parking :=
  ⟨"주차구획", "제2조제8호", "\"주차구획\"이란 하나 이상의 주차단위구획으로 이루어진 구획 전체를 말한다."⟩

/-- 제2조제9호. 정의 선언. -/
def «정의».«전용주차구획» : LegalTerm .parking :=
  ⟨"전용주차구획", "제2조제9호", "\"전용주차구획\"이란 제6조제1항에 따른 경형자동차(輕型自動車) 등 일정한 자동차에 한정하여 주차가 허용되는 주차구획을 말한다."⟩

/-- 제2조제10호. 정의 선언. -/
def «정의».«건축물» : LegalTerm .parking :=
  ⟨"건축물", "제2조제10호", "\"건축물\"이란 「건축법」 제2조제1항제2호에 따른 건축물을 말한다."⟩

/-- 제2조제11호. 정의 선언. -/
def «정의».«주차전용건축물» : LegalTerm .parking :=
  ⟨"주차전용건축물", "제2조제11호", "\"주차전용건축물\"이란 건축물의 연면적 중 대통령령으로 정하는 비율 이상이 주차장으로 사용되는 건축물을 말한다."⟩

/-- 제2조제12호. 정의 선언. -/
def «정의».«건축» : LegalTerm .parking :=
  ⟨"건축", "제2조제12호", "\"건축\"이란 「건축법」 제2조제1항제8호 및 제9호에 따른 건축 및 대수선(같은 법 제19조에 따른 용도변경을 포함한다)을 말한다."⟩

/-- 제2조제13호. 정의 선언. -/
def «정의».«기계식주차장치 보수업» : LegalTerm .parking :=
  ⟨"기계식주차장치 보수업", "제2조제13호", "\"기계식주차장치 보수업\"이란 기계식주차장치의 고장을 수리하거나 고장을 예방하기 위하여 정비를 하는 사업을 말한다."⟩

/-- 제6조의4제1항. 설치 선언. -/
def «설치».«사업자단체» : Institution .parking :=
  ⟨"사업자단체", "제6조의4제1항", .optional, "주차장 사업을 경영하거나 이와 관련된 업무에 종사하는 자는 관련 제도의 개선 및 사업의 건전한 발전을 위하여 주차장 사업자단체(이하 \"협회\"라 한다)를 설립할 수 있다."⟩

/-- 제19조의22제6항. 설치 선언. -/
def «설치».«사고조사위원회» : Institution .parking :=
  ⟨"사고조사위원회", "제19조의22제6항", .optional, "국토교통부장관은 제3항에 따라 「한국교통안전공단법」에 따른 한국교통안전공단이 조사한 기계식주차장 사고의 원인 등을 조사하고, 재발 방지 방안을 마련하기 위하여 필요한 경우 사고조사위원회를 구성ㆍ운영할 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조제3항. 주차환경개선지구의 지정 중 ‘매년’의 주기. -/
abbrev annual4p3 (years : Nat) : Prop :=
  years = 1

/-- 제4조의2제1항. 주차환경개선지구 지정ㆍ관리계획 중 각 호의 결합(모두). -/
abbrev allItems4s2p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6

/-- 제6조의3제2항. 주차장에서의 금지행위 중 ‘1개월 이내’. -/
abbrev bound6s3p2 (months : Nat) : Prop :=
  months ≤ 1

/-- 제7조제3항. 노상주차장의 설치 및 폐지 중 각 호의 결합(어느 하나). -/
abbrev anyItem7p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제8조의2제1항. 노상주차장에서의 주차행위 제한 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem8s2p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제9조제1항. 노상주차장의 주차요금 징수 등 중 ‘100분의 50 이상’. -/
abbrev ratio9p1 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 50 * base

/-- 제9조제3항. 노상주차장의 주차요금 징수 등 중 ‘4배 이내’. -/
abbrev bound9p3 (multiple : Nat) : Prop :=
  multiple ≤ 4

/-- 제12조의2제1호. 다른 법률과의 관계 중 ‘100분의 90 이하’. -/
abbrev ratio12s2i1 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≤ 90 * base

/-- 제14조제2항. 노외주차장의 주차요금 징수 등 중 ‘100분의 50 이상’. -/
abbrev ratio14p2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 50 * base

/-- 제15조제2항. 관리방법 중 각 호의 결합(어느 하나). -/
abbrev anyItem15p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제19조제14항. 부설주차장의 설치ㆍ지정 중 특별한 사정이 없는 경우의 요청 이행. -/
abbrev cooperation19p14 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제19조의3제3항. 부설주차장의 관리방법 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem19s3p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제19조의8제1항. 안전도인증의 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem19s8p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제19조의12제4항. 안전도인증 및 검사업무의 대행 중 각 호의 결합(어느 하나). -/
abbrev anyItem19s12p4 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제19조의12제4항. 안전도인증 및 검사업무의 대행 중 ‘1년 이내’. -/
abbrev bound19s12p4 (years : Nat) : Prop :=
  years ≤ 1

/-- 제19조의13제1항. 기계식주차장치의 철거 중 각 호의 결합(어느 하나). -/
abbrev anyItem19s13p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제19조의13제1항제1호. 기계식주차장치의 철거 중 ‘5년 이상’. -/
abbrev bound19s13p1i1 (years : Nat) : Prop :=
  years ≥ 5

/-- 제19조의13제4항. 기계식주차장치의 철거 중 ‘7일 이내’. -/
abbrev bound19s13p4 (days : Nat) : Prop :=
  days ≤ 7

/-- 제19조의15. 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem19s15 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제19조의17. 등록사항의 변경 등의 신고 중 각 호의 결합(어느 하나). -/
abbrev anyItem19s17 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제19조의18. 시정명령 중 각 호의 결합(어느 하나). -/
abbrev anyItem19s18 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제19조의19제1항. 등록의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem19s19p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제19조의19제1항. 등록의 취소 등 중 ‘6개월 이내’. -/
abbrev bound19s19p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제19조의19제1항제2호. 등록의 취소 등 중 ‘3개월 이내’. -/
abbrev bound19s19p1i2 (months : Nat) : Prop :=
  months ≤ 3

/-- 제19조의20제3항. 기계식주차장치 관리인의 배치 및 교육 등 중 ‘14일 이내’. -/
abbrev bound19s20p3 (days : Nat) : Prop :=
  days ≤ 14

/-- 제19조의20제8항. 기계식주차장치 관리인의 배치 및 교육 등 중 ‘1회 이상’. -/
abbrev bound19s20p8 (times : Nat) : Prop :=
  times ≥ 1

/-- 제19조의23제1항. 기계식주차장의 정밀안전검사 중 각 호의 결합(어느 하나). -/
abbrev anyItem19s23p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제19조의23제1항. 기계식주차장의 정밀안전검사 중 ‘4년마다’. -/
abbrev cycle19s23p1 (years : Nat) : Prop :=
  years = 4

/-- 제19조의24제1항. 기계식주차장치 운행중지명령 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem19s24p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제21조의4제2항. 주차장 정보망 구축ㆍ운영 중 특별한 사정이 없는 경우의 요청 이행. -/
abbrev cooperation21s4p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제22조의2제2항. 자료의 요청 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation22s2p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제24조. 영업정지 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem24 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제24조. 영업정지 등 중 ‘6개월 이내’. -/
abbrev bound24 (months : Nat) : Prop :=
  months ≤ 6

/-- 제24조. 영업정지 등 중 ‘1천만원 이하’(원 단위). -/
abbrev amount24 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제24조의3. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem24s3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제27조. 벌칙 적용에서 공무원 의제 중 각 호의 결합(어느 하나). -/
abbrev anyItem27 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제29조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem29p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제29조제1항. 벌칙 중 ‘3년 이하’. -/
abbrev bound29p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제29조제1항. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount29p1 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제29조제2항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem29p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item11s2 item11s3 item12 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item11s2 ∨ item11s3 ∨ item12

/-- 제29조제2항. 벌칙 중 ‘1년 이하’. -/
abbrev bound29p2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제29조제2항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount29p2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제30조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem30p1 (item1 item1s2 item2 item3 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2 ∨ item3

/-- 제30조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount30p1 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제30조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem30p2 (item1 item1s2 item2 item2s2 item3 item4 item4s2 item4s3 item4s4 item4s5 item4s6 item5 item5s2 item6 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2 ∨ item2s2 ∨ item3 ∨ item4 ∨ item4s2 ∨ item4s3 ∨ item4s4 ∨ item4s5 ∨ item4s6 ∨ item5 ∨ item5s2 ∨ item6

/-- 제30조제2항. 과태료 중 ‘100만원 이하’(원 단위). -/
abbrev amount30p2 (won : Nat) : Prop :=
  won ≤ 1000000

/-- 제30조제3항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem30p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제30조제3항. 과태료 중 ‘50만원 이하’(원 단위). -/
abbrev amount30p3 (won : Nat) : Prop :=
  won ≤ 500000

/-- 제31조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare31 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제32조제4항. 이행강제금 중 ‘2회 이내’. -/
abbrev bound32p4 (times : Nat) : Prop :=
  times ≤ 2

end KoreanLaw.Parking
