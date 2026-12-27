import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 결핵예방법 -/

namespace KoreanLaw.Tuberculosis

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«결핵» : LegalTerm .tuberculosis :=
  ⟨"결핵", "제2조제1호", "“결핵”이란 결핵균으로 인하여 발생하는 질환을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«결핵환자» : LegalTerm .tuberculosis :=
  ⟨"결핵환자", "제2조제2호", "“결핵환자”란 결핵균이 인체 내에 침입하여 임상적 특징이 나타나는 자로서 결핵균검사에서 양성으로 확인된 자를 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«결핵의사환자» : LegalTerm .tuberculosis :=
  ⟨"결핵의사환자", "제2조제3호", "“결핵의사(擬似)환자”란 임상적, 방사선학적 또는 조직학적 소견상 결핵에 해당하지만 결핵균검사에서 양성으로 확인되지 아니한 자를 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«전염성결핵환자» : LegalTerm .tuberculosis :=
  ⟨"전염성결핵환자", "제2조제4호", "“전염성결핵환자”란 결핵환자 중 객담(喀痰)의 결핵균검사에서 양성으로 확인되어 타인에게 전염시킬 수 있는 환자를 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«잠복결핵감염자» : LegalTerm .tuberculosis :=
  ⟨"잠복결핵감염자", "제2조제5호", "“잠복결핵감염자”란 결핵에 감염되어 결핵감염검사에서 양성으로 확인되었으나 결핵에 해당하는 임상적, 방사선학적 또는 조직학적 소견이 없으며 결핵균검사에서 음성으로 확인된 자를 말한다."⟩

/-- 제21조제1항. 설치 선언. -/
def «설치».«대한결핵협회» : Institution .tuberculosis :=
  ⟨"대한결핵협회", "제21조제1항", .required, "결핵에 관한 조사ㆍ연구와 예방 및 퇴치사업을 수행하기 위하여 대한결핵협회(이하 “협회”라 한다)를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제13조제4항. 비전염성결핵환자에 대한 결핵만을 이유로 한 취업 거부 금지. -/
abbrev employment (nonInfectious soleReason refusal : Prop) : Prop :=
  nonInfectious ∧ soleReason → ¬refusal

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조제1항. 결핵예방의 날 중 ‘매년’의 주기. -/
abbrev annual4p1 (years : Nat) : Prop :=
  years = 1

/-- 제5조제1항. 결핵관리종합계획의 수립ㆍ시행 중 ‘5년마다’. -/
abbrev cycle5p1 (years : Nat) : Prop :=
  years = 5

/-- 제5조제2항. 결핵관리종합계획의 수립ㆍ시행 중 각 호의 결합(모두). -/
abbrev allItems5p2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6

/-- 제6조제2항. 결핵통계사업 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation6p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제7조제3항. 결핵관리사업 등 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation7p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제8조제1항. 의료기관 등의 신고의무 중 각 호의 결합(어느 하나). -/
abbrev anyItem8p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제8조제2항. 의료기관 등의 신고의무 중 ‘24시간 이내’. -/
abbrev bound8p2 (hours : Nat) : Prop :=
  hours ≤ 24

/-- 제8조의2제2항. 요양급여비용 심사 등의 정지 요청 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation8s2p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제10조의2제2항. 결핵 집단발생에 따른 조치 명령 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation10s2p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제11조제1항. 결핵검진등 중 각 호의 결합(어느 하나). -/
abbrev anyItem11p1 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제11조제2항. 결핵검진등 중 각 호의 결합(어느 하나). -/
abbrev anyItem11p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제15조의2제1항. 입원명령거부자 등에 대한 조치 중 각 호의 결합(어느 하나). -/
abbrev anyItem15s2p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제15조의2제2항. 입원명령거부자 등에 대한 조치 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation15s2p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제19조제1항. 전염성결핵환자 접촉자의 관리 중 각 호의 결합(어느 하나). -/
abbrev anyItem19p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제31조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem31p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제31조제1항. 벌칙 중 ‘3년 이하’. -/
abbrev bound31p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제31조제1항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount31p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제31조제2항. 벌칙 중 ‘2년 이하’. -/
abbrev bound31p2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제31조제2항. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount31p2 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제31조의2. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem31s2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제31조의2. 벌칙 중 ‘2년 이하’. -/
abbrev bound31s2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제31조의2. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount31s2 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제32조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem32 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제32조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount32 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제33조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem33 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제33조. 벌칙 중 ‘500만원 이하’(원 단위). -/
abbrev amount33 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제34조제1항. 과태료 중 ‘200만원 이하’(원 단위). -/
abbrev amount34p1 (won : Nat) : Prop :=
  won ≤ 2000000

end KoreanLaw.Tuberculosis
