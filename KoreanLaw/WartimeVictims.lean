import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 일제하 일본군위안부 피해자에 대한 보호ㆍ지원 및 기념사업 등에 관한 법률 -/

namespace KoreanLaw.WartimeVictims

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«일본군위안부 피해» : LegalTerm .wartimeVictims :=
  ⟨"일본군위안부 피해", "제2조제1호", "“일본군위안부 피해”란 일제에 의하여 강제로 동원되어 성적(性的) 학대를 받으며 위안부로서의 생활을 강요당하여 입은 피해를 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«일본군위안부 피해자» : LegalTerm .wartimeVictims :=
  ⟨"일본군위안부 피해자", "제2조제2호", "“일본군위안부 피해자”란 제1호의 피해를 입은 사람을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«생활안정지원대상자» : LegalTerm .wartimeVictims :=
  ⟨"생활안정지원대상자", "제2조제3호", "“생활안정지원대상자”란 일본군위안부 중 생존자로서 제3조에 따라 등록된 사람을 말한다."⟩

/-- 제6조제1항. 설치 선언. -/
def «설치».«일본군위안부 피해자 지원 및 기념사업 심의위원회» : Institution .wartimeVictims :=
  ⟨"일본군위안부 피해자 지원 및 기념사업 심의위원회", "제6조제1항", .required, "다음 사항을 심의하기 위하여 성평등가족부에 일본군위안부 피해자 지원 및 기념사업 심의위원회(이하 “심의위원회”라 한다)를 둔다.\n1. 생활안정지원대상자 등록신청 사항의 사실 여부\n2. 생활안정지원대상자의 지원에 관한 사항\n3. 제11조에 따른 기념사업 등에 관한 사항\n4. 그 밖에 성평등가족부장관이 심의위원회의 심의에 부치는 사항"⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제3조제1항. 생활안정지원 등록 신청과 본인이 신청하지 못하는 경우의 보호자 대리. -/
abbrev registration (personal unable byGuardian : Prop) : Prop :=
  personal ∨ (unable ∧ byGuardian)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제9조제1항. 생활안정지원금의 환수 중 각 호의 결합(어느 하나). -/
abbrev anyItem9p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제10조제1항. 실태조사 중 ‘매년’의 주기. -/
abbrev annual10p1 (years : Nat) : Prop :=
  years = 1

/-- 제11조의2제1항. 일본군위안부 피해자 기림의 날 중 ‘매년’의 주기. -/
abbrev annual11s2p1 (years : Nat) : Prop :=
  years = 1

/-- 제17조제1항. 일본군위안부 피해에 대한 허위사실 유포 금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem17p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제17조제1항. 일본군위안부 피해에 대한 허위사실 유포 금지 중 ‘5년 이하’. -/
abbrev bound17p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제17조제1항. 일본군위안부 피해에 대한 허위사실 유포 금지 중 ‘5천만원 이하’(원 단위). -/
abbrev amount17p1 (won : Nat) : Prop :=
  won ≤ 50000000

end KoreanLaw.WartimeVictims
