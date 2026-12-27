import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 아이돌봄 지원법 -/

namespace KoreanLaw.ChildCare

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«아이» : LegalTerm .childCare :=
  ⟨"아이", "제2조제1호", "\"아이\"란 만 12세 이하 아동을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«보호자» : LegalTerm .childCare :=
  ⟨"보호자", "제2조제2호", "\"보호자\"란 친권자ㆍ후견인, 그 밖의 사람으로서 아이를 사실상 보호하고 있는 사람을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«아이돌봄서비스» : LegalTerm .childCare :=
  ⟨"아이돌봄서비스", "제2조제3호", "\"아이돌봄서비스\"란 아이의 주거지 등에서 개별적으로 제공하는 보호 및 양육 등의 서비스를 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«아이돌봄사» : LegalTerm .childCare :=
  ⟨"아이돌봄사", "제2조제4호", "\"아이돌봄사\"란 아이돌봄서비스를 제공하는 사람으로서 제7조에 따른 자격을 취득한 사람을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«육아도우미» : LegalTerm .childCare :=
  ⟨"육아도우미", "제2조제5호", "\"육아도우미\"란 제7조에 따른 아이돌봄사 자격을 취득하지 않고 아이돌봄서비스를 제공하는 사람을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«아이돌봄서비스제공기관» : LegalTerm .childCare :=
  ⟨"아이돌봄서비스제공기관", "제2조제6호", "\"아이돌봄서비스제공기관\"이란 제11조에 따라 지정된 아이돌봄서비스제공기관 및 제11조의2에 따라 등록된 아이돌봄서비스제공기관을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제2조제1호. ‘아이’의 정의 중 ‘12세 이하’. -/
abbrev bound2i1 (age : Nat) : Prop :=
  age ≤ 12

/-- 제4조의2제1항. 기본계획의 수립 중 ‘5년마다’. -/
abbrev cycle4s2p1 (years : Nat) : Prop :=
  years = 5

/-- 제4조의2제2항. 기본계획의 수립 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation4s2p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제6조제1항. 결격사유 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem6p1 (item1 item2 item3 item5 item6 item7 item7s2 item7s3 item7s4 item8 item9 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item5 ∨ item6 ∨ item7 ∨ item7s2 ∨ item7s3 ∨ item7s4 ∨ item8 ∨ item9

/-- 제6조의2제3항. 결격사유 확인 등을 위한 범죄경력조회 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation6s2p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제7조제1항. 아이돌봄사의 자격 중 각 호의 결합(어느 하나). -/
abbrev anyItem7p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제7조제2항. 아이돌봄사의 자격 중 각 호의 결합(모두). -/
abbrev allItems7p2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6

/-- 제9조제2항. 교육기관의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem9p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제9조제2항제3호. 교육기관의 지정 등 중 ‘1년 이상’. -/
abbrev bound9p2i3 (years : Nat) : Prop :=
  years ≥ 1

/-- 제13조제5항. 아이돌봄서비스제공기관의 임무 등 중 ‘24개월 이하’. -/
abbrev bound13p5 (months : Nat) : Prop :=
  months ≤ 24

/-- 제13조의2. 아이돌봄서비스의 우선 제공 중 각 호의 결합(어느 하나). -/
abbrev anyItem13s2 (item1 item2 item3 item3s2 item4 item4s2 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item3s2 ∨ item4 ∨ item4s2 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제17조제1항. 시정명령 및 지정 또는 등록 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem17p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제17조제2항. 시정명령 및 지정 또는 등록 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem17p2 (item1 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9

/-- 제17조제2항제7호. 시정명령 및 지정 또는 등록 취소 등 중 ‘1년 이상’. -/
abbrev bound17p2i7 (years : Nat) : Prop :=
  years ≥ 1

/-- 제17조제3항. 시정명령 및 지정 또는 등록 취소 등 중 ‘3년 이내’. -/
abbrev bound17p3 (years : Nat) : Prop :=
  years ≤ 3

/-- 제19조의2제3항. 육아도우미 신원 확인 증명서 발급 등 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation19s2p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제24조제2항. 조사ㆍ질문 등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation24p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제25조제2항. 아이돌봄지원통합정보시스템의 구축 및 운영 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem25p2 (item1 item2 item2s2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item2s2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제25조제2항. 아이돌봄지원통합정보시스템의 구축 및 운영 등 중 ‘14세 미만’. -/
abbrev bound25p2 (age : Nat) : Prop :=
  age < 14

/-- 제25조제3항. 아이돌봄지원통합정보시스템의 구축 및 운영 등 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation25p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제27조. 비용 및 보조금의 반환명령 중 각 호의 결합(어느 하나). -/
abbrev anyItem27 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제28조의2제1항. 아이돌봄서비스 실태조사 중 ‘3년마다’. -/
abbrev cycle28s2p1 (years : Nat) : Prop :=
  years = 3

/-- 제32조. 아이돌봄사 자격정지 중 각 호의 결합(어느 하나). -/
abbrev anyItem32 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제32조. 아이돌봄사 자격정지 중 ‘3년 이내’. -/
abbrev bound32 (years : Nat) : Prop :=
  years ≤ 3

/-- 제32조제3호. 아이돌봄사 자격정지 중 ‘3회 이상’. -/
abbrev bound32i3 (times : Nat) : Prop :=
  times ≥ 3

/-- 제33조. 아이돌봄사 자격취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem33 (item1 item2 item3 item3s2 item3s3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item3s2 ∨ item3s3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제33조제4호. 아이돌봄사 자격취소 중 ‘3회 이상’. -/
abbrev bound33i4 (times : Nat) : Prop :=
  times ≥ 3

/-- 제33조제5호. 아이돌봄사 자격취소 중 ‘3년 이내’. -/
abbrev bound33i5 (years : Nat) : Prop :=
  years ≤ 3

/-- 제35조제1항. 벌칙 중 ‘5년 이하’. -/
abbrev bound35p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제35조제1항. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount35p1 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제35조제2항. 벌칙 중 ‘1년 이하’. -/
abbrev bound35p2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제35조제2항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount35p2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제36조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare36 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제37조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem37p1 (item1 item1s2 item2 item2s2 item2s3 item2s4 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2 ∨ item2s2 ∨ item2s3 ∨ item2s4 ∨ item3 ∨ item4 ∨ item5

/-- 제37조제1항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount37p1 (won : Nat) : Prop :=
  won ≤ 3000000

end KoreanLaw.ChildCare
