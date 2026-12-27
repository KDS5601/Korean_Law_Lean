import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 자동차 등 특정동산 저당법 -/

namespace KoreanLaw.MovableMortgage

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«특정동산» : LegalTerm .movableMortgage :=
  ⟨"특정동산", "제2조제1호", "“특정동산”이란 등록의 대상이 되는 건설기계, 소형선박, 자동차, 항공기, 경량항공기를 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«등록관청» : LegalTerm .movableMortgage :=
  ⟨"등록관청", "제2조제2호", "“등록관청”이란 특정동산에 대한 저당권의 설정등록ㆍ변경등록ㆍ이전등록 및 말소등록 업무를 담당하는 관청을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제7조제3항. 기한 내 저당권 행사 개시 후 완료 전까지 말소등록 금지. -/
abbrev blockErasure (timelyStart completed erased : Prop) : Prop :=
  timelyStart ∧ ¬completed → ¬erased

end KoreanLaw.MovableMortgage
