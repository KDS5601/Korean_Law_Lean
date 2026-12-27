import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 항만안전특별법 -/

namespace KoreanLaw.PortSafety

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«항만» : LegalTerm .portSafety :=
  ⟨"항만", "제2조제1호", "“항만”이란 「항만운송사업법」 제2조제3항에 따른 항만을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«항만운송» : LegalTerm .portSafety :=
  ⟨"항만운송", "제2조제2호", "“항만운송”이란 「항만운송사업법」 제2조제1항에 따른 행위를 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«항만운송사업» : LegalTerm .portSafety :=
  ⟨"항만운송사업", "제2조제3호", "“항만운송사업”이란 「항만운송사업법」 제2조제2항에 따른 사업을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«항만운송관련사업» : LegalTerm .portSafety :=
  ⟨"항만운송관련사업", "제2조제4호", "“항만운송관련사업”이란 「항만운송사업법」 제2조제4항에 따른 사업을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«항만운송 참여자» : LegalTerm .portSafety :=
  ⟨"항만운송 참여자", "제2조제5호", "“항만운송 참여자”란 항만운송사업 및 항만운송관련사업을 영위하는 자를 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«항만운송 종사자» : LegalTerm .portSafety :=
  ⟨"항만운송 종사자", "제2조제6호", "“항만운송 종사자”란 다음 각 목의 어느 하나에 해당하는 자를 말한다.\n가. 「근로기준법」상의 근로자\n나. 도급, 용역, 위탁 등 계약의 형식에 관계없이 항만에서 항만운송 참여자의 사업의 수행을 위하여 대가를 목적으로 역무를 제공하는 자로서 대통령령으로 정하는 자"⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«항만안전사고» : LegalTerm .portSafety :=
  ⟨"항만안전사고", "제2조제7호", "“항만안전사고”란 항만에서 항만운송사업 또는 항만운송관련사업을 시행하면서 대통령령으로 정하는 규모 이상의 인명피해나 재산피해가 발생한 사고를 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«관리청» : LegalTerm .portSafety :=
  ⟨"관리청", "제2조제8호", "“관리청”이란 「항만운송사업법」 제2조제7항에 따른 행정관청을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제4조의2제1항. 항만안전기본계획 등 수립ㆍ시행. 5년 단위의 수립 의무에 한정하며 계획 내용과 절차는 별도로 확인한다. -/
abbrev planningDuty (drawnUp : Prop) (cycleYears : Nat) : Prop :=
  cycleYears = 5 ∧ drawnUp

/-- 제11조제2항. 관계기관의 협조. 해당 요청을 받은 자의 이행 의무와 정당한 사유의 예외. -/
abbrev responseRequired (withinScope requestReceived validExcuse complied : Prop) : Prop :=
  withinScope ∧ requestReceived ∧ ¬validExcuse → complied

/-- 제16조. 법인의 대표자 또는 대리인·사용인·그 밖의 종업원의 업무상 제15조 위반에 대한 법인·개인 벌금형. 행위자 처벌과 별도로 주의·감독 예외를 적용한다. -/
abbrev employerFine (coveredActor onBusiness listedOffense dueCare supervision principalFined :
    Prop) : Prop :=
  coveredActor ∧ onBusiness ∧ listedOffense ∧ ¬(dueCare ∧ supervision) → principalFined

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조의2제1항. 항만안전기본계획 등 수립ㆍ시행 중 ‘5년마다’. -/
abbrev cycle4s2p1 (years : Nat) : Prop :=
  years = 5

/-- 제4조의2제2항. 항만안전기본계획 등 수립ㆍ시행 중 각 호의 결합(모두). -/
abbrev allItems4s2p2 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7

/-- 제4조의2제3항. 항만안전기본계획 등 수립ㆍ시행 중 ‘매년’의 주기. -/
abbrev annual4s2p3 (years : Nat) : Prop :=
  years = 1

/-- 제4조의2제4항. 항만안전기본계획 등 수립ㆍ시행 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation4s2p4 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제4조의3제1항. 항만재해 및 항만안전 실태조사 중 ‘1회 이상’. -/
abbrev bound4s3p1 (times : Nat) : Prop :=
  times ≥ 1

/-- 제4조의3제1항. 항만재해 및 항만안전 실태조사 중 ‘매년’의 주기. -/
abbrev annual4s3p1 (years : Nat) : Prop :=
  years = 1

/-- 제4조의3제3항. 항만재해 및 항만안전 실태조사 중 각 호의 결합(모두). -/
abbrev allItems4s3p3 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5

/-- 제4조의3제4항. 항만재해 및 항만안전 실태조사 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation4s3p4 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제11조제2항. 관계기관의 협조 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation11p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제12조제1항. 사업정지 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem12p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제12조제1항. 사업정지 등 중 ‘1년 이내’. -/
abbrev bound12p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제13조제2항. 과징금 등 중 ‘2년 이내’. -/
abbrev bound13p2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제15조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem15 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제15조. 벌칙 중 ‘1년 이하’. -/
abbrev bound15 (years : Nat) : Prop :=
  years ≤ 1

/-- 제15조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount15 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제16조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare16 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제17조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem17p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제17조제1항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount17p1 (won : Nat) : Prop :=
  won ≤ 3000000

end KoreanLaw.PortSafety
