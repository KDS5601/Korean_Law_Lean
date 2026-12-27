import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 가상융합산업 진흥법 -/

namespace KoreanLaw.VirtualConvergence

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«가상융합세계(메타버스)» : LegalTerm .virtualConvergence :=
  ⟨"가상융합세계(메타버스)", "제2조제1호", "\"가상융합세계(메타버스)\"란 이용자의 오감을 가상공간으로 확장하거나 현실공간과 혼합하여 인간과 디지털 정보 간 상호 작용을 가능하게 하는 기술(이하 \"가상융합기술\"이라 한다)을 바탕으로 다양한 사회적ㆍ경제적ㆍ문화적 활동을 할 수 있도록 구성한 가상의 공간이나 가상과 현실이 결합한 공간(이하 \"가상융합세계\"라 한다)을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«가상융합산업» : LegalTerm .virtualConvergence :=
  ⟨"가상융합산업", "제2조제2호", "\"가상융합산업\"이란 가상융합기술 또는 가상융합세계 관련 서비스나 기기ㆍ상품 등(이하 \"가상융합서비스등\"이라 한다)의 개발ㆍ제작ㆍ출시ㆍ판매ㆍ제공ㆍ임대 등(이하 \"개발등\"이라 한다)과 관련된 산업을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«가상융합사업자» : LegalTerm .virtualConvergence :=
  ⟨"가상융합사업자", "제2조제3호", "\"가상융합사업자\"란 가상융합산업과 관련된 사업을 영위하는 자를 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«이용자» : LegalTerm .virtualConvergence :=
  ⟨"이용자", "제2조제4호", "\"이용자\"란 가상융합사업자가 제공하는 가상융합서비스등을 이용하는 자를 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«임시기준» : LegalTerm .virtualConvergence :=
  ⟨"임시기준", "제2조제5호", "\"임시기준\"이란 가상융합서비스등의 출시ㆍ판매나 이용에 관한 법령의 내용이 명확하지 아니하여 법령의 적용 여부 또는 적용 범위가 불분명한 경우 그에 관한 일관성 있는 법집행을 위하여 임시로 마련한 기준을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제6조제1항. 기본계획의 수립 등 중 ‘3년마다’. -/
abbrev cycle6p1 (years : Nat) : Prop :=
  years = 3

/-- 제6조제3항. 기본계획의 수립 등 중 각 호의 결합(모두). -/
abbrev allItems6p3 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7

/-- 제6조제5항. 기본계획의 수립 등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation6p5 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제8조제3항. 실태조사 등 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation8p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제17조제4항. 전담기관의 지정ㆍ운영 중 각 호의 결합(어느 하나). -/
abbrev anyItem17p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제19조제4항. 지역별 가상융합산업지원센터 중 각 호의 결합(어느 하나). -/
abbrev anyItem19p4 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제19조제4항제2호. 지역별 가상융합산업지원센터 중 ‘6개월 이상’. -/
abbrev bound19p4i2 (months : Nat) : Prop :=
  months ≥ 6

/-- 제34조. 벌칙 적용에서 공무원 의제 중 각 호의 결합(어느 하나). -/
abbrev anyItem34 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

end KoreanLaw.VirtualConvergence
