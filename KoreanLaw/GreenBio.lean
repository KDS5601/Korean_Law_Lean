import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 그린바이오산업 육성에 관한 법률 -/

namespace KoreanLaw.GreenBio

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«그린바이오» : LegalTerm .greenBio :=
  ⟨"그린바이오", "제2조제1호", "\"그린바이오\"란 「농업생명자원의 보존ㆍ관리 및 이용에 관한 법률」 제2조제1호에 따른 농업생명자원 등에 「생명공학육성법」 제2조제1호의 생명공학과 관련된 기술을 적용하는 것을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«그린바이오산업» : LegalTerm .greenBio :=
  ⟨"그린바이오산업", "제2조제2호", "\"그린바이오산업\"이란 그린바이오를 활용하여 농업 및 농업 관련 전ㆍ후방 산업에 부가가치를 창출하는 산업으로서, 다음 각 목과 관련된 재화 또는 서비스를 개발ㆍ생산ㆍ판매ㆍ유통하는 산업을 말한다.\n가. 「종자산업법」 제2조제1호에 따른 종자\n나. 「농업생명자원의 보존ㆍ관리 및 이용에 관한 법률」 제2조제1호에 따른 농업생명자원으로서의 미생물\n다. 「곤충산업의 육성 및 지원에 관한 법률」 제2조제1호에 따른 곤충\n라. 「천연물신약 연구개발 촉진법」 제2조제1호에 따른 천연물\n마. 「식품산업진흥법」 제2조제1호의 식품의 제조에 사용되는 원재료 또는 중간생산물로서 분말, 액상 등 별도의 형태로 가공된 것\n바. 그 밖에 대통령령으로 정하는 것"⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«그린바이오기업» : LegalTerm .greenBio :=
  ⟨"그린바이오기업", "제2조제3호", "\"그린바이오기업\"이란 그린바이오산업을 영위하는 기업으로서 제7조에 따라 신고한 기업을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«그린바이오제품» : LegalTerm .greenBio :=
  ⟨"그린바이오제품", "제2조제4호", "\"그린바이오제품\"이란 그린바이오를 활용하여 생산한 재화 또는 서비스를 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«그린바이오소재» : LegalTerm .greenBio :=
  ⟨"그린바이오소재", "제2조제5호", "\"그린바이오소재\"란 그린바이오제품의 제조에 사용되는 원재료 또는 중간생산물을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제7조제3항. 농림축산식품부장관의 신고·변경신고 수리 여부 통지. -/
abbrev acceptance (report amendment informed : Prop) (daysFromReceipt : Nat) : Prop :=
  report ∨ amendment → informed ∧ daysFromReceipt ≤ 30

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제1항. 기본계획의 수립 등 중 ‘5년마다’. -/
abbrev cycle5p1 (years : Nat) : Prop :=
  years = 5

/-- 제5조제2항. 기본계획의 수립 등 중 각 호의 결합(모두). -/
abbrev allItems5p2 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8

/-- 제5조제4항. 기본계획의 수립 등 중 ‘매년’의 주기. -/
abbrev annual5p4 (years : Nat) : Prop :=
  years = 1

/-- 제7조제3항. 그린바이오기업의 신고 등 중 ‘30일 이내’. -/
abbrev bound7p3 (days : Nat) : Prop :=
  days ≤ 30

/-- 제8조제3항. 전담기관의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem8p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제8조제3항. 전담기관의 지정 등 중 ‘6개월 이내’. -/
abbrev bound8p3 (months : Nat) : Prop :=
  months ≤ 6

/-- 제8조제3항제3호. 전담기관의 지정 등 중 ‘1년 이상’. -/
abbrev bound8p3i3 (years : Nat) : Prop :=
  years ≥ 1

/-- 제10조제4항. 전문인력의 양성 중 각 호의 결합(어느 하나). -/
abbrev anyItem10p4 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제10조제4항. 전문인력의 양성 중 ‘6개월 이내’. -/
abbrev bound10p4 (months : Nat) : Prop :=
  months ≤ 6

/-- 제10조제4항제3호. 전문인력의 양성 중 ‘1년 이상’. -/
abbrev bound10p4i3 (years : Nat) : Prop :=
  years ≥ 1

/-- 제14조제2항. 우선구매 중 각 호의 결합(어느 하나). -/
abbrev anyItem14p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제15조제8항. 그린바이오산업 육성지구의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem15p8 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제18조. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem18 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제21조. 벌칙 적용에서 공무원 의제 중 각 호의 결합(어느 하나). -/
abbrev anyItem21 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제22조제1항. 과태료 중 ‘100만원 이하’(원 단위). -/
abbrev amount22p1 (won : Nat) : Prop :=
  won ≤ 1000000

end KoreanLaw.GreenBio
