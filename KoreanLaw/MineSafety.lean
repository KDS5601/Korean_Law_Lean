import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 광산안전법 -/

namespace KoreanLaw.MineSafety

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«광산» : LegalTerm .mineSafety :=
  ⟨"광산", "제2조제1호", "\"광산\"이란 광업을 경영하는 사업장을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«광업시설» : LegalTerm .mineSafety :=
  ⟨"광업시설", "제2조제2호", "\"광업시설\"이란 광산에서 광업에 사용되는 건축물, 인공구조물, 갱도(坑道), 기계ㆍ기구, 그 밖의 시설을 말한다. 다만, 광물의 채굴(採掘)과 직접 관계가 없는 부속시설로서 대통령령으로 정하는 시설은 제외한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«광산근로자» : LegalTerm .mineSafety :=
  ⟨"광산근로자", "제2조제3호", "\"광산근로자\"란 광산에서 임금을 목적으로 근로를 제공하는 사람을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«광산안전» : LegalTerm .mineSafety :=
  ⟨"광산안전", "제2조제4호", "\"광산안전\"이란 광산에서 하는 다음 각 목의 사항을 말한다.\n가. 사람에 대한 위해의 방지(재해 발생 시의 구호를 포함한다)\n나. 지하자원의 보호\n다. 광업시설의 보전\n라. 광해의 방지"⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«광해» : LegalTerm .mineSafety :=
  ⟨"광해", "제2조제5호", "\"광해\"란 광산에서의 토지의 굴착, 광물의 채굴, 선광(選鑛) 및 제련 과정에서 생기는 지반침하, 폐석(廢石)ㆍ광물찌꺼기의 유실, 갱내수(坑內水)ㆍ폐수의 방류 및 유출, 광연(鑛煙)의 배출, 먼지의 날림, 소음ㆍ진동의 발생으로 광산 및 그 주변 환경에 미치는 피해를 말한다."⟩

/-- 제22조의2제1항. 설치 선언. -/
def «설치».«광산안전위원회» : Institution .mineSafety :=
  ⟨"광산안전위원회", "제22조의2제1항", .required, "제7조의2제1항에 따른 안전기준의 제정ㆍ개정과 운영 등을 위하여 산업통상부장관 소속으로 광산안전위원회를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제13조제9항. 광산안전관리직원 복수 광산 겸직 금지와 특별한 사유로 산업통상부장관 승인을 받은 경우. -/
abbrev concurrentWork (specialGrounds ministerApproval mayCombine : Prop) (mines : Nat) : Prop :=
  (¬(specialGrounds ∧ ministerApproval) → mines < 2) ∧ (specialGrounds ∧ ministerApproval →
    mayCombine)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제11조제4항. 안전규정 중 ‘1회 이상’. -/
abbrev bound11p4 (times : Nat) : Prop :=
  times ≥ 1

/-- 제22조의2제3항. 광산안전위원회 중 ‘20인 이내’. -/
abbrev bound22s2p3 (people : Nat) : Prop :=
  people ≤ 20

/-- 제24조. 벌칙 중 ‘2년 이하’. -/
abbrev bound24 (years : Nat) : Prop :=
  years ≤ 2

/-- 제24조. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount24 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제25조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem25 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제25조. 벌칙 중 ‘1년 이하’. -/
abbrev bound25 (years : Nat) : Prop :=
  years ≤ 1

/-- 제25조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount25 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제25조의2. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare25s2 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제26조제1항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount26p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제26조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem26p2 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제26조제2항. 과태료 중 ‘200만원 이하’(원 단위). -/
abbrev amount26p2 (won : Nat) : Prop :=
  won ≤ 2000000

end KoreanLaw.MineSafety
