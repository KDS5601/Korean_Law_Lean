import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 도청이전을 위한 도시건설 및 지원에 관한 특별법 -/

namespace KoreanLaw.ProvincialRelocation

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«공공기관» : LegalTerm .provincialRelocation :=
  ⟨"공공기관", "제2조제1호", "“공공기관”이란 「지방자치분권 및 균형성장에 관한 특별법」 제2조의 공공기관과 「지방자치법」 제2조의 지방자치단체를 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«이전기관» : LegalTerm .provincialRelocation :=
  ⟨"이전기관", "제2조제2호", "“이전기관”이란 도청이전을 추진하는 도의 전부 또는 일부를 관할 구역으로 하는 제1호의 공공기관으로서, 도청이전신도시로 이전하기로 도지사와 합의한 기관을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«도청이전신도시» : LegalTerm .provincialRelocation :=
  ⟨"도청이전신도시", "제2조제3호", "“도청이전신도시”란 제6조에 따라 지정되거나 제13조제1항에 따라 개발계획이 승인되어 건설되는 신도시를 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«도청이전신도시 개발예정지구» : LegalTerm .provincialRelocation :=
  ⟨"도청이전신도시 개발예정지구", "제2조제4호", "“도청이전신도시 개발예정지구”란 도청이전신도시 개발사업을 시행하기 위하여 제6조에 따라 지정ㆍ고시된 지구를 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«도청이전신도시 개발사업» : LegalTerm .provincialRelocation :=
  ⟨"도청이전신도시 개발사업", "제2조제5호", "“도청이전신도시 개발사업”이란 도청이전을 통한 신도시 조성 등을 위하여 시행하는 사업을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«종전부동산» : LegalTerm .provincialRelocation :=
  ⟨"종전부동산", "제2조제6호", "“종전부동산”이란 이전기관의 건축물과 그 부지를 말한다."⟩

/-- 제27조제1항. 설치 선언. -/
def «설치».«도청이전신도시건설위원회» : Institution .provincialRelocation :=
  ⟨"도청이전신도시건설위원회", "제27조제1항", .required, "도청이전신도시에 관한 정책 및 중요 사항을 심의하기 위하여 도에 도청이전신도시건설위원회를 둔다."⟩

/-- 제28조제1항. 설치 선언. -/
def «설치».«도청이전신도시관리위원회» : Institution .provincialRelocation :=
  ⟨"도청이전신도시관리위원회", "제28조제1항", .optional, "도청이전신도시를 효율적으로 관리하기 위하여 도에 도청이전신도시관리위원회를 둘 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제27조제3항. 도청이전신도시건설위원회. 위원장 포함 구성 인원에 한정한다. -/
abbrev board (members chairs : Nat) : Prop :=
  chairs = 2 ∧ chairs ≤ members ∧ members ≤ 20

/-- 제36조제2항. 서류의 열람 및 자료제공 등. 해당 자료요청을 받은 자의 이행 의무와 정당한 사유의 예외. -/
abbrev responseRequired (withinScope requestReceived validExcuse complied : Prop) : Prop :=
  withinScope ∧ requestReceived ∧ ¬validExcuse → complied

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제7조제1항제1호. 도청이전신도시 개발예정지구의 지정 해제 중 ‘2년 이내’. -/
abbrev bound7p1i1 (years : Nat) : Prop :=
  years ≤ 2

/-- 제7조제1항제2호. 도청이전신도시 개발예정지구의 지정 해제 중 ‘3년 이내’. -/
abbrev bound7p1i2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제13조제2항. 개발계획의 승인 등 중 각 호의 결합(모두). -/
abbrev allItems13p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9

/-- 제16조제4항. 관련 인ㆍ허가등의 의제 중 ‘30일 이내’. -/
abbrev bound16p4 (days : Nat) : Prop :=
  days ≤ 30

/-- 제17조제2항. 토지등의 수용ㆍ사용 중 ‘3년 이내’. -/
abbrev bound17p2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제25조제3항. 국ㆍ공유지의 처분제한 등 중 ‘30일 이내’. -/
abbrev bound25p3 (days : Nat) : Prop :=
  days ≤ 30

/-- 제27조제3항. 도청이전신도시건설위원회 중 ‘20인 이내’. -/
abbrev bound27p3 (people : Nat) : Prop :=
  people ≤ 20

/-- 제31조의2제1항. 종전 도의 청사 및 부지의 국가 매입 등 중 ‘2인 이상’. -/
abbrev bound31s2p1 (people : Nat) : Prop :=
  people ≥ 2

/-- 제31조의2제3항. 종전 도의 청사 및 부지의 국가 매입 등 중 ‘50년 이내’. -/
abbrev bound31s2p3 (years : Nat) : Prop :=
  years ≤ 50

/-- 제36조제2항. 서류의 열람 및 자료제공 등 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation36p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제41조. 벌칙 중 ‘2년 이하’. -/
abbrev bound41 (years : Nat) : Prop :=
  years ≤ 2

/-- 제41조. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount41 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제41조의2. 벌칙 중 ‘1년 이하’. -/
abbrev bound41s2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제41조의2. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount41s2 (won : Nat) : Prop :=
  won ≤ 10000000

end KoreanLaw.ProvincialRelocation
