import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 디지털포용법 -/

namespace KoreanLaw.DigitalInclusion

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1항제1호. 정의 선언. -/
def «정의».«디지털포용» : LegalTerm .digitalInclusion :=
  ⟨"디지털포용", "제2조제1항제1호", "“디지털포용”이란 사회의 모든 구성원이 차별이나 배제 없이 지능정보기술의 혜택을 고르게 누릴 수 있도록 경제적ㆍ사회적ㆍ문화적 환경을 조성하는 것을 말한다."⟩

/-- 제2조제1항제2호. 정의 선언. -/
def «정의».«디지털역량» : LegalTerm .digitalInclusion :=
  ⟨"디지털역량", "제2조제1항제2호", "“디지털역량”이란 사회구성원의 지능정보기술, 지능정보서비스 및 이를 활용한 제품에 대한 건전한 접근 또는 이용에 필요한 소양, 지식 및 능력을 말한다."⟩

/-- 제2조제1항제3호. 정의 선언. -/
def «정의».«디지털취약계층» : LegalTerm .digitalInclusion :=
  ⟨"디지털취약계층", "제2조제1항제3호", "“디지털취약계층”이란 지능정보제품(정보통신 또는 지능정보기술 관련 기기 및 소프트웨어를 말한다. 이하 같다), 지능정보서비스 등 디지털 기반의 기기와 서비스 사용에 어려움을 겪는 사람을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제20조제1항. 무인정보단말기 이용 편의 증진 조치. 보조 인력ㆍ실시간 음성 안내 이외의 적합한 조치도 포함. -/
abbrev accessibleKiosk (assistantPresent liveAudio otherSuitableMeasure : Prop) : Prop :=
  assistantPresent ∨ liveAudio ∨ otherSuitableMeasure

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제8조제1항. 디지털포용 기본계획 중 ‘3년마다’. -/
abbrev cycle8p1 (years : Nat) : Prop :=
  years = 3

/-- 제8조제3항. 디지털포용 기본계획 중 각 호의 결합(모두). -/
abbrev allItems8p3 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 item13 item14 item15 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10 ∧ item11 ∧ item12 ∧ item13 ∧ item14 ∧ item15

/-- 제8조제4항. 디지털포용 기본계획 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation8p4 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제9조제1항. 디지털포용 시행계획 중 ‘매년’의 주기. -/
abbrev annual9p1 (years : Nat) : Prop :=
  years = 1

/-- 제11조제2항. 실태조사 등 중 특별한 사정이 없는 경우의 요청 이행. -/
abbrev cooperation11p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제12조제2항. 디지털포용 영향평가 중 각 호의 결합(어느 하나). -/
abbrev anyItem12p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제14조제3항. 디지털역량 함양 활동 중 각 호의 결합(어느 하나). -/
abbrev anyItem14p3 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제21조제5항. 지능정보서비스 및 지능정보제품 접근성 품질인증 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem21p5 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제21조제5항. 지능정보서비스 및 지능정보제품 접근성 품질인증 등 중 ‘1년 이내’. -/
abbrev bound21p5 (years : Nat) : Prop :=
  years ≤ 1

/-- 제22조제4항. 접근성 품질인증의 신청 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem22p4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제23조제2항. 접근성이 보장된 지능정보제품의 우선구매 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation23p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제24조제1항. 지능정보서비스 및 지능정보제품의 지원 중 각 호의 결합(어느 하나). -/
abbrev anyItem24p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제30조제2항. 디지털포용기술ㆍ서비스의 수출지원 중 각 호의 결합(어느 하나). -/
abbrev anyItem30p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제37조제1항. 과태료 중 ‘3천만원 이하’(원 단위). -/
abbrev amount37p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제37조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem37p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제37조제2항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount37p2 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.DigitalInclusion
