import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 클라우드컴퓨팅 발전 및 이용자 보호에 관한 법률 -/

namespace KoreanLaw.CloudComputing

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«클라우드컴퓨팅» : LegalTerm .cloudComputing :=
  ⟨"클라우드컴퓨팅", "제2조제1호", "\"클라우드컴퓨팅\"(Cloud Computing)이란 집적ㆍ공유된 정보통신기기, 정보통신설비, 소프트웨어 등 정보통신자원(이하 \"정보통신자원\"이라 한다)을 이용자의 요구나 수요 변화에 따라 정보통신망을 통하여 신축적으로 이용할 수 있도록 하는 정보처리체계를 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«클라우드컴퓨팅기술» : LegalTerm .cloudComputing :=
  ⟨"클라우드컴퓨팅기술", "제2조제2호", "\"클라우드컴퓨팅기술\"이란 클라우드컴퓨팅의 구축 및 이용에 관한 정보통신기술로서 가상화 기술, 분산처리 기술 등 대통령령으로 정하는 것을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«클라우드컴퓨팅서비스» : LegalTerm .cloudComputing :=
  ⟨"클라우드컴퓨팅서비스", "제2조제3호", "\"클라우드컴퓨팅서비스\"란 클라우드컴퓨팅을 활용하여 상용(商用)으로 타인에게 정보통신자원을 제공하는 서비스로서 대통령령으로 정하는 것을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«이용자 정보» : LegalTerm .cloudComputing :=
  ⟨"이용자 정보", "제2조제4호", "\"이용자 정보\"란 클라우드컴퓨팅서비스 이용자(이하 \"이용자\"라 한다)가 클라우드컴퓨팅서비스를 이용하여 클라우드컴퓨팅서비스를 제공하는 자(이하 \"클라우드컴퓨팅서비스 제공자\"라 한다)의 정보통신자원에 저장하는 정보(「지능정보화 기본법」 제2조제1호에 따른 정보를 말한다)로서 이용자가 소유 또는 관리하는 정보를 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제1항. 기본계획 및 시행계획의 수립 중 ‘3년마다’. -/
abbrev cycle5p1 (years : Nat) : Prop :=
  years = 3

/-- 제5조제2항. 기본계획 및 시행계획의 수립 중 각 호의 결합(모두). -/
abbrev allItems5p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10

/-- 제5조제3항. 기본계획 및 시행계획의 수립 중 ‘매년’의 주기. -/
abbrev annual5p3 (years : Nat) : Prop :=
  years = 1

/-- 제5조제4항. 기본계획 및 시행계획의 수립 중 ‘매년’의 주기. -/
abbrev annual5p4 (years : Nat) : Prop :=
  years = 1

/-- 제6조제2항. 관계 기관의 협조 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation6p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제13조제1항. 클라우드컴퓨팅 사업의 수요예보 중 ‘1회 이상’. -/
abbrev bound13p1 (times : Nat) : Prop :=
  times ≥ 1

/-- 제13조제2항. 클라우드컴퓨팅 사업의 수요예보 중 ‘1회 이상’. -/
abbrev bound13p2 (times : Nat) : Prop :=
  times ≥ 1

/-- 제14조제3항. 전문인력의 양성 중 각 호의 결합(어느 하나). -/
abbrev anyItem14p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제14조제3항제3호. 전문인력의 양성 중 ‘1년 이상’. -/
abbrev bound14p3i3 (years : Nat) : Prop :=
  years ≥ 1

/-- 제20조제3항. 국가기관등의 클라우드컴퓨팅서비스 이용 촉진 중 각 호의 결합(어느 하나). -/
abbrev anyItem20p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제23조의3제1항. 보안인증의 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem23s3p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제23조의4제1항. 인증기관 및 평가기관의 지정취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem23s4p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제23조의4제1항. 인증기관 및 평가기관의 지정취소 등 중 ‘1년 이내’. -/
abbrev bound23s4p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제25조제1항. 침해사고 등의 통지 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem25p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제27조제2항. 이용자 정보의 보호 중 각 호의 결합(어느 하나). -/
abbrev anyItem27p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제34조. 벌칙 중 ‘5년 이하’. -/
abbrev bound34 (years : Nat) : Prop :=
  years ≤ 5

/-- 제34조. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount34 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제35조. 벌칙 중 ‘3년 이하’. -/
abbrev bound35 (years : Nat) : Prop :=
  years ≤ 3

/-- 제35조. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount35 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제36조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare36 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제37조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem37p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제37조제1항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount37p1 (won : Nat) : Prop :=
  won ≤ 10000000

end KoreanLaw.CloudComputing
