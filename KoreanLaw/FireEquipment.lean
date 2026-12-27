import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 소방장비관리법 -/

namespace KoreanLaw.FireEquipment

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«소방장비» : LegalTerm .fireEquipment :=
  ⟨"소방장비", "제2조제1호", "“소방장비”란 소방업무를 효과적으로 수행하기 위하여 필요한 기동장비ㆍ화재진압장비ㆍ구조장비ㆍ구급장비ㆍ보호장비ㆍ정보통신장비ㆍ측정장비 및 보조장비를 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«소방업무» : LegalTerm .fireEquipment :=
  ⟨"소방업무", "제2조제2호", "“소방업무”란 「소방기본법」 제3조제1항에 따른 업무를 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«소방기관» : LegalTerm .fireEquipment :=
  ⟨"소방기관", "제2조제3호", "“소방기관”이란 중앙119구조본부, 소방서 등 대통령령으로 정하는 소방업무를 수행하는 기관을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«관리» : LegalTerm .fireEquipment :=
  ⟨"관리", "제2조제4호", "“관리”란 소방장비의 안전성을 확보하고 효율적으로 활용하기 위하여 소방장비의 구매를 위한 기획에서부터 불용(不用)의 결정과 폐기ㆍ양도까지 전 주기에 걸쳐 언제든지 본래의 성능을 발휘하도록 하는 점검ㆍ정비 및 그 밖의 모든 행위를 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«운용» : LegalTerm .fireEquipment :=
  ⟨"운용", "제2조제5호", "“운용”이란 소방장비를 그 기능 및 목적에 맞도록 안전하게 사용하는 것을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«내용연수» : LegalTerm .fireEquipment :=
  ⟨"내용연수", "제2조제6호", "“내용연수”(耐用年數)란 소방장비의 운용에 지장이 없는 상태에서 소방업무를 원활하게 수행할 수 있을 것으로 예측한 소방장비의 경제적 사용연수를 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«소방장비운용자» : LegalTerm .fireEquipment :=
  ⟨"소방장비운용자", "제2조제7호", "“소방장비운용자”란 소방장비를 직접 운용하는 소방공무원, 의용소방대원 등 대통령령으로 정하는 사람을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제14조제2항. 소방청장에 대한 인증기관 지정 신청과 제6항 지정취소 후 2년 미만 신청 제한. -/
abbrev certification (seeking revoked appliedToChief mayApply : Prop) (monthsSinceCancellation :
    Nat) : Prop :=
  (seeking ∧ ¬(revoked ∧ monthsSinceCancellation < 24) → appliedToChief) ∧ (revoked ∧
    monthsSinceCancellation < 24 → ¬mayApply)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조제1항. 소방장비관리 기본계획의 수립 중 ‘5년마다’. -/
abbrev cycle4p1 (years : Nat) : Prop :=
  years = 5

/-- 제4조제2항. 소방장비관리 기본계획의 수립 중 각 호의 결합(모두). -/
abbrev allItems4p2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6

/-- 제4조제3항. 소방장비관리 기본계획의 수립 중 ‘매년’의 주기. -/
abbrev annual4p3 (years : Nat) : Prop :=
  years = 1

/-- 제5조제1항. 시ㆍ도 소방장비관리계획의 수립 중 ‘5년마다’. -/
abbrev cycle5p1 (years : Nat) : Prop :=
  years = 5

/-- 제5조제2항. 시ㆍ도 소방장비관리계획의 수립 중 각 호의 결합(모두). -/
abbrev allItems5p2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6

/-- 제5조제3항. 시ㆍ도 소방장비관리계획의 수립 중 ‘매년’의 주기. -/
abbrev annual5p3 (years : Nat) : Prop :=
  years = 1

/-- 제7조제2항. 실태조사 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation7p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제13조제1항. 소방장비 인증의 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem13p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제14조제6항. 인증기관의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem14p6 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제14조제6항. 인증기관의 지정 등 중 ‘6개월 이내’. -/
abbrev bound14p6 (months : Nat) : Prop :=
  months ≤ 6

/-- 제14조제6항제2호. 인증기관의 지정 등 중 ‘1년 이상’. -/
abbrev bound14p6i2 (years : Nat) : Prop :=
  years ≥ 1

/-- 제15조. 인증의 면제 중 각 호의 결합(어느 하나). -/
abbrev anyItem15 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제17조제1항. 과징금 중 ‘3억원 이하’(원 단위). -/
abbrev amount17p1 (won : Nat) : Prop :=
  won ≤ 300000000

/-- 제24조제2항. 소방장비의 관리전환 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem24p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제29조제2항. 소방장비의 운용 중 각 호의 결합(어느 하나). -/
abbrev anyItem29p2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제32조제4항. 소방회전익항공기의 운영 협력 등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation32p4 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제36조제4항. 소방장비정비센터의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem36p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제36조제4항제2호. 소방장비정비센터의 지정 등 중 ‘6개월 이상’. -/
abbrev bound36p4i2 (months : Nat) : Prop :=
  months ≥ 6

/-- 제38조제1항. 소방장비의 불용 결정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem38p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제40조제3항. 첨단 소방장비의 지정 중 ‘3년 이내’. -/
abbrev bound40p3 (years : Nat) : Prop :=
  years ≤ 3

/-- 제41조제1항. 지정의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem41p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제50조. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem50 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제51조제2항. 권한의 위임ㆍ위탁 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem51p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제52조. 벌칙 적용에서 공무원 의제 중 각 호의 결합(어느 하나). -/
abbrev anyItem52 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제53조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem53 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제53조. 벌칙 중 ‘2년 이하’. -/
abbrev bound53 (years : Nat) : Prop :=
  years ≤ 2

/-- 제53조. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount53 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제54조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare54 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제55조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount55p1 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.FireEquipment
