import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 국유림의 경영 및 관리에 관한 법률 -/

namespace KoreanLaw.NationalForests

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«국유림의 경영» : LegalTerm .nationalForests :=
  ⟨"국유림의 경영", "제2조제1호", "“국유림의 경영”이라 함은 국유림 안에서 조림ㆍ육림ㆍ임목생산ㆍ산림관리기반시설설치ㆍ산림유전자원보호 등의 산림사업을 통해 목재 등 임산물을 생산하고 산림의 경제ㆍ사회ㆍ문화ㆍ환경 등 다양한 기능을 유지ㆍ증진하는 활동을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«국유림의 관리» : LegalTerm .nationalForests :=
  ⟨"국유림의 관리", "제2조제2호", "“국유림의 관리”라 함은 국유림의 보전, 대부ㆍ사용허가ㆍ교환ㆍ매수ㆍ매각 등의 재산관리행위를 말한다."⟩

/-- 제7조제1항. 설치 선언. -/
def «설치».«국유림위원회» : Institution .nationalForests :=
  ⟨"국유림위원회", "제7조제1항", .optional, "국유림 경영ㆍ관리에 관한 다음 각 호의 사항을 심의하기 위하여 지방산림청별로 국유림위원회(이하 “위원회”라 한다)를 둘 수 있다.\n1. 국유림종합계획의 수립 및 시행성과의 분석ㆍ평가에 관한 사항\n2. 대통령령으로 정하는 국유림의 처분 또는 대부 등에 관한 사항\n3. 시범림의 조성ㆍ운영에 관한 사항\n3의2. 국유림에 대한 「산림보호법」에 따른 산림보호구역의 지정 및 지정해제에 관한 사항\n4. 그 밖에 대통령령으로 정하는 국유림의 경영관리에 필요한 사항"⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제6조제1항. 국유림종합계획 등. 10년 단위의 수립 및 시행 의무에 한정하며 계획 내용과 절차는 별도로 확인한다. -/
abbrev planningDuty (drawnUp implemented : Prop) (cycleYears : Nat) : Prop :=
  cycleYears = 10 ∧ drawnUp ∧ implemented

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제6조제1항. 국유림종합계획 등 중 ‘10년마다’. -/
abbrev cycle6p1 (years : Nat) : Prop :=
  years = 10

/-- 제6조제2항. 국유림종합계획 등 중 각 호의 결합(모두). -/
abbrev allItems6p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5

/-- 제6조제8항. 국유림종합계획 등 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation6p8 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제8조제1항. 국유림경영계획 중 ‘10년마다’. -/
abbrev cycle8p1 (years : Nat) : Prop :=
  years = 10

/-- 제9조제4항. 중앙관서장 소관 국유림 등의 경영계획 중 ‘7일 이내’. -/
abbrev bound9p4 (days : Nat) : Prop :=
  days ≤ 7

/-- 제11조제2항. 국유림의 보호협약 중 ‘5년 이내’. -/
abbrev bound11p2 (years : Nat) : Prop :=
  years ≤ 5

/-- 제14조제3항. 국민의 숲 지정ㆍ운영 중 각 호의 결합(어느 하나). -/
abbrev anyItem14p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제15조제1항. 공동산림사업 중 각 호의 결합(어느 하나). -/
abbrev anyItem15p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제16조제4항. 국유림의 구분 중 각 호의 결합(어느 하나). -/
abbrev anyItem16p4 (item1 item1s2 item2 item4 item5 item6 item7 item9 item10 item11 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item9 ∨ item10 ∨ item11

/-- 제16조제4항제11호. 국유림의 구분 중 ‘10년 이상’. -/
abbrev bound16p4i11 (years : Nat) : Prop :=
  years ≥ 10

/-- 제18조제1항. 국유림의 확대 및 매수 중 ‘10년마다’. -/
abbrev cycle18p1 (years : Nat) : Prop :=
  years = 10

/-- 제18조제3항. 국유림의 확대 및 매수 중 ‘5년 이내’. -/
abbrev bound18p3 (years : Nat) : Prop :=
  years ≤ 5

/-- 제20조제1항. 준보전국유림의 매각 및 교환 중 각 호의 결합(어느 하나). -/
abbrev anyItem20p1 (item1 item2 item2s2 item2s3 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item2s2 ∨ item2s3 ∨ item3

/-- 제20조제1항제2호의3. 준보전국유림의 매각 및 교환 중 ‘5년 이상’. -/
abbrev bound20p1i2s3 (years : Nat) : Prop :=
  years ≥ 5

/-- 제23조제1항. 대부료 등 중 ‘매년’의 주기. -/
abbrev annual23p1 (years : Nat) : Prop :=
  years = 1

/-- 제23조제3항. 대부료 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem23p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제23조제4항. 대부료 등 중 ‘1년 이상’. -/
abbrev bound23p4 (years : Nat) : Prop :=
  years ≥ 1

/-- 제23조제7항. 대부료 등 중 ‘1일마다’. -/
abbrev cycle23p7 (days : Nat) : Prop :=
  days = 1

/-- 제25조제2항. 권리양도ㆍ명의변경의 제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem25p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제26조제1항. 대부등의 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem26p1 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제28조제2항. 계약의 해제 중 각 호의 결합(어느 하나). -/
abbrev anyItem28p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제29조제1항. 국유임산물의 무상양여 중 각 호의 결합(어느 하나). -/
abbrev anyItem29p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제31조. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem31 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제32조의2. 벌칙 적용에서의 공무원 의제 중 각 호의 결합(어느 하나). -/
abbrev anyItem32s2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제33조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem33 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제33조. 벌칙 중 ‘3년 이하’. -/
abbrev bound33 (years : Nat) : Prop :=
  years ≤ 3

/-- 제33조. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount33 (won : Nat) : Prop :=
  won ≤ 30000000

end KoreanLaw.NationalForests
