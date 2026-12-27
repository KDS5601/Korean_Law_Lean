import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 세종특별자치시 설치 등에 관한 특별법 -/

namespace KoreanLaw.Sejong

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제9조제1항. 설치 선언. -/
def «설치».«세종특별자치시지원위원회» : Institution .sejong :=
  ⟨"세종특별자치시지원위원회", "제9조제1항", .required, "세종특별자치시가 지역발전과 국토균형발전에 기여할 수 있도록 다음 각 호의 사항을 심의하기 위하여 국무총리 소속으로 세종특별자치시지원위원회(이하 “지원위원회”라 한다)를 둔다.\n1. 세종특별자치시의 중장기적 발전방안에 관한 사항\n2. 세종특별자치시의 행정ㆍ재정 자주권 제고 및 사무처리 지원에 관한 사항\n3. 공주시와 청원군 등 세종특별자치시에 관할구역의 일부가 편입되는 해당 지방자치단체에 대한 행정적ㆍ재정적 지원과 공동화 방지 지원 대책에 관한 사항\n4. 제4조제2항에 따른 협약체결 및 그 평가결과 활용에 관한 사항\n5. 그 밖에 지원위원회의 위원장 또는 시장이 필요하다고 인정하여 지원위원회에 부의하는 사항"⟩

/-- 제9조제4항. 설치 선언. -/
def «설치».«실무위원회» : Institution .sejong :=
  ⟨"실무위원회", "제9조제4항", .required, "지원위원회에서 심의할 안건에 대하여 검토하고 지원위원회로부터 위임받은 사항을 처리하기 위하여 실무위원회를 둔다."⟩

/-- 제19조제4항. 설치 선언. -/
def «설치».«시의회의원선거구획정위원회» : Institution .sejong :=
  ⟨"시의회의원선거구획정위원회", "제19조제4항", .required, "시의회의원 지역선거구의 공정한 획정을 위하여 세종특별자치시에 시의회의원선거구획정위원회를 두며, 「공직선거법」 제24조의3에 따른 자치구ㆍ시ㆍ군의원선거구획정위원회의 규정은 시의회의원선거구획정위원회에 관한 사항에 대하여 준용한다."⟩

/-- 제21조제1항. 설치 선언. -/
def «설치».«감사위원회» : Institution .sejong :=
  ⟨"감사위원회", "제21조제1항", .required, "「지방자치법」 제190조(「지방교육자치에 관한 법률」 제3조에 따라 준용되는 경우를 포함한다), 「지방공무원법」 제81조에도 불구하고 감사대상 기관 및 그 기관에 속한 자의 제반 업무와 활동 등을 조사ㆍ점검ㆍ확인ㆍ분석ㆍ검증하고 제26조에 따라 그 결과를 처리하는 행위(이하 “자치감사”라 한다)를 수행하기 위하여 시장 소속하에 감사위원회를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제9조제2항. 세종특별자치시지원위원회의 설치. 위원장 포함 구성 인원에 한정한다. -/
abbrev board (members chairs : Nat) : Prop :=
  chairs = 1 ∧ chairs ≤ members ∧ 25 ≤ members ∧ members ≤ 30

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제9조제2항. 세종특별자치시지원위원회의 설치 중 ‘25명 이상 30명 이하’. -/
abbrev bound9p2 (people : Nat) : Prop :=
  people ≥ 25 ∧ people ≤ 30

/-- 제14조제2항. 재정 특례 중 ‘100분의 25 이내’. -/
abbrev ratio14p2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≤ 25 * base

/-- 제14조제2항. 재정 특례 중 ‘매년’의 주기. -/
abbrev annual14p2 (years : Nat) : Prop :=
  years = 1

/-- 제14조제3항. 재정 특례 중 ‘100분의 25 이내’. -/
abbrev ratio14p3 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≤ 25 * base

/-- 제14조제3항. 재정 특례 중 ‘매년’의 주기. -/
abbrev annual14p3 (years : Nat) : Prop :=
  years = 1

/-- 제19조제7항제1호. 공직선거 특례 중 ‘300명 이상 500명 이하’. -/
abbrev bound19p7i1 (people : Nat) : Prop :=
  people ≥ 300 ∧ people ≤ 500

/-- 제20조제1항. 조례의 제정ㆍ개정 또는 폐지 청구에 관한 특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem20p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제20조제1항. 조례의 제정ㆍ개정 또는 폐지 청구에 관한 특례 중 ‘18세 이상’. -/
abbrev bound20p1 (age : Nat) : Prop :=
  age ≥ 18

/-- 제20조제1항. 조례의 제정ㆍ개정 또는 폐지 청구에 관한 특례 중 ‘18세 이상’. -/
abbrev bound20p1n2 (age : Nat) : Prop :=
  age ≥ 18

/-- 제20조제1항. 조례의 제정ㆍ개정 또는 폐지 청구에 관한 특례 중 ‘100분의 1 이상’. -/
abbrev ratio20p1 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 1 * base

/-- 제20조제1항. 조례의 제정ㆍ개정 또는 폐지 청구에 관한 특례 중 ‘20분의 1 이하’. -/
abbrev ratio20p1n2 (part base : Nat) : Prop :=
  0 < base ∧ 20 * part ≤ 1 * base

/-- 제21조제3항. 감사위원회의 설치 및 직무 등 중 ‘7명 이내’. -/
abbrev bound21p3 (people : Nat) : Prop :=
  people ≤ 7

/-- 제25조제1항. 자치감사결과의 처리 등 중 ‘60일 이내’. -/
abbrev bound25p1 (days : Nat) : Prop :=
  days ≤ 60

/-- 제26조제1항. 징계ㆍ문책 사유의 시효정지 등 중 ‘10일 이내’. -/
abbrev bound26p1 (days : Nat) : Prop :=
  days ≤ 10

end KoreanLaw.Sejong
