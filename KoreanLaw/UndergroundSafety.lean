import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 지하안전관리에 관한 특별법 -/

namespace KoreanLaw.UndergroundSafety

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«지하» : LegalTerm .undergroundSafety :=
  ⟨"지하", "제2조제1호", "“지하”란 개발ㆍ이용ㆍ관리의 대상이 되는 지표면 아래를 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«지반침하» : LegalTerm .undergroundSafety :=
  ⟨"지반침하", "제2조제2호", "“지반침하”란 지하개발 또는 지하시설물의 이용ㆍ관리 중에 주변 지반이 내려앉는 현상을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«지하개발» : LegalTerm .undergroundSafety :=
  ⟨"지하개발", "제2조제3호", "“지하개발”이란 지반형태를 변형시키는 굴착, 매설, 양수(揚水) 등의 행위를 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«지하시설물» : LegalTerm .undergroundSafety :=
  ⟨"지하시설물", "제2조제4호", "“지하시설물”이란 상수도, 하수도, 전력시설물, 전기통신설비, 가스공급시설, 공동구, 지하차도, 지하철 등 지하를 개발ㆍ이용하는 시설물로서 대통령령으로 정하는 시설물을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«지하안전평가» : LegalTerm .undergroundSafety :=
  ⟨"지하안전평가", "제2조제5호", "“지하안전평가”란 지하안전에 영향을 미치는 사업의 실시계획ㆍ시행계획 등의 허가ㆍ인가ㆍ승인ㆍ면허ㆍ결정 또는 수리 등(이하 “승인등”이라 한다)을 할 때에 해당 사업이 지하안전에 미치는 영향을 미리 조사ㆍ예측ㆍ평가하여 지반침하를 예방하거나 감소시킬 수 있는 방안을 마련하는 것을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«소규모 지하안전평가» : LegalTerm .undergroundSafety :=
  ⟨"소규모 지하안전평가", "제2조제6호", "“소규모 지하안전평가”란 지하안전평가 대상사업에 해당하지 아니하는 소규모 사업에 대하여 실시하는 지하안전평가를 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«지하개발사업자» : LegalTerm .undergroundSafety :=
  ⟨"지하개발사업자", "제2조제7호", "“지하개발사업자”란 지하를 안전하게 개발ㆍ이용ㆍ관리하기 위하여 지하안전평가 또는 소규모 지하안전평가 대상사업을 시행하는 자를 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«지하시설물관리자» : LegalTerm .undergroundSafety :=
  ⟨"지하시설물관리자", "제2조제8호", "“지하시설물관리자”란 관계 법령에 따라 지하시설물의 관리자로 규정된 자나 해당 지하시설물의 소유자를 말한다. 이 경우 해당 지하시설물의 소유자와의 관리계약 등에 따라 지하시설물의 관리책임을 진 자는 지하시설물관리자로 본다."⟩

/-- 제2조제9호. 정의 선언. -/
def «정의».«승인기관의 장» : LegalTerm .undergroundSafety :=
  ⟨"승인기관의 장", "제2조제9호", "“승인기관의 장”이란 지하안전평가 또는 소규모 지하안전평가 대상사업에 대하여 승인등을 하는 기관의 장을 말한다."⟩

/-- 제2조제10호. 정의 선언. -/
def «정의».«지반침하위험도평가» : LegalTerm .undergroundSafety :=
  ⟨"지반침하위험도평가", "제2조제10호", "“지반침하위험도평가”란 지반침하와 관련하여 구조적ㆍ지리적 여건, 지반침하 위험요인 및 피해예상 규모, 지반침하 발생 이력 등을 분석하기 위하여 경험과 기술을 갖춘 자가 탐사장비 등으로 검사를 실시하고 정량(定量)ㆍ정성(定性)적으로 위험도를 분석ㆍ예측하는 것을 말한다."⟩

/-- 제2조제11호. 정의 선언. -/
def «정의».«지하정보» : LegalTerm .undergroundSafety :=
  ⟨"지하정보", "제2조제11호", "“지하정보”란 「국가공간정보 기본법」 제2조제1호에 따른 공간정보 중 지반특성, 지하시설물의 위치 등 지하에 관한 정보로서 대통령령으로 정하는 정보를 말한다."⟩

/-- 제2조제12호. 정의 선언. -/
def «정의».«지하공간통합지도» : LegalTerm .undergroundSafety :=
  ⟨"지하공간통합지도", "제2조제12호", "“지하공간통합지도”란 지하를 개발ㆍ이용ㆍ관리하기 위하여 필요한 지하정보를 통합한 지도를 말한다."⟩

/-- 제2조제13호. 정의 선언. -/
def «정의».«지하정보관리기관» : LegalTerm .undergroundSafety :=
  ⟨"지하정보관리기관", "제2조제13호", "“지하정보관리기관”이란 「국가공간정보 기본법」 제2조제4호에 따른 관리기관으로서 지하정보를 생산하거나 관리하는 기관을 말한다."⟩

/-- 제12조제1항. 설치 선언. -/
def «설치».«시ㆍ군ㆍ구 지하안전위원회» : Institution .undergroundSafety :=
  ⟨"시ㆍ군ㆍ구 지하안전위원회", "제12조제1항", .optional, "지방자치단체의 지하안전관리계획 등을 심의하기 위하여 특별시ㆍ광역시ㆍ특별자치시ㆍ도ㆍ특별자치도(이하 “시ㆍ도”라 한다) 및 시ㆍ군ㆍ구(자치구를 말한다. 이하 같다)에 각각 시ㆍ도 지하안전위원회와 시ㆍ군ㆍ구 지하안전위원회를 둘 수 있다."⟩

/-- 제12조제1항. 설치 선언. -/
def «설치».«시ㆍ도 지하안전위원회» : Institution .undergroundSafety :=
  ⟨"시ㆍ도 지하안전위원회", "제12조제1항", .optional, "지방자치단체의 지하안전관리계획 등을 심의하기 위하여 특별시ㆍ광역시ㆍ특별자치시ㆍ도ㆍ특별자치도(이하 “시ㆍ도”라 한다) 및 시ㆍ군ㆍ구(자치구를 말한다. 이하 같다)에 각각 시ㆍ도 지하안전위원회와 시ㆍ군ㆍ구 지하안전위원회를 둘 수 있다."⟩

/-- 제46조제3항. 설치 선언. -/
def «설치».«중앙지하사고조사위원회» : Institution .undergroundSafety :=
  ⟨"중앙지하사고조사위원회", "제46조제3항", .optional, "국토교통부장관은 대통령령으로 정하는 규모 이상의 피해가 발생한 사고의 경위 및 원인 등을 조사하기 위하여 필요한 경우에는 중앙지하사고조사위원회를 구성ㆍ운영할 수 있다."⟩

/-- 제46조제4항. 설치 선언. -/
def «설치».«지하사고조사위원회» : Institution .undergroundSafety :=
  ⟨"지하사고조사위원회", "제46조제4항", .optional, "지방자치단체의 장은 관할 구역에서 발생한 사고의 경위 및 원인 등을 조사하기 위하여 필요한 경우에는 지하사고조사위원회를 구성ㆍ운영할 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제34조제2항. 시장·군수·구청장의 지하시설물·주변 지반 연간 점검과 제1항 결과 검토 후 생략 가능성. -/
abbrev safetyCheck (reviewed noSubsidenceRisk mayOmit : Prop) (annualChecks : Nat) : Prop :=
  (¬(reviewed ∧ noSubsidenceRisk) → annualChecks ≥ 1) ∧ (reviewed ∧ noSubsidenceRisk → mayOmit)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제6조제1항. 국가지하안전관리 기본계획의 수립 등 중 ‘5년마다’. -/
abbrev cycle6p1 (years : Nat) : Prop :=
  years = 5

/-- 제6조제2항. 국가지하안전관리 기본계획의 수립 등 중 각 호의 결합(모두). -/
abbrev allItems6p2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6

/-- 제9조. 자료 제출 요청 등 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation9 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제14조제1항. 지하안전평가의 실시 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem14p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 item13 item14 item15 item15s2 item16 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12 ∨ item13 ∨ item14 ∨ item15 ∨ item15s2 ∨ item16

/-- 제25조제3항. 지하안전평가 전문기관의 등록 등 중 ‘30일 이내’. -/
abbrev bound25p3 (days : Nat) : Prop :=
  days ≤ 30

/-- 제25조제5항. 지하안전평가 전문기관의 등록 등 중 ‘1년 이상’. -/
abbrev bound25p5 (years : Nat) : Prop :=
  years ≥ 1

/-- 제26조. 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem26 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제28조제1항. 등록의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem28p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10

/-- 제28조제1항. 등록의 취소 등 중 ‘1년 이내’. -/
abbrev bound28p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제28조제1항제3호. 등록의 취소 등 중 ‘2년 이내’. -/
abbrev bound28p1i3 (years : Nat) : Prop :=
  years ≤ 2

/-- 제28조제1항제4호. 등록의 취소 등 중 ‘2년 이내’. -/
abbrev bound28p1i4 (years : Nat) : Prop :=
  years ≤ 2

/-- 제28조제1항제6호. 등록의 취소 등 중 ‘6개월 이내’. -/
abbrev bound28p1i6 (months : Nat) : Prop :=
  months ≤ 6

/-- 제29조제2항. 행정처분 후의 업무수행 중 ‘30일 이내’. -/
abbrev bound29p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제32조제1항. 지하안전평가 전문기관의 실적관리 등 중 ‘매년’의 주기. -/
abbrev annual32p1 (years : Nat) : Prop :=
  years = 1

/-- 제32조제3항. 지하안전평가 전문기관의 실적관리 등 중 ‘매년’의 주기. -/
abbrev annual32p3 (years : Nat) : Prop :=
  years = 1

/-- 제34조제2항. 지하시설물 및 주변 지반에 대한 안전점검 등 중 ‘1회 이상’. -/
abbrev bound34p2 (times : Nat) : Prop :=
  times ≥ 1

/-- 제35조제1항. 지반침하위험도평가 및 중점관리대상의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem35p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제40조제2항. 중점관리대상 정비계획의 수립 등 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation40p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제43조제2항. 지하정보통합체계의 구축ㆍ운영 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation43p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제47조제2항. 지하안전정보체계의 구축ㆍ운영 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation47p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제50조. 벌칙 적용에서 공무원 의제 중 각 호의 결합(어느 하나). -/
abbrev anyItem50 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제51조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem51p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9

/-- 제51조제1항. 벌칙 중 ‘10년 이하’. -/
abbrev bound51p1 (years : Nat) : Prop :=
  years ≤ 10

/-- 제51조제2항. 벌칙 중 ‘3년 이상’. -/
abbrev bound51p2 (years : Nat) : Prop :=
  years ≥ 3

/-- 제52조제1항. 벌칙 중 ‘5년 이하’. -/
abbrev bound52p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제52조제1항. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount52p1 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제52조제2항. 벌칙 중 ‘10년 이하’. -/
abbrev bound52p2 (years : Nat) : Prop :=
  years ≤ 10

/-- 제52조제2항. 벌칙 중 ‘1억원 이하’(원 단위). -/
abbrev amount52p2 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제53조. 벌칙 중 ‘5년 이하’. -/
abbrev bound53 (years : Nat) : Prop :=
  years ≤ 5

/-- 제53조. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount53 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제54조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem54p1 (item1 item2 item2s2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∨ item2 ∨ item2s2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9

/-- 제54조제1항. 벌칙 중 ‘2년 이하’. -/
abbrev bound54p1 (years : Nat) : Prop :=
  years ≤ 2

/-- 제54조제1항. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount54p1 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제54조제2항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem54p2 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제54조제2항. 벌칙 중 ‘1년 이하’. -/
abbrev bound54p2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제54조제2항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount54p2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제55조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare55 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제56조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem56p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제56조제1항. 과태료 중 ‘2천만원 이하’(원 단위). -/
abbrev amount56p1 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제56조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem56p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제56조제2항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount56p2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제56조제3항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem56p3 (item1 item2 item2s2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 item13 item14 item15 item16 item17 : Prop) : Prop :=
  item1 ∨ item2 ∨ item2s2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12 ∨ item13 ∨ item14 ∨ item15 ∨ item16 ∨ item17

/-- 제56조제3항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount56p3 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.UndergroundSafety
