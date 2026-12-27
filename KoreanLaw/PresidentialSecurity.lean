import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 대통령 등의 경호에 관한 법률 -/

namespace KoreanLaw.PresidentialSecurity

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«경호» : LegalTerm .presidentialSecurity :=
  ⟨"경호", "제2조제1호", "“경호”란 경호 대상자의 생명과 재산을 보호하기 위하여 신체에 가하여지는 위해(危害)를 방지하거나 제거하고, 특정 지역을 경계ㆍ순찰 및 방비하는 등의 모든 안전 활동을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«경호구역» : LegalTerm .presidentialSecurity :=
  ⟨"경호구역", "제2조제2호", "“경호구역”이란 소속공무원과 관계기관의 공무원으로서 경호업무를 지원하는 사람이 경호활동을 할 수 있는 구역을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«소속공무원» : LegalTerm .presidentialSecurity :=
  ⟨"소속공무원", "제2조제3호", "“소속공무원”이란 대통령경호처(이하 “경호처”라 한다) 직원과 경호처에 파견된 사람을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«관계기관» : LegalTerm .presidentialSecurity :=
  ⟨"관계기관", "제2조제4호", "“관계기관”이란 경호처가 경호업무를 수행함에 있어 필요한 지원과 협조를 요청하는 국가기관, 지방자치단체 등을 말한다."⟩

/-- 제5조의2제1항. 설치 선언. -/
def «설치».«경호ㆍ안전 대책기구» : Institution .presidentialSecurity :=
  ⟨"경호ㆍ안전 대책기구", "제5조의2제1항", .optional, "대한민국에서 개최되는 다자간 정상회의에 참석하는 외국의 국가원수 또는 행정수반과 국제기구 대표의 신변(身邊)보호 및 행사장의 안전관리 등을 효율적으로 수행하기 위하여 대통령 소속으로 경호ㆍ안전 대책기구를 둘 수 있다."⟩

/-- 제12조제1항. 설치 선언. -/
def «설치».«보통징계위원회» : Institution .presidentialSecurity :=
  ⟨"보통징계위원회", "제12조제1항", .required, "직원의 징계에 관한 사항을 심사ㆍ의결하기 위하여 경호처에 고등징계위원회와 보통징계위원회를 둔다."⟩

/-- 제12조제1항. 설치 선언. -/
def «설치».«고등징계위원회» : Institution .presidentialSecurity :=
  ⟨"고등징계위원회", "제12조제1항", .required, "직원의 징계에 관한 사항을 심사ㆍ의결하기 위하여 경호처에 고등징계위원회와 보통징계위원회를 둔다."⟩

/-- 제16조제1항. 설치 선언. -/
def «설치».«대통령경호안전대책위원회» : Institution .presidentialSecurity :=
  ⟨"대통령경호안전대책위원회", "제16조제1항", .required, "제4조제1항 각 호의 경호대상에 대한 경호업무를 수행할 때에는 관계기관의 책임을 명확하게 하고, 협조를 원활하게 하기 위하여 경호처에 대통령경호안전대책위원회(이하 “위원회”라 한다)를 둔다."⟩

/-- 제20조제3항. 설치 선언. -/
def «설치».«손실보상심의위원회» : Institution .presidentialSecurity :=
  ⟨"손실보상심의위원회", "제20조제3항", .required, "제1항에 따른 손실보상청구 사건을 심의하기 위하여 처장 소속으로 손실보상심의위원회를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제12조제2항. 각 징계위원회의 위원장과 나머지 위원 정원. -/
abbrev disciplinaryPanel (chairs others : Nat) : Prop :=
  chairs = 1 ∧ 4 ≤ others ∧ others ≤ 6

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조제1항제3호. 경호대상 중 ‘10년 이내’. -/
abbrev bound4p1i3 (years : Nat) : Prop :=
  years ≤ 10

/-- 제8조제2항. 직원의 임용 자격 및 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem8p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제10조제1항. 직권면직 중 각 호의 결합(어느 하나). -/
abbrev anyItem10p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제10조제1항제1호. 직권면직 중 ‘6개월 이상’. -/
abbrev bound10p1i1 (months : Nat) : Prop :=
  months ≥ 6

/-- 제12조제2항. 징계 중 ‘4명 이상 6명 이하’. -/
abbrev bound12p2 (people : Nat) : Prop :=
  people ≥ 4 ∧ people ≤ 6

/-- 제16조제2항. 대통령경호안전대책위원회 중 ‘20명 이내’. -/
abbrev bound16p2 (people : Nat) : Prop :=
  people ≤ 20

/-- 제19조제2항제2호. 무기의 휴대 및 사용 중 ‘3년 이상’. -/
abbrev bound19p2i2 (years : Nat) : Prop :=
  years ≥ 3

/-- 제20조제1항. 손실보상 중 각 호의 결합(어느 하나). -/
abbrev anyItem20p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제21조제1항. 벌칙 중 ‘5년 이하’. -/
abbrev bound21p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제21조제1항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount21p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제21조제2항. 벌칙 중 ‘2년 이하’. -/
abbrev bound21p2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제21조제2항. 벌칙 중 ‘500만원 이하’(원 단위). -/
abbrev amount21p2 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.PresidentialSecurity
