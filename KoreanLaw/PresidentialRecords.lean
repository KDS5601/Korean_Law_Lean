import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 대통령기록물 관리에 관한 법률 -/

namespace KoreanLaw.PresidentialRecords

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«대통령기록물» : LegalTerm .presidentialRecords :=
  ⟨"대통령기록물", "제2조제1호", "“대통령기록물”이란 대통령(「대한민국 헌법」 제71조에 따른 대통령권한대행과 「대한민국 헌법」 제67조 및 「공직선거법」 제187조에 따른 대통령당선인을 포함한다. 이하 같다)의 직무수행과 관련하여 다음 각 목의 기관이 생산ㆍ접수한 기록물 및 물품을 말한다.\n가. 대통령\n나. 대통령의 보좌기관ㆍ자문기관 및 경호업무를 수행하는 기관\n다. 「대통령직인수에 관한 법률」 제6조에 따른 대통령직인수위원회(이하 “대통령직인수기관”이라 한다)"⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«대통령기록관» : LegalTerm .presidentialRecords :=
  ⟨"대통령기록관", "제2조제2호", "“대통령기록관”이란 대통령기록물의 영구보존에 필요한 시설 및 장비와 이를 운영하기 위한 전문인력을 갖추고 대통령기록물을 영구적으로 관리하는 기관을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«개인기록물» : LegalTerm .presidentialRecords :=
  ⟨"개인기록물", "제2조제3호", "“개인기록물”이란 대통령의 사적인 일기ㆍ일지 또는 개인의 정치활동과 관련된 기록물 등으로서 대통령의 직무와 관련되지 아니하거나 그 수행에 직접적인 영향을 미치지 아니하는 대통령의 사적인 기록물을 말한다."⟩

/-- 제5조제1항. 설치 선언. -/
def «설치».«대통령기록관리전문위원회» : Institution .presidentialRecords :=
  ⟨"대통령기록관리전문위원회", "제5조제1항", .required, "대통령기록물의 관리에 관한 사항을 심의하기 위하여 공공기록물법 제15조제1항에 따른 국가기록관리위원회(이하 “국가기록관리위원회”라 한다)에 대통령기록관리전문위원회를 둔다."⟩

/-- 제21조. 설치 선언. -/
def «설치».«대통령기록관» : Institution .presidentialRecords :=
  ⟨"대통령기록관", "제21조", .required, "대통령기록물의 효율적 보존ㆍ열람 및 활용을 위하여 행정안전부장관 소속으로 대통령기록관을 설치하여야 한다."⟩

/-- 제25조제1항. 설치 선언. -/
def «설치».«개별대통령기록관» : Institution .presidentialRecords :=
  ⟨"개별대통령기록관", "제25조제1항", .optional, "대통령기록관의 장은 특정 대통령의 기록물 관리ㆍ전시ㆍ연구ㆍ교육 등(이하 “관리등”이라 한다)을 위하여 필요한 경우에는 개별대통령기록관을 설치할 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제17조제3항. 대통령지정기록물의 사생활 관련 여부에 따른 보호기간 상한. -/
abbrev protectionPeriod (privateLife : Bool) (years : Nat) : Prop :=
  years ≤ (if privateLife then 30 else 15)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제3항. 대통령기록관리전문위원회 중 ‘9명 이내’. -/
abbrev bound5p3 (people : Nat) : Prop :=
  people ≤ 9

/-- 제5조제3항. 대통령기록관리전문위원회 중 ‘2분의 1 이상’. -/
abbrev ratio5p3 (part base : Nat) : Prop :=
  0 < base ∧ 2 * part ≥ 1 * base

/-- 제5조제6항. 대통령기록관리전문위원회 중 각 호의 결합(어느 하나). -/
abbrev anyItem5p6 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제10조제1항. 생산현황의 통보 중 ‘매년’의 주기. -/
abbrev annual10p1 (years : Nat) : Prop :=
  years = 1

/-- 제16조제3항. 공개 중 ‘2년마다’. -/
abbrev cycle16p3 (years : Nat) : Prop :=
  years = 2

/-- 제16조제3항. 공개 중 ‘2년마다’. -/
abbrev cycle16p3n2 (years : Nat) : Prop :=
  years = 2

/-- 제17조제1항. 대통령지정기록물의 보호 중 각 호의 결합(어느 하나). -/
abbrev anyItem17p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제17조제4항. 대통령지정기록물의 보호 중 각 호의 결합(어느 하나). -/
abbrev anyItem17p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제17조제4항제1호. 대통령지정기록물의 보호 중 ‘3분의 2 이상’. -/
abbrev ratio17p4i1 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제30조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem30p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제30조제1항. 벌칙 중 ‘10년 이하’. -/
abbrev bound30p1 (years : Nat) : Prop :=
  years ≤ 10

/-- 제30조제1항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount30p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제30조제2항. 벌칙 중 ‘7년 이하’. -/
abbrev bound30p2 (years : Nat) : Prop :=
  years ≤ 7

/-- 제30조제2항. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount30p2 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제30조제3항. 벌칙 중 ‘3년 이하’. -/
abbrev bound30p3 (years : Nat) : Prop :=
  years ≤ 3

/-- 제30조제3항. 벌칙 중 ‘7년 이하’. -/
abbrev bound30p3n2 (years : Nat) : Prop :=
  years ≤ 7

/-- 제30조제4항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount30p4 (won : Nat) : Prop :=
  won ≤ 10000000

end KoreanLaw.PresidentialRecords
