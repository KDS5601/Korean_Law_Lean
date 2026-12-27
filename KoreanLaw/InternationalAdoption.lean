import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 국제입양에 관한 법률 -/

namespace KoreanLaw.InternationalAdoption

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«협약» : LegalTerm .internationalAdoption :=
  ⟨"협약", "제2조제1호", "\"협약\"이란 「국제입양에서 아동의 보호 및 협력에 관한 협약」을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«아동» : LegalTerm .internationalAdoption :=
  ⟨"아동", "제2조제2호", "\"아동\"이란 「아동복지법」 제3조제1호에 따른 아동을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«출신국» : LegalTerm .internationalAdoption :=
  ⟨"출신국", "제2조제3호", "\"출신국\"이란 양자가 될 아동의 일상거소가 있는 국가를 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«입양국» : LegalTerm .internationalAdoption :=
  ⟨"입양국", "제2조제4호", "\"입양국\"이란 양부모가 될 사람의 일상거소가 있는 국가를 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«중앙당국» : LegalTerm .internationalAdoption :=
  ⟨"중앙당국", "제2조제5호", "\"중앙당국\"이란 협약이 부과한 의무를 이행하기 위하여 협약 제6조에 따라 지정된 각 체약국의 국가기관 또는 협약 비체약국에서 입양을 관장하는 정부부처 또는 해당 권한을 부여받은 권한 있는 기관을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«국제입양» : LegalTerm .internationalAdoption :=
  ⟨"국제입양", "제2조제6호", "\"국제입양\"이란 다음 각 목의 어느 하나에 해당하는 입양을 말한다.\n가. 외국(협약 체약국과 협약 비체약국 모두를 포함한다. 이하 같다)으로의 입양: 양부모가 되려는 사람의 쌍방 또는 일방의 일상거소가 외국에 있고, 아동이 입양되기 위하여 또는 입양의 결과로 일상거소를 대한민국에서 외국으로 이동하는 경우의 입양\n나. 국내로의 입양: 양부모가 되려는 사람의 쌍방 또는 일방의 일상거소가 대한민국에 있고, 아동이 입양되기 위하여 또는 입양의 결과로 일상거소를 외국에서 대한민국으로 이동하는 경우의 입양"⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«결연» : LegalTerm .internationalAdoption :=
  ⟨"결연", "제2조제7호", "\"결연(結緣)\"이란 양자가 될 아동에게 양부모관계의 설정을 위하여 그 아동의 양부모가 되려는 사람을 연결하여 지정하는 것을 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«본국법» : LegalTerm .internationalAdoption :=
  ⟨"본국법", "제2조제8호", "\"본국법\"이란 양부모가 될 사람 또는 양자가 될 아동의 「국제사법」 제16조에 따른 본국법을 말한다."⟩

/-- 제2조제9호. 정의 선언. -/
def «정의».«국가아동권리보장원» : LegalTerm .internationalAdoption :=
  ⟨"국가아동권리보장원", "제2조제9호", "\"국가아동권리보장원\"이란 「아동복지법」 제10조의2에 따른 국가아동권리보장원을 말한다."⟩

/-- 제2조제10호. 정의 선언. -/
def «정의».«아동통합정보시스템» : LegalTerm .internationalAdoption :=
  ⟨"아동통합정보시스템", "제2조제10호", "\"아동통합정보시스템\"이란 「아동복지법」 제15조의2에 따른 아동통합정보시스템을 말한다."⟩

/-- 제2조제11호. 정의 선언. -/
def «정의».«위원회» : LegalTerm .internationalAdoption :=
  ⟨"위원회", "제2조제11호", "\"위원회\"란 「국내입양에 관한 특별법」 제12조에 따른 입양정책위원회를 말한다."⟩

/-- 제2조제12호. 정의 선언. -/
def «정의».«입양정보» : LegalTerm .internationalAdoption :=
  ⟨"입양정보", "제2조제12호", "\"입양정보\"란 이 법에 따른 입양 절차의 진행 및 그에 부수되는 기록(문서, 그 밖의 관계 서류 또는 물건, 사진, 영상 녹화물, 전자기록 등 특수매체기록을 포함한다)과 그 절차 진행을 위하여 아동통합정보시스템을 이용하여 전자적인 형태로 작성ㆍ관리되는 정보를 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제7조제1항. 양자가 될 자격 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem7p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제11조제5항. 중앙당국 간 협의 중 각 호의 결합(어느 하나). -/
abbrev anyItem11p5 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제12조제2항. 가정법원의 입양허가 중 ‘6개월 이내’. -/
abbrev bound12p2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제12조제3항. 가정법원의 입양허가 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation12p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제21조제2항. 중앙당국 간 협의 중 각 호의 결합(어느 하나). -/
abbrev anyItem21p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제28조제1항. 관계 기관 등에 대한 협조 요청 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation28p1 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제34조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem34p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제34조제1항. 벌칙 중 ‘3년 이하’. -/
abbrev bound34p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제34조제1항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount34p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제34조제2항. 벌칙 중 ‘500만원 이하’(원 단위). -/
abbrev amount34p2 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제35조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare35 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

end KoreanLaw.InternationalAdoption
