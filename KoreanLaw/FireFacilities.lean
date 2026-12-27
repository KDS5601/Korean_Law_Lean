import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 소방시설 설치 및 관리에 관한 법률 -/

namespace KoreanLaw.FireFacilities

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1항제1호. 정의 선언. -/
def «정의».«소방시설» : LegalTerm .fireFacilities :=
  ⟨"소방시설", "제2조제1항제1호", "“소방시설”이란 소화설비, 경보설비, 피난구조설비, 소화용수설비, 그 밖에 소화활동설비로서 대통령령으로 정하는 것을 말한다."⟩

/-- 제2조제1항제2호. 정의 선언. -/
def «정의».«소방시설등» : LegalTerm .fireFacilities :=
  ⟨"소방시설등", "제2조제1항제2호", "“소방시설등”이란 소방시설과 비상구(非常口), 그 밖에 소방 관련 시설로서 대통령령으로 정하는 것을 말한다."⟩

/-- 제2조제1항제3호. 정의 선언. -/
def «정의».«특정소방대상물» : LegalTerm .fireFacilities :=
  ⟨"특정소방대상물", "제2조제1항제3호", "“특정소방대상물”이란 건축물 등의 규모ㆍ용도 및 수용인원 등을 고려하여 소방시설을 설치하여야 하는 소방대상물로서 대통령령으로 정하는 것을 말한다."⟩

/-- 제2조제1항제4호. 정의 선언. -/
def «정의».«화재안전성능» : LegalTerm .fireFacilities :=
  ⟨"화재안전성능", "제2조제1항제4호", "“화재안전성능”이란 화재를 예방하고 화재발생 시 피해를 최소화하기 위하여 소방대상물의 재료, 공간 및 설비 등에 요구되는 안전성능을 말한다."⟩

/-- 제2조제1항제5호. 정의 선언. -/
def «정의».«성능위주설계» : LegalTerm .fireFacilities :=
  ⟨"성능위주설계", "제2조제1항제5호", "“성능위주설계”란 건축물 등의 재료, 공간, 이용자, 화재 특성 등을 종합적으로 고려하여 공학적 방법으로 화재 위험성을 평가하고 그 결과에 따라 화재안전성능이 확보될 수 있도록 특정소방대상물을 설계하는 것을 말한다."⟩

/-- 제2조제1항제6호. 정의 선언. -/
def «정의».«화재안전기준» : LegalTerm .fireFacilities :=
  ⟨"화재안전기준", "제2조제1항제6호", "“화재안전기준”이란 소방시설 설치 및 관리를 위한 다음 각 목의 기준을 말한다.\n가. 성능기준: 화재안전 확보를 위하여 재료, 공간 및 설비 등에 요구되는 안전성능으로서 소방청장이 고시로 정하는 기준\n나. 기술기준: 가목에 따른 성능기준을 충족하는 상세한 규격, 특정한 수치 및 시험방법 등에 관한 기준으로서 행정안전부령으로 정하는 절차에 따라 소방청장의 승인을 받은 기준"⟩

/-- 제2조제1항제7호. 정의 선언. -/
def «정의».«소방용품» : LegalTerm .fireFacilities :=
  ⟨"소방용품", "제2조제1항제7호", "“소방용품”이란 소방시설등을 구성하거나 소방용으로 사용되는 제품 또는 기기로서 대통령령으로 정하는 것을 말한다."⟩

/-- 제18조제1항. 설치 선언. -/
def «설치».«중앙소방기술심의위원회» : Institution .fireFacilities :=
  ⟨"중앙소방기술심의위원회", "제18조제1항", .required, "다음 각 호의 사항을 심의하기 위하여 소방청에 중앙소방기술심의위원회(이하 “중앙위원회”라 한다)를 둔다.\n1. 화재안전기준에 관한 사항\n2. 소방시설의 구조 및 원리 등에서 공법이 특수한 설계 및 시공에 관한 사항\n3. 소방시설의 설계 및 공사감리의 방법에 관한 사항\n4. 소방시설공사의 하자를 판단하는 기준에 관한 사항\n5. 제8조제5항 단서에 따라 신기술ㆍ신공법 등 검토ㆍ평가에 고도의 기술이 필요한 경우로서 중앙위원회에 심의를 요청한 사항\n6. 그 밖에 소방기술 등에 관하여 대통령령으로 정하는 사항"⟩

/-- 제18조제2항. 설치 선언. -/
def «설치».«지방소방기술심의위원회» : Institution .fireFacilities :=
  ⟨"지방소방기술심의위원회", "제18조제2항", .required, "다음 각 호의 사항을 심의하기 위하여 시ㆍ도에 지방소방기술심의위원회(이하 “지방위원회”라 한다)를 둔다.\n1. 소방시설에 하자가 있는지의 판단에 관한 사항\n2. 그 밖에 소방기술 등에 관하여 대통령령으로 정하는 사항"⟩

-- 법정 용어와 설치기관 선언 끝

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조제2항. 관계인의 의무 중 ‘매년’의 주기. -/
abbrev annual4p2 (years : Nat) : Prop :=
  years = 1

/-- 제8조제6항. 성능위주설계 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation8p6 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제11조제1항. 자동차에 설치 또는 비치하는 소화기 중 각 호의 결합(어느 하나). -/
abbrev anyItem11p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제11조제3항. 자동차에 설치 또는 비치하는 소화기 중 ‘매년’의 주기. -/
abbrev annual11p3 (years : Nat) : Prop :=
  years = 1

/-- 제13조제4항. 소방시설기준 적용의 특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem13p4 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제14조제2항. 특정소방대상물별로 설치하여야 하는 소방시설의 정비 등 중 ‘1회 이상’. -/
abbrev bound14p2 (times : Nat) : Prop :=
  times ≥ 1

/-- 제27조. 관리사의 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem27 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제28조. 자격의 취소ㆍ정지 중 각 호의 결합(어느 하나). -/
abbrev anyItem28 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제28조. 자격의 취소ㆍ정지 중 ‘1년 이내’. -/
abbrev bound28 (years : Nat) : Prop :=
  years ≤ 1

/-- 제30조. 등록의 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem30 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제32조제1항. 관리업자의 지위승계 중 각 호의 결합(어느 하나). -/
abbrev anyItem32p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제33조제3항. 관리업의 운영 중 각 호의 결합(어느 하나). -/
abbrev anyItem33p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제35조제1항. 등록의 취소와 영업정지 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem35p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제35조제1항. 등록의 취소와 영업정지 등 중 ‘6개월 이내’. -/
abbrev bound35p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제35조제1항제4호. 등록의 취소와 영업정지 등 중 ‘2개월 이내’. -/
abbrev bound35p1i4 (months : Nat) : Prop :=
  months ≤ 2

/-- 제36조제1항. 과징금처분 중 ‘3천만원 이하’(원 단위). -/
abbrev amount36p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제37조제6항. 소방용품의 형식승인 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem37p6 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제37조제9항. 소방용품의 형식승인 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem37p9 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제39조제1항. 형식승인의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem39p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제39조제1항. 형식승인의 취소 등 중 ‘6개월 이내’. -/
abbrev bound39p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제39조제2항. 형식승인의 취소 등 중 ‘2년 이내’. -/
abbrev bound39p2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제42조제1항. 성능인증의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem42p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제42조제1항. 성능인증의 취소 등 중 ‘6개월 이내’. -/
abbrev bound42p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제42조제2항. 성능인증의 취소 등 중 ‘2년 이내’. -/
abbrev bound42p2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제43조제5항. 우수품질 제품에 대한 인증 중 각 호의 결합(어느 하나). -/
abbrev anyItem43p5 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제44조. 우수품질인증 소방용품에 대한 지원 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem44 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제46조제1항. 제품검사 전문기관의 지정 등 중 각 호의 결합(모두). -/
abbrev allItems46p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5

/-- 제47조. 전문기관의 지정취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem47 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제47조. 전문기관의 지정취소 등 중 ‘6개월 이내’. -/
abbrev bound47 (months : Nat) : Prop :=
  months ≤ 6

/-- 제47조제2호. 전문기관의 지정취소 등 중 ‘1년 이상’. -/
abbrev bound47i2 (years : Nat) : Prop :=
  years ≥ 1

/-- 제48조제2항. 전산시스템 구축 및 운영 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation48p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제49조. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem49 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제51조. 벌칙 적용에서 공무원 의제 중 각 호의 결합(어느 하나). -/
abbrev anyItem51 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제52조제1항. 감독 중 각 호의 결합(어느 하나). -/
abbrev anyItem52p1 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제53조. 수수료 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem53 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 item13 item14 item15 item16 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12 ∨ item13 ∨ item14 ∨ item15 ∨ item16

/-- 제55조제1항. 위반행위의 신고 및 신고포상금의 지급 중 각 호의 결합(어느 하나). -/
abbrev anyItem55p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제56조제1항. 벌칙 중 ‘5년 이하’. -/
abbrev bound56p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제56조제1항. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount56p1 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제56조제2항. 벌칙 중 ‘7년 이하’. -/
abbrev bound56p2 (years : Nat) : Prop :=
  years ≤ 7

/-- 제56조제2항. 벌칙 중 ‘10년 이하’. -/
abbrev bound56p2n2 (years : Nat) : Prop :=
  years ≤ 10

/-- 제56조제2항. 벌칙 중 ‘7천만원 이하’(원 단위). -/
abbrev amount56p2 (won : Nat) : Prop :=
  won ≤ 70000000

/-- 제56조제2항. 벌칙 중 ‘1억원 이하’(원 단위). -/
abbrev amount56p2n2 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제57조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem57 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9

/-- 제57조. 벌칙 중 ‘3년 이하’. -/
abbrev bound57 (years : Nat) : Prop :=
  years ≤ 3

/-- 제57조. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount57 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제58조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem58 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12

/-- 제58조. 벌칙 중 ‘1년 이하’. -/
abbrev bound58 (years : Nat) : Prop :=
  years ≤ 1

/-- 제58조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount58 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제59조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem59 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제59조. 벌칙 중 ‘300만원 이하’(원 단위). -/
abbrev amount59 (won : Nat) : Prop :=
  won ≤ 3000000

/-- 제60조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare60 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제61조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem61p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 item13 item14 item15 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12 ∨ item13 ∨ item14 ∨ item15

/-- 제61조제1항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount61p1 (won : Nat) : Prop :=
  won ≤ 3000000

end KoreanLaw.FireFacilities
