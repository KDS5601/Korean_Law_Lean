import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 국내입양에 관한 특별법 -/

namespace KoreanLaw.DomesticAdoption

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«아동» : LegalTerm .domesticAdoption :=
  ⟨"아동", "제2조제1호", "\"아동\"이란 「아동복지법」 제3조제1호에 따른 아동을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«보호대상아동» : LegalTerm .domesticAdoption :=
  ⟨"보호대상아동", "제2조제2호", "\"보호대상아동\"이란 「아동복지법」 제3조제4호에 따른 보호대상아동을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«입양아동» : LegalTerm .domesticAdoption :=
  ⟨"입양아동", "제2조제3호", "\"입양아동\"이란 이 법에 따라 입양된 아동을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«국내입양» : LegalTerm .domesticAdoption :=
  ⟨"국내입양", "제2조제4호", "\"국내입양\"이란 양부모가 되려는 사람의 일상거소와 아동의 일상거소가 모두 대한민국에 있어, 입양의 결과로 아동의 일상거소가 다른 국가로 이동하지 아니하는 경우의 입양을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«결연» : LegalTerm .domesticAdoption :=
  ⟨"결연", "제2조제5호", "\"결연(結緣)\"이란 양자가 될 아동에게 양부모관계의 설정을 위하여 그 아동의 양부모가 되려는 사람을 연결하여 지정하는 것을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«임시양육결정» : LegalTerm .domesticAdoption :=
  ⟨"임시양육결정", "제2조제6호", "\"임시양육결정\"이란 가정법원이 제21조에 따른 입양허가 여부 결정 전에 양자가 될 아동을 양부모가 되려는 사람에게 임시로 양육하도록 하는 결정을 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«본국법» : LegalTerm .domesticAdoption :=
  ⟨"본국법", "제2조제7호", "\"본국법\"이란 양부모가 되려는 사람 또는 양자가 될 아동의 「국제사법」 제16조에 따른 본국법을 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«국가아동권리보장원» : LegalTerm .domesticAdoption :=
  ⟨"국가아동권리보장원", "제2조제8호", "\"국가아동권리보장원\"이란 「아동복지법」 제10조의2에 따른 국가아동권리보장원을 말한다."⟩

/-- 제2조제9호. 정의 선언. -/
def «정의».«아동통합정보시스템» : LegalTerm .domesticAdoption :=
  ⟨"아동통합정보시스템", "제2조제9호", "\"아동통합정보시스템\"이란 「아동복지법」 제15조의2에 따른 아동통합정보시스템을 말한다."⟩

/-- 제2조제10호. 정의 선언. -/
def «정의».«입양정보» : LegalTerm .domesticAdoption :=
  ⟨"입양정보", "제2조제10호", "\"입양정보\"란 이 법에 따른 입양 절차의 진행 및 그에 부수되는 기록(문서, 그 밖의 관계 서류 또는 물건, 사진, 영상 녹화물, 전자기록 등 특수매체기록을 포함한다)과 그 절차 진행을 위하여 아동통합정보시스템을 이용하여 전자적인 형태로 작성ㆍ관리되는 정보를 말한다."⟩

/-- 제12조제1항. 설치 선언. -/
def «설치».«입양정책위원회» : Institution .domesticAdoption :=
  ⟨"입양정책위원회", "제12조제1항", .required, "국내입양 활성화 정책에 관한 주요 사항과 입양에 관한 사항을 심의ㆍ의결하기 위하여 「아동복지법」 제10조제4항에 따른 아동정책조정위원회의 특별위원회로 입양정책위원회(이하 \"위원회\"라 한다)를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제10조제1항. 국내입양 활성화 기본계획의 수립ㆍ시행 등 중 ‘5년마다’. -/
abbrev cycle10p1 (years : Nat) : Prop :=
  years = 5

/-- 제10조제2항. 국내입양 활성화 기본계획의 수립ㆍ시행 등 중 각 호의 결합(모두). -/
abbrev allItems10p2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6

/-- 제11조제1항. 국내입양 활성화 시행계획의 수립ㆍ시행 등 중 ‘매년’의 주기. -/
abbrev annual11p1 (years : Nat) : Prop :=
  years = 1

/-- 제12조제3항. 입양정책위원회 중 ‘50명 이내’. -/
abbrev bound12p3 (people : Nat) : Prop :=
  people ≤ 50

/-- 제12조제3항. 입양정책위원회 중 ‘15명 이내’. -/
abbrev bound12p3n2 (people : Nat) : Prop :=
  people ≤ 15

/-- 제12조제3항. 입양정책위원회 중 ‘3분의 2 이상’. -/
abbrev ratio12p3 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제15조제1항제1호. 입양의 의사표시 중 ‘13세 이상’. -/
abbrev bound15p1i1 (age : Nat) : Prop :=
  age ≥ 13

/-- 제15조제1항제2호. 입양의 의사표시 중 ‘13세 미만’. -/
abbrev bound15p1i2 (age : Nat) : Prop :=
  age < 13

/-- 제15조제2항. 입양의 의사표시 중 각 호의 결합(어느 하나). -/
abbrev anyItem15p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제16조제2항. 입양에 대한 친생부모의 동의 중 각 호의 결합(어느 하나). -/
abbrev anyItem16p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제16조제2항제1호. 입양에 대한 친생부모의 동의 중 ‘3년 이상’. -/
abbrev bound16p2i1 (years : Nat) : Prop :=
  years ≥ 3

/-- 제18조제1항. 양부모가 될 자격 등 중 각 호의 결합(모두). -/
abbrev allItems18p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5

/-- 제21조제2항. 가정법원의 입양허가 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation21p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제21조제3항. 가정법원의 입양허가 중 ‘6개월 이내’. -/
abbrev bound21p3 (months : Nat) : Prop :=
  months ≤ 6

/-- 제23조제1항. 임시양육결정의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem23p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제28조제1항. 입양의 취소 중 ‘6개월 이내’. -/
abbrev bound28p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제35조제1항. 관계 기관 등에 대한 협조 요청 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation35p1 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제40조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem40p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제40조제1항. 벌칙 중 ‘3년 이하’. -/
abbrev bound40p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제40조제1항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount40p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제40조제2항. 벌칙 중 ‘1년 이하’. -/
abbrev bound40p2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제40조제2항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount40p2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제40조제3항. 벌칙 중 ‘500만원 이하’(원 단위). -/
abbrev amount40p3 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제41조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare41 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제42조제1항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount42p1 (won : Nat) : Prop :=
  won ≤ 10000000

end KoreanLaw.DomesticAdoption
