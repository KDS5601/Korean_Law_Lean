import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 나노기술개발 촉진법 -/

namespace KoreanLaw.Nanotechnology

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«나노기술» : LegalTerm .nanotechnology :=
  ⟨"나노기술", "제2조제1호", "“나노기술”이란 다음 각 목의 기술을 말한다.\n가. 물질을 나노미터 크기의 범주에서 조작ㆍ분석하고 이를 제어함으로써 새롭거나 개선된 물리적ㆍ화학적ㆍ생물학적 특성을 나타내는 소재ㆍ소자(素子) 또는 시스템(이하 “소재등”이라 한다)을 만들어 내는 과학기술\n나. 소재등을 나노미터 크기의 범주에서 미세하게 가공하는 과학기술"⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«나노팹» : LegalTerm .nanotechnology :=
  ⟨"나노팹", "제2조제2호", "“나노팹”이란 나노기술의 연구개발을 추진하는 데에 필요한 분석ㆍ가공ㆍ공정(工程) 또는 특성평가 등과 관련된 모든 장비ㆍ시설을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제17조제1항. 정부의 나노기술 진흥ㆍ학술활동 단체 육성. -/
abbrev support (supportsScienceAndScholarship nonprofitCorporation group governmentFosters : Prop) :
    Prop :=
  supportsScienceAndScholarship ∧ (nonprofitCorporation ∨ group) → governmentFosters

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조제4항. 나노기술종합발전계획의 수립 중 각 호의 결합(모두). -/
abbrev allItems4p4 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7

/-- 제9조제2항. 나노기술 연구개발활동 조사 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation9p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제11조의3제2항. 공유재산의 사용허가ㆍ대부 및 양여 등의 특례 중 ‘20년 이내’. -/
abbrev bound11s3p2 (years : Nat) : Prop :=
  years ≤ 20

/-- 제11조의3제4항. 공유재산의 사용허가ㆍ대부 및 양여 등의 특례 중 ‘20년 이내’. -/
abbrev bound11s3p4 (years : Nat) : Prop :=
  years ≤ 20

end KoreanLaw.Nanotechnology
