import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 자유무역협정의 이행을 위한 관세법의 특례에 관한 법률 -/

namespace KoreanLaw.TradeTariffs

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1항제1호. 정의 선언. -/
def «정의».«자유무역협정» : LegalTerm .tradeTariffs :=
  ⟨"자유무역협정", "제2조제1항제1호", "“자유무역협정”이란 우리나라가 체약상대국(締約相對國)과 관세의 철폐, 세율의 연차적인 인하 등 무역의 자유화를 내용으로 하여 체결한 「1994년도 관세 및 무역에 관한 일반협정」 제24조에 따른 국제협정과 이에 준하는 관세의 철폐 또는 인하에 관한 조약ㆍ협정을 말한다."⟩

/-- 제2조제1항제2호. 정의 선언. -/
def «정의».«체약상대국» : LegalTerm .tradeTariffs :=
  ⟨"체약상대국", "제2조제1항제2호", "“체약상대국”이란 우리나라와 자유무역협정(이하 “협정”이라 한다)을 체결한 국가(국가연합ㆍ경제공동체 또는 독립된 관세영역을 포함한다. 이하 같다)를 말한다."⟩

/-- 제2조제1항제3호. 정의 선언. -/
def «정의».«체약상대국의 관세당국» : LegalTerm .tradeTariffs :=
  ⟨"체약상대국의 관세당국", "제2조제1항제3호", "“체약상대국의 관세당국”이란 체약상대국의 관세 관련 법령이나 협정(관세분야만 해당한다)의 이행을 관장하는 당국을 말한다."⟩

/-- 제2조제1항제4호. 정의 선언. -/
def «정의».«원산지» : LegalTerm .tradeTariffs :=
  ⟨"원산지", "제2조제1항제4호", "“원산지”란 관세의 부과ㆍ징수 및 감면, 수출입물품의 통관 등을 할 때 협정에서 정하는 기준에 따라 물품의 생산ㆍ가공ㆍ제조 등이 이루어진 것으로 보는 국가를 말한다."⟩

/-- 제2조제1항제5호. 정의 선언. -/
def «정의».«원산지증빙서류» : LegalTerm .tradeTariffs :=
  ⟨"원산지증빙서류", "제2조제1항제5호", "“원산지증빙서류”란 우리나라와 체약상대국 간의 수출입물품의 원산지를 증명하는 서류(이하 “원산지증명서”라 한다)와 그 밖에 원산지 확인을 위하여 필요한 서류ㆍ정보 등을 말한다."⟩

/-- 제2조제1항제6호. 정의 선언. -/
def «정의».«협정관세» : LegalTerm .tradeTariffs :=
  ⟨"협정관세", "제2조제1항제6호", "“협정관세”란 협정에 따라 체약상대국을 원산지로 하는 수입물품에 대하여 관세를 철폐하거나 세율을 연차적으로 인하하여 부과하여야 할 관세를 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제45조. 법인의 대표자 또는 대리인·사용인·그 밖의 종업원의 업무상 제44조제2항 및 제3항 위반에 대한 법인·개인 벌금형. 행위자 처벌과 별도로 주의·감독 예외를 적용한다. -/
abbrev employerFine (coveredActor onBusiness listedOffense dueCare supervision principalFined :
    Prop) : Prop :=
  coveredActor ∧ onBusiness ∧ listedOffense ∧ ¬(dueCare ∧ supervision) → principalFined

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제6조. 협정관세의 적용요건 중 각 호의 결합(모두). -/
abbrev allItems6 (item1 item2 item3 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3

/-- 제7조제1항. 원산지결정기준 중 각 호의 결합(어느 하나). -/
abbrev anyItem7p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제9조제1항. 협정관세 사후적용의 신청 중 ‘1년 이내’. -/
abbrev bound9p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제9조제2항. 협정관세 사후적용의 신청 중 각 호의 결합(어느 하나). -/
abbrev anyItem9p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제9조제2항. 협정관세 사후적용의 신청 중 ‘3개월 이내’. -/
abbrev bound9p2 (months : Nat) : Prop :=
  months ≤ 3

/-- 제9조제5항. 협정관세 사후적용의 신청 중 ‘2개월 이내’. -/
abbrev bound9p5 (months : Nat) : Prop :=
  months ≤ 2

/-- 제11조제1항. 원산지증명서 작성ㆍ발급 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem11p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제12조제3항. 원산지인증수출자 인증 중 각 호의 결합(어느 하나). -/
abbrev anyItem12p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제13조제2항. 중소기업 등의 원산지증명 지원 중 각 호의 결합(어느 하나). -/
abbrev anyItem13p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제16조제1항. 원산지증빙서류 등의 제출 중 각 호의 결합(어느 하나). -/
abbrev anyItem16p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제16조제2항. 원산지증빙서류 등의 제출 중 ‘20일 이상’. -/
abbrev bound16p2 (days : Nat) : Prop :=
  days ≥ 20

/-- 제17조제1항. 원산지에 관한 조사 중 각 호의 결합(어느 하나). -/
abbrev anyItem17p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제17조제4항. 원산지에 관한 조사 중 ‘20일 이상’. -/
abbrev bound17p4 (days : Nat) : Prop :=
  days ≥ 20

/-- 제17조제7항. 원산지에 관한 조사 중 ‘30일 이내’. -/
abbrev bound17p7 (days : Nat) : Prop :=
  days ≤ 30

/-- 제18조제1항. 체약상대국의 요청에 따른 원산지 조사 중 각 호의 결합(어느 하나). -/
abbrev anyItem18p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제26조제1항. 체약상대국의 조치에 대한 대항조치 중 각 호의 결합(어느 하나). -/
abbrev anyItem26p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제26조제2항. 체약상대국의 조치에 대한 대항조치 중 ‘30일 이내’. -/
abbrev bound26p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제30조제1항. 일시수입물품 등에 대한 관세의 면제 중 각 호의 결합(어느 하나). -/
abbrev anyItem30p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제30조제2항. 일시수입물품 등에 대한 관세의 면제 중 각 호의 결합(어느 하나). -/
abbrev anyItem30p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제31조제5항. 원산지 등에 대한 사전심사 중 ‘30일 이내’. -/
abbrev bound31p5 (days : Nat) : Prop :=
  days ≤ 30

/-- 제33조제4항. 상호협력 중 ‘30일 이내’. -/
abbrev bound33p4 (days : Nat) : Prop :=
  days ≤ 30

/-- 제34조제2항. 관세상호협의의 신청 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem34p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제35조제1항. 협정관세의 적용제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem35p1 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제35조의2제2항. 보정이자 중 각 호의 결합(어느 하나). -/
abbrev anyItem35s2p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제37조제1항. 협정관세 적용제한자의 지정 및 지정해제 중 ‘2회 이상’. -/
abbrev bound37p1 (times : Nat) : Prop :=
  times ≥ 2

/-- 제39조. 불복의 신청 중 각 호의 결합(어느 하나). -/
abbrev anyItem39 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제44조제1항. 벌칙 중 ‘3년 이하’. -/
abbrev bound44p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제44조제1항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount44p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제44조제2항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem44p2 (item1 item2 item2s2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item2s2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제44조제2항. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount44p2 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제44조제2항. 벌칙 중 ‘300만원 이하’(원 단위). -/
abbrev amount44p2n2 (won : Nat) : Prop :=
  won ≤ 3000000

/-- 제44조제3항. 벌칙 중 ‘300만원 이하’(원 단위). -/
abbrev amount44p3 (won : Nat) : Prop :=
  won ≤ 3000000

/-- 제45조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare45 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제46조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem46p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제46조제1항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount46p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제46조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem46p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제46조제2항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount46p2 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.TradeTariffs
