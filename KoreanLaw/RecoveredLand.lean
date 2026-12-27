import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 수복지역내소유자미복구토지의복구등록과보존등기등에관한특별조치법 -/

namespace KoreanLaw.RecoveredLand

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«수복지역» : LegalTerm .recoveredLand :=
  ⟨"수복지역", "제2조제1호", "\"수복지역\"이라 함은 북위38도 이북의 수복지구(同地區의 行政區域에 編入되는 北緯38度 以南地域을 포함한다)와 경기도 파주군 장단면ㆍ군내면ㆍ진서면 및 진동면의 지역을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«소관청» : LegalTerm .recoveredLand :=
  ⟨"소관청", "제2조제2호", "\"소관청\"이라 함은 수복지역내의 지적공부를 관리하는 시장ㆍ군수를 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«소유자미복구토지» : LegalTerm .recoveredLand :=
  ⟨"소유자미복구토지", "제2조제3호", "\"소유자미복구토지\"라 함은 1953년 7월 27일이전에 지적공부가 전부 또는 일부 분ㆍ소실된 이래 토지대장 또는 임야대장에 토지표시에 관한 사항은 복구등록되었으나 소유권에 관한 사항은 복구등록되지 아니한 토지를 말한다."⟩

/-- 제6조제1항. 설치 선언. -/
def «설치».«토지소유자복구재심사위원회» : Institution .recoveredLand :=
  ⟨"토지소유자복구재심사위원회", "제6조제1항", .required, "수복지역내토지의소유자복구등록신청에 관한 사항을 심사ㆍ결정하기 위하여 당해 토지를 관할하는 시ㆍ군에 토지소유자복구심사위원회(이하 \"市ㆍ郡委員會\"라 한다)를, 도에 토지소유자복구재심사위원회(이하 \"道委員會\"라 한다)를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제10조제2항. 결정서에 서명날인할 참여 위원장과 지명 위원. -/
abbrev signatures (presidingChairSignedAndSealed designatedMembersSignedAndSealed : Prop)
    (designated : Nat) : Prop :=
  presidingChairSignedAndSealed ∧ 2 ≤ designated ∧ designatedMembersSignedAndSealed

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조제2항. 소유자복구등록신청 중 ‘3인이상’. -/
abbrev bound4p2 (people : Nat) : Prop :=
  people ≥ 3

/-- 제5조제1항. 보증인의 자격과 위촉등 중 ‘1년이상’. -/
abbrev bound5p1 (years : Nat) : Prop :=
  years ≥ 1

/-- 제5조제1항. 보증인의 자격과 위촉등 중 ‘7년이상’. -/
abbrev bound5p1n2 (years : Nat) : Prop :=
  years ≥ 7

/-- 제5조제1항. 보증인의 자격과 위촉등 중 ‘1년이상’. -/
abbrev bound5p1n3 (years : Nat) : Prop :=
  years ≥ 1

/-- 제5조제1항. 보증인의 자격과 위촉등 중 ‘5년이상’. -/
abbrev bound5p1n4 (years : Nat) : Prop :=
  years ≥ 5

/-- 제5조제2항. 보증인의 자격과 위촉등 중 ‘5인이내’. -/
abbrev bound5p2 (people : Nat) : Prop :=
  people ≤ 5

/-- 제7조제1항. 위원회의 구성등 중 ‘7인이내’. -/
abbrev bound7p1 (people : Nat) : Prop :=
  people ≤ 7

/-- 제7조제2항제5호. 위원회의 구성등 중 ‘2인이내’. -/
abbrev bound7p2i5 (people : Nat) : Prop :=
  people ≤ 2

/-- 제7조제3항제4호. 위원회의 구성등 중 ‘3인이내’. -/
abbrev bound7p3i4 (people : Nat) : Prop :=
  people ≤ 3

/-- 제8조제1항. 공고ㆍ이의신청 및 심사회부 중 ‘1회이상’. -/
abbrev bound8p1 (times : Nat) : Prop :=
  times ≥ 1

/-- 제10조제2항. 시ㆍ군위원회의 결정 중 ‘2인이상’. -/
abbrev bound10p2 (people : Nat) : Prop :=
  people ≥ 2

/-- 제19조제2항. 확인서의 발급 중 ‘3인이상’. -/
abbrev bound19p2 (people : Nat) : Prop :=
  people ≥ 3

/-- 제19조제3항. 확인서의 발급 중 ‘1회이상’. -/
abbrev bound19p3 (times : Nat) : Prop :=
  times ≥ 1

/-- 제22조제1항. 벌칙 중 ‘1년이상 10년이하’. -/
abbrev bound22p1 (years : Nat) : Prop :=
  years ≥ 1 ∧ years ≤ 10

/-- 제22조제1항. 벌칙 중 ‘100만원이상’(원 단위). -/
abbrev amount22p1 (won : Nat) : Prop :=
  won ≥ 1000000

/-- 제22조제3항. 벌칙 중 ‘1년이하’. -/
abbrev bound22p3 (years : Nat) : Prop :=
  years ≤ 1

/-- 제22조제3항. 벌칙 중 ‘100만원이하’(원 단위). -/
abbrev amount22p3 (won : Nat) : Prop :=
  won ≤ 1000000

end KoreanLaw.RecoveredLand
