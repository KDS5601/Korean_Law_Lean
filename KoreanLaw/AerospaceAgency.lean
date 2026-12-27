import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 우주항공청의 설치 및 운영에 관한 특별법 -/

namespace KoreanLaw.AerospaceAgency

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«우주» : LegalTerm .aerospaceAgency :=
  ⟨"우주", "제2조제1호", "\"우주\"란 「우주개발 진흥법」 제2조제1호나목의 우주공간을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«항공» : LegalTerm .aerospaceAgency :=
  ⟨"항공", "제2조제2호", "\"항공\"이란 항공기(「항공우주산업개발 촉진법」 제2조제2호에 따른 항공기를 말한다)를 이용하여 공중을 비행하는 활동을 말한다. 다만, 다음 각 목의 활동은 제외한다.\n가. 「항공안전법」 제2조제5호의 항공업무에 관한 활동\n나. 「항공안전법」 제46조에 따른 항공기 조종연습\n다. 「항공안전법」 제47조에 따른 항공교통관제연습"⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«우주항공산업» : LegalTerm .aerospaceAgency :=
  ⟨"우주항공산업", "제2조제3호", "\"우주항공산업\"이란 「항공우주산업개발 촉진법」 제2조제1호에 따른 항공우주산업을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«우주항공기술» : LegalTerm .aerospaceAgency :=
  ⟨"우주항공기술", "제2조제4호", "\"우주항공기술\"이란 「항공우주산업개발 촉진법」 제2조제6호에 따른 항공우주과학기술을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«우주위험» : LegalTerm .aerospaceAgency :=
  ⟨"우주위험", "제2조제5호", "\"우주위험\"이란 「우주개발 진흥법」 제2조제6호에 따른 우주위험을 말한다."⟩

/-- 제6조제1항. 설치 선언. -/
def «설치».«우주항공청» : Institution .aerospaceAgency :=
  ⟨"우주항공청", "제6조제1항", .required, "우주항공기술의 확보, 우주항공산업의 진흥 및 우주위험에의 대비에 관한 사무를 수행하기 위하여 과학기술정보통신부장관 소속으로 우주항공청을 둔다."⟩

/-- 제13조제1항. 설치 선언. -/
def «설치».«우주항공청윤리위원회» : Institution .aerospaceAgency :=
  ⟨"우주항공청윤리위원회", "제13조제1항", .required, "다음 각 호의 사항을 심의하기 위하여 우주항공청에 우주항공청윤리위원회(이하 \"윤리위원회\"라 한다)를 둔다.\n1. 제14조제1항에 따른 주식 보유의 필요성 및 주식 매각이 어려운 사유에 해당하는지 여부의 결정\n2. 제15조제1항에 따른 취업제한 여부의 확인 또는 취업승인\n3. 제15조제2항에 따른 취급승인"⟩

/-- 제19조제1항. 설치 선언. -/
def «설치».«한국항공우주연구원» : Institution .aerospaceAgency :=
  ⟨"한국항공우주연구원", "제19조제1항", .required, "우주항공청장은 항공우주과학기술의 연구개발을 위하여 한국항공우주연구원(이하 \"항공우주연구원\"이라 한다)을 설립한다."⟩

/-- 제20조제1항. 설치 선언. -/
def «설치».«한국천문연구원» : Institution .aerospaceAgency :=
  ⟨"한국천문연구원", "제20조제1항", .required, "우주항공청장은 천문우주과학기술의 연구개발을 위하여 한국천문연구원(이하 \"천문연구원\"이라 한다)을 설립한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제14조제5항. 제3항 단서에 따라 보유 주식 관련 직무에 관여한 재산공개대상임기제공무원의 분기 종료 후 신고. -/
abbrev stockReport (ownStock relatedPartyStock reportedToHead : Prop) (days : Nat) : Prop :=
  ownStock ∨ relatedPartyStock → reportedToHead ∧ days ≤ 10

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제11조제2항. 파견 및 겸직에 관한 특례 중 각 호의 결합(모두). -/
abbrev allItems11p2 (item1 item2 : Prop) : Prop :=
  item1 ∧ item2

/-- 제12조제1항. 임기제공무원의 면직에 관한 특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem12p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제13조제2항. 우주항공청윤리위원회 중 ‘13명 이내’. -/
abbrev bound13p2 (people : Nat) : Prop :=
  people ≤ 13

/-- 제15조제2항. 퇴직공무원의 취업제한 및 업무취급 제한의 특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem15p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제17조제3항. 우주항공진흥기금의 설치 중 각 호의 결합(어느 하나). -/
abbrev anyItem17p3 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제24조제1항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount24p1 (won : Nat) : Prop :=
  won ≤ 3000000

end KoreanLaw.AerospaceAgency
