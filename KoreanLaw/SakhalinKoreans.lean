import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 사할린동포 지원에 관한 특별법 -/

namespace KoreanLaw.SakhalinKoreans

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«사할린동포» : LegalTerm .sakhalinKoreans :=
  ⟨"사할린동포", "제2조제1호", "\"사할린동포\"란 1945년 8월 15일까지 사할린에서 출생하였거나 사할린으로 이주한 한인(韓人)을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«동반가족» : LegalTerm .sakhalinKoreans :=
  ⟨"동반가족", "제2조제2호", "\"동반가족\"이란 다음 각 목의 어느 하나에 해당하는 사람으로서 국내 영주를 목적으로 귀국하는 사람을 말한다.\n가. 사할린동포의 배우자 및 자녀와 그 배우자\n나. 사망한 사할린동포의 사망 당시의 배우자 및 자녀와 그 배우자\n다. 사할린동포 또는 사망한 사할린동포에게 사망 등으로 인하여 자녀와 그 배우자가 없는 경우, 해당 사할린동포의 직계비속 1명과 그 배우자"⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제2조. 제1호 사할린동포의 출생 또는 이주 기준. 두 사실 모두 1945년 8월 15일 당일까지 포함한다. -/
abbrev compatriot (korean bornThereByCutoff migratedByCutoff : Prop) : Prop :=
  korean ∧ (bornThereByCutoff ∨ migratedByCutoff)

/-- 제4조의2. 영주귀국한 사할린동포와 그 동반가족에 대한 생활여건 조사 주기. -/
abbrev survey (years : Nat) : Prop :=
  years = 2

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조의2. 실태조사 중 ‘2년마다’. -/
abbrev cycle4s2 (years : Nat) : Prop :=
  years = 2

end KoreanLaw.SakhalinKoreans
