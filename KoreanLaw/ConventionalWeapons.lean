import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 지뢰 등 특정 재래식무기 사용 및 이전의 규제에 관한 법률 -/

namespace KoreanLaw.ConventionalWeapons

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«지뢰» : LegalTerm .conventionalWeapons :=
  ⟨"지뢰", "제2조제1호", "\"지뢰\"(地雷)란 땅속이나 땅 표면 등에 설치되어 사람이나 차량이 나타나거나 접근 또는 접촉하면 폭발하도록 만들어진 탄약을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«원격투발지뢰» : LegalTerm .conventionalWeapons :=
  ⟨"원격투발지뢰", "제2조제2호", "\"원격투발지뢰\"(遠隔投發地雷)란 지상이나 함상(艦上) 등에서 야포, 유도탄, 로켓, 박격포 또는 이와 유사한 수단을 이용하여 500미터 이상 떨어진 곳으로 쏘거나 항공기에서 떨어뜨리는 지뢰를 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«대인지뢰» : LegalTerm .conventionalWeapons :=
  ⟨"대인지뢰", "제2조제3호", "\"대인지뢰\"(對人地雷)란 사람이 나타나거나 접근 또는 접촉하면 폭발하여 사람을 죽이거나 다치게 할 목적으로 만들어진 지뢰를 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«부비트랩» : LegalTerm .conventionalWeapons :=
  ⟨"부비트랩", "제2조제4호", "\"부비트랩\"이란 겉보기에 해가 없을 것 같으나 사람이 건드리거나 접근할 때 또는 안전하다고 생각되는 행동을 하였을 때 뜻밖에 작동하여 사람을 죽이거나 다치게 하도록 고안되거나 제조 또는 개조된 장치나 물체를 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«그 밖의 장치» : LegalTerm .conventionalWeapons :=
  ⟨"그 밖의 장치", "제2조제5호", "\"그 밖의 장치\"란 사람이 직접 설치하는 것으로서 즉석에서 제조되는 폭파장치와 직접조종 또는 원격조종하는 방식이나 일정 시간이 지나면 자동으로 작동하는 방식으로 사람을 죽이거나 다치게 하도록 만들어진 탄약 및 장치를 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«이전» : LegalTerm .conventionalWeapons :=
  ⟨"이전", "제2조제6호", "\"이전\"이란 유상 또는 무상으로 지뢰나 지뢰에 대한 소유권 및 통제권을 대한민국 영역 밖으로 내보내거나 대한민국 영역으로 들여오는 행위를 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제8조제2항. 설치군부대장의 정보 관리 기준. -/
abbrev management (recordedUnderParagraphOne managedUnderMilitarySecretsAct : Prop) : Prop :=
  recordedUnderParagraphOne → managedUnderMilitarySecretsAct

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조. 사용 및 이전 금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제7조제2항. 경계표시 및 접근 차단 조치 중 ‘72시간 이내’. -/
abbrev bound7p2 (hours : Nat) : Prop :=
  hours ≤ 72

/-- 제10조제1항제1호. 벌칙 중 ‘7년 이상’. -/
abbrev bound10p1i1 (years : Nat) : Prop :=
  years ≥ 7

/-- 제10조제1항제2호. 벌칙 중 ‘5년 이상’. -/
abbrev bound10p1i2 (years : Nat) : Prop :=
  years ≥ 5

/-- 제10조제1항제3호. 벌칙 중 ‘1년 이상 10년 이하’. -/
abbrev bound10p1i3 (years : Nat) : Prop :=
  years ≥ 1 ∧ years ≤ 10

/-- 제10조제2항. 벌칙 중 ‘1년 이하’. -/
abbrev bound10p2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제10조제2항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount10p2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제10조제3항. 벌칙 중 ‘6개월 이하’. -/
abbrev bound10p3 (months : Nat) : Prop :=
  months ≤ 6

/-- 제10조제3항. 벌칙 중 ‘500만원 이하’(원 단위). -/
abbrev amount10p3 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.ConventionalWeapons
