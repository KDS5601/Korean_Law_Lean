import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 의료기사 등에 관한 법률 -/

namespace KoreanLaw.MedicalTechnicians

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제1조의2제1호. 정의 선언. -/
def «정의».«의료기사» : LegalTerm .medicalTechnicians :=
  ⟨"의료기사", "제1조의2제1호", "\"의료기사\"란 의사 또는 치과의사의 지도 아래 진료나 의화학적(醫化學的) 검사에 종사하는 사람을 말한다."⟩

/-- 제1조의2제2호. 정의 선언. -/
def «정의».«보건의료정보관리사» : LegalTerm .medicalTechnicians :=
  ⟨"보건의료정보관리사", "제1조의2제2호", "\"보건의료정보관리사\"란 의료 및 보건지도 등에 관한 기록 및 정보의 분류ㆍ확인ㆍ유지ㆍ관리를 주된 업무로 하는 사람을 말한다."⟩

/-- 제1조의2제3호. 정의 선언. -/
def «정의».«안경사» : LegalTerm .medicalTechnicians :=
  ⟨"안경사", "제1조의2제3호", "\"안경사\"란 안경(시력보정용에 한정한다. 이하 같다)의 조제 및 판매와 콘택트렌즈(시력보정용이 아닌 경우를 포함한다. 이하 같다)의 판매, 안경ㆍ콘택트렌즈의 도수를 조정하기 위한 약제를 사용하지 아니하는 굴절검사의 시행을 주된 업무로 하는 사람을 말한다."⟩

/-- 제16조제6항. 설치 선언. -/
def «설치».«윤리위원회» : Institution .medicalTechnicians :=
  ⟨"윤리위원회", "제16조제6항", .required, "각 중앙회는 제22조의2에 따른 자격정지 처분 요구에 관한 사항을 심의ㆍ의결하기 위하여 윤리위원회를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조제1항. 면허 중 각 호의 결합(어느 하나). -/
abbrev anyItem4p1 (item1 item4 : Prop) : Prop :=
  item1 ∨ item4

/-- 제4조제2항. 면허 중 ‘6개월 이내’. -/
abbrev bound4p2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제4조제3항. 면허 중 각 호의 결합(어느 하나). -/
abbrev anyItem4p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제5조. 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem5 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제6조제1항. 국가시험 중 ‘1회 이상’. -/
abbrev bound6p1 (times : Nat) : Prop :=
  times ≥ 1

/-- 제11조제1항. 실태 등의 신고 중 ‘3년마다’. -/
abbrev cycle11p1 (years : Nat) : Prop :=
  years = 3

/-- 제12조제5항. 안경업소의 개설등록 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem12p5 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제19조제1항. 감독 중 각 호의 결합(어느 하나). -/
abbrev anyItem19p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제20조제1항. 보수교육 중 ‘1년 이상’. -/
abbrev bound20p1 (years : Nat) : Prop :=
  years ≥ 1

/-- 제21조제1항. 면허의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem21p1 (item1 item3 item3s2 item4 : Prop) : Prop :=
  item1 ∨ item3 ∨ item3s2 ∨ item4

/-- 제21조제1항제4호. 면허의 취소 등 중 ‘3회 이상’. -/
abbrev bound21p1i4 (times : Nat) : Prop :=
  times ≥ 3

/-- 제21조제2항. 면허의 취소 등 중 ‘1년 이내’. -/
abbrev bound21p2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제22조제1항. 자격의 정지 중 각 호의 결합(어느 하나). -/
abbrev anyItem22p1 (item1 item2 item2s2 item2s3 item2s4 item2s5 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item2s2 ∨ item2s3 ∨ item2s4 ∨ item2s5 ∨ item3

/-- 제22조제1항. 자격의 정지 중 ‘6개월 이내’. -/
abbrev bound22p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제23조제1항. 시정명령 중 각 호의 결합(어느 하나). -/
abbrev anyItem23p1 (item1 item1s2 item2 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2

/-- 제24조제1항. 개설등록의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem24p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제24조제1항. 개설등록의 취소 등 중 ‘6개월 이내’. -/
abbrev bound24p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제24조제2항. 개설등록의 취소 등 중 ‘6개월 이내’. -/
abbrev bound24p2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제26조. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem26 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제26조의2. 자료 제공의 요청 등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation26s2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제27조. 수수료 중 각 호의 결합(어느 하나). -/
abbrev anyItem27 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제30조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem30p1 (item1 item2 item2s2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item2s2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제30조제1항. 벌칙 중 ‘3년 이하’. -/
abbrev bound30p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제30조제1항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount30p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제31조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem31 (item1 item1s2 item2 item2s2 item3 item3s2 item3s3 item4 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2 ∨ item2s2 ∨ item3 ∨ item3s2 ∨ item3s3 ∨ item4

/-- 제31조. 벌칙 중 ‘500만원 이하’(원 단위). -/
abbrev amount31 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제32조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare32 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제33조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount33p1 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제33조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem33p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제33조제2항. 과태료 중 ‘100만원 이하’(원 단위). -/
abbrev amount33p2 (won : Nat) : Prop :=
  won ≤ 1000000

end KoreanLaw.MedicalTechnicians
