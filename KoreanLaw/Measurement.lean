import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 계량에 관한 법률 -/

namespace KoreanLaw.Measurement

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«계량» : LegalTerm .measurement :=
  ⟨"계량", "제2조제1호", "“계량”이란 상거래 또는 증명에 사용하기 위하여 어떤 양의 값을 결정하기 위한 일련의 작업을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«계량기» : LegalTerm .measurement :=
  ⟨"계량기", "제2조제2호", "“계량기”란 계량을 하기 위한 기계ㆍ기구 또는 장치로서 대통령령으로 정하는 것을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«정량표시상품» : LegalTerm .measurement :=
  ⟨"정량표시상품", "제2조제3호", "“정량표시상품”이란 제4조에 따른 법정단위인 길이, 질량, 부피, 면적과 개수[이하 “정량”(定量)이라 한다]로 표시된 상품 중 용기나 포장을 개봉하지 아니하고는 양을 증감할 수 없게 한 것으로 대통령령으로 정하는 상품을 말한다."⟩

/-- 제65조제1항. 설치 선언. -/
def «설치».«한국계량측정협회» : Institution .measurement :=
  ⟨"한국계량측정협회", "제65조제1항", .optional, "제조업자, 수리업자, 계량증명업자 및 「국가표준기본법」 제14조제3항에 따라 국가교정업무 전담기관으로 지정받은 자는 산업통상부장관의 인가를 받아 한국계량측정협회(이하 “협회”라 한다)를 설립할 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제16조제1항. 산업통상부장관의 형식승인기관 지정 재량과 제18조제1항 취소 후 1년 미경과자 배제. -/
abbrev designation (mayDesignateGenerally recentCancellation designated : Prop) : Prop :=
  mayDesignateGenerally ∧ (recentCancellation → ¬designated)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제7조제4항. 계량기 제조업의 등록 등 중 ‘30일 이내’. -/
abbrev bound7p4 (days : Nat) : Prop :=
  days ≤ 30

/-- 제7조제5항. 계량기 제조업의 등록 등 중 ‘7일 이내’. -/
abbrev bound7p5 (days : Nat) : Prop :=
  days ≤ 7

/-- 제8조제4항. 계량기의 자체수리 중 ‘30일 이내’. -/
abbrev bound8p4 (days : Nat) : Prop :=
  days ≤ 30

/-- 제8조제5항. 계량기의 자체수리 중 ‘7일 이내’. -/
abbrev bound8p5 (days : Nat) : Prop :=
  days ≤ 7

/-- 제9조제2항. 수입업의 신고 중 ‘30일 이내’. -/
abbrev bound9p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제10조. 제조업 등록 등의 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem10 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제12조제1항. 폐업 등의 신고 중 ‘30일 이내’. -/
abbrev bound12p1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제12조제3항. 폐업 등의 신고 중 ‘6개월 이내’. -/
abbrev bound12p3 (months : Nat) : Prop :=
  months ≤ 6

/-- 제13조제1항. 등록ㆍ지정의 취소 및 업무정지 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem13p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제13조제1항. 등록ㆍ지정의 취소 및 업무정지 등 중 ‘1년 이내’. -/
abbrev bound13p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제13조제1항제6호. 등록ㆍ지정의 취소 및 업무정지 등 중 ‘3개월 이내’. -/
abbrev bound13p1i6 (months : Nat) : Prop :=
  months ≤ 3

/-- 제15조제1항. 형식승인의 면제 중 각 호의 결합(어느 하나). -/
abbrev anyItem15p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제16조제2항. 형식승인기관의 지정 등 중 각 호의 결합(모두). -/
abbrev allItems16p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4

/-- 제17조제1항. 형식승인기관의 준수사항 중 각 호의 결합(어느 하나). -/
abbrev anyItem17p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제18조제1항. 형식승인기관의 지정 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem18p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제18조제1항. 형식승인기관의 지정 취소 등 중 ‘1년 이내’. -/
abbrev bound18p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제19조제1항. 형식승인의 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem19p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제25조제1항. 수리한 계량기의 재검정 중 각 호의 결합(어느 하나). -/
abbrev anyItem25p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제26조제2항. 검정기관의 지정 등 중 각 호의 결합(모두). -/
abbrev allItems26p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4

/-- 제26조제3항. 검정기관의 지정 등 중 각 호의 결합(모두). -/
abbrev allItems26p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3

/-- 제27조제1항. 검정기관 등의 준수사항 중 각 호의 결합(어느 하나). -/
abbrev anyItem27p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제28조제1항. 검정기관 등의 지정 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem28p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제28조제1항. 검정기관 등의 지정 취소 등 중 ‘1년 이내’. -/
abbrev bound28p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제33조제1항. 자체정기검사사업자의 지정 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem33p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제33조제2항. 자체정기검사사업자의 지정 취소 등 중 ‘3개월 이내’. -/
abbrev bound33p2 (months : Nat) : Prop :=
  months ≤ 3

/-- 제35조. 양도 등의 제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem35 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제36조. 사용의 제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem36 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제49조. 보고 중 각 호의 결합(어느 하나). -/
abbrev anyItem49 (item1 item2 item3 item4 item5 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item7

/-- 제51조제1항. 위반사실의 공표 중 각 호의 결합(어느 하나). -/
abbrev anyItem51p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제52조제1항. 부정계량기의 처리 중 각 호의 결합(어느 하나). -/
abbrev anyItem52p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제52조제1항. 부정계량기의 처리 중 ‘3개월 이내’. -/
abbrev bound52p1 (months : Nat) : Prop :=
  months ≤ 3

/-- 제55조제1항. 과징금 중 ‘3억원 이하’(원 단위). -/
abbrev amount55p1 (won : Nat) : Prop :=
  won ≤ 300000000

/-- 제55조제2항. 과징금 중 ‘2억원 이하’(원 단위). -/
abbrev amount55p2 (won : Nat) : Prop :=
  won ≤ 200000000

/-- 제59조제2항. 실태조사 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation59p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제62조제1항. 계량정보의 요청 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem62p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제63조제1항. 지위승계 중 각 호의 결합(어느 하나). -/
abbrev anyItem63p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제63조제2항. 지위승계 중 ‘3개월 이내’. -/
abbrev bound63p2 (months : Nat) : Prop :=
  months ≤ 3

/-- 제63조제3항. 지위승계 중 ‘7일 이내’. -/
abbrev bound63p3 (days : Nat) : Prop :=
  days ≤ 7

/-- 제66조제1항. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem66p1 (item1 item3 item5 : Prop) : Prop :=
  item1 ∨ item3 ∨ item5

/-- 제67조. 수수료 중 각 호의 결합(어느 하나). -/
abbrev anyItem67 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12

/-- 제70조. 벌칙 적용에서 공무원 의제 중 각 호의 결합(어느 하나). -/
abbrev anyItem70 (item1 item2 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item4 ∨ item5

/-- 제71조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem71 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제71조. 벌칙 중 ‘3년 이하’. -/
abbrev bound71 (years : Nat) : Prop :=
  years ≤ 3

/-- 제71조. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount71 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제72조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem72 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 item13 item14 item15 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12 ∨ item13 ∨ item14 ∨ item15

/-- 제72조. 벌칙 중 ‘2년 이하’. -/
abbrev bound72 (years : Nat) : Prop :=
  years ≤ 2

/-- 제72조. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount72 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제73조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem73 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제73조. 벌칙 중 ‘1년 이하’. -/
abbrev bound73 (years : Nat) : Prop :=
  years ≤ 1

/-- 제73조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount73 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제75조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare75 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제76조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem76p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제76조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount76p1 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제76조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem76p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 item13 item14 item15 item16 item17 item19 item20 item21 item22 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12 ∨ item13 ∨ item14 ∨ item15 ∨ item16 ∨ item17 ∨ item19 ∨ item20 ∨ item21 ∨ item22

/-- 제76조제2항. 과태료 중 ‘200만원 이하’(원 단위). -/
abbrev amount76p2 (won : Nat) : Prop :=
  won ≤ 2000000

end KoreanLaw.Measurement
