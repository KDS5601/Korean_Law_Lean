import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 방사선 및 방사성동위원소 이용진흥법 -/

namespace KoreanLaw.RadiationUse

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«방사선» : LegalTerm .radiationUse :=
  ⟨"방사선", "제2조제1호", "“방사선”이란 「원자력안전법」 제2조제7호에 따른 방사선을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«방사성동위원소» : LegalTerm .radiationUse :=
  ⟨"방사성동위원소", "제2조제2호", "“방사성동위원소”란 「원자력안전법」 제2조제6호에 따른 방사성동위원소를 말한다."⟩

/-- 제15조제1항. 설치 선언. -/
def «설치».«공제조합» : Institution .radiationUse :=
  ⟨"공제조합", "제15조제1항", .optional, "방사선등 이용주체는 자주적인 영업활동에 필요한 자금의 융자, 조합원의 복지 향상, 사고 및 영업활동으로 발생하는 손실의 보전(補塡)을 위하여 과학기술정보통신부장관의 인가를 받아 공제조합(이하 “조합”이라 한다)을 설립할 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제20조제2항. 시정명령 수령 후 조치와 결과 보고. -/
abbrev correction (ordered correctedWithinMonth resultReportedToMinister : Prop) : Prop :=
  ordered → correctedWithinMonth ∧ resultReportedToMinister

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조제2항. 방사선등 이용진흥계획의 수립 중 ‘5년마다’. -/
abbrev cycle3p2 (years : Nat) : Prop :=
  years = 5

/-- 제3조제3항. 방사선등 이용진흥계획의 수립 중 각 호의 결합(모두). -/
abbrev allItems3p3 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8

/-- 제4조제1항. 연도별 시행계획의 수립ㆍ추진 중 ‘매년’의 주기. -/
abbrev annual4p1 (years : Nat) : Prop :=
  years = 1

/-- 제11조제5항. 주관연구기관 및 정보관리기관의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem11p5 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제11조제6항. 주관연구기관 및 정보관리기관의 지정 등 중 ‘2년 이내’. -/
abbrev bound11p6 (years : Nat) : Prop :=
  years ≤ 2

/-- 제13조의2제5항. 한국원자력의학원의 설립 중 ‘13명 이내’. -/
abbrev bound13s2p5 (people : Nat) : Prop :=
  people ≤ 13

/-- 제20조제2항. 행정조치 중 ‘1개월 이내’. -/
abbrev bound20p2 (months : Nat) : Prop :=
  months ≤ 1

end KoreanLaw.RadiationUse
