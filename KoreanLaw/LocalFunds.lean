import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 지방자치단체 기금관리기본법 -/

namespace KoreanLaw.LocalFunds

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조. 정의 선언. -/
def «정의».«기금» : LegalTerm .localFunds :=
  ⟨"기금", "제2조", "이 법에서 “기금”이란 지방자치단체가 특정한 행정목적을 달성하기 위하여 「지방자치법」 제159조 또는 다른 법률에 따라 설치ㆍ운용하는 자금을 말한다."⟩

/-- 제13조제1항. 설치 선언. -/
def «설치».«기금운용심의위원회_제13조제1항» : Institution .localFunds :=
  ⟨"기금운용심의위원회", "제13조제1항", .qualified, "지방자치단체는 기금의 관리ㆍ운용에 관한 중요한 사항을 심의하기 위하여 기금별로 기금운용심의위원회(이하 “심의위원회”라 한다)를 설치ㆍ운영하여야 한다. 다만, 기금을 효율적으로 운용하기 위하여 필요한 경우에는 심의위원회를 통합하여 설치ㆍ운영할 수 있다."⟩

/-- 제17조제3항. 설치 선언. -/
def «설치».«기금운용심의위원회_제17조제3항» : Institution .localFunds :=
  ⟨"기금운용심의위원회", "제17조제3항", .required, "제2항에 따른 조합에는 다음 각 호의 사항을 심의하기 위하여 기금운용심의위원회(이하 “위원회”라 한다)를 둔다.\n1. 발전기금을 제18조제1항제1호와 제2호의 용도로 운용(이하 “융자”라 한다)하기 위한 계획의 수립 및 변경\n2. 융자 시 이자율과 기간의 결정 및 변경\n3. 융자에 대한 결산"⟩

/-- 제26조제1항. 설치 선언. -/
def «설치».«기금운용심의위원회_제26조제1항» : Institution .localFunds :=
  ⟨"기금운용심의위원회", "제26조제1항", .required, "기금관리조합에 다음 각 호에 따른 기금운용심의위원회(이하 “지방소멸대응기금심의위원회”라 한다)를 둔다.\n1. 광역지원계정과 관련된 다음 각 목의 사항을 심의하기 위한 광역지원계정심의위원회\n가. 광역지원계정의 재원을 제24조제1항제1호 및 제3호의 용도로 운용하기 위한 계획의 수립 및 변경에 관한 사항\n나. 그 밖에 광역지원계정 기금운용계획의 결산에 관한 사항\n2. 기초지원계정과 관련된 다음 각 목의 사항을 심의하기 위한 기초지원계정심의위원회\n가. 기초지원계정의 재원을 제24조제1항제2호 및 제3호의 용도로 운용하기 위한 계획의 수립 및 변경에 관한 사항\n나. 그 밖에 기초지원계정 기금운용계획의 결산에 관한 사항"⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제17조제4항. 지역상생발전기금의 설치ㆍ운용. 위원장 포함 구성 인원에 한정한다. -/
abbrev board (members chairs : Nat) : Prop :=
  chairs = 1 ∧ chairs ≤ members ∧ members ≤ 10

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조제4항. 기금의 존속기한 중 ‘매년’의 주기. -/
abbrev annual4p4 (years : Nat) : Prop :=
  years = 1

/-- 제7조제1항. 회계연도 및 출납폐쇄 등 중 ‘매년’의 주기. -/
abbrev annual7p1 (years : Nat) : Prop :=
  years = 1

/-- 제8조제1항. 기금운용계획 및 결산 중 ‘80일 이내’. -/
abbrev bound8p1 (days : Nat) : Prop :=
  days ≤ 80

/-- 제10조제1항. 기금운용계획 불성립 시의 기금운용계획 집행 중 각 호의 결합(어느 하나). -/
abbrev anyItem10p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제11조제1항. 기금운용계획의 변경 중 각 호의 결합(어느 하나). -/
abbrev anyItem11p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제11조제2항. 기금운용계획의 변경 중 ‘10분의 2 이하’. -/
abbrev ratio11p2 (part base : Nat) : Prop :=
  0 < base ∧ 10 * part ≤ 2 * base

/-- 제15조제1항. 기금의 통합ㆍ폐지 중 각 호의 결합(어느 하나). -/
abbrev anyItem15p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제17조제4항. 지역상생발전기금의 설치ㆍ운용 중 ‘10명 이하’. -/
abbrev bound17p4 (people : Nat) : Prop :=
  people ≤ 10

/-- 제26조제2항. 지방소멸대응기금심의위원회 설치 중 ‘23명 이내’. -/
abbrev bound26p2 (people : Nat) : Prop :=
  people ≤ 23

end KoreanLaw.LocalFunds
