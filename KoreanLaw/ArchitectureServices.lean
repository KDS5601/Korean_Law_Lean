import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 건축서비스산업 진흥법 -/

namespace KoreanLaw.ArchitectureServices

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1항제1호. 정의 선언. -/
def «정의».«건축서비스» : LegalTerm .architectureServices :=
  ⟨"건축서비스", "제2조제1항제1호", "\"건축서비스\"란 건축물과 공간환경(이하 \"건축물등\"이라 한다)을 조성하는 데에 요구되는 연구, 조사, 자문, 지도, 기획, 계획, 분석, 개발, 설계, 감리, 안전성 검토, 건설관리, 유지관리, 감정 등의 행위를 말한다."⟩

/-- 제2조제1항제1호의2. 정의 선언. -/
def «정의».«건축기획» : LegalTerm .architectureServices :=
  ⟨"건축기획", "제2조제1항제1호의2", "\"건축기획\"이란 건축사업의 효율성을 높이고 건축물등의 공공적 가치와 디자인 품격을 향상시키기 위하여 건축물등의 설계 전에 사업의 필요성 검토 및 입지 선정, 발주방식 및 디자인관리방안 검토, 공간구성 및 운영계획 등에 관한 사전전략 수립 등을 하는 것을 말한다."⟩

/-- 제2조제1항제2호. 정의 선언. -/
def «정의».«건축서비스산업» : LegalTerm .architectureServices :=
  ⟨"건축서비스산업", "제2조제1항제2호", "\"건축서비스산업\"이란 건축서비스 활동을 통하여 경제적 또는 사회적 부가가치를 창출하는 산업을 말한다."⟩

/-- 제2조제1항제3호. 정의 선언. -/
def «정의».«건축서비스사업» : LegalTerm .architectureServices :=
  ⟨"건축서비스사업", "제2조제1항제3호", "\"건축서비스사업\"이란 건축서비스 활동을 수행하는 사업을 말한다."⟩

/-- 제2조제1항제4호. 정의 선언. -/
def «정의».«건축서비스사업자» : LegalTerm .architectureServices :=
  ⟨"건축서비스사업자", "제2조제1항제4호", "\"건축서비스사업자\"란 건축서비스사업을 영위하는 자를 말한다."⟩

/-- 제2조제1항제5호. 정의 선언. -/
def «정의».«공공기관» : LegalTerm .architectureServices :=
  ⟨"공공기관", "제2조제1항제5호", "\"공공기관\"이란 다음 각 목의 어느 하나에 해당하는 기관 또는 단체를 말한다.\n가. 국가기관\n나. 지방자치단체\n다. 「공공기관의 운영에 관한 법률」 제4조제1항에 따른 공공기관\n라. 「지방공기업법」에 따른 지방공기업"⟩

/-- 제2조제1항제6호. 정의 선언. -/
def «정의».«공공건축» : LegalTerm .architectureServices :=
  ⟨"공공건축", "제2조제1항제6호", "\"공공건축\"이란 공공기관이 건축하거나 조성하는 건축물 또는 공간환경을 말한다."⟩

/-- 제22조의3제1항. 설치 선언. -/
def «설치».«공공건축심의위원회» : Institution .architectureServices :=
  ⟨"공공건축심의위원회", "제22조의3제1항", .qualified, "공공건축 사업의 건축기획에 관한 사항을 심의하거나 자문 등에 응하기 위하여 공공기관에 공공건축심의위원회를 둔다. 다만, 공공기관에 공공건축심의위원회를 설치ㆍ운영하기 어려운 경우에는 다음 각 호의 구분에 따른 위원회가 공공건축심의위원회의 기능을 대신할 수 있다.\n1. 국가기관 또는 「공공기관의 운영에 관한 법률」 제4조제1항에 따른 공공기관의 경우: 「건축법」 제4조제1항에 따라 국토교통부장관이 두는 건축위원회\n2. 지방자치단체 또는 「지방공기업법」에 따른 지방공기업의 경우: 「건축기본법」 제18조에 따른 지역건축위원회. 다만, 지역건축위원회가 설치되지 아니한 경우에는 「건축법」 제4조제1항에 따라 시ㆍ도지사 및 시장ㆍ군수ㆍ구청장(자치구의 구청장을 말한다. 이하 같다)이 두는 건축위원회가 대신할 수 있다."⟩

/-- 제24조의2제1항. 설치 선언. -/
def «설치».«지역 공공건축지원센터» : Institution .architectureServices :=
  ⟨"지역 공공건축지원센터", "제24조의2제1항", .optional, "시ㆍ도지사 또는 시장ㆍ군수ㆍ구청장은 지역 공공건축지원센터를 설치ㆍ운영할 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제25조제1항. 기존 기관의 지정과 구별하여 신설 시 두 장관과 사전 협의할 의무. -/
abbrev newInstitute (establish consultedFinance consultedBudget : Prop) : Prop :=
  establish → consultedFinance ∧ consultedBudget

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제1항. 건축서비스산업 진흥 기본계획의 수립 등 중 ‘5년마다’. -/
abbrev cycle5p1 (years : Nat) : Prop :=
  years = 5

/-- 제5조제2항. 건축서비스산업 진흥 기본계획의 수립 등 중 각 호의 결합(모두). -/
abbrev allItems5p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10 ∧ item11

/-- 제5조제4항. 건축서비스산업 진흥 기본계획의 수립 등 중 ‘매년’의 주기. -/
abbrev annual5p4 (years : Nat) : Prop :=
  years = 1

/-- 제8조제2항. 건축서비스산업 정보체계의 구축 중 각 호의 결합(모두). -/
abbrev allItems8p2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6

/-- 제17조제1항. 진흥시설의 지정 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem17p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제22조의2제5항. 공공건축 건축기획의 수행 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem22s2p5 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제23조제5항. 공공건축 사업계획에 대한 사전검토 등 중 ‘30일 이내’. -/
abbrev bound23p5 (days : Nat) : Prop :=
  days ≤ 30

/-- 제27조제2항. 자료의 제공요청 등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation27p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제30조. 비밀 엄수의 의무 중 각 호의 결합(어느 하나). -/
abbrev anyItem30 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제33조. 자료제출 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation33 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제35조. 벌칙 적용에서의 공무원 의제 중 각 호의 결합(어느 하나). -/
abbrev anyItem35 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제36조. 벌칙 중 ‘2년 이하’. -/
abbrev bound36 (years : Nat) : Prop :=
  years ≤ 2

/-- 제36조. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount36 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제37조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem37p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제37조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount37p1 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.ArchitectureServices
