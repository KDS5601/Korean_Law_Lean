import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 초고층 및 지하연계 복합건축물 재난관리에 관한 특별법 -/

namespace KoreanLaw.HighRise

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«초고층 건축물» : LegalTerm .highRise :=
  ⟨"초고층 건축물", "제2조제1호", "“초고층 건축물”이란 층수가 50층 이상 또는 높이가 200미터 이상인 건축물을 말한다(「건축법」 제84조에 따른 높이 및 층수를 말한다. 이하 같다)."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«지하연계 복합건축물» : LegalTerm .highRise :=
  ⟨"지하연계 복합건축물", "제2조제2호", "“지하연계 복합건축물”이란 지하부분이 지하역사 또는 지하도상가와 연결된 건축물로서 다음 각 목의 요건을 모두 갖춘 것을 말한다. 다만, 화재 발생 시 열과 연기의 배출이 쉬운 구조를 갖춘 건축물로서 대통령령으로 정하는 건축물은 제외한다.\n가. 층수가 11층 이상이거나 용도별 바닥면적 등을 고려하여 대통령령으로 정하는 산정기준에 따른 수용인원이 5천명 이상인 건축물\n나. 건축물 안에 「건축법」 제2조제2항제5호에 따른 문화 및 집회시설, 같은 항 제7호에 따른 판매시설, 같은 항 제8호에 따른 운수시설, 같은 항 제14호에 따른 업무시설, 같은 항 제15호에 따른 숙박시설, 같은 항 제16호에 따른 위락(慰樂)시설 중 테마파크업의 시설 또는 대통령령으로 정하는 용도의 시설이 하나 이상 있는 건축물"⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«관계지역» : LegalTerm .highRise :=
  ⟨"관계지역", "제2조제3호", "“관계지역”이란 제3조에 따른 건축물 및 시설물(이하 “초고층 건축물등”이라 한다)과 그 주변지역을 포함하여 재난의 예방ㆍ대비ㆍ대응 및 수습 등의 활동에 필요한 지역으로 대통령령으로 정하는 지역을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«일반건축물등» : LegalTerm .highRise :=
  ⟨"일반건축물등", "제2조제4호", "“일반건축물등”이란 관계지역 안에서 초고층 건축물등을 제외한 건축물 또는 시설물을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«관리주체» : LegalTerm .highRise :=
  ⟨"관리주체", "제2조제5호", "“관리주체”란 초고층 건축물등 또는 일반건축물등의 소유자 또는 관리자(그 건축물등의 소유자와 관리계약 등에 따라 관리책임을 진 자를 포함한다)를 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«관계인» : LegalTerm .highRise :=
  ⟨"관계인", "제2조제6호", "“관계인”이란 해당 초고층 건축물등 또는 일반건축물등의 소유자ㆍ관리자 또는 점유자를 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«총괄재난관리자» : LegalTerm .highRise :=
  ⟨"총괄재난관리자", "제2조제7호", "“총괄재난관리자”란 해당 초고층 건축물등의 재난 및 안전관리 업무를 총괄하는 자를 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«유해ㆍ위험물질» : LegalTerm .highRise :=
  ⟨"유해ㆍ위험물질", "제2조제8호", "“유해ㆍ위험물질”이란 인체급성유해성물질ㆍ인체만성유해성물질ㆍ생태유해성물질ㆍ독성가스ㆍ가연성가스ㆍ위험물 등 사람에게 유해하거나 화재 또는 폭발의 위험성이 있는 물질로서 그 종류 및 범위는 대통령령으로 정한다."⟩

/-- 제7조제1항. 설치 선언. -/
def «설치».«사전재난영향평가위원회» : Institution .highRise :=
  ⟨"사전재난영향평가위원회", "제7조제1항", .required, "사전재난영향평가에 관한 다음 각 호의 사항을 심의하기 위하여 시ㆍ도지사 소속으로 사전재난영향평가위원회(이하 “위원회”라 한다)를 둔다.\n1. 제16조에 따른 종합방재실 설치ㆍ운영계획\n2. 제17조에 따른 종합재난관리체제 구축ㆍ운영계획\n3. 제18조에 따른 피난안전구역 설치ㆍ운영계획\n4. 피난시설의 설치 및 피난유도계획\n5. 내진설계 및 계측설비 설치계획\n6. 공간 구조 및 배치계획\n7. 소화설비, 방화구획, 방연ㆍ배연 및 제연(制煙)계획, 발화 및 연소확대 방지계획\n8. 방범ㆍ보안, 테러대비 시설설치 및 관리계획\n9. 지하공간 침수방지계획\n10. 그 밖에 대통령령으로 정하는 사항"⟩

/-- 제11조제1항. 설치 선언. -/
def «설치».«재난 및 안전관리협의회» : Institution .highRise :=
  ⟨"재난 및 안전관리협의회", "제11조제1항", .required, "관계지역 안에 관리주체가 둘 이상인 경우 이들 관리주체는 재난 및 안전관리협의회(이하 “협의회”라 한다)를 구성ㆍ운영하여야 한다. 이 경우 각 관리주체는 소속 임원 중에서 대리인을 선임할 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제6조제5항. 사전재난영향평가 결과의 신청서 반영 여부 확인. -/
abbrev verification (licensingAuthority checkedApplicationReflectsAssessment : Prop) : Prop :=
  licensingAuthority → checkedApplicationReflectsAssessment

/-- 제28조의2. 형법 제129조부터 제132조까지 적용 시 공무원 의제. 대상은 다음과 같다.
위원회의 위원 중 공무원이 아닌 사람. -/
abbrev briberyStatus (listedPerson treatedAsOfficial : Prop) (criminalArticle : Nat) : Prop :=
  listedPerson ∧ 129 ≤ criminalArticle ∧ criminalArticle ≤ 132 → treatedAsOfficial

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제6조제4항. 사전재난영향평가 중 ‘1개월 이내’. -/
abbrev bound6p4 (months : Nat) : Prop :=
  months ≤ 1

/-- 제6조제6항. 사전재난영향평가 중 ‘4분의 1 이상’. -/
abbrev ratio6p6 (part base : Nat) : Prop :=
  0 < base ∧ 4 * part ≥ 1 * base

/-- 제9조제2항. 재난예방 및 피해경감계획의 수립ㆍ시행 등 중 각 호의 결합(모두). -/
abbrev allItems9p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10 ∧ item11 ∧ item12

/-- 제12조제2항. 총괄재난관리자의 선임 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem12p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제17조제2항. 종합재난관리체제의 구축 중 각 호의 결합(모두). -/
abbrev allItems17p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3

/-- 제20조의2제1항. 조치명령 중 각 호의 결합(어느 하나). -/
abbrev anyItem20s2p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9

/-- 제29조. 벌칙 중 ‘5년 이하’. -/
abbrev bound29 (years : Nat) : Prop :=
  years ≤ 5

/-- 제29조. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount29 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제29조의2. 벌칙 중 ‘3년 이하’. -/
abbrev bound29s2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제29조의2. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount29s2 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제30조. 벌칙 중 ‘2년 이하’. -/
abbrev bound30 (years : Nat) : Prop :=
  years ≤ 2

/-- 제30조. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount30 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제31조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem31 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제31조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount31 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제32조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem32 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제32조. 벌칙 중 ‘300만원 이하’(원 단위). -/
abbrev amount32 (won : Nat) : Prop :=
  won ≤ 3000000

/-- 제33조. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem33 (item1 item2 item2s2 item2s3 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item2s2 ∨ item2s3 ∨ item3

/-- 제33조. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount33 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제34조. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem34 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제34조. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount34 (won : Nat) : Prop :=
  won ≤ 3000000

end KoreanLaw.HighRise
