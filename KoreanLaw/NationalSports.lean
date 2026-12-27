import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 국민체육진흥법 -/

namespace KoreanLaw.NationalSports

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«체육» : LegalTerm .nationalSports :=
  ⟨"체육", "제2조제1호", "“체육”이란 운동경기ㆍ야외 운동 등 신체 활동을 통하여 건전한 신체와 정신을 기르고 여가를 선용하는 것을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«전문체육» : LegalTerm .nationalSports :=
  ⟨"전문체육", "제2조제2호", "“전문체육”이란 선수들이 행하는 운동경기 활동을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«생활체육» : LegalTerm .nationalSports :=
  ⟨"생활체육", "제2조제3호", "“생활체육”이란 건강과 체력 증진을 위하여 행하는 자발적이고 일상적인 체육 활동을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«선수» : LegalTerm .nationalSports :=
  ⟨"선수", "제2조제4호", "“선수”란 경기단체에 선수로 등록된 자를 말한다."⟩

/-- 제2조제4호의2. 정의 선언. -/
def «정의».«국가대표선수» : LegalTerm .nationalSports :=
  ⟨"국가대표선수", "제2조제4호의2", "“국가대표선수”란 대한체육회, 대한장애인체육회 또는 경기단체가 국제경기대회(친선경기대회는 제외한다)에 우리나라의 대표로 파견하기 위하여 선발ㆍ확정한 사람을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«학교» : LegalTerm .nationalSports :=
  ⟨"학교", "제2조제5호", "“학교”란 「초ㆍ중등교육법」 제2조 및 「고등교육법」 제2조에 따른 학교를 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«체육지도자» : LegalTerm .nationalSports :=
  ⟨"체육지도자", "제2조제6호", "“체육지도자”란 학교ㆍ직장ㆍ지역사회 또는 체육단체 등에서 체육을 지도할 수 있도록 이 법에 따라 다음 각 목의 어느 하나에 해당하는 자격을 취득한 사람을 말한다.\n가. 스포츠지도사\n나. 건강운동관리사\n다. 장애인스포츠지도사\n라. 유소년스포츠지도사\n마. 노인스포츠지도사"⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«체육동호인조직» : LegalTerm .nationalSports :=
  ⟨"체육동호인조직", "제2조제7호", "“체육동호인조직”이란 같은 생활체육 활동에 지속적으로 참여하는 자의 모임을 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«운동경기부» : LegalTerm .nationalSports :=
  ⟨"운동경기부", "제2조제8호", "“운동경기부”란 선수로 구성된 국가, 지방자치단체, 학교나 직장 등의 운동부를 말한다."⟩

/-- 제2조제9호. 정의 선언. -/
def «정의».«체육단체» : LegalTerm .nationalSports :=
  ⟨"체육단체", "제2조제9호", "“체육단체”란 체육에 관한 활동이나 사업을 목적으로 설립된 다음 각 목의 어느 하나에 해당하는 법인이나 단체를 말한다.\n가. 제5장에 따른 대한체육회, 시ㆍ도체육회 및 시ㆍ군ㆍ구체육회(이하 “지방체육회”라 한다), 대한장애인체육회, 시ㆍ도장애인체육회 및 시ㆍ군ㆍ구장애인체육회(이하 “지방장애인체육회”라 한다), 한국도핑방지위원회, 서울올림픽기념국민체육진흥공단\n나. 제11호에 따른 경기단체\n다. 「태권도 진흥 및 태권도공원 조성 등에 관한 법률」 제19조에 따른 국기원 및 같은 법 제20조에 따른 태권도진흥재단\n라. 「전통무예진흥법」 제8조에 따른 전통무예단체\n마. 「스포츠산업 진흥법」 제20조에 따른 사업자단체\n바. 「체육시설의 설치ㆍ이용에 관한 법률」 제34조에 따른 체육시설업협회\n사. 국내대회, 국제대회 등 대회 개최를 위하여 설립된 대회조직위원회\n아. 그 밖의 체육활동 법인 또는 단체"⟩

/-- 제2조제10호. 정의 선언. -/
def «정의».«도핑» : LegalTerm .nationalSports :=
  ⟨"도핑", "제2조제10호", "“도핑”이란 세계도핑방지기구가 정한 기준에 따라 문화체육관광부장관이 고시하는 금지성분의 복용, 금지방법의 사용 또는 시료채취 불응 등의 행위를 하는 것을 말한다."⟩

/-- 제2조제10호의2. 정의 선언. -/
def «정의».«치료목적사용면책» : LegalTerm .nationalSports :=
  ⟨"치료목적사용면책", "제2조제10호의2", "“치료목적사용면책”이란 세계도핑방지기구가 정한 기준에 따라 문화체육관광부장관이 고시하는 금지목록에 수록된 금지성분을 치료목적으로 복용하거나 금지방법을 사용하는 행위를 예외적으로 허용할 수 있는 제도를 말한다."⟩

/-- 제2조제11호. 정의 선언. -/
def «정의».«경기단체» : LegalTerm .nationalSports :=
  ⟨"경기단체", "제2조제11호", "“경기단체”란 특정 경기 종목에 관한 활동과 사업을 목적으로 설립되고 대한체육회나 대한장애인체육회에 가맹된 법인이나 단체 또는 문화체육관광부장관이 지정하는 프로스포츠 단체를 말한다."⟩

/-- 제2조제11호의2. 정의 선언. -/
def «정의».«스포츠비리» : LegalTerm .nationalSports :=
  ⟨"스포츠비리", "제2조제11호의2", "“스포츠비리”란 체육의 공정성을 저해하는 다음 각 목의 어느 하나에 해당하는 행위를 말한다.\n가. 체육단체의 운영 중 발생하는 회계부정, 배임, 횡령 및 뇌물수수 등 체육단체의 투명하고 민주적인 운영을 저해하는 행위\n나. 운동경기 활동 중 발생하는 승부조작, 편파판정 등 운동경기의 공정한 운영을 저해하는 행위"⟩

/-- 제2조제11호의3. 정의 선언. -/
def «정의».«체육계 인권침해» : LegalTerm .nationalSports :=
  ⟨"체육계 인권침해", "제2조제11호의3", "“체육계 인권침해”란 운동경기, 훈련, 체육단체의 운영 등과 관련하여 선수, 체육지도자, 심판, 체육단체의 임직원 등 간에 발생하는 인권침해 또는 정당한 사유 없이 성별ㆍ학력ㆍ장애ㆍ사회적 신분 등을 이유로 차별하는 행위를 말한다."⟩

/-- 제2조제12호. 정의 선언. -/
def «정의».«체육진흥투표권» : LegalTerm .nationalSports :=
  ⟨"체육진흥투표권", "제2조제12호", "“체육진흥투표권”이란 운동경기 결과를 적중시킨 자에게 환급금을 내주는 표(票)로서 투표 방법과 금액, 그 밖에 대통령령으로 정하는 사항이 적혀 있는 것을 말한다."⟩

/-- 제5조제1항. 설치 선언. -/
def «설치».«지역체육진흥협의회» : Institution .nationalSports :=
  ⟨"지역체육진흥협의회", "제5조제1항", .required, "지방자치단체의 체육 진흥 계획을 수립하고 그 밖에 체육 진흥에 관한 중요 사항을 협의하기 위하여 지방자치단체에 지역체육진흥협의회(이하 “협의회”라 한다)를 둔다."⟩

/-- 제12조의2제1항. 설치 선언. -/
def «설치».«체육지도자 자격운영위원회» : Institution .nationalSports :=
  ⟨"체육지도자 자격운영위원회", "제12조의2제1항", .required, "다음 각 호의 사항을 심의 ㆍ의결하기 위하여 문화체육관광부에 체육지도자 자격운영위원회(이하 “운영위원회”라 한다)를 둔다.\n1. 제12조에 따른 체육지도자의 자격취소 및 자격정지에 관한 사항\n2. 제12조의3에 따른 명단 공개에 관한 사항\n3. 그 밖에 체육지도자의 자격 등과 관련하여 문화체육관광부장관이 회의에 부치는 사항"⟩

/-- 제18조의3제1항. 설치 선언. -/
def «설치».«스포츠윤리센터» : Institution .nationalSports :=
  ⟨"스포츠윤리센터", "제18조의3제1항", .required, "체육의 공정성 확보와 체육인의 인권보호를 위하여 스포츠윤리센터를 설립한다."⟩

/-- 제33조제1항. 설치 선언. -/
def «설치».«대한체육회» : Institution .nationalSports :=
  ⟨"대한체육회", "제33조제1항", .required, "체육 진흥에 관한 다음 각 호의 사업과 활동을 하게 하기 위하여 문화체육관광부장관의 인가를 받아 대한체육회(이하 “체육회”라 한다)를 설립한다.\n1. 체육회에 가맹된 경기단체와 생활체육종목단체 등의 사업과 활동에 대한 지도와 지원\n2. 체육대회의 개최와 국제 교류\n3. 선수 양성과 경기력 향상 등 전문체육 진흥을 위한 사업\n4. 체육인의 복지 향상\n5. 국가대표 은퇴선수 지원사업\n5의2. 생활체육 프로그램 개발 및 보급\n5의3. 스포츠클럽 및 체육동호인조직의 활동 지원\n5의4. 생활체육 진흥에 관한 조사 및 연구\n5의5. 전문체육과 생활체육과의 연계 사업\n6. 그 밖에 체육 진흥을 위하여 필요한 사업"⟩

/-- 제33조의2제1항. 설치 선언. -/
def «설치».«지방체육회» : Institution .nationalSports :=
  ⟨"지방체육회", "제33조의2제1항", .required, "지역사회의 체육 진흥에 관한 다음 각 호의 사업과 활동을 하게 하기 위하여 관할 지방자치단체의 장의 인가를 받아 지방체육회를 설립한다.\n1. 지방체육회에 가맹된 체육단체와 생활체육종목단체 등의 사업과 활동에 대한 지도와 지원\n2. 지역 체육대회의 개최와 국내외 교류\n3. 체육회가 개최하는 체육대회의 참가\n4. 선수 양성과 경기력 향상 등 지역 전문체육 진흥을 위한 사업\n5. 지역 체육인의 복지 향상\n6. 지역 생활체육 프로그램의 개발 및 보급\n7. 지역 스포츠클럽 및 체육동호인조직의 활동 지원\n8. 지역생활체육 진흥에 관한 조사 및 연구\n9. 지역의 학교체육, 전문체육 및 생활체육의 진흥 및 연계사업\n10. 지역 체육시설의 관리 및 운영\n11. 지역 체육역사 발굴, 확산 등 체육문화사업\n12. 그 밖에 지역 체육 진흥을 위하여 필요한 사업"⟩

/-- 제34조제1항. 설치 선언. -/
def «설치».«대한장애인체육회» : Institution .nationalSports :=
  ⟨"대한장애인체육회", "제34조제1항", .required, "장애인 체육 진흥에 관한 다음 각 호의 사업과 활동을 하게 하기 위하여 문화체육관광부장관의 인가를 받아 대한장애인체육회(이하 “장애인체육회”라 한다)를 설립한다.\n1. 장애인 경기단체의 사업과 활동에 대한 지도와 지원\n2. 장애인 체육경기대회 개최와 국제 교류\n3. 장애인 선수 양성과 경기력 향상 등 장애인 전문체육 진흥을 위한 사업\n4. 장애인 생활체육의 육성과 보급\n5. 장애인 선수, 장애인 체육지도자와 장애인 체육계 유공자의 복지 향상\n6. 그 밖에 장애인 체육 진흥을 위하여 필요한 사업"⟩

/-- 제35조제1항. 설치 선언. -/
def «설치».«한국도핑방지위원회» : Institution .nationalSports :=
  ⟨"한국도핑방지위원회", "제35조제1항", .required, "도핑과 관련된 다음 각 호의 사업과 활동을 하게 하기 위하여 문화체육관광부장관의 인가를 받아 한국도핑방지위원회(이하 “도핑방지위원회”라 한다)를 설립한다.\n1. 도핑 방지를 위한 교육, 홍보, 정보 수집 및 연구\n2. 도핑 검사 계획의 수립과 집행\n3. 도핑 결과의 관리와 그 결과에 따른 제재\n4. 도핑 방지를 위한 국내외 교류와 협력\n5. 치료목적사용면책의 운영\n6. 그 밖에 도핑 방지를 위하여 필요한 사업과 활동"⟩

/-- 제36조제1항. 설치 선언. -/
def «설치».«서울올림픽기념국민체육진흥공단» : Institution .nationalSports :=
  ⟨"서울올림픽기념국민체육진흥공단", "제36조제1항", .required, "제24회 서울올림픽대회 및 제8회 서울패럴림픽대회를 기념하고 국민체육 진흥을 위한 다음의 사업을 하게 하기 위하여 문화체육관광부장관의 인가를 받아 서울올림픽기념국민체육진흥공단(이하 “진흥공단”이라 한다)을 설립한다.\n1. 제24회 서울올림픽대회 및 제8회 서울패럴림픽대회 기념사업\n2. 국민체육진흥계정의 조성, 운용 및 관리와 이에 딸린 사업\n3. 체육시설의 설치ㆍ관리 및 이에 따른 부동산의 취득ㆍ임대 등 운영 사업\n4. 체육 과학의 연구\n5. 체육분야(체육인을 포함한다) 전반의 복지사업\n6. 스포츠산업 진흥과 발전에 필요한 사업\n7. 그 밖에 문화체육관광부장관이 인정하는 사업"⟩

/-- 제37조의2제1항. 설치 선언. -/
def «설치».«한국대학스포츠협의회» : Institution .nationalSports :=
  ⟨"한국대학스포츠협의회", "제37조의2제1항", .required, "「고등교육법」 제2조에 따른 학교 관련 체육(이하 “대학스포츠”라 한다)에 관한 다음 각 호의 사업과 활동을 하기 위하여 문화체육관광부장관의 인가를 받아 한국대학스포츠협의회(이하 “대학스포츠협의회”라 한다)를 설립한다.\n1. 대학생 선수의 경기력 향상 및 학습권 보장 지원 사업\n2. 대학생의 스포츠 참여 확대 및 스포츠 시설의 저변 확대 사업\n3. 체육특기자 선발제도의 조사 및 연구\n4. 국내외 대학스포츠 대회 개최 및 교류 사업\n5. 그 밖에 대학스포츠 진흥을 위하여 필요한 사업"⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제20조제3항. 정부 외 출연자의 특정 개인 지원 용도 지정 금지. -/
abbrev earmark (nonGovernment earmarked individual : Prop) : Prop :=
  nonGovernment ∧ earmarked → ¬individual

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제2항. 지역체육진흥협의회 중 ‘7명 이상 15명 이하’. -/
abbrev bound5p2 (people : Nat) : Prop :=
  people ≥ 7 ∧ people ≤ 15

/-- 제6조의3제5항. 입장권등 부정구매 및 부정판매 신고기관의 지정 중 각 호의 결합(어느 하나). -/
abbrev anyItem6s3p5 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제6조의4제1항. 입장권등의 부정판매에 대한 과징금의 부과 중 ‘50배 이하’. -/
abbrev bound6s4p1 (multiple : Nat) : Prop :=
  multiple ≤ 50

/-- 제6조의4제3항. 입장권등의 부정판매에 대한 과징금의 부과 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation6s4p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제8조제2항. 지방 체육의 진흥 중 ‘1회 이상’. -/
abbrev bound8p2 (times : Nat) : Prop :=
  times ≥ 1

/-- 제8조제3항. 지방 체육의 진흥 중 ‘1회 이상’. -/
abbrev bound8p3 (times : Nat) : Prop :=
  times ≥ 1

/-- 제10조의3제3항. 표준계약서의 작성 등 중 ‘매년’의 주기. -/
abbrev annual10s3p3 (years : Nat) : Prop :=
  years = 1

/-- 제10조의5제2항. 운영규정의 마련 및 준수 중 ‘매년’의 주기. -/
abbrev annual10s5p2 (years : Nat) : Prop :=
  years = 1

/-- 제11조의4제1항. 지정의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem11s4p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제11조의5. 체육지도자의 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem11s5 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제11조의6제1항. 체육지도자의 재교육 중 ‘2년마다’. -/
abbrev cycle11s6p1 (years : Nat) : Prop :=
  years = 2

/-- 제12조제1항. 체육지도자의 자격취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem12p1 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제12조의2제3항. 체육지도자 자격운영위원회 중 각 호의 결합(어느 하나). -/
abbrev anyItem12s2p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제16조의2제4항. 생활체육 활동 및 체력 인증 중 ‘1년 이내’. -/
abbrev bound16s2p4 (years : Nat) : Prop :=
  years ≤ 1

/-- 제17조제3항. 체육 용구의 생산 장려 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem17p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제17조제6항. 체육 용구의 생산 장려 등 중 ‘20일 이내’. -/
abbrev bound17p6 (days : Nat) : Prop :=
  days ≤ 20

/-- 제18조의2제3항. 선수 등 체육인 보호 시책의 마련 등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation18s2p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제18조의7제1항. 신고자등의 보호 중 각 호의 결합(어느 하나). -/
abbrev anyItem18s7p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제18조의7제2항. 신고자등의 보호 중 각 호의 결합(어느 하나). -/
abbrev anyItem18s7p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제18조의8. 위반행위 등에 대한 조치 중 각 호의 결합(어느 하나). -/
abbrev anyItem18s8 (item1 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item3 ∨ item4 ∨ item5

/-- 제18조의9제2항. 고발 및 징계요구 등 중 ‘90일 이내’. -/
abbrev bound18s9p2 (days : Nat) : Prop :=
  days ≤ 90

/-- 제18조의9제3항. 고발 및 징계요구 등 중 ‘90일 이내’. -/
abbrev bound18s9p3 (days : Nat) : Prop :=
  days ≤ 90

/-- 제18조의9제6항제1호. 고발 및 징계요구 등 중 ‘10년 이하’. -/
abbrev bound18s9p6i1 (years : Nat) : Prop :=
  years ≤ 10

/-- 제18조의9제7항. 고발 및 징계요구 등 중 ‘7일 이내’. -/
abbrev bound18s9p7 (days : Nat) : Prop :=
  days ≤ 7

/-- 제18조의9제8항. 고발 및 징계요구 등 중 ‘30일 이내’. -/
abbrev bound18s9p8 (days : Nat) : Prop :=
  days ≤ 30

/-- 제18조의9제9항. 고발 및 징계요구 등 중 ‘90일 이내’. -/
abbrev bound18s9p9 (days : Nat) : Prop :=
  days ≤ 90

/-- 제18조의9제9항. 고발 및 징계요구 등 중 ‘90일 이내’. -/
abbrev bound18s9p9n2 (days : Nat) : Prop :=
  days ≤ 90

/-- 제18조의9제11항. 고발 및 징계요구 등 중 ‘2년 이내’. -/
abbrev bound18s9p11 (years : Nat) : Prop :=
  years ≤ 2

/-- 제18조의9제12항. 고발 및 징계요구 등 중 ‘2년 이내’. -/
abbrev bound18s9p12 (years : Nat) : Prop :=
  years ≤ 2

/-- 제18조의16제1항. 체육계 인권침해 및 스포츠비리 실태조사 중 ‘매년’의 주기. -/
abbrev annual18s16p1 (years : Nat) : Prop :=
  years = 1

/-- 제18조의16제2항. 체육계 인권침해 및 스포츠비리 실태조사 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation18s16p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제22조의3제1항. 성과의 평가 중 ‘매년’의 주기. -/
abbrev annual22s3p1 (years : Nat) : Prop :=
  years = 1

/-- 제24조제2항. 체육진흥투표권의 발행사업 등 중 ‘매년’의 주기. -/
abbrev annual24p2 (years : Nat) : Prop :=
  years = 1

/-- 제26조제2항. 유사행위의 금지 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem26p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제27조제1항. 환급금 중 ‘100분의 50 이상’. -/
abbrev ratio27p1 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 50 * base

/-- 제30조제2항. 체육진흥투표권의 판매 및 구매 제한 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem30p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제31조제2항. 사업 계획의 승인과 감독 등 중 ‘2개월 이내’. -/
abbrev bound31p2 (months : Nat) : Prop :=
  months ≤ 2

/-- 제35조의3제1항. 자료 또는 정보의 제공 요청 등 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation35s3p1 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제37조. 임원 중 ‘15명 이내’. -/
abbrev bound37 (people : Nat) : Prop :=
  people ≤ 15

/-- 제39조제2항. 회계 감독 등 중 ‘2개월 이내’. -/
abbrev bound39p2 (months : Nat) : Prop :=
  months ≤ 2

/-- 제45조. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem45 (item1 item3 item4 : Prop) : Prop :=
  item1 ∨ item3 ∨ item4

/-- 제45조의2제2항. 포상금 지급 중 각 호의 결합(어느 하나). -/
abbrev anyItem45s2p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제46조의2. 규제의 재검토 중 ‘3년마다’. -/
abbrev cycle46s2 (years : Nat) : Prop :=
  years = 3

/-- 제46조의3. 벌칙 적용에서 공무원 의제 중 각 호의 결합(어느 하나). -/
abbrev anyItem46s3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제47조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem47 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제47조. 벌칙 중 ‘7년 이하’. -/
abbrev bound47 (years : Nat) : Prop :=
  years ≤ 7

/-- 제47조. 벌칙 중 ‘7천만원 이하’(원 단위). -/
abbrev amount47 (won : Nat) : Prop :=
  won ≤ 70000000

/-- 제48조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem48 (item1 item2 item3 item4 item5 item5s2 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item5s2 ∨ item6

/-- 제48조. 벌칙 중 ‘5년 이하’. -/
abbrev bound48 (years : Nat) : Prop :=
  years ≤ 5

/-- 제48조. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount48 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제49조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem49 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제49조. 벌칙 중 ‘3년 이하’. -/
abbrev bound49 (years : Nat) : Prop :=
  years ≤ 3

/-- 제49조. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount49 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제49조의2. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem49s2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제49조의2. 벌칙 중 ‘1년 이하’. -/
abbrev bound49s2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제49조의2. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount49s2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제52조. 자격정지의 병과 중 ‘10년 이하’. -/
abbrev bound52 (years : Nat) : Prop :=
  years ≤ 10

/-- 제54조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare54 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제55조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem55p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제55조제1항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount55p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제55조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem55p2 (item1 item1s2 item2 item3 item4 item6 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2 ∨ item3 ∨ item4 ∨ item6

/-- 제55조제2항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount55p2 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제55조제3항. 과태료 중 ‘200만원 이하’(원 단위). -/
abbrev amount55p3 (won : Nat) : Prop :=
  won ≤ 2000000

/-- 제55조제4항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem55p4 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제55조제4항. 과태료 중 ‘100만원 이하’(원 단위). -/
abbrev amount55p4 (won : Nat) : Prop :=
  won ≤ 1000000

end KoreanLaw.NationalSports
