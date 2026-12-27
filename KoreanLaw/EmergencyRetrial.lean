import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 긴급조치 피해자 민사재심 등에 관한 특별법 -/

namespace KoreanLaw.EmergencyRetrial

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«유신헌법» : LegalTerm .emergencyRetrial :=
  ⟨"유신헌법", "제2조제1호", "“유신헌법”이란 1972년 12월 27일 헌법 제8호로 전부개정되고 1980년 10월 27일 헌법 제9호로 전부개정되기 전의 「대한민국헌법」을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«긴급조치» : LegalTerm .emergencyRetrial :=
  ⟨"긴급조치", "제2조제2호", "“긴급조치”란 유신헌법 제53조에 근거하여 1974년 1월 8일 발령한 「대통령긴급조치제1호」, 1974년 4월 3일 발령한 「대통령긴급조치제4호」, 1975년 4월 8일 발령한 「대통령긴급조치제7호」 또는 1975년 5월 13일 발령한 「국가안전과공공질서의수호를위한대통령긴급조치」를 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«긴급조치 피해자» : LegalTerm .emergencyRetrial :=
  ⟨"긴급조치 피해자", "제2조제3호", "“긴급조치 피해자”란 다음 각 목의 어느 하나에 해당하는 사람을 말한다.\n가. 긴급조치 위반으로 인하여 법원에서 유죄의 확정판결을 받은 사람\n나. 긴급조치 위반으로 인하여 법원에서 선고유예 또는 면소판결을 받은 사람\n다. 긴급조치 위반으로 인하여 체포, 구속, 압수 또는 수색 등 형사상 불이익을 받은 사람"⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«가족» : LegalTerm .emergencyRetrial :=
  ⟨"가족", "제2조제4호", "“가족”이란 긴급조치 피해자의 배우자, 직계존속, 직계비속 및 형제자매를 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제5조. 제3조 재심의 소와 제4조 국가배상청구의 시행일부터 제기 기한. -/
abbrev filing (retrial stateDamages : Prop) (monthsFromEnforcement : Nat) : Prop :=
  retrial ∨ stateDamages → monthsFromEnforcement ≤ 36

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조. 재심 등 소 제기의 기간 중 ‘3년 이내’. -/
abbrev bound5 (years : Nat) : Prop :=
  years ≤ 3

end KoreanLaw.EmergencyRetrial
