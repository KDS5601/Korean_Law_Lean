import KoreanLaw.Core

/-! 박물관 및 미술관 진흥법 -/

namespace KoreanLaw.Museums

/-- 제2조의2제1항. 국가 및 지방자치단체의 책무. -/
abbrev promotion (state localGov museumAndGalleryMeasures : Prop) : Prop :=
  (state ∨ localGov) → museumAndGalleryMeasures

/-- 제5조의2제1항. 박물관 및 미술관 진흥 기본계획 중 수치 기준 ‘5년마다’. -/
abbrev bound5s2p1 (years : Nat) : Prop := years = 5

/-- 제5조의2제2항. 박물관 및 미술관 진흥 기본계획 중 각 호의 결합(모두). -/
abbrev items5s2p2 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7

/-- 제6조의2. 자격취소 중 각 호의 결합(어느 하나). -/
abbrev items6s2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제9조의2제1항. 박물관 및 미술관 자료수집 등의 원칙. -/
abbrev records (museum artGallery faithfulInventory faithfulActivityRecords continuousManagement : Prop) : Prop :=
  (museum ∨ artGallery) → faithfulInventory ∧ faithfulActivityRecords ∧ continuousManagement

/-- 제16조제3항. 등록 등 중 수치 기준 ‘40일 이내’. -/
abbrev bound16p3 (days : Nat) : Prop := days ≤ 40

/-- 제20조제1항. 다른 법률과의 관계 중 각 호의 결합(어느 하나). -/
abbrev items20p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제22조제2항. 폐관 신고 중 수치 기준 ‘14일 이내’. -/
abbrev bound22p2 (days : Nat) : Prop := days ≤ 14

/-- 제27조제1항. 인증 박물관ㆍ미술관의 평가인증 취소 중 각 호의 결합(어느 하나). -/
abbrev items27p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제28조제3항. 시정 요구와 정관 중 수치 기준 ‘6개월 이내’. -/
abbrev bound28p3 (months : Nat) : Prop := months ≤ 6

/-- 제29조제1항. 등록취소 중 각 호의 결합(어느 하나). -/
abbrev items29p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제29조제1항. 등록취소 중 수치 기준 ‘6개월 이내’. -/
abbrev bound29p1 (months : Nat) : Prop := months ≤ 6

/-- 제29조제2항. 등록취소 중 수치 기준 ‘7일 이내’. -/
abbrev bound29p2 (days : Nat) : Prop := days ≤ 7

/-- 제29조제3항. 등록취소 중 수치 기준 ‘2년 이내’. -/
abbrev bound29p3 (years : Nat) : Prop := years ≤ 2

/-- 제30조제1항. 보고 중 주기 ‘매년’. -/
def intervalYears30p1 : Nat := 1

/-- 제30조제2항. 보고 중 수치 기준 ‘7일 이내’. -/
abbrev bound30p2 (days : Nat) : Prop := days ≤ 7

/-- 제31조. 청문 중 각 호의 결합(어느 하나). -/
abbrev items31 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

end KoreanLaw.Museums
