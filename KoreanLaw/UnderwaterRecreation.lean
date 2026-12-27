import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 수중레저활동의 안전 및 활성화 등에 관한 법률 -/

namespace KoreanLaw.UnderwaterRecreation

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«수중» : LegalTerm .underwaterRecreation :=
  ⟨"수중", "제2조제1호", "“수중”이란 「수상레저안전법」 제2조제7호에 따른 해수면(이하 “해수면”이라 한다) 및 같은 조 제8호에 따른 내수면(이하 “내수면”이라 한다)의 밑을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«수중레저활동» : LegalTerm .underwaterRecreation :=
  ⟨"수중레저활동", "제2조제2호", "“수중레저활동”이란 수중에서 수중레저기구 또는 수중레저장비를 이용하여 취미ㆍ오락ㆍ체육ㆍ교육 등을 목적으로 이루어지는 스킨다이빙, 스쿠버다이빙 등 대통령령으로 정하는 활동을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«수중레저활동자» : LegalTerm .underwaterRecreation :=
  ⟨"수중레저활동자", "제2조제3호", "“수중레저활동자”란 수중레저활동을 하는 사람을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«수중레저활동구역» : LegalTerm .underwaterRecreation :=
  ⟨"수중레저활동구역", "제2조제4호", "“수중레저활동구역”이란 수중레저활동을 실시하는 지점으로부터 대통령령으로 정하는 일정 범위까지의 구역으로서 수중레저활동이 이루어지고 있는 구역을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«수중레저기구» : LegalTerm .underwaterRecreation :=
  ⟨"수중레저기구", "제2조제5호", "“수중레저기구”란 수중레저활동을 위하여 해수면, 내수면 또는 수중에서 이동하는 데에 이용되는 「선박법」에 따른 선박 및 「수상레저안전법」에 따른 동력수상레저기구를 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«수중레저장비» : LegalTerm .underwaterRecreation :=
  ⟨"수중레저장비", "제2조제6호", "“수중레저장비”란 수중레저기구 외에 수중레저활동을 위하여 필요한 수경, 숨대롱, 공기통, 호흡기, 부력조절기 등의 장치나 설비로서 대통령령으로 정하는 것을 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«수중레저시설물» : LegalTerm .underwaterRecreation :=
  ⟨"수중레저시설물", "제2조제7호", "“수중레저시설물”이란 수중레저기구의 안전을 확보하기 위하여 필요한 스크류망, 하강 사다리 등 대통령령으로 정하는 시설을 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«수중레저사업» : LegalTerm .underwaterRecreation :=
  ⟨"수중레저사업", "제2조제8호", "“수중레저사업”이란 수중레저활동과 관련한 다음 각 목의 사업을 말한다.\n가. 수중레저활동자에게 수중레저기구 또는 수중레저장비를 빌려주는 사업\n나. 수중레저활동자를 수중레저기구에 태워서 운송하는 사업\n다. 수중레저활동자에게 수중레저활동에 필요한 사항 등을 교육하는 사업\n라. 가목부터 다목까지의 사업에 준하는 사업으로서 대통령령으로 정하는 사업"⟩

/-- 제2조제9호. 정의 선언. -/
def «정의».«수중레저사업자» : LegalTerm .underwaterRecreation :=
  ⟨"수중레저사업자", "제2조제9호", "“수중레저사업자”란 수중레저사업을 하기 위하여 제15조에 따라 등록한 자를 말한다."⟩

/-- 제2조제10호. 정의 선언. -/
def «정의».«수중레저교육자» : LegalTerm .underwaterRecreation :=
  ⟨"수중레저교육자", "제2조제10호", "“수중레저교육자”란 안전한 수중레저활동을 위하여 수중레저활동자를 교육하고 안내하는 자로서 제11조제4항에 따른 자격을 갖춘 자를 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제27조. 수중레저사업의 등록을 취소하려는 경우 청문을 해야 한다. 해당 처분의 근거와 권한은 별도로 확인한다. -/
abbrev priorHearing (competentAuthority specifiedDispositionIntended hearingHeld : Prop) : Prop :=
  competentAuthority ∧ specifiedDispositionIntended → hearingHeld

/-- 제31조. 법인의 대표자 또는 대리인·사용인·그 밖의 종업원의 업무상 제29조 또는 제30조 위반에 대한 법인·개인 벌금형. 행위자 처벌과 별도로 주의·감독 예외를 적용한다. -/
abbrev employerFine (coveredActor onBusiness listedOffense dueCare supervision principalFined :
    Prop) : Prop :=
  coveredActor ∧ onBusiness ∧ listedOffense ∧ ¬(dueCare ∧ supervision) → principalFined

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조제1항. 수중레저활동 기본계획 중 ‘5년마다’. -/
abbrev cycle4p1 (years : Nat) : Prop :=
  years = 5

/-- 제4조제2항. 수중레저활동 기본계획 중 각 호의 결합(모두). -/
abbrev allItems4p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10

/-- 제7조제2항. 안전관리규정의 작성ㆍ시행 중 각 호의 결합(모두). -/
abbrev allItems7p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5

/-- 제13조제2항. 수중레저활동의 제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem13p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제14조제1항. 수중레저활동 금지구역의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem14p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제16조. 수중레저사업 등록의 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem16 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제17조제1항. 수중레저사업자 지위의 승계 중 각 호의 결합(어느 하나). -/
abbrev anyItem17p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제21조제3항제1호. 수중레저사업자의 준수의무 등 중 ‘14세 미만’. -/
abbrev bound21p3i1 (age : Nat) : Prop :=
  age < 14

/-- 제22조. 영업의 제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem22 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제24조. 수중레저사업의 등록취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem24 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제25조제1항. 과징금 중 ‘2천만원 이하’(원 단위). -/
abbrev amount25p1 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제29조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem29 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제29조. 벌칙 중 ‘1년 이하’. -/
abbrev bound29 (years : Nat) : Prop :=
  years ≤ 1

/-- 제29조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount29 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제30조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem30 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제30조. 벌칙 중 ‘6개월 이하’. -/
abbrev bound30 (months : Nat) : Prop :=
  months ≤ 6

/-- 제30조. 벌칙 중 ‘5백만원 이하’(원 단위). -/
abbrev amount30 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제31조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare31 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제32조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem32p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제32조제1항. 과태료 중 ‘100만원 이하’(원 단위). -/
abbrev amount32p1 (won : Nat) : Prop :=
  won ≤ 1000000

/-- 제32조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem32p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제32조제2항. 과태료 중 ‘50만원 이하’(원 단위). -/
abbrev amount32p2 (won : Nat) : Prop :=
  won ≤ 500000

end KoreanLaw.UnderwaterRecreation
