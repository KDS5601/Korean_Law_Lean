import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 지역상권 상생 및 활성화에 관한 법률 -/

namespace KoreanLaw.LocalCommercialAreas

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«지역상권» : LegalTerm .localCommercialAreas :=
  ⟨"지역상권", "제2조제1호", "“지역상권”이란 상가건물(「상가건물 임대차보호법」에 따른 상가건물을 말한다. 이하 같다)의 소유자ㆍ임대인ㆍ임차인, 토지소유자, 주민 등이 어우러져 지역에 특화된 생활ㆍ문화ㆍ경제적 공동체를 형성하고 있는 상가건물 밀집지역을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«지역상생구역» : LegalTerm .localCommercialAreas :=
  ⟨"지역상생구역", "제2조제2호", "“지역상생구역”이란 지역상권 중 다음 각 목의 요건을 모두 충족하는 곳으로서 제12조에 따라 지정한 구역을 말한다.\n가. 「국토의 계획 및 이용에 관한 법률」에 따른 상업지역이 100분의 50 이상 포함된 곳\n나. 해당 구역 안에 대통령령으로 정하는 수 이상의 도매점포ㆍ소매점포 또는 용역점포가 밀집하여 하나의 상권을 형성하고 있는 곳\n다. 제12조에 따른 구역의 지정 신청 당시 임대료가 급격히 상승한 곳이나 그러할 우려가 있는 지역으로서 대통령령으로 정하는 기준을 충족하는 곳"⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«지역상생협의체» : LegalTerm .localCommercialAreas :=
  ⟨"지역상생협의체", "제2조제3호", "“지역상생협의체”란 지역상생구역의 지정과 지역상권 상생 및 활성화를 위하여 제14조에 따라 구성한 자율조직을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«자율상권구역» : LegalTerm .localCommercialAreas :=
  ⟨"자율상권구역", "제2조제4호", "“자율상권구역”이란 지역상권 중 다음 각 목의 요건을 모두 충족하는 곳으로서 제15조에 따라 지정한 구역을 말한다.\n가. 「국토의 계획 및 이용에 관한 법률」에 따른 상업지역이 100분의 50 이상 포함된 곳\n나. 해당 구역 안에 대통령령으로 정하는 수 이상의 도매점포ㆍ소매점포 또는 용역점포가 밀집하여 하나의 상권을 형성하고 있는 곳\n다. 제15조에 따른 구역의 지정 신청 당시 사업체수, 매출액 또는 인구수 중 2개 이상이 대통령령으로 정하는 기준 이상으로 감소한 곳"⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«자율상권조합» : LegalTerm .localCommercialAreas :=
  ⟨"자율상권조합", "제2조제5호", "“자율상권조합”이란 자율상권구역의 지정과 지역상권 상생 및 활성화를 위한 공동 사업의 추진을 위하여 제19조에 따라 설립한 조합을 말한다."⟩

/-- 제11조제1항. 설치 선언. -/
def «설치».«지역상권위원회» : Institution .localCommercialAreas :=
  ⟨"지역상권위원회", "제11조제1항", .optional, "활성화구역에 관한 다음 각 호의 사항을 심의하기 위하여 특별시ㆍ광역시ㆍ특별자치시ㆍ도 및 특별자치도(이하 “시ㆍ도”라 한다)에 지역상권위원회를 둘 수 있다.\n1. 활성화구역의 지정 또는 변경\n2. 활성화구역의 해제\n3. 활성화구역 내 임대인과 임차인 간 분쟁조정\n4. 그 밖에 지역상권위원회의 심의가 필요하다고 지방자치단체의 조례로 정하는 사항"⟩

/-- 제14조제1항. 설치 선언. -/
def «설치».«지역상생협의체» : Institution .localCommercialAreas :=
  ⟨"지역상생협의체", "제14조제1항", .required, "예비지역상생구역내상인등은 각각의 2분의 1 이상의 동의를 받아 해당 분야 법률 또는 전문지식을 가진 전문가 등과 함께 지역상생협의체를 구성하여야 한다."⟩

/-- 제17조제1항. 설치 선언. -/
def «설치».«준비위원회» : Institution .localCommercialAreas :=
  ⟨"준비위원회", "제17조제1항", .required, "자율상권조합을 설립하려는 자는 예비자율상권구역내상인등의 각각의 과반수 동의를 받아 준비위원회(이하 “준비위원회”라 한다)를 구성하여야 한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제12조제6항. 승인 신청을 받은 날부터의 기간(일). 연장 횟수와 일수가 맞지 않거나
연장의 정당한 사유 또는 지역상권위원회 의결이 빠지면 유효한 기한을 산출하지 않는다. -/
def decisionPeriod (count extra : Nat) (justified voted : Bool) : Option Nat :=
  if count = 0 ∧ extra = 0 then some 30
  else if count = 1 ∧ 1 ≤ extra ∧ extra ≤ 15 ∧ justified ∧ voted then some (30 + extra)
  else none

/-- 제12조제7항. 제6항 기한 내 미통지 시 해당 기간 종료 다음 날 승인으로 본다. -/
def deemedApproval (period : Option Nat) (notifiedInTime : Bool) : Option Nat :=
  if notifiedInTime then none else period.map (· + 1)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제6조제1항. 종합계획의 수립 중 ‘3년마다’. -/
abbrev cycle6p1 (years : Nat) : Prop :=
  years = 3

/-- 제6조제2항. 종합계획의 수립 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation6p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제7조제1항. 지역별 기본계획의 수립 중 ‘매년’의 주기. -/
abbrev annual7p1 (years : Nat) : Prop :=
  years = 1

/-- 제7조제2항. 지역별 기본계획의 수립 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation7p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제8조제2항. 실태조사 중 각 호의 결합(모두). -/
abbrev allItems8p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5

/-- 제8조제3항. 실태조사 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation8p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제10조제1항. 상생협약 중 ‘3분의 2 이상’. -/
abbrev ratio10p1 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제10조제4항. 상생협약 중 ‘30일 이내’. -/
abbrev bound10p4 (days : Nat) : Prop :=
  days ≤ 30

/-- 제11조제2항. 지역상권위원회의 설치 및 구성 중 ‘11인 이상 15인 이하’. -/
abbrev bound11p2 (people : Nat) : Prop :=
  people ≥ 11 ∧ people ≤ 15

/-- 제12조제1항. 지역상생구역의 신청 및 지정 중 ‘3분의 2 이상’. -/
abbrev ratio12p1 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제12조제2항. 지역상생구역의 신청 및 지정 중 ‘3분의 2 이상’. -/
abbrev ratio12p2 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제12조제6항. 지역상생구역의 신청 및 지정 중 ‘30일 이내’. -/
abbrev bound12p6 (days : Nat) : Prop :=
  days ≤ 30

/-- 제13조제1항. 지역상생구역의 지정해제 중 각 호의 결합(어느 하나). -/
abbrev anyItem13p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제13조제1항제1호. 지역상생구역의 지정해제 중 ‘3분의 2 이상’. -/
abbrev ratio13p1i1 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제14조제1항. 지역상생협의체의 구성 및 운영 중 ‘2분의 1 이상’. -/
abbrev ratio14p1 (part base : Nat) : Prop :=
  0 < base ∧ 2 * part ≥ 1 * base

/-- 제15조제1항. 자율상권구역의 신청 및 지정 중 ‘3분의 2 이상’. -/
abbrev ratio15p1 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제15조제2항. 자율상권구역의 신청 및 지정 중 ‘3분의 2 이상’. -/
abbrev ratio15p2 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제15조제6항. 자율상권구역의 신청 및 지정 중 ‘30일 이내’. -/
abbrev bound15p6 (days : Nat) : Prop :=
  days ≤ 30

/-- 제16조제1항. 자율상권구역의 지정 해제 중 각 호의 결합(어느 하나). -/
abbrev anyItem16p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제16조제1항제1호. 자율상권구역의 지정 해제 중 ‘3분의 2 이상’. -/
abbrev ratio16p1i1 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제16조제1항제2호. 자율상권구역의 지정 해제 중 ‘2년 이내’. -/
abbrev bound16p1i2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제18조제2항. 준비위원회의 업무 및 해산 중 ‘30일 이내’. -/
abbrev bound18p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제19조제2항. 자율상권조합의 설립 등 중 ‘60일 이내’. -/
abbrev bound19p2 (days : Nat) : Prop :=
  days ≤ 60

/-- 제20조제1항. 자율상권조합 설립인가의 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem20p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제20조제1항제2호. 자율상권조합 설립인가의 취소 중 ‘5분의 3 이상’. -/
abbrev ratio20p1i2 (part base : Nat) : Prop :=
  0 < base ∧ 5 * part ≥ 3 * base

/-- 제21조제1항. 정관기재사항 중 각 호의 결합(모두). -/
abbrev allItems21p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5

/-- 제22조제1항. 조합원의 자격 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem22p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제31조제1항. 업종 제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem31p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제32조제4항. 전문지원기관 중 각 호의 결합(어느 하나). -/
abbrev anyItem32p4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제32조제6항. 전문지원기관 중 ‘2년 이내’. -/
abbrev bound32p6 (years : Nat) : Prop :=
  years ≤ 2

/-- 제36조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem36p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제36조제1항. 벌칙 중 ‘5년 이하’. -/
abbrev bound36p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제36조제1항. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount36p1 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제36조제2항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem36p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제36조제2항. 벌칙 중 ‘1년 이하’. -/
abbrev bound36p2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제36조제2항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount36p2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제37조제3항. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare37p3 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제38조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem38p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제38조제1항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount38p1 (won : Nat) : Prop :=
  won ≤ 10000000

end KoreanLaw.LocalCommercialAreas
