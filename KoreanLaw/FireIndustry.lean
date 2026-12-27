import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 소방산업의 진흥에 관한 법률 -/

namespace KoreanLaw.FireIndustry

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«소방산업» : LegalTerm .fireIndustry :=
  ⟨"소방산업", "제2조제1호", "\"소방산업\"이란 다음 각 목의 산업과 이에 필요한 인력 및 장비의 개발 등과 관련된 모든 산업을 말한다.\n가. 「소방시설 설치 및 관리에 관한 법률」 제2조제1항제2호에 따른 소방시설등(이하 \"소방시설등\"이라 한다)을 제조ㆍ판매하는 업(業)\n나. 「소방시설 설치 및 관리에 관한 법률」 제29조제1항에 따른 소방시설관리업\n다. 「소방시설공사업법」 제2조제1항제1호에 따른 소방시설업\n라. 「위험물안전관리법」 제2조제1항제1호에 따른 위험물을 운반하는 용기를 제작ㆍ판매하는 업\n마. 「위험물안전관리법」 제2조제1항제6호에 따른 제조소등을 설계ㆍ시공하는 업\n바. 「위험물안전관리법」 제8조제1항에 따른 위험물탱크를 제작ㆍ판매하는 업"⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«소방사업자» : LegalTerm .fireIndustry :=
  ⟨"소방사업자", "제2조제2호", "\"소방사업자\"란 소방산업과 관련된 경제활동을 영위하는 사람을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«소방장비» : LegalTerm .fireIndustry :=
  ⟨"소방장비", "제2조제3호", "\"소방장비\"란 「소방장비관리법」 제2조제1호에 따른 소방장비를 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«소방산업지역정보표준시스템» : LegalTerm .fireIndustry :=
  ⟨"소방산업지역정보표준시스템", "제2조제4호", "\"소방산업지역정보표준시스템\"이란 소방산업지역정보시스템을 지방자치단체 및 기업체 등의 정보시스템과 연계하는데 필요한 소프트웨어, 하드웨어 등에 관하여 표준을 정한 정보시스템을 말한다."⟩

/-- 제12조제1항. 설치 선언. -/
def «설치».«소방산업진흥정책심의위원회» : Institution .fireIndustry :=
  ⟨"소방산업진흥정책심의위원회", "제12조제1항", .required, "소방산업의 진흥에 관한 중요 사항을 심의하기 위하여 소방청장 소속으로 소방산업진흥정책심의위원회(이하 \"위원회\"라 한다)를 둔다."⟩

/-- 제12조제4항. 설치 선언. -/
def «설치».«전문위원회» : Institution .fireIndustry :=
  ⟨"전문위원회", "제12조제4항", .optional, "위원회는 그 효율적인 운영을 위하여 분야별로 전문위원회를 구성ㆍ운영할 수 있다."⟩

/-- 제14조제1항. 설치 선언. -/
def «설치».«한국소방산업기술원» : Institution .fireIndustry :=
  ⟨"한국소방산업기술원", "제14조제1항", .optional, "소방청장은 소방산업의 진흥ㆍ발전을 효율적으로 지원하기 위하여 한국소방산업기술원(이하 \"기술원\"이라 한다)을 설립할 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제4조제1항. 기본계획의 수립. 5년 단위의 수립 의무에 한정하며 계획 내용과 절차는 별도로 확인한다. -/
abbrev planningDuty (drawnUp : Prop) (cycleYears : Nat) : Prop :=
  cycleYears = 5 ∧ drawnUp

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조제1항. 기본계획의 수립 중 ‘5년마다’. -/
abbrev cycle4p1 (years : Nat) : Prop :=
  years = 5

/-- 제4조제2항. 기본계획의 수립 중 각 호의 결합(모두). -/
abbrev allItems4p2 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8

/-- 제5조제1항. 시행계획의 수립 중 ‘매년’의 주기. -/
abbrev annual5p1 (years : Nat) : Prop :=
  years = 1

/-- 제16조제1항. 소방산업의 수요 조사 및 공개 중 ‘매년’의 주기. -/
abbrev annual16p1 (years : Nat) : Prop :=
  years = 1

/-- 제17조의2제2항. 소방사업자의 손해배상책임을 위한 보험 또는 공제의 가입 중 각 호의 결합(어느 하나). -/
abbrev anyItem17s2p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제18조의2제2항. 소방산업에 관한 통계조사 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation18s2p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제23조제4항. 소방산업공제조합의 설립 중 ‘3개월 이내’. -/
abbrev bound23p4 (months : Nat) : Prop :=
  months ≤ 3

end KoreanLaw.FireIndustry
