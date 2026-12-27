import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 도서관법 -/

namespace KoreanLaw.Libraries

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제3조제1호. 정의 선언. -/
def «정의».«도서관» : LegalTerm .libraries :=
  ⟨"도서관", "제3조제1호", "“도서관”이란 국민에게 필요한 도서관자료를 수집ㆍ정리ㆍ보존ㆍ제공함으로써 정보이용ㆍ교양습득ㆍ학습활동ㆍ조사연구ㆍ평생학습ㆍ독서문화진흥 등에 기여하는 시설을 말한다."⟩

/-- 제3조제2호. 정의 선언. -/
def «정의».«도서관자료» : LegalTerm .libraries :=
  ⟨"도서관자료", "제3조제2호", "“도서관자료”란 인쇄자료, 필사자료, 시청각자료, 마이크로형태자료, 전자자료, 그 밖에 장애인을 위한 특수자료 등 지식정보자원 전달을 목적으로 정보가 축적된 모든 자료(온라인 자료를 포함한다)로서 도서관이 수집ㆍ정리ㆍ보존하는 자료를 말한다."⟩

/-- 제3조제3호. 정의 선언. -/
def «정의».«도서관서비스» : LegalTerm .libraries :=
  ⟨"도서관서비스", "제3조제3호", "“도서관서비스”란 도서관이 도서관자료와 시설을 활용하여 공중에게 제공하거나 지원하는 대출ㆍ열람ㆍ참고서비스, 각종 시설과 정보기기의 이용서비스, 자료입수 및 정보해득력 강화를 위한 이용지도교육, 독서활동 지원 등 모든 유ㆍ무형 서비스를 말한다."⟩

/-- 제3조제4호. 정의 선언. -/
def «정의».«사서» : LegalTerm .libraries :=
  ⟨"사서", "제3조제4호", "“사서”란 제43조제2항에 따른 자격요건을 갖추고 도서관 또는 제9조에 해당하는 시설에서 근무하는 사람을 말한다."⟩

/-- 제3조제5호. 정의 선언. -/
def «정의».«납본» : LegalTerm .libraries :=
  ⟨"납본", "제3조제5호", "“납본”이란 도서관자료를 발행하거나 제작한 자가 일정 부수를 법령으로 정하는 기관에 의무적으로 제출하는 것을 말한다."⟩

/-- 제3조제6호. 정의 선언. -/
def «정의».«온라인 자료» : LegalTerm .libraries :=
  ⟨"온라인 자료", "제3조제6호", "“온라인 자료”란 정보통신망(「정보통신망 이용촉진 및 정보보호 등에 관한 법률」 제2조제1항제1호의 정보통신망을 말한다. 이하 같다)을 통하여 공중송신(「저작권법」 제2조제7호의 공중송신을 말한다. 이하 같다)되는 자료를 말한다."⟩

/-- 제3조제7호. 정의 선언. -/
def «정의».«온라인 자료 제공자» : LegalTerm .libraries :=
  ⟨"온라인 자료 제공자", "제3조제7호", "“온라인 자료 제공자”란 온라인 자료를 정보통신망을 통하여 공중송신하는 자를 말한다."⟩

/-- 제3조제8호. 정의 선언. -/
def «정의».«기술적 보호조치» : LegalTerm .libraries :=
  ⟨"기술적 보호조치", "제3조제8호", "“기술적 보호조치”란 「저작권법」에 따라 보호되는 저작권 등의 권리에 대한 침해행위를 효과적으로 방지 또는 억제하기 위하여 그 권리자나 권리자의 동의를 얻은 자가 적용하는 기술적 조치를 말한다."⟩

/-- 제11조제1항. 설치 선언. -/
def «설치».«국가도서관위원회» : Institution .libraries :=
  ⟨"국가도서관위원회", "제11조제1항", .required, "도서관정책에 관한 주요 사항을 수립ㆍ심의ㆍ조정하기 위하여 국무총리 소속으로 국가도서관위원회를 둔다."⟩

/-- 제17조제1항. 설치 선언. -/
def «설치».«광역도서관위원회» : Institution .libraries :=
  ⟨"광역도서관위원회", "제17조제1항", .required, "특별시ㆍ광역시ㆍ특별자치시ㆍ도 및 특별자치도(이하 “시ㆍ도”라 한다)는 관할지역 내에 있는 도서관(이하 “지역도서관”이라 한다)의 균형발전과 지식정보 접근권 보장 및 지식정보격차 해소에 관한 주요 사항을 심의하기 위하여 광역도서관위원회를 둔다."⟩

/-- 제19조제1항. 설치 선언. -/
def «설치».«국립중앙도서관» : Institution .libraries :=
  ⟨"국립중앙도서관", "제19조제1항", .required, "국가를 대표하는 도서관으로 문화체육관광부장관 소속으로 국립중앙도서관을 둔다."⟩

/-- 제20조제3항. 설치 선언. -/
def «설치».«자료보존연구센터» : Institution .libraries :=
  ⟨"자료보존연구센터", "제20조제3항", .required, "제1항제7호의 업무수행을 위하여 국립중앙도서관에 자료보존연구센터를 둔다."⟩

/-- 제22조의2제1항. 설치 선언. -/
def «설치».«도서관자료심의위원회» : Institution .libraries :=
  ⟨"도서관자료심의위원회", "제22조의2제1항", .optional, "국립중앙도서관장은 도서관자료 및 온라인 자료와 관련하여 다음 각 호의 사항을 심의하기 위하여 도서관자료심의위원회(이하 “심의위원회”라 한다)를 둘 수 있다.\n1. 납본ㆍ수집 대상 자료의 선정 및 선정 기준에 관한 사항\n2. 납본 제외 및 부수의 조정에 관한 사항\n3. 보상 기준, 보상의 적정성 및 보상금액의 산정에 관한 사항"⟩

/-- 제24조제1항. 설치 선언. -/
def «설치».«국립장애인도서관» : Institution .libraries :=
  ⟨"국립장애인도서관", "제24조제1항", .required, "지식정보 취약계층 중 장애인에 대한 도서관서비스를 지원하기 위하여 문화체육관광부장관 소속으로 국립장애인도서관을 둔다."⟩

/-- 제34조제2항. 설치 선언. -/
def «설치».«도서관운영위원회» : Institution .libraries :=
  ⟨"도서관운영위원회", "제34조제2항", .required, "공립 공공도서관은 해당 도서관의 효율적인 운영을 도모하고 각종 문화시설과 긴밀하게 협조하기 위하여 도서관운영위원회를 두어야 한다."⟩

/-- 제39조제1항. 설치 선언. -/
def «설치».«대학도서관» : Institution .libraries :=
  ⟨"대학도서관", "제39조제1항", .required, "「고등교육법」 제2조 각 호에 따른 학교 및 다른 법률의 규정에 따라 설립된 대학교육과정 이상의 교육기관에는 대학도서관을 설치하여야 한다."⟩

/-- 제40조제1항. 설치 선언. -/
def «설치».«학교도서관» : Institution .libraries :=
  ⟨"학교도서관", "제40조제1항", .required, "「초ㆍ중등교육법」 제2조 각 호에 따른 학교에는 학교도서관을 설치하여야 한다."⟩

/-- 제41조제1항. 설치 선언. -/
def «설치».«특수도서관» : Institution .libraries :=
  ⟨"특수도서관", "제41조제1항", .optional, "국가, 지방자치단체, 법인, 단체 또는 개인은 전문도서관 또는 특수도서관을 설립할 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제12조제1항. 국가도서관위원회의 위원장 수 및 위원장을 포함한 위원 정원. -/
abbrev membership (chairs members : Nat) : Prop :=
  chairs = 2 ∧ chairs ≤ members ∧ members ≤ 30

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제11조제4항. 국가도서관위원회의 설치 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation11p4 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제12조제1항. 국가도서관위원회의 구성 중 ‘30명 이내’. -/
abbrev bound12p1 (people : Nat) : Prop :=
  people ≤ 30

/-- 제13조. 위원의 해촉 중 각 호의 결합(어느 하나). -/
abbrev anyItem13 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제14조제1항. 도서관발전종합계획의 수립 중 ‘5년마다’. -/
abbrev cycle14p1 (years : Nat) : Prop :=
  years = 5

/-- 제14조제2항. 도서관발전종합계획의 수립 중 각 호의 결합(모두). -/
abbrev allItems14p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4

/-- 제15조제1항. 연도별 시행계획의 수립 등 중 ‘매년’의 주기. -/
abbrev annual15p1 (years : Nat) : Prop :=
  years = 1

/-- 제15조제2항. 연도별 시행계획의 수립 등 중 ‘매년’의 주기. -/
abbrev annual15p2 (years : Nat) : Prop :=
  years = 1

/-- 제17조제3항. 광역도서관위원회의 설치 등 중 ‘15명 이내’. -/
abbrev bound17p3 (people : Nat) : Prop :=
  people ≤ 15

/-- 제17조제4항. 광역도서관위원회의 설치 등 중 ‘2명 이상’. -/
abbrev bound17p4 (people : Nat) : Prop :=
  people ≥ 2

/-- 제21조제1항. 도서관자료의 납본 중 ‘30일 이내’. -/
abbrev bound21p1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제22조제2항. 온라인 자료의 수집 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation22p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제24조제3항. 국립장애인도서관의 설치 등 중 ‘30일 이내’. -/
abbrev bound24p3 (days : Nat) : Prop :=
  days ≤ 30

/-- 제28조제1항. 광역대표도서관을 위한 도서관자료 제출 중 ‘30일 이내’. -/
abbrev bound28p1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제36조제4항. 등록 등 중 ‘30일 이내’. -/
abbrev bound36p4 (days : Nat) : Prop :=
  days ≤ 30

/-- 제38조제1항. 등록의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem38p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제38조제1항. 등록의 취소 등 중 ‘6개월 이내’. -/
abbrev bound38p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제42조제1항. 도서관의 날 중 ‘매년’의 주기. -/
abbrev annual42p1 (years : Nat) : Prop :=
  years = 1

/-- 제44조. 자격취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem44 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제49조제1항. 보고 등 중 ‘매년’의 주기. -/
abbrev annual49p1 (years : Nat) : Prop :=
  years = 1

/-- 제49조제2항. 보고 등 중 ‘7일 이내’. -/
abbrev bound49p2 (days : Nat) : Prop :=
  days ≤ 7

/-- 제50조. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem50 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제55조제2항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount55p2 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.Libraries
