import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 국방정보화 기반조성 및 국방정보자원관리에 관한 법률 -/

namespace KoreanLaw.DefenseInformation

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«국방정보» : LegalTerm .defenseInformation :=
  ⟨"국방정보", "제2조제1호", "“국방정보”란 국방을 위하여 광(光) 또는 전자적 방식으로 처리하여 부호ㆍ문자ㆍ음성ㆍ음향 및 영상 등으로 표현한 모든 종류의 자료 또는 지식을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«국방정보화» : LegalTerm .defenseInformation :=
  ⟨"국방정보화", "제2조제2호", "“국방정보화”란 국방정보를 생산ㆍ유통 또는 활용하여 국방 분야의 활동을 가능하게 하거나 효율화를 도모하는 것을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«국방정보통신망» : LegalTerm .defenseInformation :=
  ⟨"국방정보통신망", "제2조제3호", "“국방정보통신망”이란 「전기통신기본법」 제2조제2호에 따른 전기통신설비를 이용하거나 전기통신설비와 컴퓨터 및 컴퓨터의 이용기술을 활용하여 국방정보를 수집ㆍ가공ㆍ저장ㆍ검색ㆍ송신 또는 수신하는 정보통신체제를 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«국방정보시스템» : LegalTerm .defenseInformation :=
  ⟨"국방정보시스템", "제2조제4호", "“국방정보시스템”이란 국방정보의 수집ㆍ가공ㆍ저장ㆍ검색ㆍ송신ㆍ수신 및 그 활용과 관련되는 기기와 소프트웨어의 조직화된 체계를 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«국방정보자원» : LegalTerm .defenseInformation :=
  ⟨"국방정보자원", "제2조제5호", "“국방정보자원”이란 국방정보 및 이와 관련되는 설비(유선ㆍ무선 및 전기통신설비를 포함한다)ㆍ기술ㆍ인력 및 자금 등 국방정보화에 필요한 자원으로서 대통령령으로 정하는 것을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«국방정보보호» : LegalTerm .defenseInformation :=
  ⟨"국방정보보호", "제2조제6호", "“국방정보보호”란 국방정보통신망에 대한 전자적 침해행위의 거부ㆍ정지ㆍ제한ㆍ예방ㆍ대비ㆍ대응ㆍ복구ㆍ확인ㆍ점검ㆍ역추적 및 봉쇄 등 군의 작전능력을 제고하기 위한 모든 활동을 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«국방정보화사업» : LegalTerm .defenseInformation :=
  ⟨"국방정보화사업", "제2조제7호", "“국방정보화사업”이란 국방정보통신망 및 국방정보시스템의 구축ㆍ운영 등에 관한 사업으로서 국방부령으로 정하는 것을 말한다."⟩

/-- 제7조제4항. 설치 선언. -/
def «설치».«국방정보화책임관협의회» : Institution .defenseInformation :=
  ⟨"국방정보화책임관협의회", "제7조제4항", .optional, "국방부장관은 국방 관련 기관의 정보화책임관과 제1항 및 제2항에 따른 정보화책임관으로 구성된 국방정보화책임관협의회를 구성ㆍ운영할 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제9조제1항. 정부의 국방정보화 재원 확보 방안 강구. -/
abbrev funding (planForContinuity planForStability : Prop) : Prop :=
  planForContinuity ∧ planForStability

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제3항. 국방정보화기본계획 중 각 호의 결합(모두). -/
abbrev allItems5p3 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10

/-- 제6조제3항. 추진체계 등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation6p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제11조제2항. 전담기관 중 각 호의 결합(어느 하나). -/
abbrev anyItem11p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제18조제3항. 정보자원의 공유 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation18p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제20조제2항. 국방정보자원에 관한 특별관리 중 각 호의 결합(모두). -/
abbrev allItems20p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4

/-- 제20조제3항. 국방정보자원에 관한 특별관리 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation20p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제24조제2항. 전문기술지원기관 중 각 호의 결합(어느 하나). -/
abbrev anyItem24p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제27조. 비밀유지의 의무 중 각 호의 결합(어느 하나). -/
abbrev anyItem27 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제28조. 벌칙 중 ‘5년 이하’. -/
abbrev bound28 (years : Nat) : Prop :=
  years ≤ 5

/-- 제28조. 벌칙 중 ‘10년 이하’. -/
abbrev bound28n2 (years : Nat) : Prop :=
  years ≤ 10

/-- 제28조. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount28 (won : Nat) : Prop :=
  won ≤ 50000000

end KoreanLaw.DefenseInformation
