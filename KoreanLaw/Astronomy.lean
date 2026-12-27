import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 천문법 -/

namespace KoreanLaw.Astronomy

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«천문업무» : LegalTerm .astronomy :=
  ⟨"천문업무", "제2조제1호", "“천문업무”란 우주에 대한 관측업무와 그에 따른 부대업무를 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«천문역법» : LegalTerm .astronomy :=
  ⟨"천문역법", "제2조제2호", "“천문역법”이란 천체운행의 계산을 통하여 산출되는 날짜와 천체의 출몰시각 등을 정하는 방법을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«윤초» : LegalTerm .astronomy :=
  ⟨"윤초", "제2조제3호", "“윤초(閏秒)”란 지구자전속도의 불규칙성으로 인하여 발생하는 세계시와 세계협정시의 차이가 1초 이내로 되도록 보정하여주는 것을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«그레고리력» : LegalTerm .astronomy :=
  ⟨"그레고리력", "제2조제4호", "“그레고리력”이란 1년의 길이를 365.2425일로 정하는 역법체계로서 윤년을 포함하는 양력을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«윤년» : LegalTerm .astronomy :=
  ⟨"윤년", "제2조제5호", "“윤년”이란 그레고리력에서 여분의 하루인 2월 29일을 추가하여 1년 동안 날짜의 수가 366일이 되는 해를 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«월력요항» : LegalTerm .astronomy :=
  ⟨"월력요항", "제2조제6호", "“월력요항”이란 관공서의 공휴일, 지방공휴일(지방자치단체가 해당 지역에서 발생한 역사적 사건을 기념하기 위하여 조례로 정한 날로, 지방자치단체의 관공서가 특별히 휴무하는 날을 말한다. 이하 같다), 기념일, 24절기 등의 자료를 표기한 것으로 달력 제작의 기준이 되는 자료를 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제7조. 우주항공청장의 천문 지식 보급ㆍ활용 노력. -/
abbrev efforts (effortToRaiseInterest effortToDisseminateKnowledge effortToEncourageUse : Prop) :
    Prop :=
  effortToRaiseInterest ∧ effortToDisseminateKnowledge ∧ effortToEncourageUse

end KoreanLaw.Astronomy
