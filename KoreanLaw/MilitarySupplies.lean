import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 군수품관리법 -/

namespace KoreanLaw.MilitarySupplies

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조. 정의 선언. -/
def «정의».«군수품» : LegalTerm .militarySupplies :=
  ⟨"군수품", "제2조", "이 법에서 “군수품”이란 「물품관리법」 제2조제1항 본문에 따른 물품 중 국방부 및 그 직할기관, 합동참모본부(이하 “국방관서”라 한다)와 육군ㆍ해군ㆍ공군(이하 “각군”이라 한다)에서 관리하는 물품을 말한다. 다만, 다음 각 호의 동산은 제외한다.\n1. 현금\n2. 법령에 따라 한국은행에 기탁하여야 할 유가증권\n3. 「국유재산법」 제5조제1항제1호"⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제31조. 주요 통상품 관리운용보고서 제출. 다음 연도의 유효한 월일 기준. -/
abbrev report (specifiedSupplies reportByUnit submitted : Prop) (month day : Nat) : Prop :=
  specifiedSupplies → reportByUnit ∧ submitted ∧ (month < 2 ∨ (month = 2 ∧ day ≤ 20))

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제13조제1항. 불용의 결정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem13p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제13조제3항. 불용의 결정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem13p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제13조의2제9항. 탄약의 폐기 중 ‘3년마다’. -/
abbrev cycle13s2p9 (years : Nat) : Prop :=
  years = 3

/-- 제14조제3항. 대여 중 각 호의 결합(어느 하나). -/
abbrev anyItem14p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

end KoreanLaw.MilitarySupplies
