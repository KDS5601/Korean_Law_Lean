import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 수도권정비계획법 -/

namespace KoreanLaw.CapitalRegion

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«수도권» : LegalTerm .capitalRegion :=
  ⟨"수도권", "제2조제1호", "\"수도권\"이란 서울특별시와 대통령령으로 정하는 그 주변 지역을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«수도권정비계획» : LegalTerm .capitalRegion :=
  ⟨"수도권정비계획", "제2조제2호", "\"수도권정비계획\"이란 「국토기본법」 제6조제2항제1호에 따른 국토종합계획을 기본으로 하여 제4조에 따라 수립되는 계획을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«인구집중유발시설» : LegalTerm .capitalRegion :=
  ⟨"인구집중유발시설", "제2조제3호", "\"인구집중유발시설\"이란 학교, 공장, 공공 청사, 업무용 건축물, 판매용 건축물, 연수 시설, 그 밖에 인구 집중을 유발하는 시설로서 대통령령으로 정하는 종류 및 규모 이상의 시설을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«대규모개발사업» : LegalTerm .capitalRegion :=
  ⟨"대규모개발사업", "제2조제4호", "\"대규모개발사업\"이란 택지, 공업 용지 및 관광지 등을 조성할 목적으로 하는 사업으로서 대통령령으로 정하는 종류 및 규모 이상의 사업을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«공업지역» : LegalTerm .capitalRegion :=
  ⟨"공업지역", "제2조제5호", "\"공업지역\"이란 다음 각 목의 지역을 말한다.\n가. 「국토의 계획 및 이용에 관한 법률」에 따라 지정된 공업지역\n나. 「국토의 계획 및 이용에 관한 법률」과 그 밖의 관계 법률에 따라 공업 용지와 이에 딸린 용도로 이용되고 있거나 이용될 일단(一團)의 지역으로서 대통령령으로 정하는 종류 및 규모 이상의 지역"⟩

/-- 제21조제1항. 설치 선언. -/
def «설치».«수도권정비위원회» : Institution .capitalRegion :=
  ⟨"수도권정비위원회", "제21조제1항", .required, "수도권의 정비 및 건전한 발전과 관련되는 중요 정책을 심의하기 위하여 국토교통부장관 소속으로 수도권정비위원회(이하 \"위원회\"라 한다)를 둔다."⟩

/-- 제23조제1항. 설치 선언. -/
def «설치».«수도권정비실무위원회» : Institution .capitalRegion :=
  ⟨"수도권정비실무위원회", "제23조제1항", .required, "위원회에 관계 행정기관의 공무원과 수도권 정비 정책에 관계되는 분야에 학식과 경험이 풍부한 자로 구성되는 수도권정비실무위원회를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제15조제2항. 부담금의 납부기한. 날짜는 동일한 기준의 일련번호이며 부과 6개월 뒤 날짜는 외부에서 계산. -/
abbrev paymentDue (approvalNeeded : Bool) (approvalDay : Nat) (temporaryDay : Option Nat)
    (sixMonthsAfter due : Nat) : Prop :=
  due = (if approvalNeeded then temporaryDay.getD approvalDay else sixMonthsAfter)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조제4항. 수도권정비계획의 수립 중 ‘5년마다’. -/
abbrev cycle4p4 (years : Nat) : Prop :=
  years = 5

/-- 제15조제3항. 부담금의 부과ㆍ징수 및 납부 기한 등 중 ‘10일 이내’. -/
abbrev bound15p3 (days : Nat) : Prop :=
  days ≤ 10

/-- 제22조제1항. 구성 중 ‘20명 이내’. -/
abbrev bound22p1 (people : Nat) : Prop :=
  people ≤ 20

/-- 제22조제3항. 구성 중 ‘5명 이상’. -/
abbrev bound22p3 (people : Nat) : Prop :=
  people ≥ 5

/-- 제22조의2제1항. 위촉위원의 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem22s2p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

end KoreanLaw.CapitalRegion
