import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 농림수산식품투자조합 결성 및 운용에 관한 법률 -/

namespace KoreanLaw.AgriFoodFunds

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«농림수산식품산업» : LegalTerm .agriFoodFunds :=
  ⟨"농림수산식품산업", "제2조제1호", "“농림수산식품산업”이란 「농업ㆍ농촌 및 식품산업 기본법」 제3조제1호에 따른 농업, 「수산업ㆍ어촌 발전 기본법」 제3조제1호가목에 따른 어업, 같은 호 마목에 따른 양식업, 「농업ㆍ농촌 및 식품산업 기본법」 제3조제8호에 따른 식품산업, 「수산식품산업의 육성 및 지원에 관한 법률」 제2조제4호의 수산식품산업 및 대통령령으로 정하는 농림수산식품 관련 산업을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«투자» : LegalTerm .agriFoodFunds :=
  ⟨"투자", "제2조제2호", "“투자”란 다음 각 목의 사항을 말한다.\n가. 주식회사가 발행한 주식, 무담보 전환사채 또는 무담보 신주인수권부 사채의 인수\n나. 유한회사 자본증가에 따른 출자의 인수\n다. 농림수산식품경영체의 자산을 농림수산식품산업 및 관련 사업에 운용하고 그 수익을 배분하기 위하여 농림수산식품경영체에 대한 자금의 지원"⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제8조제2항. 농식품투자모태조합의 존속기간 위임 한도. -/
abbrev duration (byDecree : Prop) (years : Nat) : Prop :=
  byDecree ∧ years ≤ 30

/-- 제31조의2. 형법 제129조부터 제132조까지 적용 시 공무원 의제. 대상은 다음과 같다.
농림축산식품부장관 및 해양수산부장관이 제31조에 따라 위탁한 업무에 종사하는 기관 또는 단체의 임직원. -/
abbrev briberyStatus (listedPerson treatedAsOfficial : Prop) (criminalArticle : Nat) : Prop :=
  listedPerson ∧ 129 ≤ criminalArticle ∧ criminalArticle ≤ 132 → treatedAsOfficial

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조. 농림수산식품경영체의 범위 중 각 호의 결합(어느 하나). -/
abbrev anyItem3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제8조제2항. 농식품투자모태조합의 출자 중 ‘30년 이내’. -/
abbrev bound8p2 (years : Nat) : Prop :=
  years ≤ 30

/-- 제11조제1항. 투자조합의 결성 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem11p1 (item1 item2 item3 item4 item5 item5s2 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item5s2 ∨ item6

/-- 제11조제2항. 투자조합의 결성 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem11p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제11조제2항. 투자조합의 결성 등 중 ‘1인 이상’. -/
abbrev bound11p2 (people : Nat) : Prop :=
  people ≥ 1

/-- 제13조제1항제2호. 농식품투자조합의 등록 등 중 ‘3년 이상’. -/
abbrev bound13p1i2 (years : Nat) : Prop :=
  years ≥ 3

/-- 제14조제4항. 업무의 집행 등 중 ‘1년 이내’. -/
abbrev bound14p4 (years : Nat) : Prop :=
  years ≤ 1

/-- 제14조제5항. 업무의 집행 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem14p5 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제16조. 결산 보고 중 ‘3개월 이내’. -/
abbrev bound16 (months : Nat) : Prop :=
  months ≤ 3

/-- 제17조. 업무집행조합원의 탈퇴 중 각 호의 결합(어느 하나). -/
abbrev anyItem17 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제18조제1항. 해산 중 각 호의 결합(어느 하나). -/
abbrev anyItem18p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제18조제2항. 해산 중 ‘3개월 이내’. -/
abbrev bound18p2 (months : Nat) : Prop :=
  months ≤ 3

/-- 제24조제2항. 외국인의 출자에 대한 특례 등 중 ‘6개월 이상’. -/
abbrev bound24p2 (months : Nat) : Prop :=
  months ≥ 6

/-- 제28조. 행정처분 중 각 호의 결합(어느 하나). -/
abbrev anyItem28 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제29조제1항. 투자관리전문기관의 지정 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem29p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제30조. 등록의 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem30 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제30조제2호. 등록의 취소 중 ‘3개월 이내’. -/
abbrev bound30i2 (months : Nat) : Prop :=
  months ≤ 3

/-- 제33조. 벌칙 중 ‘1년 이하’. -/
abbrev bound33 (years : Nat) : Prop :=
  years ≤ 1

/-- 제33조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount33 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제34조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem34p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제34조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount34p1 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.AgriFoodFunds
