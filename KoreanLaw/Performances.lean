import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 공연법 -/

namespace KoreanLaw.Performances

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«공연» : LegalTerm .performances :=
  ⟨"공연", "제2조제1호", "\"공연\"이란 음악ㆍ무용ㆍ연극ㆍ뮤지컬ㆍ연예ㆍ국악ㆍ곡예 등 예술적 관람물을 실연(實演)에 의하여 공중(公衆)에게 관람하도록 하는 행위를 말한다. 다만, 상품 판매나 선전에 따르는 공연은 제외한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«선전물» : LegalTerm .performances :=
  ⟨"선전물", "제2조제2호", "\"선전물\"이란 「옥외광고물 등의 관리와 옥외광고산업 진흥에 관한 법률」에 따른 옥외광고물과 초대권을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«공연자» : LegalTerm .performances :=
  ⟨"공연자", "제2조제3호", "\"공연자\"란 공연을 주재(主宰)하거나 직접 하는 자를 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«공연장» : LegalTerm .performances :=
  ⟨"공연장", "제2조제4호", "\"공연장\"이란 공연을 주된 목적으로 설치하여 운영하는 시설로서 대통령령으로 정하는 것을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«공연연습장» : LegalTerm .performances :=
  ⟨"공연연습장", "제2조제5호", "\"공연연습장\"이란 공연연습을 주된 목적으로 설치하여 운영하는 시설을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«청소년» : LegalTerm .performances :=
  ⟨"청소년", "제2조제6호", "\"청소년\"이란 「청소년 보호법」 제2조제1호에 따른 청소년을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조제2항. 공연예술진흥기본계획 등 중 ‘5년마다’. -/
abbrev cycle3p2 (years : Nat) : Prop :=
  years = 5

/-- 제3조제3항. 공연예술진흥기본계획 등 중 ‘매년’의 주기. -/
abbrev annual3p3 (years : Nat) : Prop :=
  years = 1

/-- 제4조제2항. 공연예술통합전산망 중 각 호의 결합(어느 하나). -/
abbrev anyItem4p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제4조의3제5항. 입장권등 부정구매 및 부정판매 신고기관의 지정 중 각 호의 결합(어느 하나). -/
abbrev anyItem4s3p5 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제4조의4제1항. 입장권등의 부정판매에 대한 과징금의 부과 중 ‘50배 이하’. -/
abbrev bound4s4p1 (multiple : Nat) : Prop :=
  multiple ≤ 50

/-- 제4조의4제3항. 입장권등의 부정판매에 대한 과징금의 부과 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation4s4p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제6조제2항. 외국인의 국내 공연 추천 중 각 호의 결합(어느 하나). -/
abbrev anyItem6p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제7조제1항. 외국공연물의 공연제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem7p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제7조제2항. 외국공연물의 공연제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem7p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제8조의2제2항. 공공 공연장의 설치 및 운영에 관한 종합계획 중 각 호의 결합(모두). -/
abbrev allItems8s2p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4

/-- 제9조제3항. 공연장의 등록 및 폐업 중 ‘30일 이내’. -/
abbrev bound9p3 (days : Nat) : Prop :=
  days ≤ 30

/-- 제11조제1항. 재해예방조치 중 ‘매년’의 주기. -/
abbrev annual11p1 (years : Nat) : Prop :=
  years = 1

/-- 제11조의6제2항. 사고보고의무 등 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation11s6p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제12조제2항. 무대시설의 안전진단 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem12p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제12조제3항. 무대시설의 안전진단 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem12p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제12조제4항. 무대시설의 안전진단 등 중 ‘매년’의 주기. -/
abbrev annual12p4 (years : Nat) : Prop :=
  years = 1

/-- 제12조의3제1항. 안전진단기관의 지정 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem12s3p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제12조의3제1항. 안전진단기관의 지정 취소 중 ‘1년 이내’. -/
abbrev bound12s3p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제12조의6제1항. 공연안전지원센터의 지정 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem12s6p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제12조의6제1항. 공연안전지원센터의 지정 취소 중 ‘1년 이내’. -/
abbrev bound12s6p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제12조의7제3항. 공연장안전정보시스템 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation12s7p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제31조. 공연자 또는 공연장의 감독 중 각 호의 결합(어느 하나). -/
abbrev anyItem31 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제33조제1항. 행정처분 중 각 호의 결합(어느 하나). -/
abbrev anyItem33p1 (item1 item2 item3 item4 item5 item5s2 item5s3 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item5s2 ∨ item5s3 ∨ item6 ∨ item7

/-- 제33조제1항. 행정처분 중 ‘6개월 이내’. -/
abbrev bound33p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제33조제1항제7호. 행정처분 중 ‘3개월 이내’. -/
abbrev bound33p1i7 (months : Nat) : Prop :=
  months ≤ 3

/-- 제33조제3항. 행정처분 중 ‘2개월 이내’. -/
abbrev bound33p3 (months : Nat) : Prop :=
  months ≤ 2

/-- 제36조. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem36 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제38조. 벌칙 적용에서 공무원 의제 중 각 호의 결합(어느 하나). -/
abbrev anyItem38 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제40조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem40 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제40조. 벌칙 중 ‘3년 이하’. -/
abbrev bound40 (years : Nat) : Prop :=
  years ≤ 3

/-- 제40조. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount40 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제41조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem41 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제41조. 벌칙 중 ‘1년 이하’. -/
abbrev bound41 (years : Nat) : Prop :=
  years ≤ 1

/-- 제41조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount41 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제42조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare42 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제43조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem43p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제43조제1항. 과태료 중 ‘2천만원 이하’(원 단위). -/
abbrev amount43p1 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제43조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem43p2 (item1 item1s2 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2 ∨ item3 ∨ item4

/-- 제43조제2항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount43p2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제43조제3항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem43p3 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제43조제3항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount43p3 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제43조제4항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem43p4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제43조제4항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount43p4 (won : Nat) : Prop :=
  won ≤ 3000000

end KoreanLaw.Performances
