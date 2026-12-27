import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 공직선거법 -/

namespace KoreanLaw.PublicElections

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제3조. 정의 선언. -/
def «정의».«선거인» : LegalTerm .publicElections :=
  ⟨"선거인", "제3조", "이 법에서 “선거인”이란 선거권이 있는 사람으로서 선거인명부 또는 재외선거인명부에 올라 있는 사람을 말한다."⟩

/-- 제8조의2제1항. 설치 선언. -/
def «설치».«선거방송심의위원회» : Institution .publicElections :=
  ⟨"선거방송심의위원회", "제8조의2제1항", .required, "「방송미디어통신위원회의 설치 및 운영에 관한 법률」 제18조제1항에 따른 방송미디어통신심의위원회(이하 “방송미디어통신심의위원회”라 한다)는 선거방송의 공정성을 유지하기 위하여 다음 각 호의 구분에 따른 기간 동안 선거방송심의위원회를 설치ㆍ운영하여야 한다.\n1. 임기만료에 의한 선거\n제60조의2제1항에 따른 예비후보자등록신청개시일 전일부터 선거일 후 30일까지\n2. 보궐선거등\n선거일 전 60일(선거일 전 60일 후에 실시사유가 확정된 보궐선거등의 경우에는 그 선거의 실시사유가 확정된 후 10일)부터 선거일 후 30일까지"⟩

/-- 제8조의3제1항. 설치 선언. -/
def «설치».«선거기사심의위원회» : Institution .publicElections :=
  ⟨"선거기사심의위원회", "제8조의3제1항", .required, "「언론중재 및 피해구제 등에 관한 법률」 제7조에 따른 언론중재위원회(이하 “언론중재위원회”라 한다)는 선거기사(사설ㆍ논평ㆍ광고 그 밖에 선거에 관한 내용을 포함한다. 이하 이 조에서 같다)의 공정성을 유지하기 위하여 제8조의2제1항 각 호의 구분에 따른 기간 동안 선거기사심의위원회를 설치ㆍ운영하여야 한다."⟩

/-- 제8조의5제1항. 설치 선언. -/
def «설치».«인터넷선거보도심의위원회» : Institution .publicElections :=
  ⟨"인터넷선거보도심의위원회", "제8조의5제1항", .required, "중앙선거관리위원회는 인터넷언론사[「신문 등의 진흥에 관한 법률」 제2조(정의)제4호에 따른 인터넷신문사업자 그 밖에 정치ㆍ경제ㆍ사회ㆍ문화ㆍ시사 등에 관한 보도ㆍ논평ㆍ여론 및 정보 등을 전파할 목적으로 취재ㆍ편집ㆍ집필한 기사를 인터넷을 통하여 보도ㆍ제공하거나 매개하는 인터넷홈페이지를 경영ㆍ관리하는 자와 이와 유사한 언론의 기능을 행하는 인터넷홈페이지를 경영ㆍ관리하는 자를 말한다. 이하 같다]의 인터넷홈페이지에 게재된 선거보도[사설ㆍ논평ㆍ사진ㆍ방송ㆍ동영상 기타 선거에 관한 내용을 포함한다. 이하 이 조 및 제8조의6(인터넷언론사의 정정보도 등)에서 같다]의 공정성을 유지하기 위하여 인터넷선거보도심의위원회를 설치ㆍ운영하여야 한다."⟩

/-- 제8조의7제1항. 설치 선언. -/
def «설치».«선거방송토론위원회» : Institution .publicElections :=
  ⟨"선거방송토론위원회", "제8조의7제1항", .qualified, "각급선거관리위원회(읍ㆍ면ㆍ동선거관리위원회를 제외한다. 이하 이 조에서 같다)는 제82조의2(선거방송토론위원회 주관 대담ㆍ토론회)의 규정에 의한 대담ㆍ토론회와 제82조의3(선거방송토론위원회 주관 정책토론회)의 규정에 의한 정책토론회(이하 이 조에서 “대담ㆍ토론회등”이라 한다)를 공정하게 주관ㆍ진행하기 위하여 각각 선거방송토론위원회(이하 이 조에서 “각급선거방송토론위원회”라 한다)를 설치ㆍ운영하여야 한다. 다만, 구ㆍ시ㆍ군선거관리위원회에 설치하는 구ㆍ시ㆍ군선거방송토론위원회(이하 “구ㆍ시ㆍ군선거방송토론위원회”라 한다)는 지역구국회의원선거구단위 또는 「방송법」에 의한 종합유선방송사업자의 방송권역단위로 설치ㆍ운영할 수 있다."⟩

/-- 제8조의8제1항. 설치 선언. -/
def «설치».«선거여론조사심의위원회» : Institution .publicElections :=
  ⟨"선거여론조사심의위원회", "제8조의8제1항", .required, "중앙선거관리위원회와 시ㆍ도선거관리위원회는 선거에 관한 여론조사의 객관성ㆍ신뢰성을 확보하기 위하여 선거여론조사심의위원회를 각각 설치ㆍ운영하여야 한다."⟩

/-- 제13조제2항. 정의 선언. -/
def «정의».«선거구선거사무» : LegalTerm .publicElections :=
  ⟨"선거구선거사무", "제13조제2항", "제1항에서 “선거구선거사무”라 함은 선거에 관한 사무중 후보자등록 및 당선인결정 등과 같이 당해 선거구를 단위로 행하여야 하는 선거사무를 말한다."⟩

/-- 제18조제2항. 정의 선언. -/
def «정의».«선거범» : LegalTerm .publicElections :=
  ⟨"선거범", "제18조제2항", "제1항제3호에서 “선거범”이라 함은 제16장 벌칙에 규정된 죄와 「국민투표법」 위반의 죄를 범한 자를 말한다."⟩

/-- 제24조제1항. 설치 선언. -/
def «설치».«국회의원선거구획정위원회_제24조제1항» : Institution .publicElections :=
  ⟨"국회의원선거구획정위원회", "제24조제1항", .required, "국회의원지역구의 공정한 획정을 위하여 임기만료에 따른 국회의원선거의 선거일 전 18개월부터 해당 국회의원선거에 적용되는 국회의원지역구의 명칭과 그 구역이 확정되어 효력을 발생하는 날까지 국회의원선거구획정위원회를 설치ㆍ운영한다."⟩

/-- 제24조제2항. 설치 선언. -/
def «설치».«국회의원선거구획정위원회_제24조제2항» : Institution .publicElections :=
  ⟨"국회의원선거구획정위원회", "제24조제2항", .required, "국회의원선거구획정위원회는 중앙선거관리위원회에 두되, 직무에 관하여 독립의 지위를 가진다."⟩

/-- 제24조의3제1항. 설치 선언. -/
def «설치».«자치구ㆍ시ㆍ군의원선거구획정위원회» : Institution .publicElections :=
  ⟨"자치구ㆍ시ㆍ군의원선거구획정위원회", "제24조의3제1항", .required, "자치구ㆍ시ㆍ군의원지역선거구(이하 “자치구ㆍ시ㆍ군의원지역구”라 한다)의 공정한 획정을 위하여 시ㆍ도에 자치구ㆍ시ㆍ군의원선거구획정위원회를 둔다."⟩

/-- 제30조제3항. 정의 선언. -/
def «정의».«같은 종류의 지방자치단체» : LegalTerm .publicElections :=
  ⟨"같은 종류의 지방자치단체", "제30조제3항", "이 법에서 “같은 종류의 지방자치단체”라 함은 「지방자치법」 제2조(地方自治團體의 종류)제1항에 의한 같은 종류의 지방자치단체를 말한다."⟩

/-- 제33조제3항. 정의 선언. -/
def «정의».«선거기간» : LegalTerm .publicElections :=
  ⟨"선거기간", "제33조제3항", "“선거기간”이란 다음 각 호의 기간을 말한다.\n1. 대통령선거: 후보자등록마감일의 다음 날부터 선거일까지\n2. 국회의원선거와 지방자치단체의 의회의원 및 장의 선거: 후보자등록마감일 후 6일부터 선거일까지"⟩

/-- 제35조제4항. 정의 선언. -/
def «정의».«보궐선거 등» : LegalTerm .publicElections :=
  ⟨"보궐선거 등", "제35조제4항", "이 법에서 “보궐선거 등”이라 함은 제1항 내지 제3항 및 제36조(延期된 選擧 등의 選擧日)의 규정에 의한 선거를 말한다."⟩

/-- 제35조제5항. 정의 선언. -/
def «정의».«선거의 실시사유가 확정된 때_제35조제5항» : LegalTerm .publicElections :=
  ⟨"선거의 실시사유가 확정된 때", "제35조제5항", "이 법에서 “선거의 실시사유가 확정된 때”라 함은 다음 각호에 해당하는 날을 말한다.\n1. 대통령의 궐위로 인한 선거는 그 사유가 발생한 날\n2. 지역구국회의원의 보궐선거는 중앙선거관리위원회가, 지방의회의원 및 지방자치단체의 장의 보궐선거는 관할선거구선거관리위원회가 그 사유의 통지를 받은 날\n3. 재선거는 그 사유가 확정된 날(법원의 판결 또는 결정에 의하여 확정된 경우에는 관할선거구선거관리위원회가 그 판결이나 결정의 통지를 받은 날). 이 경우 제195조(재선거)제2항의 규정에 의한 재선거에 있어서는 보궐선거의 실시사유가 확정된 때를 재선거의 실시사유가 확정된 때로 본다.\n4. 지방의회의원의 증원선거는 새로 정한 선거구에 관한 별표 2 또는 시ㆍ도조례의 효력이 발생한 날\n5. 지방자치단체의 설치ㆍ폐지ㆍ분할 또는 합병에 의한 지방자치단체의 장 선거는 당해 지방자치단체의 설치ㆍ폐지ㆍ분할 또는 합병에 관한 법률의 효력이 발생한 날\n6. 연기된 선거는 제196조(選擧의 延期)제3항의 규정에 의하여 그 선거의 연기를 공고한 날\n7. 재투표는 제36조의 규정에 의하여 그 재투표일을 공고한 날"⟩

/-- 제58조제1항. 정의 선언. -/
def «정의».«선거운동» : LegalTerm .publicElections :=
  ⟨"선거운동", "제58조제1항", "이 법에서 “선거운동”이라 함은 당선되거나 되게 하거나 되지 못하게 하기 위한 행위를 말한다. 다만, 다음 각 호의 어느 하나에 해당하는 행위는 선거운동으로 보지 아니한다.\n1. 선거에 관한 단순한 의견개진 및 의사표시\n2. 입후보와 선거운동을 위한 준비행위\n3. 정당의 후보자 추천에 관한 단순한 지지ㆍ반대의 의견개진 및 의사표시\n4. 통상적인 정당활동\n5. 삭제\n6. 설날ㆍ추석 등 명절 및 석가탄신일ㆍ기독탄신일 등에 하는 의례적인 인사말을 문자메시지(그림말ㆍ음성ㆍ화상ㆍ동영상 등을 포함한다. 이하 같다)로 전송하는 행위"⟩

/-- 제71조제2항. 정의 선언. -/
def «정의».«지역방송시설» : LegalTerm .publicElections :=
  ⟨"지역방송시설", "제71조제2항", "이 법에서 “지역방송시설”이란 해당 시ㆍ도의 관할구역 안에 있는 방송시설(도의 경우 해당 도의 구역을 방송권역으로 하는 인접한 특별시 또는 광역시 안에 있는 방송시설을 포함한다)을 말하며, 해당 시ㆍ도의 관할 구역 안에 지역방송시설이 없는 시ㆍ도로서 서울특별시에 인접한 시ㆍ도의 경우 서울특별시 안에 있는 방송시설을 말한다."⟩

/-- 제79조제2항. 정의 선언. -/
def «정의».«공개장소에서의 연설ㆍ대담» : LegalTerm .publicElections :=
  ⟨"공개장소에서의 연설ㆍ대담", "제79조제2항", "제1항에서 “공개장소에서의 연설ㆍ대담”이라 함은 후보자ㆍ선거사무장ㆍ선거연락소장ㆍ선거사무원(이하 이 조에서 “후보자등”이라 한다)과 후보자등이 선거운동을 할 수 있는 사람 중에서 지정한 사람이 도로변ㆍ광장ㆍ공터ㆍ주민회관ㆍ시장 또는 점포, 그 밖에 중앙선거관리위원회규칙으로 정하는 다수인이 왕래하는 공개장소를 방문하여 정당이나 후보자에 대한 지지를 호소하는 연설을 하거나 청중의 질문에 대답하는 방식으로 대담하는 것을 말한다."⟩

/-- 제81조제2항. 정의 선언. -/
def «정의».«대담» : LegalTerm .publicElections :=
  ⟨"대담", "제81조제2항", "제1항에서 “대담”이라 함은 1인의 후보자 또는 대담자가 소속정당의 정강ㆍ정책이나 후보자의 정견 기타사항에 관하여 사회자 또는 질문자의 질문에 대하여 답변하는 것을 말하고, “토론”이라 함은 2인 이상의 후보자 또는 토론자가 사회자의 주관하에 소속정당의 정강 ㆍ정책이나 후보자의 정견 기타사항에 관한 주제에 대하여 사회자를 통하여 질문ㆍ답변하는 것을 말한다."⟩

/-- 제95조제2항. 정의 선언. -/
def «정의».«선거에 관한 기사» : LegalTerm .publicElections :=
  ⟨"선거에 관한 기사", "제95조제2항", "제1항에서 “선거에 관한 기사”라 함은 후보자(후보자가 되려는 사람을 포함한다. 이하 제96조 및 제97조에서 같다)의 당락이나 특정 정당(창당준비위원회를 포함한다)에 유리 또는 불리한 기사를 말하며, “통상방법에 의한 배부”라 함은 종전의 방법과 범위안에서 발행ㆍ배부하는 것을 말한다."⟩

/-- 제95조제2항. 정의 선언. -/
def «정의».«통상방법에 의한 배부» : LegalTerm .publicElections :=
  ⟨"통상방법에 의한 배부", "제95조제2항", "제1항에서 “선거에 관한 기사”라 함은 후보자(후보자가 되려는 사람을 포함한다. 이하 제96조 및 제97조에서 같다)의 당락이나 특정 정당(창당준비위원회를 포함한다)에 유리 또는 불리한 기사를 말하며, “통상방법에 의한 배부”라 함은 종전의 방법과 범위안에서 발행ㆍ배부하는 것을 말한다."⟩

/-- 제112조제1항. 정의 선언. -/
def «정의».«기부행위» : LegalTerm .publicElections :=
  ⟨"기부행위", "제112조제1항", "이 법에서 “기부행위”라 함은 당해 선거구안에 있는 자나 기관ㆍ단체ㆍ시설 및 선거구민의 모임이나 행사 또는 당해 선거구의 밖에 있더라도 그 선거구민과 연고가 있는 자나 기관ㆍ단체ㆍ시설에 대하여 금전ㆍ물품 기타 재산상 이익의 제공, 이익제공의 의사표시 또는 그 제공을 약속하는 행위를 말한다.\n1. 삭제\n2. 삭제\n3. 삭제\n4. 삭제\n5. 삭제\n6. 삭제\n7. 삭제\n8. 삭제\n9. 삭제\n10. 삭제\n11. 삭제"⟩

/-- 제112조제3항. 정의 선언. -/
def «정의».«통상적인 범위에서 제공하는 음식물 또는 음료» : LegalTerm .publicElections :=
  ⟨"통상적인 범위에서 제공하는 음식물 또는 음료", "제112조제3항", "제2항에서 “통상적인 범위에서 제공하는 음식물 또는 음료”라 함은 중앙선거관리위원회규칙으로 정하는 금액범위안에서 일상적인 예를 갖추는데 필요한 정도로 현장에서 소비될 것으로 제공하는 것을 말하며, 기념품 또는 선물로 제공하는 것은 제외한다."⟩

/-- 제114조제2항. 정의 선언. -/
def «정의».«후보자 또는 그 가족과 관계있는 회사 등» : LegalTerm .publicElections :=
  ⟨"후보자 또는 그 가족과 관계있는 회사 등", "제114조제2항", "제1항에서 “후보자 또는 그 가족과 관계있는 회사 등”이라 함은 다음 각 호의 어느 하나에 해당하는 회사 등을 말한다.\n1. 후보자가 임ㆍ직원 또는 구성원으로 있거나 기금을 출연하여 설립하고 운영에 참여하고 있거나 관계법규나 규약에 의하여 의사결정에 실질적으로 영향력을 행사할 수 있는 회사 기타 법인ㆍ단체\n2. 후보자의 가족이 임원 또는 구성원으로 있거나 기금을 출연하여 설립하고 운영에 참여하고 있거나 관계법규 또는 규약에 의하여 의사결정에 실질적으로 영향력을 행사할 수 있는 회사 기타 법인ㆍ단체\n3. 후보자가 소속한 정당이나 후보자를 위하여 설립한 「정치자금법」에 의한 후원회"⟩

/-- 제119조제1항. 정의 선언. -/
def «정의».«선거비용» : LegalTerm .publicElections :=
  ⟨"선거비용", "제119조제1항", "이 법에서 “선거비용”이라 함은 당해 선거에서 선거운동을 위하여 소요되는 금전ㆍ물품 및 채무 그 밖에 모든 재산상의 가치가 있는 것으로서 당해 후보자(후보자가 되려는 사람을 포함하며, 대통령선거에 있어서 정당추천후보자와 비례대표국회의원선거 및 비례대표지방의회의원선거에 있어서는 그 추천정당을 포함한다. 이하 이 항에서 같다)가 부담하는 비용과 다음 각 호의 어느 하나에 해당되는 비용을 말한다.\n1. 후보자가 이 법에 위반되는 선거운동을 위하여 지출한 비용과 기부행위제한규정을 위반하여 지출한 비용\n2. 정당, 정당선거사무소의 소장, 후보자의 배우자 및 직계존비속, 선거사무장ㆍ선거연락소장ㆍ회계책임자가 해당 후보자의 선거운동(위법선거운동을 포함한다. 이하 이 항에서 같다)을 위하여 지출한 비용과 기부행위제한규정을 위반하여 지출한 비용\n3. 선거사무장ㆍ선거연락소장ㆍ회계책임자로 선임된 사람이 선임ㆍ신고되기 전까지 해당 후보자의 선거운동을 위하여 지출한 비용과 기부행위제한규정을 위반하여 지출한 비용\n4. 제2호 및 제3호에 규정되지 아니한 사람이라도 누구든지 후보자, 제2호 또는 제3호에 규정된 자와 통모하여 해당 후보자의 선거운동을 위하여 지출한 비용과 기부행위제한규정을 위반하여 지출한 비용"⟩

/-- 제119조제2항. 정의 선언. -/
def «정의».«수입» : LegalTerm .publicElections :=
  ⟨"수입", "제119조제2항", "이 법에서 “수입”이라 함은 선거비용의 충당을 위한 금전 및 금전으로 환가할 수 있는 물품 기타 재산상의 이익을 받거나 받기로 한 약속을 말한다."⟩

/-- 제119조제3항. 정의 선언. -/
def «정의».«지출» : LegalTerm .publicElections :=
  ⟨"지출", "제119조제3항", "이 법에서 “지출”이라 함은 선거비용의 제공ㆍ교부 또는 그 약속을 말한다."⟩

/-- 제119조제4항. 정의 선언. -/
def «정의».«회계책임자» : LegalTerm .publicElections :=
  ⟨"회계책임자", "제119조제4항", "이 법에서 “회계책임자”라 함은 「정치자금법」 제34조(회계책임자의 선임신고 등)제1항제5호ㆍ제6호 또는 제3항의 규정에 의하여 선임신고된 각각의 회계책임자를 말한다."⟩

/-- 제140조제3항. 정의 선언. -/
def «정의».«개편대회» : LegalTerm .publicElections :=
  ⟨"개편대회", "제140조제3항", "제1항에서 “개편대회”라 함은 정당의 대표자의 변경 등 당헌ㆍ당규상의 조직개편에 관한 안건을 처리하기 위하여 개최하는 당원총회 또는 그 대의기관의 회의 등 집회를 말하고, “후보자선출대회”라 함은 정당의 각급 당부가 이 법에 의한 선거의 당해 정당추천후보자를 선출하기 위하여 제57조의2(당내경선의 실시)의 규정에 의하여 개최하는 집회를 말한다."⟩

/-- 제201조제6항. 정의 선언. -/
def «정의».«선거의 실시사유가 확정된 때_제201조제6항» : LegalTerm .publicElections :=
  ⟨"선거의 실시사유가 확정된 때", "제201조제6항", "제1항 후단 및 제5항에 따라 실시하는 보궐선거등의 “선거의 실시사유가 확정된 때”란 제35조제5항에도 불구하고 관할선거구선거관리위원회가 해당 지방의회의장으로부터 그 지방의회 의원정수의 4분의 1이상의 궐원에 해당하는 의원의 궐원을 통보받은 날을 말한다."⟩

/-- 제202조제1항. 정의 선언. -/
def «정의».«동시선거» : LegalTerm .publicElections :=
  ⟨"동시선거", "제202조제1항", "이 법에서 “동시선거”라 함은 선거구의 일부 또는 전부가 서로 겹치는 구역에서 2 이상의 다른 종류의 선거를 같은 선거일에 실시하는 것을 말한다."⟩

/-- 제218조제1항. 설치 선언. -/
def «설치».«재외선거관리위원회» : Institution .publicElections :=
  ⟨"재외선거관리위원회", "제218조제1항", .qualified, "중앙선거관리위원회는 대통령선거와 임기만료에 따른 국회의원선거를 실시하는 때마다 선거일 전 180일부터 선거일 후 30일까지 「대한민국재외공관 설치법」 제2조에 따른 공관(공관이 설치되지 아니한 지역에서 영사사무를 수행하는 사무소와 같은 법 제3조에 따른 분관 또는 출장소를 포함하고, 영사사무를 수행하지 아니하거나 영사관할구역이 없는 공관 및 영사관할구역 안에 공관사무소가 설치되지 아니한 공관은 제외한다. 이하 이 장에서 “공관”이라 한다)마다 재외선거의 공정한 관리를 위하여 재외선거관리위원회를 설치ㆍ운영하여야 한다. 다만, 대통령의 궐위(闕位)로 인한 선거 또는 재선거는 그 선거의 실시사유가 확정된 날부터 10일 이내에 재외선거관리위원회를 설치하여야 한다."⟩

/-- 제262조의3제2항. 설치 선언. -/
def «설치».«포상금심사위원회» : Institution .publicElections :=
  ⟨"포상금심사위원회", "제262조의3제2항", .required, "중앙선거관리위원회 및 시ㆍ도선거관리위원회는 제1항에 따른 포상금 지급의 심사를 위하여 중앙선거관리위원회규칙으로 정하는 바에 따라 각각 포상금심사위원회를 설치ㆍ운영하여야 한다."⟩

/-- 제271조의2제3항. 정의 선언. -/
def «정의».«광고» : LegalTerm .publicElections :=
  ⟨"광고", "제271조의2제3항", "제1항의 “광고”라 함은 후보자(후보자가 되고자 하는 자를 포함한다)의 당락이나 특정정당(창당준비위원회를 포함한다)에 유리 또는 불리한 광고(이 법의 규정에 의한 광고를 제외한다)를 말한다."⟩

/-- 제278조제5항. 설치 선언. -/
def «설치».«전자선거추진협의회» : Institution .publicElections :=
  ⟨"전자선거추진협의회", "제278조제5항", .optional, "중앙선거관리위원회는 제4항의 협의를 위하여 국회에 교섭단체를 구성한 정당이 참여하는 전자선거추진협의회를 설치ㆍ운영할 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제152조제1항. 투표용지 모형의 선거일 전 공고. -/
abbrev ballotModel (announced : Prop) (daysBefore : Nat) : Prop :=
  announced ∧ 7 ≤ daysBefore

/-- 제15조제1항. 대통령ㆍ국회의원 선거의 기본 요건과 지역구 추가 요건. 별도 결격사유 적용 전. -/
abbrev nationalFranchise (citizen districtElection listedConditionOnRollDate : Prop) (age : Nat) :
    Prop :=
  citizen ∧ 18 ≤ age ∧ (districtElection → listedConditionOnRollDate)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제6조제5항. 선거권행사의 보장 중 ‘매년’의 주기. -/
abbrev annual6p5 (years : Nat) : Prop :=
  years = 1

/-- 제8조의2제2항. 선거방송심의위원회 중 ‘9명 이내’. -/
abbrev bound8s2p2 (people : Nat) : Prop :=
  people ≤ 9

/-- 제8조의3제2항. 선거기사심의위원회 중 ‘9명 이내’. -/
abbrev bound8s3p2 (people : Nat) : Prop :=
  people ≤ 9

/-- 제8조의3제3항. 선거기사심의위원회 중 각 호의 결합(어느 하나). -/
abbrev anyItem8s3p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제8조의4제1항. 선거보도에 대한 반론보도청구 중 ‘10일 이내’. -/
abbrev bound8s4p1 (days : Nat) : Prop :=
  days ≤ 10

/-- 제8조의4제2항. 선거보도에 대한 반론보도청구 중 ‘48시간 이내’. -/
abbrev bound8s4p2 (hours : Nat) : Prop :=
  hours ≤ 48

/-- 제8조의4제2항. 선거보도에 대한 반론보도청구 중 ‘48시간 이내’. -/
abbrev bound8s4p2n2 (hours : Nat) : Prop :=
  hours ≤ 48

/-- 제8조의4제3항. 선거보도에 대한 반론보도청구 중 ‘48시간 이내’. -/
abbrev bound8s4p3 (hours : Nat) : Prop :=
  hours ≤ 48

/-- 제8조의5제2항. 인터넷선거보도심의위원회 중 ‘11인 이내’. -/
abbrev bound8s5p2 (people : Nat) : Prop :=
  people ≤ 11

/-- 제8조의6제2항. 인터넷언론사의 정정보도 등 중 ‘10일 이내’. -/
abbrev bound8s6p2 (days : Nat) : Prop :=
  days ≤ 10

/-- 제8조의6제4항. 인터넷언론사의 정정보도 등 중 ‘10일 이내’. -/
abbrev bound8s6p4 (days : Nat) : Prop :=
  days ≤ 10

/-- 제8조의6제5항. 인터넷언론사의 정정보도 등 중 ‘12시간 이내’. -/
abbrev bound8s6p5 (hours : Nat) : Prop :=
  hours ≤ 12

/-- 제8조의7제2항제1호. 선거방송토론위원회 중 ‘11명 이내’. -/
abbrev bound8s7p2i1 (people : Nat) : Prop :=
  people ≤ 11

/-- 제8조의7제2항제1호의2. 선거방송토론위원회 중 ‘9명 이내’. -/
abbrev bound8s7p2i1s2 (people : Nat) : Prop :=
  people ≤ 9

/-- 제8조의7제2항제2호. 선거방송토론위원회 중 ‘3명 이상’. -/
abbrev bound8s7p2i2 (people : Nat) : Prop :=
  people ≥ 3

/-- 제8조의7제2항제2호. 선거방송토론위원회 중 ‘9명 이내’. -/
abbrev bound8s7p2i2n2 (people : Nat) : Prop :=
  people ≤ 9

/-- 제8조의8제2항. 선거여론조사심의위원회 중 ‘9명 이내’. -/
abbrev bound8s8p2 (people : Nat) : Prop :=
  people ≤ 9

/-- 제8조의8제8항. 선거여론조사심의위원회 중 각 호의 결합(어느 하나). -/
abbrev anyItem8s8p8 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제8조의9제2항. 여론조사 기관ㆍ단체의 등록 등 중 ‘7일 이내’. -/
abbrev bound8s9p2 (days : Nat) : Prop :=
  days ≤ 7

/-- 제8조의9제4항. 여론조사 기관ㆍ단체의 등록 등 중 ‘14일 이내’. -/
abbrev bound8s9p4 (days : Nat) : Prop :=
  days ≤ 14

/-- 제8조의9제5항. 여론조사 기관ㆍ단체의 등록 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem8s9p5 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제8조의9제5항. 여론조사 기관ㆍ단체의 등록 등 중 ‘1년 이내’. -/
abbrev bound8s9p5 (years : Nat) : Prop :=
  years ≤ 1

/-- 제8조의9제5항제3호. 여론조사 기관ㆍ단체의 등록 등 중 ‘100만원 이상’(원 단위). -/
abbrev amount8s9p5i3 (won : Nat) : Prop :=
  won ≥ 1000000

/-- 제10조의2제2항. 공정선거지원단 중 ‘10명 이내’. -/
abbrev bound10s2p2 (people : Nat) : Prop :=
  people ≤ 10

/-- 제10조의2제2항. 공정선거지원단 중 ‘10인 이내’. -/
abbrev bound10s2p2n2 (people : Nat) : Prop :=
  people ≤ 10

/-- 제10조의2제2항. 공정선거지원단 중 ‘20인 이내’. -/
abbrev bound10s2p2n3 (people : Nat) : Prop :=
  people ≤ 20

/-- 제10조의3제1항. 사이버공정선거지원단 중 ‘5인 이상 10인 이하’. -/
abbrev bound10s3p1 (people : Nat) : Prop :=
  people ≥ 5 ∧ people ≤ 10

/-- 제10조의3제1항. 사이버공정선거지원단 중 ‘10인 이내’. -/
abbrev bound10s3p1n2 (people : Nat) : Prop :=
  people ≤ 10

/-- 제10조의3제2항. 사이버공정선거지원단 중 ‘30인 이내’. -/
abbrev bound10s3p2 (people : Nat) : Prop :=
  people ≤ 30

/-- 제11조제1항. 후보자 등의 신분보장 중 ‘7년 이상’. -/
abbrev bound11p1 (years : Nat) : Prop :=
  years ≥ 7

/-- 제11조제2항. 후보자 등의 신분보장 중 ‘5년 이상’. -/
abbrev bound11p2 (years : Nat) : Prop :=
  years ≥ 5

/-- 제11조제3항. 후보자 등의 신분보장 중 ‘3년 이상’. -/
abbrev bound11p3 (years : Nat) : Prop :=
  years ≥ 3

/-- 제15조제1항. 선거권 중 ‘18세 이상’. -/
abbrev bound15p1 (age : Nat) : Prop :=
  age ≥ 18

/-- 제15조제1항. 선거권 중 ‘18세 이상’. -/
abbrev bound15p1n2 (age : Nat) : Prop :=
  age ≥ 18

/-- 제15조제1항제2호. 선거권 중 ‘3개월 이상’. -/
abbrev bound15p1i2 (months : Nat) : Prop :=
  months ≥ 3

/-- 제15조제2항. 선거권 중 각 호의 결합(어느 하나). -/
abbrev anyItem15p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제15조제2항. 선거권 중 ‘18세 이상’. -/
abbrev bound15p2 (age : Nat) : Prop :=
  age ≥ 18

/-- 제15조제2항제2호. 선거권 중 ‘3개월 이상’. -/
abbrev bound15p2i2 (months : Nat) : Prop :=
  months ≥ 3

/-- 제16조제1항. 피선거권 중 ‘5년 이상’. -/
abbrev bound16p1 (years : Nat) : Prop :=
  years ≥ 5

/-- 제16조제1항. 피선거권 중 ‘40세 이상’. -/
abbrev bound16p1n2 (age : Nat) : Prop :=
  age ≥ 40

/-- 제16조제2항. 피선거권 중 ‘18세 이상’. -/
abbrev bound16p2 (age : Nat) : Prop :=
  age ≥ 18

/-- 제16조제3항. 피선거권 중 ‘60일 이상’. -/
abbrev bound16p3 (days : Nat) : Prop :=
  days ≥ 60

/-- 제16조제3항. 피선거권 중 ‘18세 이상’. -/
abbrev bound16p3n2 (age : Nat) : Prop :=
  age ≥ 18

/-- 제18조제1항. 선거권이 없는 자 중 각 호의 결합(어느 하나). -/
abbrev anyItem18p1 (item2 item3 item4 : Prop) : Prop :=
  item2 ∨ item3 ∨ item4

/-- 제18조제3항. 선거권이 없는 자 중 ‘300만원 이상’(원 단위). -/
abbrev amount18p3 (won : Nat) : Prop :=
  won ≥ 3000000

/-- 제18조제3항. 선거권이 없는 자 중 ‘3분의 1 이상’. -/
abbrev ratio18p3 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 1 * base

/-- 제19조. 피선거권이 없는 자 중 각 호의 결합(어느 하나). -/
abbrev anyItem19 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제22조제3항. 시ㆍ도의회의 의원정수 중 ‘19명 미만’. -/
abbrev bound22p3 (people : Nat) : Prop :=
  people < 19

/-- 제22조제4항. 시ㆍ도의회의 의원정수 중 ‘3인 미만’. -/
abbrev bound22p4 (people : Nat) : Prop :=
  people < 3

/-- 제24조제11항. 국회의원선거구획정위원회 중 ‘3분의 2 이상’. -/
abbrev ratio24p11 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제24조의2제3항. 국회의원지역구 확정 중 ‘3분의 2 이상’. -/
abbrev ratio24s2p3 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제24조의2제4항. 국회의원지역구 확정 중 ‘10일 이내’. -/
abbrev bound24s2p4 (days : Nat) : Prop :=
  days ≤ 10

/-- 제24조의3제2항. 자치구ㆍ시ㆍ군의원선거구획정위원회 중 ‘11명 이내’. -/
abbrev bound24s3p2 (people : Nat) : Prop :=
  people ≤ 11

/-- 제26조제2항. 지방의회의원선거구의 획정 중 ‘2인 이상 4인 이하’. -/
abbrev bound26p2 (people : Nat) : Prop :=
  people ≥ 2 ∧ people ≤ 4

/-- 제28조제1호. 임기중 지방의회의 의원정수의 조정 등 중 ‘14일 이내’. -/
abbrev bound28i1 (days : Nat) : Prop :=
  days ≤ 14

/-- 제28조제1호. 임기중 지방의회의 의원정수의 조정 등 중 ‘14일 이내’. -/
abbrev bound28i1n2 (days : Nat) : Prop :=
  days ≤ 14

/-- 제28조제1호. 임기중 지방의회의 의원정수의 조정 등 중 ‘14일 이내’. -/
abbrev bound28i1n3 (days : Nat) : Prop :=
  days ≤ 14

/-- 제28조제3호. 임기중 지방의회의 의원정수의 조정 등 중 ‘14일이내’. -/
abbrev bound28i3 (days : Nat) : Prop :=
  days ≤ 14

/-- 제28조제3호. 임기중 지방의회의 의원정수의 조정 등 중 ‘14일 이내’. -/
abbrev bound28i3n2 (days : Nat) : Prop :=
  days ≤ 14

/-- 제35조제1항. 보궐선거 등의 선거일 중 ‘60일 이내’. -/
abbrev bound35p1 (days : Nat) : Prop :=
  days ≤ 60

/-- 제35조제2항제1호. 보궐선거 등의 선거일 중 ‘매년’의 주기. -/
abbrev annual35p2i1 (years : Nat) : Prop :=
  years = 1

/-- 제35조제2항제2호. 보궐선거 등의 선거일 중 ‘60일 이내’. -/
abbrev bound35p2i2 (days : Nat) : Prop :=
  days ≤ 60

/-- 제35조제3항. 보궐선거 등의 선거일 중 ‘30일 이내’. -/
abbrev bound35p3 (days : Nat) : Prop :=
  days ≤ 30

/-- 제37조제1항. 명부작성 중 ‘5일 이내’. -/
abbrev bound37p1 (days : Nat) : Prop :=
  days ≤ 5

/-- 제37조제7항. 명부작성 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation37p7 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제38조제2항. 거소ㆍ선상투표신고 중 각 호의 결합(어느 하나). -/
abbrev anyItem38p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제38조제4항. 거소ㆍ선상투표신고 중 각 호의 결합(어느 하나). -/
abbrev anyItem38p4 (item1 item2 item3 item4 item5 item5s2 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item5s2 ∨ item6

/-- 제44조의2제2항. 통합선거인명부의 작성 중 ‘2회 이상’. -/
abbrev bound44s2p2 (times : Nat) : Prop :=
  times ≥ 2

/-- 제46조제1항. 명부사본의 교부 중 ‘24시간 이내’. -/
abbrev bound46p1 (hours : Nat) : Prop :=
  hours ≤ 24

/-- 제47조제3항. 정당의 후보자추천 중 ‘100분의 50 이상’. -/
abbrev ratio47p3 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 50 * base

/-- 제47조제4항. 정당의 후보자추천 중 ‘100분의 30 이상’. -/
abbrev ratio47p4 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 30 * base

/-- 제47조제5항. 정당의 후보자추천 중 ‘1명 이상’. -/
abbrev bound47p5 (people : Nat) : Prop :=
  people ≥ 1

/-- 제48조제2항제1호. 선거권자의 후보자추천 중 ‘700인 이상’. -/
abbrev bound48p2i1 (people : Nat) : Prop :=
  people ≥ 700

/-- 제48조제2항제2호. 선거권자의 후보자추천 중 ‘300인 이상 500인 이하’. -/
abbrev bound48p2i2 (people : Nat) : Prop :=
  people ≥ 300 ∧ people ≤ 500

/-- 제48조제2항제3호. 선거권자의 후보자추천 중 ‘100인 이상 200인 이하’. -/
abbrev bound48p2i3 (people : Nat) : Prop :=
  people ≥ 100 ∧ people ≤ 200

/-- 제48조제2항제4호. 선거권자의 후보자추천 중 ‘50인 이상’. -/
abbrev bound48p2i4 (people : Nat) : Prop :=
  people ≥ 50

/-- 제48조제2항제4호. 선거권자의 후보자추천 중 ‘3분의 1 이상’. -/
abbrev ratio48p2i4 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 1 * base

/-- 제48조제2항제5호. 선거권자의 후보자추천 중 ‘50인 이상 100인 이하’. -/
abbrev bound48p2i5 (people : Nat) : Prop :=
  people ≥ 50 ∧ people ≤ 100

/-- 제48조제2항제5호. 선거권자의 후보자추천 중 ‘30인 이상 50인 이하’. -/
abbrev bound48p2i5n2 (people : Nat) : Prop :=
  people ≥ 30 ∧ people ≤ 50

/-- 제48조제3항. 선거권자의 후보자추천 중 각 호의 결합(어느 하나). -/
abbrev anyItem48p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제49조제4항제4호. 후보자등록 등 중 ‘10만원 이하’(원 단위). -/
abbrev amount49p4i4 (won : Nat) : Prop :=
  won ≤ 100000

/-- 제49조제4항제5호. 후보자등록 등 중 ‘100만원 이상’(원 단위). -/
abbrev amount49p4i5 (won : Nat) : Prop :=
  won ≥ 1000000

/-- 제49조제9항. 후보자등록 등 중 ‘15일 이내’. -/
abbrev bound49p9 (days : Nat) : Prop :=
  days ≤ 15

/-- 제52조제1항. 등록무효 중 각 호의 결합(어느 하나). -/
abbrev anyItem52p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11

/-- 제53조제1항. 공무원 등의 입후보 중 각 호의 결합(어느 하나). -/
abbrev anyItem53p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9

/-- 제53조제1항제4호. 공무원 등의 입후보 중 ‘100분의 50 이상’. -/
abbrev ratio53p1i4 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 50 * base

/-- 제53조제2항. 공무원 등의 입후보 중 각 호의 결합(어느 하나). -/
abbrev anyItem53p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제56조제1항. 기탁금 중 ‘29세 이하’. -/
abbrev bound56p1 (age : Nat) : Prop :=
  age ≤ 29

/-- 제56조제1항. 기탁금 중 ‘30세 이상 39세 이하’. -/
abbrev bound56p1n2 (age : Nat) : Prop :=
  age ≥ 30 ∧ age ≤ 39

/-- 제56조제4항. 기탁금 중 ‘39세 이하’. -/
abbrev bound56p4 (age : Nat) : Prop :=
  age ≤ 39

/-- 제57조제1항. 기탁금의 반환 등 중 ‘30일 이내’. -/
abbrev bound57p1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제57조제2항. 기탁금의 반환 등 중 ‘10일 이내’. -/
abbrev bound57p2 (days : Nat) : Prop :=
  days ≤ 10

/-- 제57조의3제1항. 당내경선운동 중 각 호의 결합(어느 하나). -/
abbrev anyItem57s3p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제57조의8제1항. 당내경선 등을 위한 휴대전화 가상번호의 제공 중 각 호의 결합(어느 하나). -/
abbrev anyItem57s8p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제57조의8제2항. 당내경선 등을 위한 휴대전화 가상번호의 제공 중 ‘2일 이내’. -/
abbrev bound57s8p2 (days : Nat) : Prop :=
  days ≤ 2

/-- 제57조의8제5항. 당내경선 등을 위한 휴대전화 가상번호의 제공 중 ‘5일 이내’. -/
abbrev bound57s8p5 (days : Nat) : Prop :=
  days ≤ 5

/-- 제57조의8제7항. 당내경선 등을 위한 휴대전화 가상번호의 제공 중 각 호의 결합(어느 하나). -/
abbrev anyItem57s8p7 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제57조의8제9항. 당내경선 등을 위한 휴대전화 가상번호의 제공 중 각 호의 결합(어느 하나). -/
abbrev anyItem57s8p9 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제59조제2호. 선거운동기간 중 ‘20명 이하’. -/
abbrev bound59i2 (people : Nat) : Prop :=
  people ≤ 20

/-- 제60조제1항. 선거운동을 할 수 없는 자 중 각 호의 결합(어느 하나). -/
abbrev anyItem60p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9

/-- 제60조제1항제2호. 선거운동을 할 수 없는 자 중 ‘18세 미만’. -/
abbrev bound60p1i2 (age : Nat) : Prop :=
  age < 18

/-- 제60조제2항. 선거운동을 할 수 없는 자 중 ‘5일 이내’. -/
abbrev bound60p2 (days : Nat) : Prop :=
  days ≤ 5

/-- 제60조의2제4항. 예비후보자등록 중 각 호의 결합(어느 하나). -/
abbrev anyItem60s2p4 (item1 item1s2 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2 ∨ item3 ∨ item4

/-- 제60조의3제1항제4호. 예비후보자 등의 선거운동 중 ‘100분의 50 이상’. -/
abbrev ratio60s3p1i4 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 50 * base

/-- 제60조의3제2항. 예비후보자 등의 선거운동 중 각 호의 결합(어느 하나). -/
abbrev anyItem60s3p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제61조의2제2항. 정당선거사무소의 설치 중 ‘2인 이내’. -/
abbrev bound61s2p2 (people : Nat) : Prop :=
  people ≤ 2

/-- 제62조제2항제4호. 선거사무관계자의 선임 중 ‘10인 이내’. -/
abbrev bound62p2i4 (people : Nat) : Prop :=
  people ≤ 10

/-- 제62조제2항제7호. 선거사무관계자의 선임 중 ‘8명 이내’. -/
abbrev bound62p2i7 (people : Nat) : Prop :=
  people ≤ 8

/-- 제62조제3항제1호. 선거사무관계자의 선임 중 ‘10인 이내’. -/
abbrev bound62p3i1 (people : Nat) : Prop :=
  people ≤ 10

/-- 제62조제3항제2호. 선거사무관계자의 선임 중 ‘5인 이내’. -/
abbrev bound62p3i2 (people : Nat) : Prop :=
  people ≤ 5

/-- 제62조제3항제3호. 선거사무관계자의 선임 중 ‘3인 이내’. -/
abbrev bound62p3i3 (people : Nat) : Prop :=
  people ≤ 3

/-- 제62조제3항제4호. 선거사무관계자의 선임 중 ‘2인 이내’. -/
abbrev bound62p3i4 (people : Nat) : Prop :=
  people ≤ 2

/-- 제64조제2항. 선거벽보 중 ‘2일 이내’. -/
abbrev bound64p2 (days : Nat) : Prop :=
  days ≤ 2

/-- 제65조제8항제3호. 선거공보 중 ‘10만원 이하’(원 단위). -/
abbrev amount65p8i3 (won : Nat) : Prop :=
  won ≤ 100000

/-- 제67조제1항. 현수막 중 ‘2배 이내’. -/
abbrev bound67p1 (multiple : Nat) : Prop :=
  multiple ≤ 2

/-- 제69조제1항제1호. 신문광고 중 ‘70회 이내’. -/
abbrev bound69p1i1 (times : Nat) : Prop :=
  times ≤ 70

/-- 제69조제1항제2호. 신문광고 중 ‘20회 이내’. -/
abbrev bound69p1i2 (times : Nat) : Prop :=
  times ≤ 20

/-- 제69조제1항제3호. 신문광고 중 ‘5회 이내’. -/
abbrev bound69p1i3 (times : Nat) : Prop :=
  times ≤ 5

/-- 제69조제3항. 신문광고 중 ‘2인 이상’. -/
abbrev bound69p3 (people : Nat) : Prop :=
  people ≥ 2

/-- 제70조제1항제1호. 방송광고 중 ‘30회 이내’. -/
abbrev bound70p1i1 (times : Nat) : Prop :=
  times ≤ 30

/-- 제70조제1항제2호. 방송광고 중 ‘15회 이내’. -/
abbrev bound70p1i2 (times : Nat) : Prop :=
  times ≤ 15

/-- 제70조제1항제3호. 방송광고 중 ‘5회 이내’. -/
abbrev bound70p1i3 (times : Nat) : Prop :=
  times ≤ 5

/-- 제71조제1항제1호. 후보자 등의 방송연설 중 ‘20분 이내’. -/
abbrev bound71p1i1 (minutes : Nat) : Prop :=
  minutes ≤ 20

/-- 제71조제1항제1호. 후보자 등의 방송연설 중 ‘11회 이내’. -/
abbrev bound71p1i1n2 (times : Nat) : Prop :=
  times ≤ 11

/-- 제71조제1항제2호. 후보자 등의 방송연설 중 ‘10분 이내’. -/
abbrev bound71p1i2 (minutes : Nat) : Prop :=
  minutes ≤ 10

/-- 제71조제1항제3호. 후보자 등의 방송연설 중 ‘10분 이내’. -/
abbrev bound71p1i3 (minutes : Nat) : Prop :=
  minutes ≤ 10

/-- 제71조제1항제3호. 후보자 등의 방송연설 중 ‘2회 이내’. -/
abbrev bound71p1i3n2 (times : Nat) : Prop :=
  times ≤ 2

/-- 제71조제1항제4호. 후보자 등의 방송연설 중 ‘10분 이내’. -/
abbrev bound71p1i4 (minutes : Nat) : Prop :=
  minutes ≤ 10

/-- 제71조제1항제5호. 후보자 등의 방송연설 중 ‘10분 이내’. -/
abbrev bound71p1i5 (minutes : Nat) : Prop :=
  minutes ≤ 10

/-- 제71조제1항제5호. 후보자 등의 방송연설 중 ‘5회 이내’. -/
abbrev bound71p1i5n2 (times : Nat) : Prop :=
  times ≤ 5

/-- 제73조제1항. 경력방송 중 ‘2분 이내’. -/
abbrev bound73p1 (minutes : Nat) : Prop :=
  minutes ≤ 2

/-- 제73조제2항제1호. 경력방송 중 ‘8회 이상’. -/
abbrev bound73p2i1 (times : Nat) : Prop :=
  times ≥ 8

/-- 제73조제2항제2호. 경력방송 중 ‘2회 이상’. -/
abbrev bound73p2i2 (times : Nat) : Prop :=
  times ≥ 2

/-- 제73조제2항제3호. 경력방송 중 ‘3회 이상’. -/
abbrev bound73p2i3 (times : Nat) : Prop :=
  times ≥ 3

/-- 제81조제2항. 단체의 후보자등 초청 대담ㆍ토론회 중 ‘2인 이상’. -/
abbrev bound81p2 (people : Nat) : Prop :=
  people ≥ 2

/-- 제82조의2제1항제1호. 선거방송토론위원회 주관 대담ㆍ토론회 중 ‘3회 이상’. -/
abbrev bound82s2p1i1 (times : Nat) : Prop :=
  times ≥ 3

/-- 제82조의2제1항제2호. 선거방송토론위원회 주관 대담ㆍ토론회 중 ‘2회 이상’. -/
abbrev bound82s2p1i2 (times : Nat) : Prop :=
  times ≥ 2

/-- 제82조의2제2항제1호. 선거방송토론위원회 주관 대담ㆍ토론회 중 ‘1회 이상’. -/
abbrev bound82s2p2i1 (times : Nat) : Prop :=
  times ≥ 1

/-- 제82조의2제2항제2호. 선거방송토론위원회 주관 대담ㆍ토론회 중 ‘1회 이상’. -/
abbrev bound82s2p2i2 (times : Nat) : Prop :=
  times ≥ 1

/-- 제82조의2제3항. 선거방송토론위원회 주관 대담ㆍ토론회 중 ‘1회 이상’. -/
abbrev bound82s2p3 (times : Nat) : Prop :=
  times ≥ 1

/-- 제82조의2제3항. 선거방송토론위원회 주관 대담ㆍ토론회 중 ‘10분이내’. -/
abbrev bound82s2p3n2 (minutes : Nat) : Prop :=
  minutes ≤ 10

/-- 제82조의2제4항. 선거방송토론위원회 주관 대담ㆍ토론회 중 각 호의 결합(어느 하나). -/
abbrev anyItem82s2p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제82조의3제1항. 선거방송토론위원회 주관 정책토론회 중 ‘1회 이상’. -/
abbrev bound82s3p1 (times : Nat) : Prop :=
  times ≥ 1

/-- 제82조의3제1항제1호. 선거방송토론위원회 주관 정책토론회 중 ‘5인 이상’. -/
abbrev bound82s3p1i1 (people : Nat) : Prop :=
  people ≥ 5

/-- 제82조의3제1항제2호. 선거방송토론위원회 주관 정책토론회 중 ‘100분의 3 이상’. -/
abbrev ratio82s3p1i2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 3 * base

/-- 제82조의4제6항. 정보통신망을 이용한 선거운동 중 ‘3일 이내’. -/
abbrev bound82s4p6 (days : Nat) : Prop :=
  days ≤ 3

/-- 제82조의7제3항. 인터넷광고 중 ‘2인 이상’. -/
abbrev bound82s7p3 (people : Nat) : Prop :=
  people ≥ 2

/-- 제86조제1항. 공무원 등의 선거에 영향을 미치는 행위금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem86p1 (item1 item2 item3 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item5 ∨ item6 ∨ item7

/-- 제86조제2항. 공무원 등의 선거에 영향을 미치는 행위금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem86p2 (item2 item3 item4 item5 : Prop) : Prop :=
  item2 ∨ item3 ∨ item4 ∨ item5

/-- 제86조제5항. 공무원 등의 선거에 영향을 미치는 행위금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem86p5 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제87조제1항. 단체의 선거운동금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem87p1 (item1 item2 item3 item4 item5 item6 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item8

/-- 제90조제1항. 시설물설치 등의 금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem90p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제90조제2항. 시설물설치 등의 금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem90p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제96조제2항. 허위논평ㆍ보도 등 금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem96p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제105조제1항. 행렬 등의 금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem105p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제108조제3항. 여론조사의 결과공표금지 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem108p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제108조제5항. 여론조사의 결과공표금지 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem108p5 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제108조제8항. 여론조사의 결과공표금지 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem108p8 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제108조제9항. 여론조사의 결과공표금지 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem108p9 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제108조제11항. 여론조사의 결과공표금지 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem108p11 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제108조제12항. 여론조사의 결과공표금지 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem108p12 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제108조의2제3항. 선거여론조사를 위한 휴대전화 가상번호의 제공 중 ‘2일 이내’. -/
abbrev bound108s2p3 (days : Nat) : Prop :=
  days ≤ 2

/-- 제108조의3제2항. 정책ㆍ공약에 관한 비교평가결과의 공표제한 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem108s3p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제112조제2항. 기부행위의 정의 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem112p2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제112조제4항. 기부행위의 정의 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem112p4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제114조제2항. 정당 및 후보자의 가족 등의 기부행위제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem114p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제118조. 선거일후 답례금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem118 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제119조제1항. 선거비용 등의 정의 중 각 호의 결합(어느 하나). -/
abbrev anyItem119p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제120조. 선거비용으로 인정되지 아니하는 비용 중 각 호의 결합(어느 하나). -/
abbrev anyItem120 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10

/-- 제121조제1항. 선거비용제한액의 산정 중 ‘100만원 미만’(원 단위). -/
abbrev amount121p1 (won : Nat) : Prop :=
  won < 1000000

/-- 제121조제2항. 선거비용제한액의 산정 중 ‘매년’의 주기. -/
abbrev annual121p2 (years : Nat) : Prop :=
  years = 1

/-- 제122조의2제2항. 선거비용의 보전 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem122s2p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11

/-- 제122조의2제3항. 선거비용의 보전 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem122s2p3 (item1 item2 item3 item3s2 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item3s2 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제122조의2제4항. 선거비용의 보전 등 중 ‘6시간 이상’. -/
abbrev bound122s2p4 (hours : Nat) : Prop :=
  hours ≥ 6

/-- 제135조제2항제1호. 선거사무관계자에 대한 수당과 실비보상 중 ‘14만원 이내’(원 단위). -/
abbrev amount135p2i1 (won : Nat) : Prop :=
  won ≤ 140000

/-- 제135조제2항제2호. 선거사무관계자에 대한 수당과 실비보상 중 ‘14만원 이내’(원 단위). -/
abbrev amount135p2i2 (won : Nat) : Prop :=
  won ≤ 140000

/-- 제135조제2항제3호. 선거사무관계자에 대한 수당과 실비보상 중 ‘10만원 이내’(원 단위). -/
abbrev amount135p2i3 (won : Nat) : Prop :=
  won ≤ 100000

/-- 제135조제2항제4호. 선거사무관계자에 대한 수당과 실비보상 중 ‘10만원 이내’(원 단위). -/
abbrev amount135p2i4 (won : Nat) : Prop :=
  won ≤ 100000

/-- 제135조제2항제5호. 선거사무관계자에 대한 수당과 실비보상 중 ‘6만원 이내’(원 단위). -/
abbrev amount135p2i5 (won : Nat) : Prop :=
  won ≤ 60000

/-- 제135조의2제5항. 선거비용보전의 제한 중 ‘30일 이내’. -/
abbrev bound135s2p5 (days : Nat) : Prop :=
  days ≤ 30

/-- 제137조제1항제1호. 정강ㆍ정책의 신문광고 등의 제한 중 ‘70회 이내’. -/
abbrev bound137p1i1 (times : Nat) : Prop :=
  times ≤ 70

/-- 제137조제1항제2호. 정강ㆍ정책의 신문광고 등의 제한 중 ‘20회 이내’. -/
abbrev bound137p1i2 (times : Nat) : Prop :=
  times ≤ 20

/-- 제137조제1항제3호. 정강ㆍ정책의 신문광고 등의 제한 중 ‘10회 이내’. -/
abbrev bound137p1i3 (times : Nat) : Prop :=
  times ≤ 10

/-- 제137조의2제1항제1호. 정강ㆍ정책의 방송연설의 제한 중 ‘20분 이내’. -/
abbrev bound137s2p1i1 (minutes : Nat) : Prop :=
  minutes ≤ 20

/-- 제137조의2제1항제1호. 정강ㆍ정책의 방송연설의 제한 중 ‘10일이내’. -/
abbrev bound137s2p1i1n2 (days : Nat) : Prop :=
  days ≤ 10

/-- 제137조의2제1항제2호. 정강ㆍ정책의 방송연설의 제한 중 ‘10분 이내’. -/
abbrev bound137s2p1i2 (minutes : Nat) : Prop :=
  minutes ≤ 10

/-- 제137조의2제1항제2호. 정강ㆍ정책의 방송연설의 제한 중 ‘5회 이내’. -/
abbrev bound137s2p1i2n2 (times : Nat) : Prop :=
  times ≤ 5

/-- 제139조제1항. 정당기관지의 발행ㆍ배부제한 중 ‘2회 미만’. -/
abbrev bound139p1 (times : Nat) : Prop :=
  times < 2

/-- 제147조제9항. 투표소의 설치 중 각 호의 결합(어느 하나). -/
abbrev anyItem147p9 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제149조제1항. 기관ㆍ시설 안의 기표소 중 각 호의 결합(어느 하나). -/
abbrev anyItem149p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제149조제3항. 기관ㆍ시설 안의 기표소 중 ‘10명 이상’. -/
abbrev bound149p3 (people : Nat) : Prop :=
  people ≥ 10

/-- 제149조제4항. 기관ㆍ시설 안의 기표소 중 ‘10명 미만’. -/
abbrev bound149p4 (people : Nat) : Prop :=
  people < 10

/-- 제149조제4항. 기관ㆍ시설 안의 기표소 중 ‘2일 이내’. -/
abbrev bound149p4n2 (days : Nat) : Prop :=
  days ≤ 2

/-- 제150조제4항. 투표용지의 정당ㆍ후보자의 게재순위 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem150p4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제150조제4항제1호. 투표용지의 정당ㆍ후보자의 게재순위 등 중 ‘5명 이상’. -/
abbrev bound150p4i1 (people : Nat) : Prop :=
  people ≥ 5

/-- 제150조제4항제2호. 투표용지의 정당ㆍ후보자의 게재순위 등 중 ‘100분의 3 이상’. -/
abbrev ratio150p4i2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 3 * base

/-- 제150조제7항. 투표용지의 정당ㆍ후보자의 게재순위 등 중 ‘2명 이상’. -/
abbrev bound150p7 (people : Nat) : Prop :=
  people ≥ 2

/-- 제154조제2항. 거소투표자에 대한 투표용지의 발송 중 각 호의 결합(어느 하나). -/
abbrev anyItem154p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제157조제7항. 투표용지수령 및 기표절차 중 ‘2인 이상’. -/
abbrev bound157p7 (people : Nat) : Prop :=
  people ≥ 2

/-- 제158조의3제3항. 선상투표 중 ‘1명 이상’. -/
abbrev bound158s3p3 (people : Nat) : Prop :=
  people ≥ 1

/-- 제179조제1항. 무효투표 중 각 호의 결합(어느 하나). -/
abbrev anyItem179p1 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제179조제2항. 무효투표 중 각 호의 결합(어느 하나). -/
abbrev anyItem179p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제179조제3항. 무효투표 중 각 호의 결합(어느 하나). -/
abbrev anyItem179p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제179조제3항제2호. 무효투표 중 ‘2회 이상’. -/
abbrev bound179p3i2 (times : Nat) : Prop :=
  times ≥ 2

/-- 제179조제4항. 무효투표 중 각 호의 결합(어느 하나). -/
abbrev anyItem179p4 (item1 item2 item3 item5 item6 item7 item8 item9 item10 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10

/-- 제181조제5항. 개표참관 중 ‘100분의 20 이내’. -/
abbrev ratio181p5 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≤ 20 * base

/-- 제181조제11항. 개표참관 중 각 호의 결합(어느 하나). -/
abbrev anyItem181p11 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제187조제1항. 대통령당선인의 결정ㆍ공고ㆍ통지 중 ‘3분의 1 이상’. -/
abbrev ratio187p1 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 1 * base

/-- 제187조제2항. 대통령당선인의 결정ㆍ공고ㆍ통지 중 ‘2인 이상’. -/
abbrev bound187p2 (people : Nat) : Prop :=
  people ≥ 2

/-- 제188조제1항. 지역구국회의원당선인의 결정ㆍ공고ㆍ통지 중 ‘2인 이상’. -/
abbrev bound188p1 (people : Nat) : Prop :=
  people ≥ 2

/-- 제189조제1항. 비례대표국회의원의석의 배분과 당선인의 결정ㆍ공고ㆍ통지 중 각 호의 결합(어느 하나). -/
abbrev anyItem189p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제189조제1항제1호. 비례대표국회의원의석의 배분과 당선인의 결정ㆍ공고ㆍ통지 중 ‘100분의 3 이상’. -/
abbrev ratio189p1i1 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 3 * base

/-- 제190조제1항. 지역구지방의회의원당선인의 결정ㆍ공고ㆍ통지 중 ‘2인 이상’. -/
abbrev bound190p1 (people : Nat) : Prop :=
  people ≥ 2

/-- 제190조의2제1항. 비례대표지방의회의원당선인의 결정ㆍ공고ㆍ통지 중 ‘100분의 5 이상’. -/
abbrev ratio190s2p1 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 5 * base

/-- 제190조의2제2항. 비례대표지방의회의원당선인의 결정ㆍ공고ㆍ통지 중 ‘3분의 2 이상’. -/
abbrev ratio190s2p2 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제191조제1항. 지방자치단체의 장의 당선인의 결정ㆍ공고ㆍ통지 중 ‘2인 이상’. -/
abbrev bound191p1 (people : Nat) : Prop :=
  people ≥ 2

/-- 제192조제3항. 피선거권상실로 인한 당선무효 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem192p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제193조제1항. 당선인결정의 착오시정 중 ‘10일 이내’. -/
abbrev bound193p1 (days : Nat) : Prop :=
  days ≤ 10

/-- 제200조제2항. 보궐선거 중 ‘10일이내’. -/
abbrev bound200p2 (days : Nat) : Prop :=
  days ≤ 10

/-- 제200조제3항. 보궐선거 중 ‘120일 이내’. -/
abbrev bound200p3 (days : Nat) : Prop :=
  days ≤ 120

/-- 제201조제1항. 보궐선거등에 관한 특례 중 ‘1년 미만’. -/
abbrev bound201p1 (years : Nat) : Prop :=
  years < 1

/-- 제201조제1항. 보궐선거등에 관한 특례 중 ‘1년 이상’. -/
abbrev bound201p1n2 (years : Nat) : Prop :=
  years ≥ 1

/-- 제201조제1항. 보궐선거등에 관한 특례 중 ‘4분의 1 이상’. -/
abbrev ratio201p1 (part base : Nat) : Prop :=
  0 < base ∧ 4 * part ≥ 1 * base

/-- 제201조제1항. 보궐선거등에 관한 특례 중 ‘4분의 1 이상’. -/
abbrev ratio201p1n2 (part base : Nat) : Prop :=
  0 < base ∧ 4 * part ≥ 1 * base

/-- 제201조제4항. 보궐선거등에 관한 특례 중 ‘10일 이내’. -/
abbrev bound201p4 (days : Nat) : Prop :=
  days ≤ 10

/-- 제201조제5항. 보궐선거등에 관한 특례 중 ‘60일 이내’. -/
abbrev bound201p5 (days : Nat) : Prop :=
  days ≤ 60

/-- 제201조제6항. 보궐선거등에 관한 특례 중 ‘4분의 1이상’. -/
abbrev ratio201p6 (part base : Nat) : Prop :=
  0 < base ∧ 4 * part ≥ 1 * base

/-- 제205조제1항. 선거운동기구의 설치 및 선거사무관계자의 선임에 관한 특례 중 ‘2인 이상’. -/
abbrev bound205p1 (people : Nat) : Prop :=
  people ≥ 2

/-- 제205조제2항. 선거운동기구의 설치 및 선거사무관계자의 선임에 관한 특례 중 ‘2인 이상’. -/
abbrev bound205p2 (people : Nat) : Prop :=
  people ≥ 2

/-- 제207조제1항. 책자형 선거공보에 관한 특례 중 ‘2인 이상’. -/
abbrev bound207p1 (people : Nat) : Prop :=
  people ≥ 2

/-- 제209조. 공개장소에서의 연설ㆍ대담에 관한 특례 중 ‘2인 이상’. -/
abbrev bound209 (people : Nat) : Prop :=
  people ≥ 2

/-- 제212조. 거소투표ㆍ사전투표의 투표용지 발송과 회송 등에 관한 특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem212 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제213조제4항. 투표참관인선정 및 지정 등에 관한 특례 중 ‘8명 이내’. -/
abbrev bound213p4 (people : Nat) : Prop :=
  people ≤ 8

/-- 제218조제1항. 재외선거관리위원회 설치ㆍ운영 중 ‘10일 이내’. -/
abbrev bound218p1 (days : Nat) : Prop :=
  days ≤ 10

/-- 제218조제2항. 재외선거관리위원회 설치ㆍ운영 중 ‘2명 이내’. -/
abbrev bound218p2 (people : Nat) : Prop :=
  people ≤ 2

/-- 제218조제3항. 재외선거관리위원회 설치ㆍ운영 중 각 호의 결합(어느 하나). -/
abbrev anyItem218p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제218조제9항. 재외선거관리위원회 설치ㆍ운영 중 ‘6개월 이내’. -/
abbrev bound218p9 (months : Nat) : Prop :=
  months ≤ 6

/-- 제218조의4제1항. 국외부재자 신고 중 각 호의 결합(어느 하나). -/
abbrev anyItem218s4p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제218조의5제1항. 재외선거인 등록신청 중 각 호의 결합(어느 하나). -/
abbrev anyItem218s5p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제218조의5제4항. 재외선거인 등록신청 중 ‘매년’의 주기. -/
abbrev annual218s5p4 (years : Nat) : Prop :=
  years = 1

/-- 제218조의8제4항. 재외선거인명부의 작성 중 각 호의 결합(어느 하나). -/
abbrev anyItem218s8p4 (item1 item2 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item4

/-- 제218조의14제2항제1호. 국외선거운동 방법에 관한 특례 중 ‘10회 이내’. -/
abbrev bound218s14p2i1 (times : Nat) : Prop :=
  times ≤ 10

/-- 제218조의14제2항제2호. 국외선거운동 방법에 관한 특례 중 ‘5회 이내’. -/
abbrev bound218s14p2i2 (times : Nat) : Prop :=
  times ≤ 5

/-- 제218조의14제3항제1호. 국외선거운동 방법에 관한 특례 중 ‘5회 이내’. -/
abbrev bound218s14p3i1 (times : Nat) : Prop :=
  times ≤ 5

/-- 제218조의14제6항. 국외선거운동 방법에 관한 특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem218s14p6 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제218조의17제1항. 재외투표소의 설치ㆍ운영 중 ‘6일 이내’. -/
abbrev bound218s17p1 (days : Nat) : Prop :=
  days ≤ 6

/-- 제218조의17제2항. 재외투표소의 설치ㆍ운영 중 각 호의 결합(어느 하나). -/
abbrev anyItem218s17p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제218조의25제2항제1호. 재외투표의 효력 중 ‘2회 이상’. -/
abbrev bound218s25p2i1 (times : Nat) : Prop :=
  times ≥ 2

/-- 제218조의25제3항. 재외투표의 효력 중 ‘2회 이상’. -/
abbrev bound218s25p3 (times : Nat) : Prop :=
  times ≥ 2

/-- 제218조의30제1항. 국외선거범에 대한 여권발급 제한 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem218s30p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제218조의30제1항제1호. 국외선거범에 대한 여권발급 제한 등 중 ‘3년 이상’. -/
abbrev bound218s30p1i1 (years : Nat) : Prop :=
  years ≥ 3

/-- 제218조의30제1항제2호. 국외선거범에 대한 여권발급 제한 등 중 ‘3년 이상’. -/
abbrev bound218s30p1i2 (years : Nat) : Prop :=
  years ≥ 3

/-- 제218조의30제4항. 국외선거범에 대한 여권발급 제한 등 중 ‘5년 이내’. -/
abbrev bound218s30p4 (years : Nat) : Prop :=
  years ≤ 5

/-- 제219조제1항. 선거소청 중 ‘14일 이내’. -/
abbrev bound219p1 (days : Nat) : Prop :=
  days ≤ 14

/-- 제219조제2항. 선거소청 중 ‘14일 이내’. -/
abbrev bound219p2 (days : Nat) : Prop :=
  days ≤ 14

/-- 제220조제1항. 소청에 대한 결정 중 ‘60일 이내’. -/
abbrev bound220p1 (days : Nat) : Prop :=
  days ≤ 60

/-- 제222조제1항. 선거소송 중 ‘30일 이내’. -/
abbrev bound222p1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제222조제2항. 선거소송 중 ‘10일 이내’. -/
abbrev bound222p2 (days : Nat) : Prop :=
  days ≤ 10

/-- 제223조제1항. 당선소송 중 ‘30일이내’. -/
abbrev bound223p1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제223조제2항. 당선소송 중 ‘10일 이내’. -/
abbrev bound223p2 (days : Nat) : Prop :=
  days ≤ 10

/-- 제225조. 소송 등의 처리 중 ‘180일 이내’. -/
abbrev bound225 (days : Nat) : Prop :=
  days ≤ 180

/-- 제230조제1항. 매수 및 이해유도죄 중 각 호의 결합(어느 하나). -/
abbrev anyItem230p1 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제230조제1항. 매수 및 이해유도죄 중 ‘5년 이하’. -/
abbrev bound230p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제230조제1항. 매수 및 이해유도죄 중 ‘3천만원 이하’(원 단위). -/
abbrev amount230p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제230조제2항. 매수 및 이해유도죄 중 ‘7년 이하’. -/
abbrev bound230p2 (years : Nat) : Prop :=
  years ≤ 7

/-- 제230조제2항. 매수 및 이해유도죄 중 ‘5천만원 이하’(원 단위). -/
abbrev amount230p2 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제230조제3항. 매수 및 이해유도죄 중 ‘7년 이하’. -/
abbrev bound230p3 (years : Nat) : Prop :=
  years ≤ 7

/-- 제230조제3항. 매수 및 이해유도죄 중 ‘5천만원 이하’(원 단위). -/
abbrev amount230p3 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제230조제4항. 매수 및 이해유도죄 중 ‘5년 이하’. -/
abbrev bound230p4 (years : Nat) : Prop :=
  years ≤ 5

/-- 제230조제4항. 매수 및 이해유도죄 중 ‘3천만원 이하’(원 단위). -/
abbrev amount230p4 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제230조제5항. 매수 및 이해유도죄 중 ‘7년 이하’. -/
abbrev bound230p5 (years : Nat) : Prop :=
  years ≤ 7

/-- 제230조제6항. 매수 및 이해유도죄 중 ‘5년 이하’. -/
abbrev bound230p6 (years : Nat) : Prop :=
  years ≤ 5

/-- 제230조제6항. 매수 및 이해유도죄 중 ‘500만원 이상’(원 단위). -/
abbrev amount230p6 (won : Nat) : Prop :=
  won ≥ 5000000

/-- 제230조제6항. 매수 및 이해유도죄 중 ‘3천만원 이하’(원 단위). -/
abbrev amount230p6n2 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제230조제7항. 매수 및 이해유도죄 중 각 호의 결합(어느 하나). -/
abbrev anyItem230p7 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제230조제7항. 매수 및 이해유도죄 중 ‘3년 이하’. -/
abbrev bound230p7 (years : Nat) : Prop :=
  years ≤ 3

/-- 제230조제7항. 매수 및 이해유도죄 중 ‘1천만원 이하’(원 단위). -/
abbrev amount230p7 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제230조제8항. 매수 및 이해유도죄 중 ‘5년 이하’. -/
abbrev bound230p8 (years : Nat) : Prop :=
  years ≤ 5

/-- 제230조제8항. 매수 및 이해유도죄 중 ‘3천만원 이하’(원 단위). -/
abbrev amount230p8 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제231조제1항. 재산상의 이익목적의 매수 및 이해유도죄 중 각 호의 결합(어느 하나). -/
abbrev anyItem231p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제231조제1항. 재산상의 이익목적의 매수 및 이해유도죄 중 ‘7년 이하’. -/
abbrev bound231p1 (years : Nat) : Prop :=
  years ≤ 7

/-- 제231조제1항. 재산상의 이익목적의 매수 및 이해유도죄 중 ‘300만원 이상’(원 단위). -/
abbrev amount231p1 (won : Nat) : Prop :=
  won ≥ 3000000

/-- 제231조제1항. 재산상의 이익목적의 매수 및 이해유도죄 중 ‘5천만원 이하’(원 단위). -/
abbrev amount231p1n2 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제231조제2항. 재산상의 이익목적의 매수 및 이해유도죄 중 ‘10년 이하’. -/
abbrev bound231p2 (years : Nat) : Prop :=
  years ≤ 10

/-- 제231조제2항. 재산상의 이익목적의 매수 및 이해유도죄 중 ‘500만원 이상’(원 단위). -/
abbrev amount231p2 (won : Nat) : Prop :=
  won ≥ 5000000

/-- 제231조제2항. 재산상의 이익목적의 매수 및 이해유도죄 중 ‘7천만원 이하’(원 단위). -/
abbrev amount231p2n2 (won : Nat) : Prop :=
  won ≤ 70000000

/-- 제232조제1항. 후보자에 대한 매수 및 이해유도죄 중 ‘7년 이하’. -/
abbrev bound232p1 (years : Nat) : Prop :=
  years ≤ 7

/-- 제232조제1항. 후보자에 대한 매수 및 이해유도죄 중 ‘500만원 이상’(원 단위). -/
abbrev amount232p1 (won : Nat) : Prop :=
  won ≥ 5000000

/-- 제232조제1항. 후보자에 대한 매수 및 이해유도죄 중 ‘5천만원 이하’(원 단위). -/
abbrev amount232p1n2 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제232조제2항. 후보자에 대한 매수 및 이해유도죄 중 ‘10년 이하’. -/
abbrev bound232p2 (years : Nat) : Prop :=
  years ≤ 10

/-- 제232조제2항. 후보자에 대한 매수 및 이해유도죄 중 ‘500만원 이상’(원 단위). -/
abbrev amount232p2 (won : Nat) : Prop :=
  won ≥ 5000000

/-- 제232조제2항. 후보자에 대한 매수 및 이해유도죄 중 ‘7천만원 이하’(원 단위). -/
abbrev amount232p2n2 (won : Nat) : Prop :=
  won ≤ 70000000

/-- 제232조제3항. 후보자에 대한 매수 및 이해유도죄 중 ‘10년 이하’. -/
abbrev bound232p3 (years : Nat) : Prop :=
  years ≤ 10

/-- 제233조제1항. 당선인에 대한 매수 및 이해유도죄 중 ‘1년 이상 10년 이하’. -/
abbrev bound233p1 (years : Nat) : Prop :=
  years ≥ 1 ∧ years ≤ 10

/-- 제233조제2항. 당선인에 대한 매수 및 이해유도죄 중 ‘1년 이상 10년 이하’. -/
abbrev bound233p2 (years : Nat) : Prop :=
  years ≥ 1 ∧ years ≤ 10

/-- 제234조. 당선무효유도죄 중 ‘1년이상 10년이하’. -/
abbrev bound234 (years : Nat) : Prop :=
  years ≥ 1 ∧ years ≤ 10

/-- 제235조제1항. 방송ㆍ신문 등의 불법이용을 위한 매수죄 중 ‘5년 이하’. -/
abbrev bound235p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제235조제1항. 방송ㆍ신문 등의 불법이용을 위한 매수죄 중 ‘1천만원 이하’(원 단위). -/
abbrev amount235p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제235조제2항. 방송ㆍ신문 등의 불법이용을 위한 매수죄 중 ‘7년 이하’. -/
abbrev bound235p2 (years : Nat) : Prop :=
  years ≤ 7

/-- 제235조제2항. 방송ㆍ신문 등의 불법이용을 위한 매수죄 중 ‘2천만원 이하’(원 단위). -/
abbrev amount235p2 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제237조제1항. 선거의 자유방해죄 중 각 호의 결합(어느 하나). -/
abbrev anyItem237p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제237조제1항. 선거의 자유방해죄 중 ‘10년 이하’. -/
abbrev bound237p1 (years : Nat) : Prop :=
  years ≤ 10

/-- 제237조제1항. 선거의 자유방해죄 중 ‘500만원 이상’(원 단위). -/
abbrev amount237p1 (won : Nat) : Prop :=
  won ≥ 5000000

/-- 제237조제1항. 선거의 자유방해죄 중 ‘3천만원 이하’(원 단위). -/
abbrev amount237p1n2 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제237조제2항. 선거의 자유방해죄 중 ‘1년 이상 10년 이하’. -/
abbrev bound237p2 (years : Nat) : Prop :=
  years ≥ 1 ∧ years ≤ 10

/-- 제237조제2항. 선거의 자유방해죄 중 ‘5년 이하’. -/
abbrev bound237p2n2 (years : Nat) : Prop :=
  years ≤ 5

/-- 제237조제3항제1호. 선거의 자유방해죄 중 ‘5년 이상’. -/
abbrev bound237p3i1 (years : Nat) : Prop :=
  years ≥ 5

/-- 제237조제3항제2호. 선거의 자유방해죄 중 ‘3년 이상’. -/
abbrev bound237p3i2 (years : Nat) : Prop :=
  years ≥ 3

/-- 제237조제3항제3호. 선거의 자유방해죄 중 ‘7년 이하’. -/
abbrev bound237p3i3 (years : Nat) : Prop :=
  years ≤ 7

/-- 제237조제5항. 선거의 자유방해죄 중 각 호의 결합(어느 하나). -/
abbrev anyItem237p5 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제237조제5항. 선거의 자유방해죄 중 ‘5년 이하’. -/
abbrev bound237p5 (years : Nat) : Prop :=
  years ≤ 5

/-- 제237조제5항. 선거의 자유방해죄 중 ‘1천만원 이하’(원 단위). -/
abbrev amount237p5 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제237조제6항제1호. 선거의 자유방해죄 중 ‘3년 이상’. -/
abbrev bound237p6i1 (years : Nat) : Prop :=
  years ≥ 3

/-- 제237조제6항제2호. 선거의 자유방해죄 중 ‘7년 이하’. -/
abbrev bound237p6i2 (years : Nat) : Prop :=
  years ≤ 7

/-- 제237조제6항제3호. 선거의 자유방해죄 중 ‘2년 이하’. -/
abbrev bound237p6i3 (years : Nat) : Prop :=
  years ≤ 2

/-- 제238조. 군인에 의한 선거자유방해죄 중 ‘1년 이상 10년 이하’. -/
abbrev bound238 (years : Nat) : Prop :=
  years ≥ 1 ∧ years ≤ 10

/-- 제238조. 군인에 의한 선거자유방해죄 중 ‘5년 이하’. -/
abbrev bound238n2 (years : Nat) : Prop :=
  years ≤ 5

/-- 제239조. 직권남용에 의한 선거의 자유방해죄 중 각 호의 결합(어느 하나). -/
abbrev anyItem239 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제239조. 직권남용에 의한 선거의 자유방해죄 중 ‘7년 이하’. -/
abbrev bound239 (years : Nat) : Prop :=
  years ≤ 7

/-- 제239조의2제1항. 선장 등에 의한 선거자유방해죄 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem239s2p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제239조의2제1항. 선장 등에 의한 선거자유방해죄 등 중 ‘1년 이상 10년 이하’. -/
abbrev bound239s2p1 (years : Nat) : Prop :=
  years ≥ 1 ∧ years ≤ 10

/-- 제239조의2제2항. 선장 등에 의한 선거자유방해죄 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem239s2p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제239조의2제2항. 선장 등에 의한 선거자유방해죄 등 중 ‘10년 이하’. -/
abbrev bound239s2p2 (years : Nat) : Prop :=
  years ≤ 10

/-- 제239조의2제2항. 선장 등에 의한 선거자유방해죄 등 중 ‘500만원 이상’(원 단위). -/
abbrev amount239s2p2 (won : Nat) : Prop :=
  won ≥ 5000000

/-- 제239조의2제2항. 선장 등에 의한 선거자유방해죄 등 중 ‘3천만원 이하’(원 단위). -/
abbrev amount239s2p2n2 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제240조제1항. 벽보, 그 밖의 선전시설 등에 대한 방해죄 중 ‘2년 이하’. -/
abbrev bound240p1 (years : Nat) : Prop :=
  years ≤ 2

/-- 제240조제1항. 벽보, 그 밖의 선전시설 등에 대한 방해죄 중 ‘400만원 이하’(원 단위). -/
abbrev amount240p1 (won : Nat) : Prop :=
  won ≤ 4000000

/-- 제240조제2항. 벽보, 그 밖의 선전시설 등에 대한 방해죄 중 ‘3년 이하’. -/
abbrev bound240p2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제240조제2항. 벽보, 그 밖의 선전시설 등에 대한 방해죄 중 ‘600만원 이하’(원 단위). -/
abbrev amount240p2 (won : Nat) : Prop :=
  won ≤ 6000000

/-- 제240조제3항. 벽보, 그 밖의 선전시설 등에 대한 방해죄 중 ‘3년 이하’. -/
abbrev bound240p3 (years : Nat) : Prop :=
  years ≤ 3

/-- 제240조제3항. 벽보, 그 밖의 선전시설 등에 대한 방해죄 중 ‘600만원 이하’(원 단위). -/
abbrev amount240p3 (won : Nat) : Prop :=
  won ≤ 6000000

/-- 제241조제1항. 투표의 비밀침해죄 중 ‘3년 이하’. -/
abbrev bound241p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제241조제1항. 투표의 비밀침해죄 중 ‘600만원 이하’(원 단위). -/
abbrev amount241p1 (won : Nat) : Prop :=
  won ≤ 6000000

/-- 제241조제2항. 투표의 비밀침해죄 중 ‘5년 이하’. -/
abbrev bound241p2 (years : Nat) : Prop :=
  years ≤ 5

/-- 제242조제1항. 투표ㆍ개표의 간섭 및 방해죄 중 각 호의 결합(어느 하나). -/
abbrev anyItem242p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제242조제1항. 투표ㆍ개표의 간섭 및 방해죄 중 ‘3년 이하’. -/
abbrev bound242p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제242조제2항. 투표ㆍ개표의 간섭 및 방해죄 중 ‘5년 이하’. -/
abbrev bound242p2 (years : Nat) : Prop :=
  years ≤ 5

/-- 제242조제3항. 투표ㆍ개표의 간섭 및 방해죄 중 ‘1년 이상 10년 이하’. -/
abbrev bound242p3 (years : Nat) : Prop :=
  years ≥ 1 ∧ years ≤ 10

/-- 제242조의2제1항. 공무원의 재외선거사무 간섭죄 중 ‘3년 이하’. -/
abbrev bound242s2p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제242조의2제1항. 공무원의 재외선거사무 간섭죄 중 ‘600만원 이하’(원 단위). -/
abbrev amount242s2p1 (won : Nat) : Prop :=
  won ≤ 6000000

/-- 제242조의2제2항. 공무원의 재외선거사무 간섭죄 중 ‘1년 이상 5년 이하’. -/
abbrev bound242s2p2 (years : Nat) : Prop :=
  years ≥ 1 ∧ years ≤ 5

/-- 제243조제1항. 투표함 등에 관한 죄 중 ‘1년 이상 10년 이하’. -/
abbrev bound243p1 (years : Nat) : Prop :=
  years ≥ 1 ∧ years ≤ 10

/-- 제243조제2항. 투표함 등에 관한 죄 중 ‘2년 이상 10년 이하’. -/
abbrev bound243p2 (years : Nat) : Prop :=
  years ≥ 2 ∧ years ≤ 10

/-- 제244조제1항. 선거사무관리관계자나 시설등에 대한 폭행ㆍ교란죄 중 ‘1년이상 10년이하’. -/
abbrev bound244p1 (years : Nat) : Prop :=
  years ≥ 1 ∧ years ≤ 10

/-- 제244조제1항. 선거사무관리관계자나 시설등에 대한 폭행ㆍ교란죄 중 ‘500만원이상’(원 단위). -/
abbrev amount244p1 (won : Nat) : Prop :=
  won ≥ 5000000

/-- 제244조제1항. 선거사무관리관계자나 시설등에 대한 폭행ㆍ교란죄 중 ‘3천만원이하’(원 단위). -/
abbrev amount244p1n2 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제244조제2항. 선거사무관리관계자나 시설등에 대한 폭행ㆍ교란죄 중 ‘10년 이하’. -/
abbrev bound244p2 (years : Nat) : Prop :=
  years ≤ 10

/-- 제244조제2항. 선거사무관리관계자나 시설등에 대한 폭행ㆍ교란죄 중 ‘2천만원 이하’(원 단위). -/
abbrev amount244p2 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제245조제1항. 투표소 등에서의 무기휴대죄 중 ‘7년 이하’. -/
abbrev bound245p1 (years : Nat) : Prop :=
  years ≤ 7

/-- 제245조제2항. 투표소 등에서의 무기휴대죄 중 ‘3년이하’. -/
abbrev bound245p2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제245조제2항. 투표소 등에서의 무기휴대죄 중 ‘600만원이하’(원 단위). -/
abbrev amount245p2 (won : Nat) : Prop :=
  won ≤ 6000000

/-- 제246조제1항제1호. 다수인의 선거방해죄 중 ‘3년 이상’. -/
abbrev bound246p1i1 (years : Nat) : Prop :=
  years ≥ 3

/-- 제246조제1항제2호. 다수인의 선거방해죄 중 ‘2년 이상 10년 이하’. -/
abbrev bound246p1i2 (years : Nat) : Prop :=
  years ≥ 2 ∧ years ≤ 10

/-- 제246조제1항제3호. 다수인의 선거방해죄 중 ‘5년 이하’. -/
abbrev bound246p1i3 (years : Nat) : Prop :=
  years ≤ 5

/-- 제246조제2항. 다수인의 선거방해죄 중 ‘3회 이상’. -/
abbrev bound246p2 (times : Nat) : Prop :=
  times ≥ 3

/-- 제246조제2항. 다수인의 선거방해죄 중 ‘5년 이하’. -/
abbrev bound246p2n2 (years : Nat) : Prop :=
  years ≤ 5

/-- 제246조제2항. 다수인의 선거방해죄 중 ‘1년 이하’. -/
abbrev bound246p2n3 (years : Nat) : Prop :=
  years ≤ 1

/-- 제246조제2항. 다수인의 선거방해죄 중 ‘200만원 이하’(원 단위). -/
abbrev amount246p2 (won : Nat) : Prop :=
  won ≤ 2000000

/-- 제247조제1항. 사위등재ㆍ허위날인죄 중 ‘3년 이하’. -/
abbrev bound247p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제247조제1항. 사위등재ㆍ허위날인죄 중 ‘500만원 이하’(원 단위). -/
abbrev amount247p1 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제247조제2항. 사위등재ㆍ허위날인죄 중 ‘5년 이하’. -/
abbrev bound247p2 (years : Nat) : Prop :=
  years ≤ 5

/-- 제247조제2항. 사위등재ㆍ허위날인죄 중 ‘1천만원 이하’(원 단위). -/
abbrev amount247p2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제248조제1항. 사위투표죄 중 ‘5년 이하’. -/
abbrev bound248p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제248조제1항. 사위투표죄 중 ‘1천만원 이하’(원 단위). -/
abbrev amount248p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제248조제2항. 사위투표죄 중 ‘7년 이하’. -/
abbrev bound248p2 (years : Nat) : Prop :=
  years ≤ 7

/-- 제249조제1항. 투표위조 또는 증감죄 중 ‘1년 이상 7년 이하’. -/
abbrev bound249p1 (years : Nat) : Prop :=
  years ≥ 1 ∧ years ≤ 7

/-- 제249조제2항. 투표위조 또는 증감죄 중 ‘3년 이상 10년 이하’. -/
abbrev bound249p2 (years : Nat) : Prop :=
  years ≥ 3 ∧ years ≤ 10

/-- 제250조제1항. 허위사실공표죄 중 ‘5년이하’. -/
abbrev bound250p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제250조제1항. 허위사실공표죄 중 ‘3천만원이하’(원 단위). -/
abbrev amount250p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제250조제2항. 허위사실공표죄 중 ‘7년 이하’. -/
abbrev bound250p2 (years : Nat) : Prop :=
  years ≤ 7

/-- 제250조제2항. 허위사실공표죄 중 ‘500만원 이상’(원 단위). -/
abbrev amount250p2 (won : Nat) : Prop :=
  won ≥ 5000000

/-- 제250조제2항. 허위사실공표죄 중 ‘3천만원 이하’(원 단위). -/
abbrev amount250p2n2 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제250조제3항. 허위사실공표죄 중 ‘3년 이하’. -/
abbrev bound250p3 (years : Nat) : Prop :=
  years ≤ 3

/-- 제250조제3항. 허위사실공표죄 중 ‘5년 이하’. -/
abbrev bound250p3n2 (years : Nat) : Prop :=
  years ≤ 5

/-- 제250조제3항. 허위사실공표죄 중 ‘6백만원 이하’(원 단위). -/
abbrev amount250p3 (won : Nat) : Prop :=
  won ≤ 6000000

/-- 제250조제3항. 허위사실공표죄 중 ‘1천만원 이하’(원 단위). -/
abbrev amount250p3n2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제250조제4항. 허위사실공표죄 중 ‘5년 이하’. -/
abbrev bound250p4 (years : Nat) : Prop :=
  years ≤ 5

/-- 제250조제4항. 허위사실공표죄 중 ‘7년 이하’. -/
abbrev bound250p4n2 (years : Nat) : Prop :=
  years ≤ 7

/-- 제250조제4항. 허위사실공표죄 중 ‘5천만원 이하’(원 단위). -/
abbrev amount250p4 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제250조제4항. 허위사실공표죄 중 ‘1천만원 이상’(원 단위). -/
abbrev amount250p4n2 (won : Nat) : Prop :=
  won ≥ 10000000

/-- 제250조제4항. 허위사실공표죄 중 ‘5천만원 이하’(원 단위). -/
abbrev amount250p4n3 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제251조. 후보자비방죄 중 ‘3년 이하’. -/
abbrev bound251 (years : Nat) : Prop :=
  years ≤ 3

/-- 제251조. 후보자비방죄 중 ‘500만원 이하’(원 단위). -/
abbrev amount251 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제252조제1항. 방송ㆍ신문 등 부정이용죄 중 ‘7년 이하’. -/
abbrev bound252p1 (years : Nat) : Prop :=
  years ≤ 7

/-- 제252조제1항. 방송ㆍ신문 등 부정이용죄 중 ‘500만원 이상’(원 단위). -/
abbrev amount252p1 (won : Nat) : Prop :=
  won ≥ 5000000

/-- 제252조제1항. 방송ㆍ신문 등 부정이용죄 중 ‘3천만원 이하’(원 단위). -/
abbrev amount252p1n2 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제252조제2항. 방송ㆍ신문 등 부정이용죄 중 ‘5년 이하’. -/
abbrev bound252p2 (years : Nat) : Prop :=
  years ≤ 5

/-- 제252조제2항. 방송ㆍ신문 등 부정이용죄 중 ‘300만원 이상’(원 단위). -/
abbrev amount252p2 (won : Nat) : Prop :=
  won ≥ 3000000

/-- 제252조제2항. 방송ㆍ신문 등 부정이용죄 중 ‘2천만원 이하’(원 단위). -/
abbrev amount252p2n2 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제252조제3항. 방송ㆍ신문 등 부정이용죄 중 ‘3년 이하’. -/
abbrev bound252p3 (years : Nat) : Prop :=
  years ≤ 3

/-- 제252조제3항. 방송ㆍ신문 등 부정이용죄 중 ‘600만원 이하’(원 단위). -/
abbrev amount252p3 (won : Nat) : Prop :=
  won ≤ 6000000

/-- 제252조제4항. 방송ㆍ신문 등 부정이용죄 중 ‘2년이하’. -/
abbrev bound252p4 (years : Nat) : Prop :=
  years ≤ 2

/-- 제252조제4항. 방송ㆍ신문 등 부정이용죄 중 ‘400만원이하’(원 단위). -/
abbrev amount252p4 (won : Nat) : Prop :=
  won ≤ 4000000

/-- 제253조. 성명 등의 허위표시죄 중 ‘3년 이하’. -/
abbrev bound253 (years : Nat) : Prop :=
  years ≤ 3

/-- 제253조. 성명 등의 허위표시죄 중 ‘600만원 이하’(원 단위). -/
abbrev amount253 (won : Nat) : Prop :=
  won ≤ 6000000

/-- 제254조제1항. 선거운동기간위반죄 중 ‘3년 이하’. -/
abbrev bound254p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제254조제1항. 선거운동기간위반죄 중 ‘600만원 이하’(원 단위). -/
abbrev amount254p1 (won : Nat) : Prop :=
  won ≤ 6000000

/-- 제254조제2항. 선거운동기간위반죄 중 ‘2년 이하’. -/
abbrev bound254p2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제254조제2항. 선거운동기간위반죄 중 ‘400만원 이하’(원 단위). -/
abbrev amount254p2 (won : Nat) : Prop :=
  won ≤ 4000000

/-- 제255조제1항. 부정선거운동죄 중 각 호의 결합(어느 하나). -/
abbrev anyItem255p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 item13 item15 item16 item17 item18 item19 item20 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12 ∨ item13 ∨ item15 ∨ item16 ∨ item17 ∨ item18 ∨ item19 ∨ item20

/-- 제255조제1항. 부정선거운동죄 중 ‘3년 이하’. -/
abbrev bound255p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제255조제1항. 부정선거운동죄 중 ‘600만원 이하’(원 단위). -/
abbrev amount255p1 (won : Nat) : Prop :=
  won ≤ 6000000

/-- 제255조제2항. 부정선거운동죄 중 각 호의 결합(어느 하나). -/
abbrev anyItem255p2 (item1 item1s2 item1s3 item3 item4 item5 item6 item8 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item1s3 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item8

/-- 제255조제2항. 부정선거운동죄 중 ‘2년 이하’. -/
abbrev bound255p2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제255조제2항. 부정선거운동죄 중 ‘400만원 이하’(원 단위). -/
abbrev amount255p2 (won : Nat) : Prop :=
  won ≤ 4000000

/-- 제255조제3항. 부정선거운동죄 중 각 호의 결합(어느 하나). -/
abbrev anyItem255p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제255조제3항. 부정선거운동죄 중 ‘5년 이하’. -/
abbrev bound255p3 (years : Nat) : Prop :=
  years ≤ 5

/-- 제255조제4항. 부정선거운동죄 중 ‘1년 이하’. -/
abbrev bound255p4 (years : Nat) : Prop :=
  years ≤ 1

/-- 제255조제4항. 부정선거운동죄 중 ‘100만원 이하’(원 단위). -/
abbrev amount255p4 (won : Nat) : Prop :=
  won ≤ 1000000

/-- 제255조제5항. 부정선거운동죄 중 ‘7년 이하’. -/
abbrev bound255p5 (years : Nat) : Prop :=
  years ≤ 7

/-- 제255조제5항. 부정선거운동죄 중 ‘1천만원 이상’(원 단위). -/
abbrev amount255p5 (won : Nat) : Prop :=
  won ≥ 10000000

/-- 제255조제5항. 부정선거운동죄 중 ‘5천만원 이하’(원 단위). -/
abbrev amount255p5n2 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제255조제6항. 부정선거운동죄 중 ‘5년 이하’. -/
abbrev bound255p6 (years : Nat) : Prop :=
  years ≤ 5

/-- 제255조제6항. 부정선거운동죄 중 ‘2천만원 이하’(원 단위). -/
abbrev amount255p6 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제256조제1항. 각종제한규정위반죄 중 각 호의 결합(어느 하나). -/
abbrev anyItem256p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제256조제1항. 각종제한규정위반죄 중 ‘3년 이하’. -/
abbrev bound256p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제256조제1항. 각종제한규정위반죄 중 ‘600만원 이하’(원 단위). -/
abbrev amount256p1 (won : Nat) : Prop :=
  won ≤ 6000000

/-- 제256조제2항. 각종제한규정위반죄 중 각 호의 결합(어느 하나). -/
abbrev anyItem256p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제256조제2항. 각종제한규정위반죄 중 ‘2년 이하’. -/
abbrev bound256p2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제256조제3항. 각종제한규정위반죄 중 각 호의 결합(어느 하나). -/
abbrev anyItem256p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제256조제3항. 각종제한규정위반죄 중 ‘2년 이하’. -/
abbrev bound256p3 (years : Nat) : Prop :=
  years ≤ 2

/-- 제256조제3항. 각종제한규정위반죄 중 ‘400만원 이하’(원 단위). -/
abbrev amount256p3 (won : Nat) : Prop :=
  won ≤ 4000000

/-- 제256조제4항. 각종제한규정위반죄 중 각 호의 결합(어느 하나). -/
abbrev anyItem256p4 (item1 item2 item3 item3s2 item4 item5 item6 item9 item10 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item3s2 ∨ item4 ∨ item5 ∨ item6 ∨ item9 ∨ item10

/-- 제256조제4항. 각종제한규정위반죄 중 ‘2년 이하’. -/
abbrev bound256p4 (years : Nat) : Prop :=
  years ≤ 2

/-- 제256조제4항. 각종제한규정위반죄 중 ‘1천만원 이하’(원 단위). -/
abbrev amount256p4 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제256조제4항. 각종제한규정위반죄 중 ‘400만원 이하’(원 단위). -/
abbrev amount256p4n2 (won : Nat) : Prop :=
  won ≤ 4000000

/-- 제256조제5항. 각종제한규정위반죄 중 각 호의 결합(어느 하나). -/
abbrev anyItem256p5 (item1 item2 item2s2 item3 item4 item5 item6 item8 item9 item10 item10s2 item11 item12 : Prop) : Prop :=
  item1 ∨ item2 ∨ item2s2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item8 ∨ item9 ∨ item10 ∨ item10s2 ∨ item11 ∨ item12

/-- 제256조제5항. 각종제한규정위반죄 중 ‘1년 이하’. -/
abbrev bound256p5 (years : Nat) : Prop :=
  years ≤ 1

/-- 제256조제5항. 각종제한규정위반죄 중 ‘200만원 이하’(원 단위). -/
abbrev amount256p5 (won : Nat) : Prop :=
  won ≤ 2000000

/-- 제257조제1항. 기부행위의 금지제한 등 위반죄 중 ‘5년 이하’. -/
abbrev bound257p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제257조제1항. 기부행위의 금지제한 등 위반죄 중 ‘1천만원 이하’(원 단위). -/
abbrev amount257p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제257조제2항. 기부행위의 금지제한 등 위반죄 중 ‘3년 이하’. -/
abbrev bound257p2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제257조제2항. 기부행위의 금지제한 등 위반죄 중 ‘500만원 이하’(원 단위). -/
abbrev amount257p2 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제257조제3항. 기부행위의 금지제한 등 위반죄 중 ‘3년 이하’. -/
abbrev bound257p3 (years : Nat) : Prop :=
  years ≤ 3

/-- 제257조제3항. 기부행위의 금지제한 등 위반죄 중 ‘500만원 이하’(원 단위). -/
abbrev amount257p3 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제258조제1항. 선거비용부정지출 등 죄 중 ‘5년 이하’. -/
abbrev bound258p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제258조제1항. 선거비용부정지출 등 죄 중 ‘2천만원 이하’(원 단위). -/
abbrev amount258p1 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제258조제1항제1호. 선거비용부정지출 등 죄 중 ‘200분의 1이상’. -/
abbrev ratio258p1i1 (part base : Nat) : Prop :=
  0 < base ∧ 200 * part ≥ 1 * base

/-- 제259조. 선거범죄선동죄 중 ‘3년 이하’. -/
abbrev bound259 (years : Nat) : Prop :=
  years ≤ 3

/-- 제259조. 선거범죄선동죄 중 ‘600만원 이하’(원 단위). -/
abbrev amount259 (won : Nat) : Prop :=
  won ≤ 6000000

/-- 제260조제1항. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare260p1 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제260조제2항. 양벌규정 중 ‘3천만원 이하’(원 단위). -/
abbrev amount260p2 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제260조제2항. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare260p2 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제261조제1항. 과태료의 부과ㆍ징수 등 중 ‘5천만원 이하’(원 단위). -/
abbrev amount261p1 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제261조제2항. 과태료의 부과ㆍ징수 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem261p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제261조제2항. 과태료의 부과ㆍ징수 등 중 ‘3천만원 이하’(원 단위). -/
abbrev amount261p2 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제261조제3항. 과태료의 부과ㆍ징수 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem261p3 (item1 item2 item3 item3s2 item3s3 item4 item4s2 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item3s2 ∨ item3s3 ∨ item4 ∨ item4s2 ∨ item5

/-- 제261조제3항. 과태료의 부과ㆍ징수 등 중 ‘1천만원 이하’(원 단위). -/
abbrev amount261p3 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제261조제4항. 과태료의 부과ㆍ징수 등 중 ‘500만원 이하’(원 단위). -/
abbrev amount261p4 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제261조제6항. 과태료의 부과ㆍ징수 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem261p6 (item1 item2 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item4

/-- 제261조제6항. 과태료의 부과ㆍ징수 등 중 ‘300만원 이하’(원 단위). -/
abbrev amount261p6 (won : Nat) : Prop :=
  won ≤ 3000000

/-- 제261조제6항제4호. 과태료의 부과ㆍ징수 등 중 ‘2회 이상’. -/
abbrev bound261p6i4 (times : Nat) : Prop :=
  times ≥ 2

/-- 제261조제7항. 과태료의 부과ㆍ징수 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem261p7 (item1 item2 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item4 ∨ item5 ∨ item6

/-- 제261조제7항. 과태료의 부과ㆍ징수 등 중 ‘200만원 이하’(원 단위). -/
abbrev amount261p7 (won : Nat) : Prop :=
  won ≤ 2000000

/-- 제261조제8항. 과태료의 부과ㆍ징수 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem261p8 (item1 item1s2 item2 item2s2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2 ∨ item2s2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제261조제8항. 과태료의 부과ㆍ징수 등 중 ‘100만원 이하’(원 단위). -/
abbrev amount261p8 (won : Nat) : Prop :=
  won ≤ 1000000

/-- 제261조제9항. 과태료의 부과ㆍ징수 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem261p9 (item1 item2 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item6

/-- 제261조제9항. 과태료의 부과ㆍ징수 등 중 ‘10배 이상 50배 이하’. -/
abbrev bound261p9 (multiple : Nat) : Prop :=
  multiple ≥ 10 ∧ multiple ≤ 50

/-- 제261조제11항제3호. 과태료의 부과ㆍ징수 등 중 ‘20일 이내’. -/
abbrev bound261p11i3 (days : Nat) : Prop :=
  days ≤ 20

/-- 제262조제1항. 자수자에 대한 특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem262p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제262조의3제3항. 선거범죄신고자에 대한 포상금 지급 중 각 호의 결합(어느 하나). -/
abbrev anyItem262s3p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제262조의3제4항. 선거범죄신고자에 대한 포상금 지급 중 ‘30일 이내’. -/
abbrev bound262s3p4 (days : Nat) : Prop :=
  days ≤ 30

/-- 제263조제1항. 선거비용의 초과지출로 인한 당선무효 중 ‘300만원 이상’(원 단위). -/
abbrev amount263p1 (won : Nat) : Prop :=
  won ≥ 3000000

/-- 제263조제1항. 선거비용의 초과지출로 인한 당선무효 중 ‘200분의 1이상’. -/
abbrev ratio263p1 (part base : Nat) : Prop :=
  0 < base ∧ 200 * part ≥ 1 * base

/-- 제263조제2항. 선거비용의 초과지출로 인한 당선무효 중 ‘300만원 이상’(원 단위). -/
abbrev amount263p2 (won : Nat) : Prop :=
  won ≥ 3000000

/-- 제264조. 당선인의 선거범죄로 인한 당선무효 중 ‘100만원이상’(원 단위). -/
abbrev amount264 (won : Nat) : Prop :=
  won ≥ 1000000

/-- 제265조. 선거사무장등의 선거범죄로 인한 당선무효 중 ‘300만원 이상’(원 단위). -/
abbrev amount265 (won : Nat) : Prop :=
  won ≥ 3000000

/-- 제265조. 선거사무장등의 선거범죄로 인한 당선무효 중 ‘3분의 1 이상’. -/
abbrev ratio265 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 1 * base

/-- 제265조의2제2항. 당선무효된 자 등의 비용반환 중 ‘30일 이내’. -/
abbrev bound265s2p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제266조제1항. 선거범죄로 인한 공무담임 등의 제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem266p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제266조제2항. 선거범죄로 인한 공무담임 등의 제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem266p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제272조의3제3항. 통신관련 선거범죄의 조사 중 각 호의 결합(어느 하나). -/
abbrev anyItem272s3p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제272조의3제5항. 통신관련 선거범죄의 조사 중 ‘30일 이내’. -/
abbrev bound272s3p5 (days : Nat) : Prop :=
  days ≤ 30

/-- 제272조의3제5항. 통신관련 선거범죄의 조사 중 ‘10일 이내’. -/
abbrev bound272s3p5n2 (days : Nat) : Prop :=
  days ≤ 10

/-- 제277조의2제2항. 질병ㆍ부상 또는 사망에 대한 보상 중 ‘매년’의 주기. -/
abbrev annual277s2p2 (years : Nat) : Prop :=
  years = 1

end KoreanLaw.PublicElections
