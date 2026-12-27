import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 부동산개발업의 관리 및 육성에 관한 법률 -/

namespace KoreanLaw.RealEstateDevelopment

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«부동산개발» : LegalTerm .realEstateDevelopment :=
  ⟨"부동산개발", "제2조제1호", "\"부동산개발\"이란 다음 각 목의 어느 하나에 해당하는 행위를 말한다. 다만, 시공을 담당하는 행위는 제외한다.\n가. 토지를 건설공사의 수행 또는 형질변경의 방법으로 조성하는 행위\n나. 건축물을 건축ㆍ대수선ㆍ리모델링 또는 용도변경 하거나 공작물을 설치하는 행위. 이 경우 \"건축\", \"대수선\", \"리모델링\"은 「건축법」 제2조제1항제8호부터 제10호까지의 규정에 따른 \"건축\", \"대수선\" 및 \"리모델링\"을 말하고, \"용도변경\"은 같은 법 제19조에 따른 \"용도변경\"을 말한다."⟩

/-- 제2조제1호나목. 정의 선언. -/
def «정의».«건축» : LegalTerm .realEstateDevelopment :=
  ⟨"건축", "제2조제1호나목", "건축물을 건축ㆍ대수선ㆍ리모델링 또는 용도변경 하거나 공작물을 설치하는 행위. 이 경우 \"건축\", \"대수선\", \"리모델링\"은 「건축법」 제2조제1항제8호부터 제10호까지의 규정에 따른 \"건축\", \"대수선\" 및 \"리모델링\"을 말하고, \"용도변경\"은 같은 법 제19조에 따른 \"용도변경\"을 말한다."⟩

/-- 제2조제1호나목. 정의 선언. -/
def «정의».«대수선» : LegalTerm .realEstateDevelopment :=
  ⟨"대수선", "제2조제1호나목", "건축물을 건축ㆍ대수선ㆍ리모델링 또는 용도변경 하거나 공작물을 설치하는 행위. 이 경우 \"건축\", \"대수선\", \"리모델링\"은 「건축법」 제2조제1항제8호부터 제10호까지의 규정에 따른 \"건축\", \"대수선\" 및 \"리모델링\"을 말하고, \"용도변경\"은 같은 법 제19조에 따른 \"용도변경\"을 말한다."⟩

/-- 제2조제1호나목. 정의 선언. -/
def «정의».«리모델링» : LegalTerm .realEstateDevelopment :=
  ⟨"리모델링", "제2조제1호나목", "건축물을 건축ㆍ대수선ㆍ리모델링 또는 용도변경 하거나 공작물을 설치하는 행위. 이 경우 \"건축\", \"대수선\", \"리모델링\"은 「건축법」 제2조제1항제8호부터 제10호까지의 규정에 따른 \"건축\", \"대수선\" 및 \"리모델링\"을 말하고, \"용도변경\"은 같은 법 제19조에 따른 \"용도변경\"을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«부동산개발업» : LegalTerm .realEstateDevelopment :=
  ⟨"부동산개발업", "제2조제2호", "\"부동산개발업\"이란 타인에게 공급할 목적으로 부동산개발을 수행하는 업을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«부동산개발업자» : LegalTerm .realEstateDevelopment :=
  ⟨"부동산개발업자", "제2조제3호", "\"부동산개발업자\"란 부동산개발업을 수행하는 자를 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«등록사업자» : LegalTerm .realEstateDevelopment :=
  ⟨"등록사업자", "제2조제4호", "\"등록사업자\"란 제4조에 따라 등록을 한 부동산개발업자를 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«공급» : LegalTerm .realEstateDevelopment :=
  ⟨"공급", "제2조제5호", "\"공급\"이란 부동산개발을 수행하여 그 행위로 조성ㆍ건축ㆍ대수선ㆍ리모델링ㆍ용도변경 또는 설치되거나 될 예정인 부동산, 그 부동산의 이용권으로서 대통령령으로 정하는 권리(이하 \"부동산등\"이라 한다)의 전부 또는 일부를 타인에게 판매 또는 임대하는 행위를 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«소비자» : LegalTerm .realEstateDevelopment :=
  ⟨"소비자", "제2조제6호", "\"소비자\"란 부동산개발업자로부터 부동산등을 공급받거나 공급받으려는 자를 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«표시ㆍ광고» : LegalTerm .realEstateDevelopment :=
  ⟨"표시ㆍ광고", "제2조제7호", "\"표시ㆍ광고\"란 「표시ㆍ광고의 공정화에 관한 법률」 제2조제1호 및 제2호에 따른 표시 또는 광고를 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조제5항. 부동산개발업의 등록 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem4p5 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제5조제1항. 부동산개발 전문인력의 범위와 교육 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem5p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제5조제2항. 부동산개발 전문인력의 범위와 교육 등 중 ‘3년마다’. -/
abbrev cycle5p2 (years : Nat) : Prop :=
  years = 3

/-- 제5조제3항. 부동산개발 전문인력의 범위와 교육 등 중 ‘3개월 이내’. -/
abbrev bound5p3 (months : Nat) : Prop :=
  months ≤ 3

/-- 제6조. 부동산개발업 등록의 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem6 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제7조제2항. 등록증의 교부 및 변경신청 등 중 ‘30일 이내’. -/
abbrev bound7p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제11조제1항. 부동산개발업의 양도 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem11p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제11조제6항. 부동산개발업의 양도 등 중 ‘3개월 이내’. -/
abbrev bound11p6 (months : Nat) : Prop :=
  months ≤ 3

/-- 제14조. 부동산개발업 양도의 제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem14 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제17조제1호. 등록사업자의 보고의무 등 중 ‘1년 이상’. -/
abbrev bound17i1 (years : Nat) : Prop :=
  years ≥ 1

/-- 제20조제1항. 금지행위 중 각 호의 결합(어느 하나). -/
abbrev anyItem20p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제22조제1항. 시정조치 중 각 호의 결합(어느 하나). -/
abbrev anyItem22p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제22조제2항. 시정조치 중 각 호의 결합(어느 하나). -/
abbrev anyItem22p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제24조제1항. 영업정지 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem24p1 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제24조제1항. 영업정지 등 중 ‘1년 이내’. -/
abbrev bound24p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제24조제2항. 영업정지 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem24p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제24조의2제1항. 과징금 중 ‘1억원 이하’(원 단위). -/
abbrev amount24s2p1 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제25조제1항. 부동산개발업의 등록취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem25p1 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제25조제1항제2호. 부동산개발업의 등록취소 중 ‘3개월 이내’. -/
abbrev bound25p1i2 (months : Nat) : Prop :=
  months ≤ 3

/-- 제25조제1항제6호. 부동산개발업의 등록취소 중 ‘5년 이내’. -/
abbrev bound25p1i6 (years : Nat) : Prop :=
  years ≤ 5

/-- 제25조제1항제7호. 부동산개발업의 등록취소 중 ‘3년 이내’. -/
abbrev bound25p1i7 (years : Nat) : Prop :=
  years ≤ 3

/-- 제25조제1항제7호. 부동산개발업의 등록취소 중 ‘6개월 이상’. -/
abbrev bound25p1i7n2 (months : Nat) : Prop :=
  months ≥ 6

/-- 제25조제2항. 부동산개발업의 등록취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem25p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제27조제1항. 등록사업자의 지위 승계 등 중 ‘1년 이내’. -/
abbrev bound27p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제29조제4항. 협회의 설립 등 중 ‘50인 이상’. -/
abbrev bound29p4 (people : Nat) : Prop :=
  people ≥ 50

/-- 제29조제5항. 협회의 설립 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem29p5 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제31조. 부동산개발업의 사무에 관한 자료 제출 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation31 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제32조. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem32 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제33조. 수수료 중 각 호의 결합(어느 하나). -/
abbrev anyItem33 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제34조제2항. 권한의 위임 및 위탁 중 각 호의 결합(어느 하나). -/
abbrev anyItem34p2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제36조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem36 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제36조. 벌칙 중 ‘3년 이하’. -/
abbrev bound36 (years : Nat) : Prop :=
  years ≤ 3

/-- 제36조. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount36 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제37조. 벌칙 중 ‘2년 이하’. -/
abbrev bound37 (years : Nat) : Prop :=
  years ≤ 2

/-- 제37조. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount37 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제38조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem38 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제38조. 벌칙 중 ‘1년 이하’. -/
abbrev bound38 (years : Nat) : Prop :=
  years ≤ 1

/-- 제38조. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount38 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제39조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare39 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제40조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem40p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제40조제1항. 과태료 중 ‘3천만원 이하’(원 단위). -/
abbrev amount40p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제40조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem40p2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제40조제2항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount40p2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제40조제3항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem40p3 (item1 item1s2 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2 ∨ item3 ∨ item4

/-- 제40조제3항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount40p3 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.RealEstateDevelopment
