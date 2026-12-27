import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 건축사법 -/

namespace KoreanLaw.Architects

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«건축사» : LegalTerm .architects :=
  ⟨"건축사", "제2조제1호", "“건축사”란 국토교통부장관이 시행하는 자격시험에 합격한 사람으로서 건축물의 설계와 공사감리(工事監理) 등 제19조에 따른 업무를 수행하는 사람을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«건축사보» : LegalTerm .architects :=
  ⟨"건축사보", "제2조제2호", "“건축사보”란 제23조에 따른 건축사사무소에 소속되어 제19조에 따른 업무를 보조하는 사람 중 다음 각 목의 어느 하나에 해당하는 사람으로서 국토교통부장관에게 신고한 사람을 말한다.\n가. 제13조에 따른 실무수련을 받고 있거나 받은 사람\n나. 「국가기술자격법」에 따라 건설, 전기ㆍ전자, 기계, 화학, 재료, 정보통신, 환경ㆍ에너지, 안전관리, 그 밖에 대통령령으로 정하는 분야의 기사(技士) 또는 산업기사 자격을 취득한 사람\n다. 4년제 이상 대학 건축 관련 학과 졸업 또는 이와 동등한 자격으로서 대통령령으로 정하는 학력 및 경력을 가진 사람"⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«설계» : LegalTerm .architects :=
  ⟨"설계", "제2조제3호", "“설계”란 자기 책임 아래(보조자의 도움을 받는 경우를 포함한다) 건축물의 건축, 대수선(大修繕), 용도변경, 리모델링, 건축설비의 설치 또는 공작물(工作物)의 축조(築造)를 위한 다음 각 목의 행위를 말한다.\n가. 건축물, 건축설비, 공작물 및 공간환경을 조사하고 건축 등을 기획하는 행위\n나. 도면, 구조계획서, 공사 설계설명서, 그 밖에 국토교통부령으로 정하는 공사에 필요한 서류[이하 “설계도서”(設計圖書)라 한다]를 작성하는 행위\n다. 설계도서에서 의도한 바를 해설ㆍ조언하는 행위"⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«공사감리» : LegalTerm .architects :=
  ⟨"공사감리", "제2조제4호", "“공사감리”란 자기 책임 아래(보조자의 도움을 받는 경우를 포함한다) 「건축법」에서 정하는 바에 따라 건축물, 건축설비 또는 공작물이 설계도서의 내용대로 시공되는지 확인하고 품질관리, 공사관리 및 안전관리 등에 대하여 지도ㆍ감독하는 행위를 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«건축사업» : LegalTerm .architects :=
  ⟨"건축사업", "제2조제5호", "“건축사업”(建築士業)이란 다른 사람의 의뢰에 따라 일정한 보수를 받고 제19조에 따른 업무를 업(業)으로 하는 것을 말한다."⟩

/-- 제30조의4제1항. 설치 선언. -/
def «설치».«건축사징계위원회» : Institution .architects :=
  ⟨"건축사징계위원회", "제30조의4제1항", .required, "건축사징계위원회(이하 “징계위원회”라 한다)는 국토교통부에 둔다."⟩

/-- 제31조제1항. 설치 선언. -/
def «설치».«대한건축사협회» : Institution .architects :=
  ⟨"대한건축사협회", "제31조제1항", .required, "건축사의 품위 유지, 업무 개선, 건축기술의 연구ㆍ개발을 통한 건축물의 질적 향상 및 안전 증진과 건축문화의 발전을 위하여 대한건축사협회(이하 “건축사협회”라 한다)를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제30조의3제5항. 건축사 징계의결 요구에 적용되는 위반사유 발생일부터의 시한. -/
abbrev requestBarred (threeYearsPassed requested : Prop) : Prop :=
  threeYearsPassed → ¬requested

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제9조. 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem9 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제11조제1항. 자격의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem11p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제13조제1항. 실무수련 중 ‘3년 이상’. -/
abbrev bound13p1 (years : Nat) : Prop :=
  years ≥ 3

/-- 제13조제1항. 실무수련 중 ‘5년 이상’. -/
abbrev bound13p1n2 (years : Nat) : Prop :=
  years ≥ 5

/-- 제13조제2항. 실무수련 중 각 호의 결합(어느 하나). -/
abbrev anyItem13p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제14조제2항. 건축사 자격시험 중 ‘1회 이상’. -/
abbrev bound14p2 (times : Nat) : Prop :=
  times ≥ 1

/-- 제14조제2항. 건축사 자격시험 중 ‘매년’의 주기. -/
abbrev annual14p2 (years : Nat) : Prop :=
  years = 1

/-- 제17조. 수수료 중 각 호의 결합(어느 하나). -/
abbrev anyItem17 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제18조제7항. 자격등록 및 갱신등록 중 ‘3년 이상’. -/
abbrev bound18p7 (years : Nat) : Prop :=
  years ≥ 3

/-- 제18조의2제1항. 자격등록 및 갱신등록의 거부 중 각 호의 결합(어느 하나). -/
abbrev anyItem18s2p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제18조의3제1항. 자격등록의 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem18s3p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제19조의3제1항. 건축사의 업무범위 및 대가 기준 중 각 호의 결합(어느 하나). -/
abbrev anyItem19s3p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제22조의2제1항. 자격의 취소 등에 따른 건축사의 업무계속 중 각 호의 결합(어느 하나). -/
abbrev anyItem22s2p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제23조제2항. 건축사사무소개설신고 등 중 ‘5일 이내’. -/
abbrev bound23p2 (days : Nat) : Prop :=
  days ≤ 5

/-- 제23조제9항. 건축사사무소개설신고 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem23p9 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제24조. 신고의 제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem24 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제28조제1항. 건축사사무소개설신고의 효력상실처분 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem28p1 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제28조제1항. 건축사사무소개설신고의 효력상실처분 등 중 ‘1년 이내’. -/
abbrev bound28p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제28조제1항제5호. 건축사사무소개설신고의 효력상실처분 등 중 ‘2회 이상’. -/
abbrev bound28p1i5 (times : Nat) : Prop :=
  times ≥ 2

/-- 제28조제2항. 건축사사무소개설신고의 효력상실처분 등 중 ‘1년 이내’. -/
abbrev bound28p2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제28조의2. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem28s2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제29조. 건축사사무소개설신고부의 정리 중 각 호의 결합(어느 하나). -/
abbrev anyItem29 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제30조제1항. 보고ㆍ조사 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem30p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제30조의2제2항. 건축사의 실무교육 중 각 호의 결합(어느 하나). -/
abbrev anyItem30s2p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제30조의2제2항제3호. 건축사의 실무교육 중 ‘3년 이내’. -/
abbrev bound30s2p2i3 (years : Nat) : Prop :=
  years ≤ 3

/-- 제30조의3제1항. 징계 중 각 호의 결합(어느 하나). -/
abbrev anyItem30s3p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10

/-- 제38조의2. 보고ㆍ조사 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem38s2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제38조의4제1항. 공제조합의 설립인가 중 ‘5명 이상’. -/
abbrev bound38s4p1 (people : Nat) : Prop :=
  people ≥ 5

/-- 제38조의4제1항. 공제조합의 설립인가 중 ‘20명 이상’. -/
abbrev bound38s4p1n2 (people : Nat) : Prop :=
  people ≥ 20

/-- 제38조의8제1항. 보고ㆍ조사 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem38s8p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제38조의11제4항. 권한의 위임 및 위탁 중 ‘30일 이내’. -/
abbrev bound38s11p4 (days : Nat) : Prop :=
  days ≤ 30

/-- 제39조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem39 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제39조. 벌칙 중 ‘2년 이하’. -/
abbrev bound39 (years : Nat) : Prop :=
  years ≤ 2

/-- 제39조. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount39 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제39조의2. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem39s2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제39조의2. 벌칙 중 ‘2년 이하’. -/
abbrev bound39s2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제39조의2. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount39s2 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제39조의3. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem39s3 (item1 item2 item2s2 item2s3 item2s4 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item2s2 ∨ item2s3 ∨ item2s4 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제39조의3. 벌칙 중 ‘1년 이하’. -/
abbrev bound39s3 (years : Nat) : Prop :=
  years ≤ 1

/-- 제39조의3. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount39s3 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제40조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare40 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제41조제1항. 과태료 중 ‘100만원 이하’(원 단위). -/
abbrev amount41p1 (won : Nat) : Prop :=
  won ≤ 1000000

/-- 제41조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem41p2 (item2 item3 : Prop) : Prop :=
  item2 ∨ item3

/-- 제41조제2항. 과태료 중 ‘50만원 이하’(원 단위). -/
abbrev amount41p2 (won : Nat) : Prop :=
  won ≤ 500000

end KoreanLaw.Architects
