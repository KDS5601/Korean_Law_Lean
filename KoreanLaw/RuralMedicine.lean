import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 농어촌 등 보건의료를 위한 특별조치법 -/

namespace KoreanLaw.RuralMedicine

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«공중보건의사» : LegalTerm .ruralMedicine :=
  ⟨"공중보건의사", "제2조제1호", "“공중보건의사”란 공중보건업무에 종사하게 하기 위하여 「병역법」 제34조제1항에 따라 공중보건의사에 편입된 의사ㆍ치과의사 또는 한의사로서 보건복지부장관으로부터 공중보건업무에 종사할 것을 명령받은 사람을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«공중보건업무» : LegalTerm .ruralMedicine :=
  ⟨"공중보건업무", "제2조제2호", "“공중보건업무”란 제5조의2제1항 각 호에 따른 기관 또는 시설에서 수행하는 보건의료업무를 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«보건진료 전담공무원» : LegalTerm .ruralMedicine :=
  ⟨"보건진료 전담공무원", "제2조제3호", "“보건진료 전담공무원”이란 제19조에 따른 의료행위를 하기 위하여 보건진료소에 근무하는 사람을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«보건진료소» : LegalTerm .ruralMedicine :=
  ⟨"보건진료소", "제2조제4호", "“보건진료소”란 의사가 배치되어 있지 아니하고 계속하여 의사를 배치하기 어려울 것으로 예상되는 의료 취약지역에서 보건진료 전담공무원으로 하여금 의료행위를 하게 하기 위하여 시장ㆍ군수가 설치ㆍ운영하는 보건의료시설을 말한다."⟩

/-- 제21조제1항. 설치 선언. -/
def «설치».«보건진료소운영협의회» : Institution .ruralMedicine :=
  ⟨"보건진료소운영협의회", "제21조제1항", .required, "보건진료소 운영을 원활히 하기 위하여 보건진료소가 설치되어 있는 지역마다 주민으로 구성되는 보건진료소운영협의회를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제15조제2항. 보건진료소장과 직원 배치. -/
abbrev staffing (dedicatedHealthOfficer necessaryStaff : Prop) (heads : Nat) : Prop :=
  heads = 1 ∧ dedicatedHealthOfficer ∧ necessaryStaff

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조의3제3항. 공중보건의사의 수급관리 및 실태조사 중 ‘3년마다’. -/
abbrev cycle3s3p3 (years : Nat) : Prop :=
  years = 3

/-- 제8조제2항. 직장 이탈 금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem8p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제9조제2항. 공중보건의사의 복무 중 ‘7일 이내’. -/
abbrev bound9p2 (days : Nat) : Prop :=
  days ≤ 7

/-- 제9조제4항. 공중보건의사의 복무 중 ‘1개월 이상’. -/
abbrev bound9p4 (months : Nat) : Prop :=
  months ≥ 1

/-- 제9조의2제1항. 신분 상실 및 박탈 중 각 호의 결합(어느 하나). -/
abbrev anyItem9s2p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제9조의2제2항. 신분 상실 및 박탈 중 각 호의 결합(어느 하나). -/
abbrev anyItem9s2p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제9조의2제2항제2호. 신분 상실 및 박탈 중 ‘8일 이상’. -/
abbrev bound9s2p2i2 (days : Nat) : Prop :=
  days ≥ 8

/-- 제9조의2제2항제2호. 신분 상실 및 박탈 중 ‘8일 이상’. -/
abbrev bound9s2p2i2n2 (days : Nat) : Prop :=
  days ≥ 8

/-- 제9조의2제2항제3호. 신분 상실 및 박탈 중 ‘1년 이내’. -/
abbrev bound9s2p2i3 (years : Nat) : Prop :=
  years ≤ 1

/-- 제9조의2제2항제3호. 신분 상실 및 박탈 중 ‘3개월 이내’. -/
abbrev bound9s2p2i3n2 (months : Nat) : Prop :=
  months ≤ 3

/-- 제11조제4항. 보수 등 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation11p4 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제16조제1항. 보건진료 전담공무원의 자격 중 ‘24주 이상’. -/
abbrev bound16p1 (weeks : Nat) : Prop :=
  weeks ≥ 24

/-- 제17조제2항. 보건진료 전담공무원의 신분 및 임용 중 각 호의 결합(어느 하나). -/
abbrev anyItem17p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제17조제2항제3호. 보건진료 전담공무원의 신분 및 임용 중 ‘7일 이상’. -/
abbrev bound17p2i3 (days : Nat) : Prop :=
  days ≥ 7

/-- 제20조제1항. 보건진료 전담공무원의 관할구역 이탈금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem20p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제22조제1항. 보조금 지급 및 조세 감면 중 ‘3분의 2 이내’. -/
abbrev ratio22p1 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≤ 2 * base

/-- 제22조제1항. 보조금 지급 및 조세 감면 중 ‘3분의 1 이내’. -/
abbrev ratio22p1n2 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≤ 1 * base

end KoreanLaw.RuralMedicine
