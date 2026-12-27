import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 국립묘지의 설치 및 운영에 관한 법률 -/

namespace KoreanLaw.NationalCemeteries

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«유골» : LegalTerm .nationalCemeteries :=
  ⟨"유골", "제2조제1호", "“유골(遺骨)”이란 시신[수장(水葬)된 사람과 그 밖에 시신(屍身)을 찾을 수 없는 사람의 신체 일부분을 포함한다. 이하 같다]을 화장하여 분말(사리를 포함한다)로 처리한 형태를 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«매장» : LegalTerm .nationalCemeteries :=
  ⟨"매장", "제2조제2호", "“매장(埋葬)”이란 유골이나 시신을 묘역에 묻는 것을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«안치» : LegalTerm .nationalCemeteries :=
  ⟨"안치", "제2조제3호", "“안치”(安置)란 유골을 「건축법」 제2조제1항제2호에 따른 건축물이나 담ㆍ탑ㆍ조형물 등의 형태로 된 야외시설(이하 “봉안시설”이라 한다)에 수용(收容)하는 것을 말한다."⟩

/-- 제2조제3호의2. 정의 선언. -/
def «정의».«자연장» : LegalTerm .nationalCemeteries :=
  ⟨"자연장", "제2조제3호의2", "“자연장”(自然葬)이란 유골을 수목ㆍ화초ㆍ잔디 등의 밑이나 주변에 묻는 것을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«위패봉안» : LegalTerm .nationalCemeteries :=
  ⟨"위패봉안", "제2조제4호", "“위패봉안(位牌奉安)”이란 유골이나 시신이 없어서 매장되거나 안치되지 못한 사망자와 매장기간 또는 안치기간이 지난 사람의 이름 등을 석판(石板) 등에 기록하여 보존하는 것을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«안장» : LegalTerm .nationalCemeteries :=
  ⟨"안장", "제2조제5호", "“안장”이란 매장, 안치, 자연장 및 위패봉안을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«합장» : LegalTerm .nationalCemeteries :=
  ⟨"합장", "제2조제6호", "“합장(合葬)”이란 안장자와 그 배우자를 하나의 묘나 봉안함에 안장하거나 전몰(戰歿), 그 밖의 사정으로 인적사항을 확인할 수 없는 사람을 유골의 형태로 봉안시설에 안치하는 것을 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«묘역» : LegalTerm .nationalCemeteries :=
  ⟨"묘역", "제2조제7호", "“묘역(墓域)”이란 제5조제1항제1호 각 목의 어느 하나에 해당하는 사람을 제13조에 따라 국립묘지의 일정한 장소에 안장하기 위하여 획정(劃定)한 구역을 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«묘» : LegalTerm .nationalCemeteries :=
  ⟨"묘", "제2조제8호", "“묘”란 유골이나 시신을 매장하는 시설을 말한다."⟩

/-- 제2조제9호. 정의 선언. -/
def «정의».«자연장지» : LegalTerm .nationalCemeteries :=
  ⟨"자연장지", "제2조제9호", "“자연장지”(自然葬地)란 유골을 자연장으로 장사하기 위한 시설을 말한다."⟩

/-- 제2조제10호. 정의 선언. -/
def «정의».«위패봉안시설» : LegalTerm .nationalCemeteries :=
  ⟨"위패봉안시설", "제2조제10호", "“위패봉안시설”이란 위패를 봉안하기 위한 시설을 말한다."⟩

/-- 제2조제11호. 정의 선언. -/
def «정의».«안장시설» : LegalTerm .nationalCemeteries :=
  ⟨"안장시설", "제2조제11호", "“안장시설”이란 묘, 봉안시설, 자연장지 및 위패봉안시설을 말한다."⟩

/-- 제2조제12호. 정의 선언. -/
def «정의».«국립묘지시설» : LegalTerm .nationalCemeteries :=
  ⟨"국립묘지시설", "제2조제12호", "“국립묘지시설”이란 안장시설 및 그 부대시설과 그 밖에 국립묘지 운영에 필요한 시설을 말한다."⟩

/-- 제2조제13호. 정의 선언. -/
def «정의».«국립묘지시설사업» : LegalTerm .nationalCemeteries :=
  ⟨"국립묘지시설사업", "제2조제13호", "“국립묘지시설사업”이란 국립묘지시설을 설치하거나 변경하는 사업을 말한다."⟩

/-- 제10조제1항. 설치 선언. -/
def «설치».«안장대상심의위원회» : Institution .nationalCemeteries :=
  ⟨"안장대상심의위원회", "제10조제1항", .required, "다음 각 호의 사항을 심의하기 위하여 국가보훈부에 안장대상심의위원회(이하 “심의위원회”라 한다)를 둔다.\n1. 제5조제1항제1호차목, 타목 및 파목에 해당하는 사람과 같은 항 제4호라목에 해당하는 사람의 안장 대상 해당 여부\n2. 제5조제3항제2호에 따른 사실혼 관계에 있던 사람의 안장 대상 해당 여부\n3. 제5조제5항제5호에 따른 국립묘지의 영예성 훼손 여부\n3의2. 제5조제7항에 해당하는 사람의 안장 대상 해당 여부\n3의3. 제11조제2항에 해당하는 사람의 안장 대상 해당 여부\n4. 제12조제2항에 따른 묘의 면적 결정사항\n5. 제15조에 따른 60년이 지난 후의 영구안장 또는 위패봉안 여부\n6. 그 밖에 안장 대상의 선정과 관련된 사항"⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제21조의2제4항. 자료 등의 제출 요청. 해당 요청을 받은 자의 이행 의무와 정당한 사유의 예외. -/
abbrev responseRequired (withinScope requestReceived validExcuse complied : Prop) : Prop :=
  withinScope ∧ requestReceived ∧ ¬validExcuse → complied

/-- 제24조. 형법 제129조부터 제132조까지 적용 시 공무원 의제. 대상은 다음과 같다.
심의위원회의 위원, 대행자의 소속 직원 중 공무원이 아닌 사람. -/
abbrev briberyStatus (listedPerson treatedAsOfficial : Prop) (criminalArticle : Nat) : Prop :=
  listedPerson ∧ 129 ≤ criminalArticle ∧ criminalArticle ≤ 132 → treatedAsOfficial

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조의2제1항. 국가관리묘역의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem3s2p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제5조제5항. 국립묘지별 안장 대상자 중 각 호의 결합(어느 하나). -/
abbrev anyItem5p5 (item1 item2 item3 item4 item4s2 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item4s2 ∨ item5

/-- 제10조제2항. 안장대상심의위원회의 설치 등 중 ‘30일 이내’. -/
abbrev bound10p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제10조제4항. 안장대상심의위원회의 설치 등 중 ‘20명 이내’. -/
abbrev bound10p4 (people : Nat) : Prop :=
  people ≤ 20

/-- 제10조의2. 재심의 요구 중 각 호의 결합(어느 하나). -/
abbrev anyItem10s2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제11조제2항. 안장 신청 등 중 각 호의 결합(모두). -/
abbrev allItems11p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3

/-- 제11조의2제4항. 국립묘지시설사업 실시계획의 작성 중 ‘30일 이내’. -/
abbrev bound11s2p4 (days : Nat) : Prop :=
  days ≤ 30

/-- 제11조의2제5항. 국립묘지시설사업 실시계획의 작성 중 ‘20일 이상’. -/
abbrev bound11s2p5 (days : Nat) : Prop :=
  days ≥ 20

/-- 제11조의9제3항. 공유지의 처분제한 등 중 ‘30일 이내’. -/
abbrev bound11s9p3 (days : Nat) : Prop :=
  days ≤ 30

/-- 제11조의10제5항. 국립묘지시설사업의 대행 중 각 호의 결합(어느 하나). -/
abbrev anyItem11s10p5 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제16조제2항. 안장비용 중 각 호의 결합(어느 하나). -/
abbrev anyItem16p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제21조의2제4항. 자료 등의 제출 요청 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation21s2p4 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제22조제2항. 관계 기관의 협조 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation22p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

end KoreanLaw.NationalCemeteries
