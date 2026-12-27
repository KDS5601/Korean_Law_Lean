import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 영화 및 비디오물의 진흥에 관한 법률 -/

namespace KoreanLaw.Films

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«영화» : LegalTerm .films :=
  ⟨"영화", "제2조제1호", "“영화”라 함은 연속적인 영상이 필름 또는 디스크 등의 디지털 매체에 담긴 저작물로서 영화상영관 등의 장소 또는 시설에서 공중(公衆)에게 관람하게 할 목적으로 제작한 것을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«영화산업» : LegalTerm .films :=
  ⟨"영화산업", "제2조제2호", "“영화산업”이라 함은 영화의 제작ㆍ활용ㆍ유통ㆍ보급ㆍ수출ㆍ수입 등에 관련된 산업을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«한국영화» : LegalTerm .films :=
  ⟨"한국영화", "제2조제3호", "“한국영화”라 함은 국내에 주된 사업소를 둔 자(법인을 포함한다)가 제작한 영화와 제27조에 따라 한국영화로 인정받은 영화를 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«공동제작영화» : LegalTerm .films :=
  ⟨"공동제작영화", "제2조제4호", "“공동제작영화”라 함은 한국영화제작업자와 외국영화제작업자가 공동으로 제작한 영화 중 문화체육관광부령으로 정하는 바에 따라 공동으로 제작비용을 출자하여 제작한 영화를 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«애니메이션(animation) 영화» : LegalTerm .films :=
  ⟨"애니메이션(animation) 영화", "제2조제5호", "“애니메이션(animation) 영화”라 함은 실물의 세계 또는 상상의 세계를 가공하여 현실과 유사한 동적 감각을 느낄 수 있도록 인력 또는 기술력을 이용하여 표현한 영화를 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«소형영화» : LegalTerm .films :=
  ⟨"소형영화", "제2조제6호", "“소형영화”라 함은 16밀리미터 이하의 필름을 사용하여 제작한 영화 및 디지털 매체를 사용하여 제작한 영화로서 문화체육관광부령으로 정하는 영화를 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«단편영화» : LegalTerm .films :=
  ⟨"단편영화", "제2조제7호", "“단편영화”라 함은 상영시간이 40분을 넘지 아니하는 영화를 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«상영» : LegalTerm .films :=
  ⟨"상영", "제2조제8호", "“상영”이라 함은 영화를 공중에게 관람하도록 하는 행위를 말한다."⟩

/-- 제2조제9호. 정의 선언. -/
def «정의».«영화업자» : LegalTerm .films :=
  ⟨"영화업자", "제2조제9호", "“영화업자”라 함은 영리를 목적으로 하는 자로서 다음 각 목의 어느 하나에 해당하는 자를 말한다.\n가. 영화제작업자 : 영화제작을 업으로 하는 자\n나. 영화수입업자 : 영화수입을 업으로 하는 자\n다. 영화배급업자 : 영화배급을 업으로 하는 자\n라. 영화상영업자 : 영화상영을 업으로 하는 자"⟩

/-- 제2조제10호. 정의 선언. -/
def «정의».«영화상영관» : LegalTerm .films :=
  ⟨"영화상영관", "제2조제10호", "“영화상영관”이라 함은 영리를 목적으로 영화를 상영하는 장소 또는 시설을 말한다. 다만, 연간 영화상영일수가 대통령령으로 정하는 일수의 범위 이내인 장소 또는 시설(이하 “비상설상영장”이라 한다)은 제외한다."⟩

/-- 제2조제11호. 정의 선언. -/
def «정의».«제한상영관» : LegalTerm .films :=
  ⟨"제한상영관", "제2조제11호", "“제한상영관”이라 함은 영화상영관 중 제29조제2항제5호에 따른 제한상영가(制限上映可) 영화를 상영하는 영화상영관을 말한다."⟩

/-- 제2조제12호. 정의 선언. -/
def «정의».«비디오물» : LegalTerm .films :=
  ⟨"비디오물", "제2조제12호", "“비디오물”이라 함은 연속적인 영상이 테이프 또는 디스크 등의 디지털 매체나 장치에 담긴 저작물로서 기계ㆍ전기ㆍ전자 또는 통신장치에 의하여 재생되어 볼 수 있거나 보고 들을 수 있도록 제작된 것을 말한다. 다만, 다음 각 목의 어느 하나에 해당하는 것은 제외한다.\n가. 「게임산업진흥에 관한 법률」제2조제1호에 따른 게임물\n나. 컴퓨터프로그램에 의한 것(영화가 수록되어 있지 아니한 것에 한정한다)"⟩

/-- 제2조제12호의2. 정의 선언. -/
def «정의».«온라인비디오물» : LegalTerm .films :=
  ⟨"온라인비디오물", "제2조제12호의2", "“온라인비디오물”이란 「정보통신망 이용촉진 및 정보보호 등에 관한 법률」 제2조제1항제1호에 따른 정보통신망(이하 “정보통신망”이라 한다)을 통하여 시청에 제공할 수 있도록 제작된 비디오물을 말한다."⟩

/-- 제2조제13호. 정의 선언. -/
def «정의».«비디오산업» : LegalTerm .films :=
  ⟨"비디오산업", "제2조제13호", "“비디오산업”이라 함은 비디오물의 제작ㆍ활용ㆍ유통ㆍ공급ㆍ수출ㆍ수입 등에 관련된 산업을 말한다."⟩

/-- 제2조제14호. 정의 선언. -/
def «정의».«비디오물제작업» : LegalTerm .films :=
  ⟨"비디오물제작업", "제2조제14호", "“비디오물제작업”이라 함은 비디오물을 제작하거나 복제하는 영업을 말한다."⟩

/-- 제2조제15호. 정의 선언. -/
def «정의».«비디오물배급업» : LegalTerm .films :=
  ⟨"비디오물배급업", "제2조제15호", "“비디오물배급업”이라 함은 비디오물을 수입(원판수입을 포함한다)하거나 그 저작권을 소유ㆍ관리하여 비디오물을 판매하거나 대여하는 업을 하는 자에게 공급하는 영업을 말한다."⟩

/-- 제2조제16호. 정의 선언. -/
def «정의».«비디오물시청제공업» : LegalTerm .films :=
  ⟨"비디오물시청제공업", "제2조제16호", "“비디오물시청제공업”이라 함은 다음 각 목의 어느 하나에 해당하는 영업을 말한다.\n가. 비디오물감상실업 : 다수의 구획된 시청실과 비디오물 시청기자재를 갖추고 비디오물을 공중의 시청에 제공(이용자가 직접 시청시설을 작동하여 이용하는 경우를 포함한다)하는 영업\n나. 비디오물소극장업 : 영사막 및 다수의 객석과 비디오물 시청기자재를 갖추고 비디오물만을 전용으로 공중의 시청에 제공하는 영업\n다. 제한관람가비디오물소극장업 : 영사막 및 다수의 객석과 비디오물 시청기자재를 갖추고 제한관람가 등급의 비디오물만을 전용으로 공중의 시청에 제공하는 영업\n라. 복합영상물제공업: 비디오물감상실업을 하면서 부수적으로 게임물을 이용할 수 있는 시설 또는 노래를 할 수 있는 시설을 갖추어 공중에 제공하는 영업\n마. 그 밖의 비디오물시청제공업 : 공중이 숙박ㆍ휴게 등의 목적으로 이용하는 장소 또는 시설에서 비디오물 시청기자재를 갖추고 비디오물을 공중의 시청에 제공하는 영업"⟩

/-- 제2조제17호. 정의 선언. -/
def «정의».«비디오물영업자» : LegalTerm .films :=
  ⟨"비디오물영업자", "제2조제17호", "“비디오물영업자”라 함은 제14호부터 제16호까지의 영업을 하는 자를 말한다."⟩

/-- 제2조제18호. 정의 선언. -/
def «정의».«청소년» : LegalTerm .films :=
  ⟨"청소년", "제2조제18호", "“청소년”이란 「청소년 보호법」 제2조제1호에 따른 청소년을 말한다."⟩

/-- 제2조제19호. 정의 선언. -/
def «정의».«디지털시네마» : LegalTerm .films :=
  ⟨"디지털시네마", "제2조제19호", "“디지털시네마”란 영상저작물을 디지털파일 형태로 가공ㆍ처리하고 이를 디스크 등의 디지털매체나 정보통신망을 통하여 디지털영사기 및 전기통신기자재로 공중에게 상영하거나 이용자에게 제공하는 것을 말한다."⟩

/-- 제2조제20호. 정의 선언. -/
def «정의».«내용정보» : LegalTerm .films :=
  ⟨"내용정보", "제2조제20호", "“내용정보”란 영화ㆍ비디오물의 내용에 대한 주제, 선정성, 폭력성, 대사, 공포, 약물, 모방위험 등의 정도, 그 밖에 이에 관련된 정보를 말한다."⟩

/-- 제2조제21호. 정의 선언. -/
def «정의».«영화근로자» : LegalTerm .films :=
  ⟨"영화근로자", "제2조제21호", "“영화근로자”란 영화산업에 종사하는 사람으로서 대통령령으로 정하는 사람을 말한다."⟩

/-- 제2조제22호. 정의 선언. -/
def «정의».«영화업자단체» : LegalTerm .films :=
  ⟨"영화업자단체", "제2조제22호", "“영화업자단체”란 노동관계에 관하여 그 구성원인 영화업자에 대하여 조정 또는 규제할 수 있는 권한을 가진 영화업자의 단체를 말한다."⟩

/-- 제2조제23호. 정의 선언. -/
def «정의».«영화근로자조합» : LegalTerm .films :=
  ⟨"영화근로자조합", "제2조제23호", "“영화근로자조합”이란 영화근로자가 주체가 되어 자주적으로 단결하여 근로조건의 유지ㆍ개선, 그 밖에 영화근로자의 경제적ㆍ사회적 지위의 향상을 도모함을 목적으로 조직하는 단체 또는 그 연합체를 말한다."⟩

/-- 제3조의2. 설치 선언. -/
def «설치».«영화노사정협의회» : Institution .films :=
  ⟨"영화노사정협의회", "제3조의2", .optional, "영화근로자조합과 영화업자 또는 영화업자단체 및 정부를 대표하는 자는 영화산업의 진흥과 영화근로자의 근로환경 개선을 위하여 영화노사정협의회를 구성할 수 있다."⟩

/-- 제4조. 설치 선언. -/
def «설치».«영화진흥위원회» : Institution .films :=
  ⟨"영화진흥위원회", "제4조", .required, "영화의 질적 향상을 도모하고 한국영화 및 영화산업의 진흥을 위하여 문화체육관광부 산하에 영화진흥위원회를 둔다."⟩

/-- 제28조의4제1항. 설치 선언. -/
def «설치».«영상위원회» : Institution .films :=
  ⟨"영상위원회", "제28조의4제1항", .optional, "다음 각 호의 업무를 수행하기 위하여 특별시ㆍ광역시ㆍ특별자치시ㆍ도ㆍ특별자치도(이하 “시ㆍ도”라 한다)에 영상위원회를 둘 수 있다.\n1. 영상제작 및 촬영 유치ㆍ지원\n2. 영상제작 관련 시설 운영\n3. 영상촬영지 및 관련 정보의 제공\n4. 지역 영상문화ㆍ산업의 진흥\n5. 영상 관련 시설 및 촬영지의 관광자원 활용\n6. 그 밖에 해당 시ㆍ도의 조례로 정하는 사항"⟩

/-- 제49조제1항. 설치 선언. -/
def «설치».«비디오산업진흥위원회» : Institution .films :=
  ⟨"비디오산업진흥위원회", "제49조제1항", .required, "비디오산업의 진흥시책을 효율적으로 추진하기 위하여 영화진흥위원회 안에 비디오산업진흥위원회를 둔다."⟩

/-- 제50조의8제2항. 설치 선언. -/
def «설치».«자체등급분류지원분과위원회» : Institution .films :=
  ⟨"자체등급분류지원분과위원회", "제50조의8제2항", .optional, "영상물등급위원회는 영상물등급위원회규정으로 정하는 바에 따라 제1항 각 호에서 정하는 사업의 효과적 수행을 위하여 자체등급분류지원분과위원회를 구성ㆍ운영할 수 있다."⟩

/-- 제71조. 설치 선언. -/
def «설치».«영상물등급위원회» : Institution .films :=
  ⟨"영상물등급위원회", "제71조", .required, "영화 및 비디오물과 그 광고ㆍ선전물(이하 “영상물등”이라 한다)의 윤리성 및 공공성을 확보하고 청소년을 보호하기 위하여 영상물등급위원회를 둔다."⟩

/-- 제79조제1항. 설치 선언. -/
def «설치».«소위원회» : Institution .films :=
  ⟨"소위원회", "제79조제1항", .optional, "영상물등급위원회는 제72조제1호에 따른 직무수행과 관련하여 영상물등급위원회에서 위임한 사항을 수행하게 하기 위하여 소위원회를 둘 수 있다."⟩

/-- 제79조제2항. 설치 선언. -/
def «설치».«사후관리위원회» : Institution .films :=
  ⟨"사후관리위원회", "제79조제2항", .required, "영상물등급위원회는 제72조제2호 및 제2호의2에 따른 업무를 수행하기 위하여 사후관리위원회를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제7조제1항. 영화진흥위원회의 성립 시점. 주된 사무소 소재지의 설립등기를 기준으로 한다. -/
abbrev incorporation (formationEntry properVenue : Prop) : Prop :=
  formationEntry ∧ properVenue

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조제2항. 영화진흥기본계획 및 시행계획 중 각 호의 결합(모두). -/
abbrev allItems3p2 (item1 item2 item3 item4 item5 item6 item6s2 item6s3 item7 item8 item9 item10 item11 item11s2 item12 item13 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item6s2 ∧ item6s3 ∧ item7 ∧ item8 ∧ item9 ∧ item10 ∧ item11 ∧ item11s2 ∧ item12 ∧ item13

/-- 제3조의3제3항. 표준보수에 관한 지침 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation3s3p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제3조의10제2항. 실태조사 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation3s10p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제8조제2항. 영화진흥위원회의 구성 중 ‘3인 이상’. -/
abbrev bound8p2 (people : Nat) : Prop :=
  people ≥ 3

/-- 제12조. 위원의 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem12 (item1 item2 item3 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item5 ∨ item6

/-- 제13조제2항. 위원의 직무상 독립과 신분보장 중 각 호의 결합(어느 하나). -/
abbrev anyItem13p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제18조제1항. 예산편성 등 중 ‘매년’의 주기. -/
abbrev annual18p1 (years : Nat) : Prop :=
  years = 1

/-- 제21조. 영화진흥위원회규정의 제정과 개정 등 중 ‘20일 이상’. -/
abbrev bound21 (days : Nat) : Prop :=
  days ≥ 20

/-- 제25조제1항. 기금의 용도 중 각 호의 결합(어느 하나). -/
abbrev anyItem25p1 (item1 item2 item3 item4 item4s2 item5 item5s2 item5s3 item6 item6s2 item7 item8 item8s2 item8s3 item9 item10 item10s2 item11 item12 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item4s2 ∨ item5 ∨ item5s2 ∨ item5s3 ∨ item6 ∨ item6s2 ∨ item7 ∨ item8 ∨ item8s2 ∨ item8s3 ∨ item9 ∨ item10 ∨ item10s2 ∨ item11 ∨ item12

/-- 제25조의2제1항제1호. 부과금의 징수 중 ‘100분의 60 이상’. -/
abbrev ratio25s2p1i1 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 60 * base

/-- 제25조의2제1항제2호. 부과금의 징수 중 ‘1년 미만’. -/
abbrev bound25s2p1i2 (years : Nat) : Prop :=
  years < 1

/-- 제25조의2제1항제3호. 부과금의 징수 중 ‘1개월 미만’. -/
abbrev bound25s2p1i3 (months : Nat) : Prop :=
  months < 1

/-- 제28조의2제1항. 영화업의 폐업신고 및 직권말소 중 ‘30일 이내’. -/
abbrev bound28s2p1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제28조의3제2항. 영상물 촬영을 위한 지원 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation28s3p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제29조제2항제2호. 상영등급분류 중 ‘12세 이상’. -/
abbrev bound29p2i2 (age : Nat) : Prop :=
  age ≥ 12

/-- 제29조제2항제3호. 상영등급분류 중 ‘15세 이상’. -/
abbrev bound29p2i3 (age : Nat) : Prop :=
  age ≥ 15

/-- 제31조제1항. 상영등급의 재분류 중 ‘30일 이내’. -/
abbrev bound31p1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제31조제2항. 상영등급의 재분류 중 ‘15일 이내’. -/
abbrev bound31p2 (days : Nat) : Prop :=
  days ≤ 15

/-- 제37조제1항. 재해예방조치 중 ‘매년’의 주기. -/
abbrev annual37p1 (years : Nat) : Prop :=
  years = 1

/-- 제38조제1항. 전용상영관에 대한 지원 중 각 호의 결합(어느 하나). -/
abbrev anyItem38p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제38조제1항. 전용상영관에 대한 지원 중 ‘100분의 60 이상’. -/
abbrev ratio38p1 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 60 * base

/-- 제38조제2항. 전용상영관에 대한 지원 중 ‘100분의 30 이상’. -/
abbrev ratio38p2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 30 * base

/-- 제42조. 영화상영의 제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem42 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제45조제1항. 영화상영관의 영업정지 및 등록취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem45p1 (item1 item2 item3 item4 item4s2 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item4s2 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제45조제1항. 영화상영관의 영업정지 및 등록취소 중 ‘3개월 이내’. -/
abbrev bound45p1 (months : Nat) : Prop :=
  months ≤ 3

/-- 제45조제1항제7호. 영화상영관의 영업정지 및 등록취소 중 ‘3회 이상’. -/
abbrev bound45p1i7 (times : Nat) : Prop :=
  times ≥ 3

/-- 제45조제4항. 영화상영관의 영업정지 및 등록취소 중 ‘3년 이내’. -/
abbrev bound45p4 (years : Nat) : Prop :=
  years ≤ 3

/-- 제46조제1항. 영업 등의 승계 중 ‘30일 이내’. -/
abbrev bound46p1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제46조제2항. 영업 등의 승계 중 각 호의 결합(어느 하나). -/
abbrev anyItem46p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제46조제2항. 영업 등의 승계 중 ‘30일 이내’. -/
abbrev bound46p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제46조의2제1항. 영화상영관의 폐업신고 및 직권말소 중 ‘30일 이내’. -/
abbrev bound46s2p1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제48조제2항. 비디오산업 진흥시책의 수립ㆍ시행 중 각 호의 결합(모두). -/
abbrev allItems48p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10 ∧ item11

/-- 제49조제2항. 비디오산업진흥위원회의 설치ㆍ운영 중 ‘7인 이내’. -/
abbrev bound49p2 (people : Nat) : Prop :=
  people ≤ 7

/-- 제50조제3항제2호. 등급분류 중 ‘12세 이상’. -/
abbrev bound50p3i2 (age : Nat) : Prop :=
  age ≥ 12

/-- 제50조제3항제3호. 등급분류 중 ‘15세 이상’. -/
abbrev bound50p3i3 (age : Nat) : Prop :=
  age ≥ 15

/-- 제50조의3제1항. 자체등급분류사업자의 지정 및 재지정 중 ‘5년 이내’. -/
abbrev bound50s3p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제50조의3제4항. 자체등급분류사업자의 지정 및 재지정 중 ‘5년 이내’. -/
abbrev bound50s3p4 (years : Nat) : Prop :=
  years ≤ 5

/-- 제50조의6제1항. 자체등급분류사업자에 대한 지정취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem50s6p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제50조의6제1항. 자체등급분류사업자에 대한 지정취소 등 중 ‘6개월 이내’. -/
abbrev bound50s6p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제50조의6제2항. 자체등급분류사업자에 대한 지정취소 등 중 ‘10일 이내’. -/
abbrev bound50s6p2 (days : Nat) : Prop :=
  days ≤ 10

/-- 제50조의8제4항. 영상물등급위원회의 지원업무 중 ‘매년’의 주기. -/
abbrev annual50s8p4 (years : Nat) : Prop :=
  years = 1

/-- 제52조제2항. 등급분류 등의 취소 중 ‘7일 이내’. -/
abbrev bound52p2 (days : Nat) : Prop :=
  days ≤ 7

/-- 제53조제1항. 불법비디오물의 판매 등의 금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem53p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제54조제1항. 등급의 재분류 중 ‘30일 이내’. -/
abbrev bound54p1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제54조제2항. 등급의 재분류 중 ‘15일 이내’. -/
abbrev bound54p2 (days : Nat) : Prop :=
  days ≤ 15

/-- 제55조. 등급분류 등의 통지 중 각 호의 결합(어느 하나). -/
abbrev anyItem55 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제59조. 영업의 제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem59 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제63조제1항. 영업의 승계 중 ‘30일 이내’. -/
abbrev bound63p1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제63조제2항. 영업의 승계 중 각 호의 결합(어느 하나). -/
abbrev anyItem63p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제63조제2항. 영업의 승계 중 ‘30일 이내’. -/
abbrev bound63p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제63조제5항. 영업의 승계 중 ‘1년 이내’. -/
abbrev bound63p5 (years : Nat) : Prop :=
  years ≤ 1

/-- 제64조제1항. 비디오물제작업, 비디오물배급업 또는 비디오물시청제공업의 폐업신고 및 직권말소 중 ‘30일 이내’. -/
abbrev bound64p1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제67조제1항. 행정처분 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem67p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제67조제1항. 행정처분 등 중 ‘6개월 이내’. -/
abbrev bound67p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제67조제2항. 행정처분 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem67p2 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제67조제2항. 행정처분 등 중 ‘6개월 이내’. -/
abbrev bound67p2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제67조제5항. 행정처분 등 중 ‘7일 이내’. -/
abbrev bound67p5 (days : Nat) : Prop :=
  days ≤ 7

/-- 제68조제1항. 과징금 부과 중 ‘3천만원 이하’(원 단위). -/
abbrev amount68p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제68조제2항. 과징금 부과 중 각 호의 결합(어느 하나). -/
abbrev anyItem68p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제68조제2항. 과징금 부과 중 ‘3천만원 이하’(원 단위). -/
abbrev amount68p2 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제73조제1항. 구성 중 ‘9인 이내’. -/
abbrev bound73p1 (people : Nat) : Prop :=
  people ≤ 9

/-- 제74조제1항. 위원의 제척ㆍ기피 및 회피 중 각 호의 결합(어느 하나). -/
abbrev anyItem74p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제77조. 의결정족수 중 재적위원 과반수 출석과 출석위원 과반수 찬성. -/
abbrev passes77 (v : Vote) : Prop :=
  v.valid ∧ majority v.present v.total ∧ majority v.yes v.present

/-- 제82조제2항. 위원의 직무상 독립과 신분보장 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem82p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제85조제1항. 영상물등급위원회 규정의 제정ㆍ개정ㆍ폐지 중 ‘20일 이상’. -/
abbrev bound85p1 (days : Nat) : Prop :=
  days ≥ 20

/-- 제88조. 비디오물 유통질서에 관한 교육 중 ‘3시간 이내’. -/
abbrev bound88 (hours : Nat) : Prop :=
  hours ≤ 3

/-- 제90조제2항. 수수료 중 각 호의 결합(어느 하나). -/
abbrev anyItem90p2 (item1 item2 item3 item4 item4s2 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item4s2 ∨ item5 ∨ item6 ∨ item7

/-- 제90조제3항. 수수료 중 각 호의 결합(어느 하나). -/
abbrev anyItem90p3 (item1 item1s2 item1s3 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item1s3 ∨ item2 ∨ item3 ∨ item4

/-- 제93조. 벌칙 중 ‘5년 이하’. -/
abbrev bound93 (years : Nat) : Prop :=
  years ≤ 5

/-- 제93조. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount93 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제94조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem94 (item1 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제94조. 벌칙 중 ‘3년 이하’. -/
abbrev bound94 (years : Nat) : Prop :=
  years ≤ 3

/-- 제94조. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount94 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제95조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem95 (item1 item1s2 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12

/-- 제95조. 벌칙 중 ‘2년 이하’. -/
abbrev bound95 (years : Nat) : Prop :=
  years ≤ 2

/-- 제95조. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount95 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제95조의2. 벌칙 중 ‘1년 이하’. -/
abbrev bound95s2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제95조의2. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount95s2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제96조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem96 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제96조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount96 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제96조의2. 벌칙 중 ‘500만원 이하’(원 단위). -/
abbrev amount96s2 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제97조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare97 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제98조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem98p1 (item1 item2 item3 item3s2 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item3s2 ∨ item4 ∨ item5 ∨ item6

/-- 제98조제1항. 과태료 중 ‘5천만원 이하’(원 단위). -/
abbrev amount98p1 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제98조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem98p2 (item1s2 item2 item3 item4 item4s2 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1s2 ∨ item2 ∨ item3 ∨ item4 ∨ item4s2 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9

/-- 제98조제2항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount98p2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제98조제3항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem98p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제98조제3항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount98p3 (won : Nat) : Prop :=
  won ≤ 3000000

end KoreanLaw.Films
