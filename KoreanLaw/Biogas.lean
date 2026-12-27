import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 유기성 폐자원을 활용한 바이오가스의 생산 및 이용 촉진법 -/

namespace KoreanLaw.Biogas

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«유기성 폐자원» : LegalTerm .biogas :=
  ⟨"유기성 폐자원", "제2조제1호", "“유기성 폐자원”이란 다음 각 목의 어느 하나에 해당하는 것을 말한다.\n가. 「하수도법」 제2조제1호에 따른 하수를 공공하수처리시설에서 처리하는 과정에서 발생하는 하수찌꺼기\n나. 「하수도법」 제2조제2호에 따른 분뇨\n다. 「가축분뇨의 관리 및 이용에 관한 법률」 제2조제2호에 따른 가축분뇨\n라. 「폐기물관리법」 제2조제1호에 따른 폐기물 중 음식물류 폐기물\n마. 「폐기물관리법」 제2조제1호에 따른 폐기물 중 동ㆍ식물성 잔재물\n바. 그 밖에 대통령령으로 정하는 유기성 물질"⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«바이오가스» : LegalTerm .biogas :=
  ⟨"바이오가스", "제2조제2호", "“바이오가스”란 「재생에너지 개발ㆍ이용ㆍ보급 촉진법」 제2조제2호바목에 해당하는 재생에너지 중 유기성 물질을 변환시켜 발생하는 가스(폐기물 매립시설의 유기성 폐기물을 변환시킨 매립지 가스는 제외한다)를 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«바이오가스 생산» : LegalTerm .biogas :=
  ⟨"바이오가스 생산", "제2조제3호", "“바이오가스 생산”이란 유기성 폐자원을 활용하여 바이오가스를 생산하는 것을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«바이오가스 생산시설» : LegalTerm .biogas :=
  ⟨"바이오가스 생산시설", "제2조제4호", "“바이오가스 생산시설”이란 유기성 폐자원을 활용하여 바이오가스를 생산하는 시설로서 기후에너지환경부령으로 정하는 것을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«바이오가스 이용» : LegalTerm .biogas :=
  ⟨"바이오가스 이용", "제2조제5호", "“바이오가스 이용”이란 바이오가스 생산시설에서 생산된 바이오가스를 전기 생산, 열 공급 또는 기체연료 등으로 이용하는 것을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«온실가스 배출권» : LegalTerm .biogas :=
  ⟨"온실가스 배출권", "제2조제6호", "“온실가스 배출권”이란 「온실가스 배출권의 할당 및 거래에 관한 법률」 제2조제3호에 따른 배출권을 말한다."⟩

/-- 제17조제1항. 설치 선언. -/
def «설치».«바이오가스센터» : Institution .biogas :=
  ⟨"바이오가스센터", "제17조제1항", .optional, "기후에너지환경부장관은 다음 각 호의 사업을 수행하기 위하여 바이오가스센터(이하 “센터”라 한다)를 설치ㆍ운영할 수 있다.\n1. 바이오가스 생산목표의 설정 및 이행 관리\n2. 유기성 폐자원 및 바이오가스에 관한 통계 관리\n3. 바이오가스 생산 및 이용 기술의 사업화에 관한 지원ㆍ관리\n4. 바이오가스 생산 기술 개발 및 이용ㆍ보급 사업의 지원ㆍ관리\n5. 바이오가스 생산시설 모니터링 및 운영 컨설팅 등 지원\n6. 유기성 폐자원 및 바이오가스에 관한 교육ㆍ홍보 및 전문인력 양성에 관한 지원ㆍ관리\n7. 바이오가스에 관한 국내외 조사ㆍ연구 및 국제협력 사업\n8. 그 밖에 바이오가스의 생산ㆍ이용 및 보급 촉진을 위하여 필요한 사업으로서 기후에너지환경부령으로 정하는 사업"⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제4조제4항. 유기성 폐자원 사업자의 바이오가스 생산 참여. -/
abbrev cooperation (dischargesOrganicWaste processesOrganicWaste participatesActively cooperates :
    Prop) : Prop :=
  dischargesOrganicWaste ∨ processesOrganicWaste → participatesActively ∧ cooperates

/-- 제20조. 형법 제129조부터 제132조까지 적용 시 공무원 의제. 대상은 다음과 같다.
제17조제2항 또는 제19조제2항에 따라 위탁받은 업무에 종사하는 자. -/
abbrev briberyStatus (listedPerson treatedAsOfficial : Prop) (criminalArticle : Nat) : Prop :=
  listedPerson ∧ 129 ≤ criminalArticle ∧ criminalArticle ≤ 132 → treatedAsOfficial

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제1항. 바이오가스 생산목표의 설정 중 ‘매년’의 주기. -/
abbrev annual5p1 (years : Nat) : Prop :=
  years = 1

/-- 제8조제2항. 과징금 중 각 호의 결합(어느 하나). -/
abbrev anyItem8p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제8조제5항. 과징금 중 ‘30일 이상’. -/
abbrev bound8p5 (days : Nat) : Prop :=
  days ≥ 30

/-- 제8조제9항. 과징금 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation8p9 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제9조제1항. 유기성 폐자원의 배출량 등의 보고 중 ‘매년’의 주기. -/
abbrev annual9p1 (years : Nat) : Prop :=
  years = 1

/-- 제10조제1항. 통계 관리 및 성과평가 등 중 ‘매년’의 주기. -/
abbrev annual10p1 (years : Nat) : Prop :=
  years = 1

/-- 제16조제1항. 지역 주민의 참여 중 각 호의 결합(어느 하나). -/
abbrev anyItem16p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제21조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem21p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제21조제1항. 과태료 중 ‘100만원 이하’(원 단위). -/
abbrev amount21p1 (won : Nat) : Prop :=
  won ≤ 1000000

end KoreanLaw.Biogas
