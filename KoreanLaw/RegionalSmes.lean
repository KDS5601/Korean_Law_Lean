import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 지역중소기업 육성 및 혁신촉진 등에 관한 법률 -/

namespace KoreanLaw.RegionalSmes

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«지역중소기업» : LegalTerm .regionalSmes :=
  ⟨"지역중소기업", "제2조제1호", "“지역중소기업”이란 다음 각 목의 어느 하나에 해당하는 자로서 본사ㆍ주사무소 또는 사업장 중 어느 하나가 특별시ㆍ광역시ㆍ특별자치시ㆍ도 또는 특별자치도(이하 “시ㆍ도”라 한다)의 관할구역에 있는 자를 말한다.\n가. 「중소기업기본법」 제2조에 따른 중소기업자\n나. 「중소기업협동조합법」 제3조제1항제1호부터 제3호까지의 규정에 따른 중소기업협동조합"⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«지역혁신 선도기업» : LegalTerm .regionalSmes :=
  ⟨"지역혁신 선도기업", "제2조제2호", "“지역혁신 선도기업”이란 지역의 산업과 경제활성화를 선도하는 지역중소기업으로서 제12조에 따라 선정된 기업을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«지역중소기업 스마트혁신지구» : LegalTerm .regionalSmes :=
  ⟨"지역중소기업 스마트혁신지구", "제2조제3호", "“지역중소기업 스마트혁신지구”란 지역중소기업의 육성 및 혁신촉진과 이를 통한 해당 지역의 활력 회복 등을 위하여 제15조에 따라 지정된 지역을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«지역중소기업 육성ㆍ혁신 관련 주체» : LegalTerm .regionalSmes :=
  ⟨"지역중소기업 육성ㆍ혁신 관련 주체", "제2조제4호", "“지역중소기업 육성ㆍ혁신 관련 주체”란 지역중소기업의 육성 및 혁신촉진 등과 관계되는 제반 업무를 수행하는 다음 각 목의 어느 하나에 해당하는 주체를 말한다.\n가. 「공공기관의 운영에 관한 법률」 제4조에 따른 공공기관 및 「지방공기업법」에 따른 지방공기업(이하 “공공기관등”이라 한다)\n나. 「고등교육법」 제2조에 따른 대학ㆍ산업대학ㆍ전문대학 또는 기술대학\n다. 국공립연구기관, 「특정연구기관 육성법」 제2조에 따른 특정연구기관, 「과학기술분야 정부출연연구기관 등의 설립ㆍ운영 및 육성에 관한 법률」 제2조에 따른 과학기술분야 정부출연연구기관, 「산업기술혁신 촉진법」 제42조에 따른 전문생산기술연구소 및 「민법」 또는 다른 법률에 따라 설립된 산업기술 분야의 법인인 연구기관\n라. 그 밖에 대통령령으로 정하는 지역중소기업의 육성 및 혁신촉진을 위한 법인 또는 단체"⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«중소기업특별지원지역» : LegalTerm .regionalSmes :=
  ⟨"중소기업특별지원지역", "제2조제5호", "“중소기업특별지원지역”이란 지역경제여건 등으로 해당 지역중소기업의 경영환경이 악화되거나 악화될 우려가 있어 정부의 지원이 필요한 지역으로서 제23조에 따라 지정되는 지역을 말한다."⟩

/-- 제10조제1항. 설치 선언. -/
def «설치».«지역중소기업 정책협의회» : Institution .regionalSmes :=
  ⟨"지역중소기업 정책협의회", "제10조제1항", .required, "지역중소기업의 육성 및 혁신촉진과 관련된 주요 정책 및 계획과 그 이행에 관한 사항을 심의ㆍ조정하기 위하여 중소벤처기업부에 지역중소기업 정책협의회(이하 “협의회”라 한다)를 둔다."⟩

/-- 제10조제5항. 설치 선언. -/
def «설치».«실무협의회» : Institution .regionalSmes :=
  ⟨"실무협의회", "제10조제5항", .optional, "제2항 각 호의 사항에 대한 협의회의 심의ㆍ조정을 효율적으로 지원하기 위하여 실무협의회를 둘 수 있다."⟩

/-- 제10조제6항. 설치 선언. -/
def «설치».«지원협의회» : Institution .regionalSmes :=
  ⟨"지원협의회", "제10조제6항", .optional, "제2항에 따른 협의회의 업무를 지원하고 육성계획을 원활하게 추진하기 위하여 대통령령으로 정하는 바에 따라 각 지역별 지역중소기업 지원협의회를 둘 수 있다."⟩

/-- 제20조제2항. 설치 선언. -/
def «설치».«지역협동기술지원센터» : Institution .regionalSmes :=
  ⟨"지역협동기술지원센터", "제20조제2항", .optional, "중소벤처기업부장관은 지역협동기술향상활동을 지원하기 위하여 대통령령으로 정하는 공업계통의 국공립연구기관에 지역협동기술지원센터를 설치할 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제10조제3항. 지역중소기업 정책협의회. 위원장 포함 구성 인원에 한정한다. -/
abbrev board (members chairs : Nat) : Prop :=
  chairs = 1 ∧ chairs ≤ members ∧ members ≤ 30

/-- 제34조. 형법 제129조부터 제132조까지 적용 시 공무원 의제. 대상은 다음과 같다.
제33조제2항에 따라 위탁받은 업무에 종사하는 기관 또는 단체의 임직원. -/
abbrev briberyStatus (listedPerson treatedAsOfficial : Prop) (criminalArticle : Nat) : Prop :=
  listedPerson ∧ 129 ≤ criminalArticle ∧ criminalArticle ≤ 132 → treatedAsOfficial

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제4항. 기본지침 중 ‘매년’의 주기. -/
abbrev annual5p4 (years : Nat) : Prop :=
  years = 1

/-- 제6조제1항. 육성계획의 수립 중 ‘매년’의 주기. -/
abbrev annual6p1 (years : Nat) : Prop :=
  years = 1

/-- 제6조제2항. 육성계획의 수립 중 각 호의 결합(모두). -/
abbrev allItems6p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 item13 item14 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10 ∧ item11 ∧ item12 ∧ item13 ∧ item14

/-- 제6조제4항. 육성계획의 수립 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation6p4 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제9조제1항. 육성계획의 성과 분석 등 중 ‘매년’의 주기. -/
abbrev annual9p1 (years : Nat) : Prop :=
  years = 1

/-- 제10조제3항. 지역중소기업 정책협의회 중 ‘30명 이내’. -/
abbrev bound10p3 (people : Nat) : Prop :=
  people ≤ 30

/-- 제13조제1항. 지역혁신 선도기업 선정의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem13p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제16조. 혁신지구의 지정 해제 중 각 호의 결합(어느 하나). -/
abbrev anyItem16 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제17조제2항. 혁신지구육성시책 중 각 호의 결합(모두). -/
abbrev allItems17p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10 ∧ item11 ∧ item12

/-- 제23조제1항. 중소기업특별지원지역의 지정 중 각 호의 결합(어느 하나). -/
abbrev anyItem23p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제28조제1항. 인력개발 및 지역정착 중 각 호의 결합(어느 하나). -/
abbrev anyItem28p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제29조제1항제1호. 향토기업에 대한 금융 지원 중 ‘20년 이상’. -/
abbrev bound29p1i1 (years : Nat) : Prop :=
  years ≥ 20

/-- 제29조제1항제2호. 향토기업에 대한 금융 지원 중 ‘20명 이상’. -/
abbrev bound29p1i2 (people : Nat) : Prop :=
  people ≥ 20

/-- 제31조제3항. 지역중소기업 전문연구기관의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem31p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제32조제3항. 지역중소기업 전담관리기관의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem32p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제35조. 벌칙 중 ‘1년 이하’. -/
abbrev bound35 (years : Nat) : Prop :=
  years ≤ 1

/-- 제35조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount35 (won : Nat) : Prop :=
  won ≤ 10000000

end KoreanLaw.RegionalSmes
