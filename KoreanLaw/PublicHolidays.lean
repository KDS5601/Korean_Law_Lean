import KoreanLaw.Core

/-! 공휴일에 관한 법률 -/

namespace KoreanLaw.PublicHolidays

/-- 제3조제1항. 제2조의 공휴일을 대체공휴일로 지정할 수 있는 중복 사유. 실제 지정은 제2항에 따른다. -/
abbrev substitute (holiday saturday sunday overlapsOther : Prop) : Prop :=
  holiday ∧ (saturday ∨ sunday ∨ overlapsOther)

/-- 제2조. 유효한 양력 날짜를 전제한다. 음력에 따른 명절과 국경일, 임기만료 선거일,
정부 수시지정일은 각각 해당하는 날인지 입력받는다. -/
abbrev holiday (month day : Nat) (national lunarNewYear buddha harvest election designated : Prop) :=
  national ∨ (month = 1 ∧ day = 1) ∨ lunarNewYear ∨ buddha ∨
  (month = 5 ∧ (day = 1 ∨ day = 5)) ∨ (month = 6 ∧ day = 6) ∨ harvest ∨
  (month = 12 ∧ day = 25) ∨ election ∨ designated

end KoreanLaw.PublicHolidays
