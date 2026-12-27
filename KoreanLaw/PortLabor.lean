import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 항만인력공급체제의 개편을 위한 지원특별법 -/

namespace KoreanLaw.PortLabor

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«항만인력공급체제» : LegalTerm .portLabor :=
  ⟨"항만인력공급체제", "제2조제1호", "“항만인력공급체제”란 「항만운송사업법」 제2조제1항에 따른 항만운송에 인력이 제공되고 사용되는 방식을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«항운노동조합» : LegalTerm .portLabor :=
  ⟨"항운노동조합", "제2조제2호", "“항운노동조합”이란 「노동조합 및 노동관계조정법」 제2조제4호에 따른 노동조합으로서 「직업안정법」 제33조에 따른 근로자공급사업허가를 받아 항만운송사업자등에게 항운노동조합원을 공급하는 조합을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«항만운송사업자등» : LegalTerm .portLabor :=
  ⟨"항만운송사업자등", "제2조제3호", "“항만운송사업자등”이란 「항만운송사업법」 제4조에 따라 항만운송사업을 등록한 자와 같은 법 제26조의3에 따라 항만운송관련사업을 등록한 자를 말한다."⟩

/-- 제9조제1항. 설치 선언. -/
def «설치».«항만인력공급체제개편위원회» : Institution .portLabor :=
  ⟨"항만인력공급체제개편위원회", "제9조제1항", .optional, "해양수산부장관은 항만인력공급체제의 효율적인 개편과 항운노동조합원의 복리증진에 관한 다음 각 호의 사항을 심의하기 위하여 지방해양수산청별로 항만인력공급체제개편위원회(이하 이 조에서 “위원회”라 한다)를 둘 수 있다.\n1. 항만인력공급체제 개편대상자의 결정에 관한 사항\n2. 지원금 지급대상자의 결정에 관한 사항\n3. 지원금의 구체적인 금액산정에 관한 사항\n4. 그 밖에 항만인력공급체제의 개편에 관한 사항으로서 대통령령으로 정하는 사항"⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제9조제2항. 항만 위원 구성과 항운노동조합ㆍ사업자등 대표의 동수 요건. -/
abbrev representation (chairIncluded fourGroupsRepresented : Prop) (seats labor carriers : Nat) :
    Prop :=
  (0 < seats ∧ seats ≤ 10 ∧ chairIncluded ∧ fourGroupsRepresented) ∧ (labor = carriers ∧ labor + carriers ≤ seats)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제8조제1항. 지원금의 환수 중 각 호의 결합(어느 하나). -/
abbrev anyItem8p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제9조제2항. 항만인력공급체제개편위원회 중 ‘10명 이내’. -/
abbrev bound9p2 (people : Nat) : Prop :=
  people ≤ 10

end KoreanLaw.PortLabor
