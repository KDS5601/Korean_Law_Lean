import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 체외진단의료기기법 -/

namespace KoreanLaw.InVitroDiagnostics

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«체외진단의료기기» : LegalTerm .inVitroDiagnostics :=
  ⟨"체외진단의료기기", "제2조제1호", "\"체외진단의료기기\"란 사람이나 동물로부터 유래하는 검체를 체외에서 검사하기 위하여 단독 또는 조합하여 사용되는 시약, 대조ㆍ보정 물질, 기구ㆍ기계ㆍ장치, 소프트웨어 등 「의료기기법」 제2조제1항에 따른 의료기기로서 다음 각 목의 어느 하나에 해당하는 제품을 말한다.\n가. 생리학적 또는 병리학적 상태를 진단할 목적으로 사용되는 제품\n나. 질병의 소인(素因)을 판단하거나 질병의 예후를 관찰하기 위한 목적으로 사용되는 제품\n다. 선천적인 장애에 대한 정보 제공을 목적으로 사용되는 제품\n라. 혈액, 조직 등을 다른 사람에게 수혈하거나 이식하고자 할 때 안전성 및 적합성 판단에 필요한 정보 제공을 목적으로 사용되는 제품\n마. 치료 반응 및 치료 결과를 예측하기 위한 목적으로 사용되는 제품\n바. 치료 방법을 결정하거나 치료 효과 또는 부작용을 모니터링하기 위한 목적으로 사용되는 제품"⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«검체» : LegalTerm .inVitroDiagnostics :=
  ⟨"검체", "제2조제2호", "\"검체\"란 인체 또는 동물로부터 수집하거나 채취한 조직ㆍ세포ㆍ혈액ㆍ체액ㆍ소변ㆍ분변 등과 이들로부터 분리된 혈청, 혈장, 염색체, DNA(Deoxyribonucleic acid), RNA(Ribonucleic acid), 단백질 등을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«임상적 성능시험» : LegalTerm .inVitroDiagnostics :=
  ⟨"임상적 성능시험", "제2조제3호", "\"임상적 성능시험\"이란 체외진단의료기기의 성능을 증명하기 위하여 검체를 분석하여 임상적ㆍ생리적ㆍ병리학적 상태와 관련된 결과를 확인하는 시험을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«성능평가» : LegalTerm .inVitroDiagnostics :=
  ⟨"성능평가", "제2조제4호", "\"성능평가\"란 체외진단의료기기의 성능을 증명하기 위한 평가로서 임상적 성능시험과 표준물질을 사용하여 체외진단의료기기의 성능과 관련된 결과를 확인하는 시험을 말한다."⟩

/-- 제21조제1항. 설치 선언. -/
def «설치».«체외진단의료기기 전문가위원회» : Institution .inVitroDiagnostics :=
  ⟨"체외진단의료기기 전문가위원회", "제21조제1항", .required, "식품의약품안전처장의 자문에 응하여 체외진단의료기기 허가 및 안전관리에 관한 사항을 조사ㆍ심의하기 위하여 식품의약품안전처에 체외진단의료기기 전문가위원회를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제2항. 제조업의 허가 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem5p2 (item1 item2 item3 item4 item4s2 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item4s2 ∨ item5

/-- 제5조제9항. 제조업의 허가 등 중 ‘25일 이내’. -/
abbrev bound5p9 (days : Nat) : Prop :=
  days ≤ 25

/-- 제10조제3항. 변경허가 등 중 ‘15일 이내’. -/
abbrev bound10p3 (days : Nat) : Prop :=
  days ≤ 15

/-- 제12조제6항. 임상검사실의 체외진단검사 인증 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem12p6 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제15조제2항. 첨부문서의 기재사항 중 각 호의 결합(어느 하나). -/
abbrev anyItem15p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제17조의2. 개수명령 중 각 호의 결합(어느 하나). -/
abbrev anyItem17s2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제18조제1항. 허가 등의 취소와 업무의 정지 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem18p1 (item1 item2 item3 item4 item5 item6 item7 item8 item8s2 item8s3 item9 item10 item11 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item8s2 ∨ item8s3 ∨ item9 ∨ item10 ∨ item11

/-- 제18조제1항제1호. 허가 등의 취소와 업무의 정지 등 중 ‘6개월 이내’. -/
abbrev bound18p1i1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제19조제1항. 지정의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem19p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제19조제1항. 지정의 취소 등 중 ‘6개월 이내’. -/
abbrev bound19p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제19조제2항. 지정의 취소 등 중 ‘3년 이내’. -/
abbrev bound19p2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제20조제1항. 과징금처분 중 ‘10억원 이하’(원 단위). -/
abbrev amount20p1 (won : Nat) : Prop :=
  won ≤ 1000000000

/-- 제20조제5항. 과징금처분 중 각 호의 결합(어느 하나). -/
abbrev anyItem20p5 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제21조제2항. 체외진단의료기기 전문가위원회 중 ‘10명 이상 20명 이하’. -/
abbrev bound21p2 (people : Nat) : Prop :=
  people ≥ 10 ∧ people ≤ 20

/-- 제29조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem29p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제29조제1항. 벌칙 중 ‘3년 이하’. -/
abbrev bound29p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제29조제1항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount29p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제30조. 벌칙 중 ‘1년 이하’. -/
abbrev bound30 (years : Nat) : Prop :=
  years ≤ 1

/-- 제30조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount30 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제31조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem31 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제31조. 벌칙 중 ‘500만원 이하’(원 단위). -/
abbrev amount31 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제32조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare32 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제33조제1항. 과태료 중 ‘100만원 이하’(원 단위). -/
abbrev amount33p1 (won : Nat) : Prop :=
  won ≤ 1000000

end KoreanLaw.InVitroDiagnostics
