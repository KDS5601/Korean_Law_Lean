import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 영유아보육법 -/

namespace KoreanLaw.ChildCareAct

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«영유아» : LegalTerm .childCareAct :=
  ⟨"영유아", "제2조제1호", "“영유아”란 7세 이하의 취학 전 아동을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«보육» : LegalTerm .childCareAct :=
  ⟨"보육", "제2조제2호", "“보육”이란 영유아를 건강하고 안전하게 보호ㆍ양육하고 영유아의 발달 특성에 맞는 교육을 제공하는 어린이집 및 가정양육 지원에 관한 사회복지서비스를 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«어린이집» : LegalTerm .childCareAct :=
  ⟨"어린이집", "제2조제3호", "“어린이집”이란 영유아의 보육을 위하여 이 법에 따라 설립ㆍ운영되는 기관을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«보호자» : LegalTerm .childCareAct :=
  ⟨"보호자", "제2조제4호", "“보호자”란 친권자ㆍ후견인, 그 밖의 자로서 영유아를 사실상 보호하고 있는 자를 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«보육교직원» : LegalTerm .childCareAct :=
  ⟨"보육교직원", "제2조제5호", "“보육교직원”이란 어린이집 영유아의 보육, 건강관리 및 보호자와의 상담, 그 밖에 어린이집의 관리ㆍ운영 등의 업무를 담당하는 자로서 어린이집의 원장 및 보육교사와 그 밖의 직원을 말한다."⟩

/-- 제6조제1항. 설치 선언. -/
def «설치».«지방보육정책위원회» : Institution .childCareAct :=
  ⟨"지방보육정책위원회", "제6조제1항", .qualified, "보육에 관한 각종 정책ㆍ사업ㆍ보육지도 및 어린이집 평가에 관한 사항 등을 심의하기 위하여 교육부에 중앙보육정책위원회를, 특별시ㆍ광역시ㆍ특별자치시ㆍ도ㆍ특별자치도(이하 “시ㆍ도”라 한다) 및 시ㆍ군ㆍ구(자치구를 말한다. 이하 같다)에 지방보육정책위원회를 둔다. 다만, 지방보육정책위원회는 그 기능을 담당하기에 적합한 다른 위원회가 있고 그 위원회의 위원이 제2항에 따른 자격을 갖춘 경우에는 시ㆍ도 또는 시ㆍ군ㆍ구의 조례로 정하는 바에 따라 그 위원회가 지방보육정책위원회의 기능을 대신할 수 있다."⟩

/-- 제6조제3항. 설치 선언. -/
def «설치».«전문위원회» : Institution .childCareAct :=
  ⟨"전문위원회", "제6조제3항", .optional, "교육부장관은 중앙보육정책위원회의 업무를 효율적으로 수행하기 위하여 분야별 전문위원회를 둘 수 있다."⟩

/-- 제7조제1항. 설치 선언. -/
def «설치».«지방육아종합지원센터» : Institution .childCareAct :=
  ⟨"지방육아종합지원센터", "제7조제1항", .required, "다음 각 호의 업무를 수행하기 위하여 교육부장관은 중앙육아종합지원센터를, 특별시장ㆍ광역시장ㆍ특별자치시장ㆍ도지사ㆍ특별자치도지사(이하 “시ㆍ도지사”라 한다) 및 시장ㆍ군수ㆍ구청장은 지방육아종합지원센터를 설치ㆍ운영하여야 한다. 이 경우 필요하다고 인정하는 경우에는 영아ㆍ장애아 보육 등에 관한 육아종합지원센터를 별도로 설치ㆍ운영할 수 있다.\n1. 어린이집 운영 전반에 관한 전문 컨설팅\n2. 보육에 관한 정보의 수집ㆍ제공\n3. 보호자 및 보육교직원에 대한 상담 제공\n4. 영유아 발달 지연 예방ㆍ상담ㆍ치료연계 지원\n5. 제9조의2에 따른 보호자 교육 지원\n6. 다음 각 목의 어느 하나에 해당하는 보육교직원 교육 제공\n가. 보육교직원의 역량 강화를 위한 교육\n나. 제23조의3에 따른 아동학대 방지를 위한 교육\n다. 「아동복지법」 제26조에 따른 아동학대 신고의무자에 대한 교육\n6의2. 보육교직원 대체인력의 지원 및 관리\n7. 제26조의2에 따른 시간제보육 서비스의 제공\n8. 그 밖에 교육부장관이 필요하다고 인정하는 업무"⟩

/-- 제8조제1항. 설치 선언. -/
def «설치».«한국영유아보육ㆍ교육진흥원» : Institution .childCareAct :=
  ⟨"한국영유아보육ㆍ교육진흥원", "제8조제1항", .required, "영유아 보육ㆍ교육 서비스의 질 향상을 도모하고 영유아 중심의 보육ㆍ교육 정책을 체계적으로 지원하기 위하여 한국영유아보육ㆍ교육진흥원(이하 “진흥원”이라 한다)을 설립한다."⟩

/-- 제18조의4제1항. 설치 선언. -/
def «설치».«보육활동보호위원회» : Institution .childCareAct :=
  ⟨"보육활동보호위원회", "제18조의4제1항", .required, "보육교직원의 보육 활동 보호에 관한 다음 각 호의 사항을 심의하기 위하여 제6조제1항에 따른 중앙보육정책위원회의 전문위원회로 보육활동보호위원회를 둔다.\n1. 보육교직원의 보육 활동 보호를 위한 시책의 수립\n2. 제2항에 따른 시ㆍ도보육활동보호위원회에서 조정되지 아니한 분쟁의 조정\n3. 그 밖에 교육부장관이 보육교직원의 보육 활동 보호를 위하여 보육활동보호위원회의 심의가 필요하다고 인정하는 사항"⟩

/-- 제18조의4제2항. 설치 선언. -/
def «설치».«시ㆍ도보육활동보호위원회» : Institution .childCareAct :=
  ⟨"시ㆍ도보육활동보호위원회", "제18조의4제2항", .qualified, "보육교직원의 보육 활동 보호에 관한 다음 각 호의 사항을 심의하기 위하여 시ㆍ도에 시ㆍ도보육활동보호위원회를 둔다. 다만, 시ㆍ도보육활동보호위원회는 그 기능을 담당하기에 적합한 다른 위원회가 있고 그 위원회의 위원이 제3항에 따른 자격을 갖춘 경우에는 시ㆍ도의 조례로 정하는 바에 따라 그 위원회가 시ㆍ도보육활동보호위원회의 기능을 대신할 수 있다.\n1. 보육교직원 보육 활동 침해에 대한 보호조치\n2. 보육교직원의 보육 활동과 관련된 분쟁의 조정"⟩

/-- 제25조제1항. 설치 선언. -/
def «설치».«어린이집운영위원회» : Institution .childCareAct :=
  ⟨"어린이집운영위원회", "제25조제1항", .qualified, "어린이집의 원장은 어린이집 운영의 자율성과 투명성을 높이고 지역사회와의 연계를 강화하여 지역 실정과 특성에 맞는 보육을 실시하기 위하여 어린이집에 어린이집운영위원회를 설치ㆍ운영할 수 있다. 다만, 제26조에 따른 취약보육(脆弱保育)을 우선적으로 실시하여야 하는 어린이집과 대통령령으로 정하는 어린이집은 어린이집운영위원회를 설치ㆍ운영하여야 한다."⟩

/-- 제53조제1항. 설치 선언. -/
def «설치».«어린이집연합회» : Institution .childCareAct :=
  ⟨"어린이집연합회", "제53조제1항", .optional, "보육사업의 원활한 추진과 어린이집의 균형적인 발전, 어린이집 간의 정보 교류 및 상호 협조 증진을 위하여 어린이집연합회를 설립할 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제2조제1호. 이 법의 영유아는 7세 이하이면서 취학 전인 아동이다. -/
abbrev youngChild (age : Nat) (beforeSchool : Prop) : Prop :=
  age ≤ 7 ∧ beforeSchool

/-- 제27조. 보육이 필요한 영유아가 원칙이다. 원장이 필요에 따라 연장하여도
제2조의 영유아 정의 자체는 바뀌지 않는다. -/
abbrev nurseryCare (age : Nat) (beforeSchool needsCare extensionNeeded directorExtends : Prop) : Prop :=
  (youngChild age beforeSchool ∧ needsCare) ∨ (extensionNeeded ∧ directorExtends ∧ age ≤ 12)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제2조제1호. ‘영유아’의 정의 중 ‘7세 이하’. -/
abbrev bound2i1 (age : Nat) : Prop :=
  age ≤ 7

/-- 제9조제1항. 보육 실태 조사 중 ‘3년마다’. -/
abbrev cycle9p1 (years : Nat) : Prop :=
  years = 3

/-- 제9조제2항. 보육 실태 조사 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation9p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제9조의3제2항. 보육통합정보시스템 구축ㆍ운영 중 각 호의 결합(어느 하나). -/
abbrev anyItem9s3p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12

/-- 제14조의2제1항. 직장어린이집 설치의무 미이행 사업장 명단 공표 등 중 ‘매년’의 주기. -/
abbrev annual14s2p1 (years : Nat) : Prop :=
  years = 1

/-- 제15조의2제1항제1호. 놀이터 설치 중 ‘50명 미만’. -/
abbrev bound15s2p1i1 (people : Nat) : Prop :=
  people < 50

/-- 제15조의3제3항. 비상재해대비시설 중 각 호의 결합(어느 하나). -/
abbrev anyItem15s3p3 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제15조의3제3항. 비상재해대비시설 중 ‘5명 이상’. -/
abbrev bound15s3p3 (people : Nat) : Prop :=
  people ≥ 5

/-- 제15조의3제3항. 비상재해대비시설 중 ‘2분의 1 이상’. -/
abbrev ratio15s3p3 (part base : Nat) : Prop :=
  0 < base ∧ 2 * part ≥ 1 * base

/-- 제15조의4제3항. 폐쇄회로 텔레비전의 설치 등 중 ‘60일 이상’. -/
abbrev bound15s4p3 (days : Nat) : Prop :=
  days ≥ 60

/-- 제15조의5제1항. 영상정보의 열람금지 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem15s5p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제15조의5제2항. 영상정보의 열람금지 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem15s5p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제15조의5제4항. 영상정보의 열람금지 등 중 ‘1회 이상’. -/
abbrev bound15s5p4 (times : Nat) : Prop :=
  times ≥ 1

/-- 제15조의5제4항. 영상정보의 열람금지 등 중 ‘매년’의 주기. -/
abbrev annual15s5p4 (years : Nat) : Prop :=
  years = 1

/-- 제16조. 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem16 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9

/-- 제16조제5호. 결격사유 중 ‘20년 이내’. -/
abbrev bound16i5 (years : Nat) : Prop :=
  years ≤ 20

/-- 제16조제6호. 결격사유 중 ‘20년 이내’. -/
abbrev bound16i6 (years : Nat) : Prop :=
  years ≤ 20

/-- 제16조제8호. 결격사유 중 ‘10년 이내’. -/
abbrev bound16i8 (years : Nat) : Prop :=
  years ≤ 10

/-- 제16조제8호. 결격사유 중 ‘300만원 이상’(원 단위). -/
abbrev amount16i8 (won : Nat) : Prop :=
  won ≥ 3000000

/-- 제20조. 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem20 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제21조제2항. 어린이집의 원장 또는 보육교사의 자격 중 각 호의 결합(어느 하나). -/
abbrev anyItem21p2 (item1 item1s2 item2 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2

/-- 제21조의2. 어린이집의 원장 또는 보육교사 자격 취득의 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem21s2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제21조의2제3호. 어린이집의 원장 또는 보육교사 자격 취득의 결격사유 중 ‘100만원 이상’(원 단위). -/
abbrev amount21s2i3 (won : Nat) : Prop :=
  won ≥ 1000000

/-- 제24조제2항. 어린이집의 운영기준 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem24p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제25조제2항. 어린이집운영위원회 중 ‘2분의 1 이상’. -/
abbrev ratio25p2 (part base : Nat) : Prop :=
  0 < base ∧ 2 * part ≥ 1 * base

/-- 제25조제3항. 어린이집운영위원회 중 ‘5명 이상 15명 이내’. -/
abbrev bound25p3 (people : Nat) : Prop :=
  people ≥ 5 ∧ people ≤ 15

/-- 제25조제5항. 어린이집운영위원회 중 ‘4회 이상’. -/
abbrev bound25p5 (times : Nat) : Prop :=
  times ≥ 4

/-- 제25조의2제3항. 부모모니터링단 중 ‘10명 이내’. -/
abbrev bound25s2p3 (people : Nat) : Prop :=
  people ≤ 10

/-- 제26조의2제2항. 시간제보육 서비스 중 각 호의 결합(어느 하나). -/
abbrev anyItem26s2p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제26조의2제4항. 시간제보육 서비스 중 각 호의 결합(어느 하나). -/
abbrev anyItem26s2p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제28조제1항. 보육의 우선 제공 중 각 호의 결합(어느 하나). -/
abbrev anyItem28p1 (item1 item2 item2s2 item3 item4 item4s2 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item2s2 ∨ item3 ∨ item4 ∨ item4s2 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제30조제4항. 어린이집 평가 중 각 호의 결합(어느 하나). -/
abbrev anyItem30p4 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제30조의3제1항. 공공형어린이집의 지정 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem30s3p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제31조의3제1항. 예방접종 여부의 확인 중 ‘30일 이내’. -/
abbrev bound31s3p1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제31조의3제1항. 예방접종 여부의 확인 중 ‘매년’의 주기. -/
abbrev annual31s3p1 (years : Nat) : Prop :=
  years = 1

/-- 제32조제2항. 치료 및 예방조치 중 각 호의 결합(어느 하나). -/
abbrev anyItem32p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제34조제5항. 무상보육 중 ‘2명 이상’. -/
abbrev bound34p5 (people : Nat) : Prop :=
  people ≥ 2

/-- 제34조제7항. 무상보육 중 ‘3년마다’. -/
abbrev cycle34p7 (years : Nat) : Prop :=
  years = 3

/-- 제34조제7항. 무상보육 중 ‘매년’의 주기. -/
abbrev annual34p7 (years : Nat) : Prop :=
  years = 1

/-- 제34조의2제3항. 양육수당 중 ‘90일 이상’. -/
abbrev bound34s2p3 (days : Nat) : Prop :=
  days ≥ 90

/-- 제34조의5제2항. 조사ㆍ질문 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation34s5p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제40조. 비용 및 보조금의 반환명령 중 각 호의 결합(어느 하나). -/
abbrev anyItem40 (item1 item2 item3 item3s2 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item3s2 ∨ item4 ∨ item5

/-- 제40조의2제2항. 보육비용 지원액 등의 환수 중 각 호의 결합(어느 하나). -/
abbrev anyItem40s2p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제42조의2제1항. 위법행위의 신고 및 신고자 보호 중 각 호의 결합(어느 하나). -/
abbrev anyItem42s2p1 (item1 item2 item3 item4 item4s2 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item4s2 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9

/-- 제43조의3제3항. 어린이집의 설치ㆍ운영만을 목적으로 하는 사회복지법인의 해산 및 잔여재산 처분에 관한 특례 중 ‘3분의 2 이상’. -/
abbrev ratio43s3p3 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제43조의4제2항. 어린이집 운영 사회복지법인의 목적사업 변경 등에 대한 지원 중 ‘3분의 2 이상’. -/
abbrev ratio43s4p2 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제44조. 시정 또는 변경 명령 중 각 호의 결합(어느 하나). -/
abbrev anyItem44 (item1 item2 item2s2 item3 item3s2 item4 item4s2 item4s3 item4s4 item4s5 item4s6 item4s7 item4s8 item4s9 item5 item6 item7 item7s2 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item2s2 ∨ item3 ∨ item3s2 ∨ item4 ∨ item4s2 ∨ item4s3 ∨ item4s4 ∨ item4s5 ∨ item4s6 ∨ item4s7 ∨ item4s8 ∨ item4s9 ∨ item5 ∨ item6 ∨ item7 ∨ item7s2 ∨ item8

/-- 제45조제1항. 어린이집의 폐쇄 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem45p1 (item1 item1s2 item1s3 item1s4 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item1s3 ∨ item1s4 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제45조제1항. 어린이집의 폐쇄 등 중 ‘1년 이내’. -/
abbrev bound45p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제45조의2제1항. 과징금 처분 중 ‘3천만원 이하’(원 단위). -/
abbrev amount45s2p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제46조제1항. 어린이집의 원장의 자격정지 중 각 호의 결합(어느 하나). -/
abbrev anyItem46p1 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제46조제1항제3호. 어린이집의 원장의 자격정지 중 ‘3회 이상’. -/
abbrev bound46p1i3 (times : Nat) : Prop :=
  times ≥ 3

/-- 제46조제2항. 어린이집의 원장의 자격정지 중 ‘2년 이내’. -/
abbrev bound46p2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제46조제3항. 어린이집의 원장의 자격정지 중 각 호의 결합(어느 하나). -/
abbrev anyItem46p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제47조제1항. 보육교사의 자격정지 중 각 호의 결합(어느 하나). -/
abbrev anyItem47p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제47조제1항제2호. 보육교사의 자격정지 중 ‘3회 이상’. -/
abbrev bound47p1i2 (times : Nat) : Prop :=
  times ≥ 3

/-- 제47조제2항. 보육교사의 자격정지 중 ‘2년 이내’. -/
abbrev bound47p2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제48조제1항. 어린이집의 원장 또는 보육교사의 자격취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem48p1 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제48조제1항제5호. 어린이집의 원장 또는 보육교사의 자격취소 중 ‘3년 이내’. -/
abbrev bound48p1i5 (years : Nat) : Prop :=
  years ≤ 3

/-- 제48조제1항제7호. 어린이집의 원장 또는 보육교사의 자격취소 중 ‘3회 이상’. -/
abbrev bound48p1i7 (times : Nat) : Prop :=
  times ≥ 3

/-- 제48조제2항제2호. 어린이집의 원장 또는 보육교사의 자격취소 중 ‘20년 이내’. -/
abbrev bound48p2i2 (years : Nat) : Prop :=
  years ≤ 20

/-- 제49조의2제1항. 어린이집 정보의 공시 등 중 ‘1회 이상’. -/
abbrev bound49s2p1 (times : Nat) : Prop :=
  times ≥ 1

/-- 제49조의2제1항. 어린이집 정보의 공시 등 중 ‘매년’의 주기. -/
abbrev annual49s2p1 (years : Nat) : Prop :=
  years = 1

/-- 제49조의3제1항. 위반사실의 공표 중 각 호의 결합(어느 하나). -/
abbrev anyItem49s3p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제51조의2제3항. 업무의 위탁 중 각 호의 결합(어느 하나). -/
abbrev anyItem51s2p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제54조제1항. 벌칙 중 ‘5년 이하’. -/
abbrev bound54p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제54조제1항. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount54p1 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제54조제2항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem54p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제54조제2항. 벌칙 중 ‘3년 이하’. -/
abbrev bound54p2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제54조제2항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount54p2 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제54조제3항. 벌칙 중 ‘2년 이하’. -/
abbrev bound54p3 (years : Nat) : Prop :=
  years ≤ 2

/-- 제54조제3항. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount54p3 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제54조제4항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem54p4 (item1 item2 item3 item3s2 item3s3 item4 item5 item6 item7 item7s2 item7s3 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item3s2 ∨ item3s3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item7s2 ∨ item7s3 ∨ item8

/-- 제54조제4항. 벌칙 중 ‘1년 이하’. -/
abbrev bound54p4 (years : Nat) : Prop :=
  years ≤ 1

/-- 제54조제4항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount54p4 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제55조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare55 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제56조제1항. 과태료 중 ‘1억원 이하’(원 단위). -/
abbrev amount56p1 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제56조제2항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount56p2 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제56조제3항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem56p3 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제56조제3항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount56p3 (won : Nat) : Prop :=
  won ≤ 3000000

/-- 제56조제3항제3호. 과태료 중 ‘3회 이상’. -/
abbrev bound56p3i3 (times : Nat) : Prop :=
  times ≥ 3

end KoreanLaw.ChildCareAct
