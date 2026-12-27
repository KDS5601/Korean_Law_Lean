import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 장애인ㆍ노인ㆍ임산부 등의 편의증진 보장에 관한 법률 -/

namespace KoreanLaw.Accessibility

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«장애인등» : LegalTerm .accessibility :=
  ⟨"장애인등", "제2조제1호", "“장애인등”이란 장애인ㆍ노인ㆍ임산부 등 일상생활에서 이동, 시설 이용 및 정보 접근 등에 불편을 느끼는 사람을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«편의시설» : LegalTerm .accessibility :=
  ⟨"편의시설", "제2조제2호", "“편의시설”이란 장애인등이 일상생활에서 이동하거나 시설을 이용할 때 편리하게 하고, 정보에 쉽게 접근할 수 있도록 하기 위한 시설과 설비를 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«시설주» : LegalTerm .accessibility :=
  ⟨"시설주", "제2조제3호", "“시설주”(施設主)란 제7조에 따른 대상시설의 소유자 또는 관리자(해당 대상시설에 대한 관리 의무자가 따로 있는 경우만 해당한다)를 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«시설주관기관» : LegalTerm .accessibility :=
  ⟨"시설주관기관", "제2조제4호", "“시설주관기관”이란 편의시설의 설치와 운영에 관하여 지도하고 감독하는 중앙행정기관의 장과 특별시장ㆍ광역시장ㆍ특별자치시장ㆍ도지사ㆍ특별자치도지사(이하 “시ㆍ도지사”라 한다), 시장ㆍ군수ㆍ구청장(자치구의 구청장을 말한다. 이하 같다) 및 교육감을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«공원» : LegalTerm .accessibility :=
  ⟨"공원", "제2조제5호", "“공원”이란 다음 각 목의 어느 하나에 해당하는 시설을 말한다.\n가. 「자연공원법」 제2조제1호의 자연공원\n나. 「자연공원법」 제2조제10호의 공원시설\n다. 「도시공원 및 녹지 등에 관한 법률」 제2조제3호의 도시공원\n라. 「도시공원 및 녹지 등에 관한 법률」 제2조제4호의 공원시설"⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«공공건물 및 공중이용시설» : LegalTerm .accessibility :=
  ⟨"공공건물 및 공중이용시설", "제2조제6호", "“공공건물 및 공중이용시설”이란 불특정다수가 이용하는 건축물, 시설 및 그 부대시설로서 대통령령으로 정하는 건물과 시설을 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«공동주택» : LegalTerm .accessibility :=
  ⟨"공동주택", "제2조제7호", "“공동주택”이란 「주택법」 제2조제3호의 공동주택을 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«통신시설» : LegalTerm .accessibility :=
  ⟨"통신시설", "제2조제8호", "“통신시설”이란 「전기통신기본법」 제2조제2호의 전기통신설비와 「우편법」 제1조의2제1호의 우편물 등 통신을 이용하는 데에 필요한 시설을 말한다."⟩

/-- 제12조의2제1항. 설치 선언. -/
def «설치».«편의증진심의회» : Institution .accessibility :=
  ⟨"편의증진심의회", "제12조의2제1항", .required, "보건복지부에 장애인등의 편의증진에 관한 중요사항을 심의하기 위하여 편의증진심의회(이하 “심의회”라 한다)를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제9조의3제3항. 형법 제129조부터 제132조까지 적용 시 공무원 의제. 대상은 다음과 같다.
제1항에 따라 확인 업무를 담당하는 법인 또는 단체의 임직원. -/
abbrev briberyStatus (listedPerson treatedAsOfficial : Prop) (criminalArticle : Nat) : Prop :=
  listedPerson ∧ 129 ≤ criminalArticle ∧ criminalArticle ≤ 132 → treatedAsOfficial

/-- 제26조. 법인의 대표자 또는 대리인·사용인·그 밖의 종업원의 업무상 제25조 위반에 대한 법인·개인 벌금형. 행위자 처벌과 별도로 주의·감독 예외를 적용한다. -/
abbrev employerFine (coveredActor onBusiness listedOffense dueCare supervision principalFined :
    Prop) : Prop :=
  coveredActor ∧ onBusiness ∧ listedOffense ∧ ¬(dueCare ∧ supervision) → principalFined

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제6조의2제1항. 편의증진의 날 중 ‘매년’의 주기. -/
abbrev annual6s2p1 (years : Nat) : Prop :=
  years = 1

/-- 제7조. 대상시설 중 각 호의 결합(어느 하나). -/
abbrev anyItem7 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제10조의2제3항. 장애물 없는 생활환경 인증 중 각 호의 결합(어느 하나). -/
abbrev anyItem10s2p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제10조의6. 인증의 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem10s6 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제10조의7제1항. 인증기관 지정의 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem10s7p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제10조의7제1항. 인증기관 지정의 취소 중 ‘1년 이내’. -/
abbrev bound10s7p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제10조의7제1항제4호. 인증기관 지정의 취소 중 ‘2년 이상’. -/
abbrev bound10s7p1i4 (years : Nat) : Prop :=
  years ≥ 2

/-- 제10조의9제2항. 인증 통계의 작성ㆍ관리 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation10s9p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제11조제2항. 실태조사 중 ‘5년마다’. -/
abbrev cycle11p2 (years : Nat) : Prop :=
  years = 5

/-- 제11조제2항. 실태조사 중 ‘매년’의 주기. -/
abbrev annual11p2 (years : Nat) : Prop :=
  years = 1

/-- 제12조제2항. 설치계획의 수립ㆍ시행 및 보고 중 각 호의 결합(모두). -/
abbrev allItems12p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4

/-- 제15조제1항. 적용의 완화 중 각 호의 결합(어느 하나). -/
abbrev anyItem15p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제24조제1항. 이행강제금 중 ‘3천만원 이하’(원 단위). -/
abbrev amount24p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제24조제5항. 이행강제금 중 ‘매년’의 주기. -/
abbrev annual24p5 (years : Nat) : Prop :=
  years = 1

/-- 제25조. 벌칙 중 ‘500만원 이하’(원 단위). -/
abbrev amount25 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제26조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare26 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제27조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem27p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제27조제1항. 과태료 중 ‘200만원 이하’(원 단위). -/
abbrev amount27p1 (won : Nat) : Prop :=
  won ≤ 2000000

/-- 제27조제2항. 과태료 중 ‘100만원 이하’(원 단위). -/
abbrev amount27p2 (won : Nat) : Prop :=
  won ≤ 1000000

/-- 제27조제3항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem27p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제27조제3항. 과태료 중 ‘20만원 이하’(원 단위). -/
abbrev amount27p3 (won : Nat) : Prop :=
  won ≤ 200000

end KoreanLaw.Accessibility
