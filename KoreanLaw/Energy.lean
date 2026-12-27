import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 에너지법 -/

namespace KoreanLaw.Energy

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«에너지» : LegalTerm .energy :=
  ⟨"에너지", "제2조제1호", "“에너지”란 연료ㆍ열 및 전기를 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«연료» : LegalTerm .energy :=
  ⟨"연료", "제2조제2호", "“연료”란 석유ㆍ가스ㆍ석탄, 그 밖에 열을 발생하는 열원(熱源)을 말한다. 다만, 제품의 원료로 사용되는 것은 제외한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«신ㆍ재생에너지» : LegalTerm .energy :=
  ⟨"신ㆍ재생에너지", "제2조제3호", "“신ㆍ재생에너지”란 「재생에너지 개발ㆍ이용ㆍ보급 촉진법」 제2조제2호에 따른 재생에너지와 「수소경제 육성 및 수소 안전관리에 관한 법률」 제2조제6호 및 제11호에 따른 연료전지등에 활용되는 에너지 및 수소에너지를 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«에너지사용시설» : LegalTerm .energy :=
  ⟨"에너지사용시설", "제2조제4호", "“에너지사용시설”이란 에너지를 사용하는 공장ㆍ사업장 등의 시설이나 에너지를 전환하여 사용하는 시설을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«에너지사용자» : LegalTerm .energy :=
  ⟨"에너지사용자", "제2조제5호", "“에너지사용자”란 에너지사용시설의 소유자 또는 관리자를 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«에너지공급설비» : LegalTerm .energy :=
  ⟨"에너지공급설비", "제2조제6호", "“에너지공급설비”란 에너지를 생산ㆍ전환ㆍ수송 또는 저장하기 위하여 설치하는 설비를 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«에너지공급자» : LegalTerm .energy :=
  ⟨"에너지공급자", "제2조제7호", "“에너지공급자”란 에너지를 생산ㆍ수입ㆍ전환ㆍ수송ㆍ저장 또는 판매하는 사업자를 말한다."⟩

/-- 제2조제7호의2. 정의 선언. -/
def «정의».«에너지이용권» : LegalTerm .energy :=
  ⟨"에너지이용권", "제2조제7호의2", "“에너지이용권”이란 저소득층 등 에너지 이용에서 소외되기 쉬운 계층의 사람이 에너지공급자에게 제시하여 냉방 및 난방 등에 필요한 에너지를 공급받을 수 있도록 일정한 금액이 기재(전자적 또는 자기적 방법에 의한 기록을 포함한다)된 증표를 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«에너지사용기자재» : LegalTerm .energy :=
  ⟨"에너지사용기자재", "제2조제8호", "“에너지사용기자재”란 열사용기자재나 그 밖에 에너지를 사용하는 기자재를 말한다."⟩

/-- 제2조제9호. 정의 선언. -/
def «정의».«열사용기자재» : LegalTerm .energy :=
  ⟨"열사용기자재", "제2조제9호", "“열사용기자재”란 연료 및 열을 사용하는 기기, 축열식 전기기기와 단열성(斷熱性) 자재로서 기후에너지환경부령으로 정하는 것을 말한다."⟩

/-- 제2조제10호. 정의 선언. -/
def «정의».«온실가스» : LegalTerm .energy :=
  ⟨"온실가스", "제2조제10호", "“온실가스”란 「기후위기 대응을 위한 탄소중립ㆍ녹색성장 기본법」 제2조제5호에 따른 온실가스를 말한다."⟩

/-- 제9조제1항. 설치 선언. -/
def «설치».«에너지위원회» : Institution .energy :=
  ⟨"에너지위원회", "제9조제1항", .required, "정부는 주요 에너지정책 및 에너지 관련 계획에 관한 사항을 심의하기 위하여 기후에너지환경부장관 소속으로 에너지위원회(이하 “위원회”라 한다)를 둔다."⟩

/-- 제9조제7항. 설치 선언. -/
def «설치».«전문위원회» : Institution .energy :=
  ⟨"전문위원회", "제9조제7항", .optional, "위원회의 회의에 부칠 안건을 검토하거나 위원회가 위임한 안건을 조사ㆍ연구하기 위하여 분야별 전문위원회를 둘 수 있다."⟩

/-- 제13조제1항. 설치 선언. -/
def «설치».«한국에너지기술평가원» : Institution .energy :=
  ⟨"한국에너지기술평가원", "제13조제1항", .required, "제12조제1항에 따른 에너지기술 개발에 관한 사업(이하 “에너지기술개발사업”이라 한다)의 기획ㆍ평가 및 관리 등을 효율적으로 지원하기 위하여 한국에너지기술평가원(이하 “평가원”이라 한다)을 설립한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제16조의2제2항. 에너지복지 사업 실시 시 정기 실태조사와 공표. 추가 간이조사는 별도다. -/
abbrev survey (program published : Prop) (years : Nat) : Prop :=
  program → years = 3 ∧ published

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제7조제1항. 지역에너지계획의 수립 중 ‘5년 이상’. -/
abbrev bound7p1 (years : Nat) : Prop :=
  years ≥ 5

/-- 제7조제1항. 지역에너지계획의 수립 중 ‘5년마다’. -/
abbrev cycle7p1 (years : Nat) : Prop :=
  years = 5

/-- 제7조제2항. 지역에너지계획의 수립 중 각 호의 결합(모두). -/
abbrev allItems7p2 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7

/-- 제8조제3항. 비상시 에너지수급계획의 수립 등 중 각 호의 결합(모두). -/
abbrev allItems8p3 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6

/-- 제9조제2항. 에너지위원회의 구성 및 운영 중 ‘25명 이내’. -/
abbrev bound9p2 (people : Nat) : Prop :=
  people ≤ 25

/-- 제9조제5항. 에너지위원회의 구성 및 운영 중 ‘5명 이상’. -/
abbrev bound9p5 (people : Nat) : Prop :=
  people ≥ 5

/-- 제11조제1항. 에너지기술개발계획 중 ‘10년 이상’. -/
abbrev bound11p1 (years : Nat) : Prop :=
  years ≥ 10

/-- 제11조제1항. 에너지기술개발계획 중 ‘5년마다’. -/
abbrev cycle11p1 (years : Nat) : Prop :=
  years = 5

/-- 제11조제3항. 에너지기술개발계획 중 각 호의 결합(모두). -/
abbrev allItems11p3 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7

/-- 제12조제1항. 에너지기술 개발 중 각 호의 결합(어느 하나). -/
abbrev anyItem12p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12

/-- 제16조의2제2항. 에너지복지 사업의 실시 등 중 ‘3년마다’. -/
abbrev cycle16s2p2 (years : Nat) : Prop :=
  years = 3

/-- 제16조의2제3항. 에너지복지 사업의 실시 등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation16s2p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제16조의3제2항. 에너지이용권의 발급 등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation16s3p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제16조의3제4항. 에너지이용권의 발급 등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation16s3p4 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제16조의6제1항. 전담기관 지정의 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem16s6p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제16조의7제1항. 과징금처분 중 ‘1천만원 이하’(원 단위). -/
abbrev amount16s7p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제19조제2항. 에너지 관련 통계의 관리ㆍ공표 중 ‘매년’의 주기. -/
abbrev annual19p2 (years : Nat) : Prop :=
  years = 1

/-- 제19조제4항. 에너지 관련 통계의 관리ㆍ공표 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation19p4 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제20조제1항. 국회 보고 중 ‘매년’의 주기. -/
abbrev annual20p1 (years : Nat) : Prop :=
  years = 1

/-- 제20조제2항. 국회 보고 중 각 호의 결합(모두). -/
abbrev allItems20p2 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7

/-- 제21조. 질문 및 조사 중 각 호의 결합(어느 하나). -/
abbrev anyItem21 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제24조. 벌칙 적용에서의 공무원 의제 중 각 호의 결합(어느 하나). -/
abbrev anyItem24 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제25조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem25 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제25조. 벌칙 중 ‘1년 이하’. -/
abbrev bound25 (years : Nat) : Prop :=
  years ≤ 1

/-- 제25조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount25 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제26조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount26p1 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제26조제2항. 과태료 중 ‘100만원 이하’(원 단위). -/
abbrev amount26p2 (won : Nat) : Prop :=
  won ≤ 1000000

end KoreanLaw.Energy
