import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 산림재난방지법 -/

namespace KoreanLaw.ForestDisasters

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«산림재난» : LegalTerm .forestDisasters :=
  ⟨"산림재난", "제2조제1호", "“산림재난”이란 자연적 또는 인위적으로 발생하여 국민의 생명ㆍ신체ㆍ재산이나 산림 등에 피해를 줄 수 있는 산불, 산사태, 토석류 및 산림병해충을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«산불» : LegalTerm .forestDisasters :=
  ⟨"산불", "제2조제2호", "“산불”이란 자연적 또는 인위적으로 발생한 불로 산림이 타는 것을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«산사태» : LegalTerm .forestDisasters :=
  ⟨"산사태", "제2조제3호", "“산사태”란 「사방사업법」 제2조제5호에 따른 산사태를 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«토석류» : LegalTerm .forestDisasters :=
  ⟨"토석류", "제2조제4호", "“토석류”란 「사방사업법」 제2조제6호에 따른 토석류를 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«산림병해충» : LegalTerm .forestDisasters :=
  ⟨"산림병해충", "제2조제5호", "“산림병해충”이란 산림에 있는 식물과 산림이 아닌 지역에 있는 수목(「농어업재해대책법」 제2조제4호에 따른 농작물은 제외한다. 이하 같다)에 해를 끼치는 병과 해충을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«산림재난피해지» : LegalTerm .forestDisasters :=
  ⟨"산림재난피해지", "제2조제6호", "“산림재난피해지”란 산림재난으로 인하여 피해가 발생한 산림 등으로서 대통령령으로 정하는 지역을 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«복구» : LegalTerm .forestDisasters :=
  ⟨"복구", "제2조제7호", "“복구”란 산림재난피해지를 인공구조물 설치와 식물의 파종ㆍ식재 등을 통하여 훼손 이전의 상태로 안정화시키는 활동을 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«산림재난방지» : LegalTerm .forestDisasters :=
  ⟨"산림재난방지", "제2조제8호", "“산림재난방지”란 산림재난으로 발생하거나 예측되는 피해의 예방ㆍ대비ㆍ대응 및 복구를 위한 다음 각 목의 활동을 말한다.\n가. 산불을 예방ㆍ대비ㆍ대응하고 산불로 발생한 피해를 복구하는 모든 활동(이하 “산불방지”라 한다)\n나. 산사태 및 토석류(이하 “산사태등”이라 한다)를 예방ㆍ대비ㆍ대응하고 산사태등으로 발생한 피해를 복구하는 모든 활동(이하 “산사태등방지”라 한다)\n다. 산림병해충이 발생할 우려가 있거나 발생한 지역에 대하여 발생 여부, 발생 정도, 피해 상황 등을 조사하거나 진단하는 모든 활동(이하 “산림병해충 예찰”이라 한다)과 산림병해충이 발생하지 아니하도록 예방하거나 이미 발생한 산림병해충을 약화시키거나 제거하는 모든 활동(이하 “산림병해충 방제”라 한다)"⟩

/-- 제2조제9호. 정의 선언. -/
def «정의».«산사태취약지역» : LegalTerm .forestDisasters :=
  ⟨"산사태취약지역", "제2조제9호", "“산사태취약지역”이란 산사태등으로 인하여 인명 및 재산 피해가 우려되는 지역으로 제22조에 따라 지정 또는 변경하여 고시한 지역을 말한다. 다만, 다음 각 목에 대하여는 적용하지 아니한다.\n가. 「급경사지 재해예방에 관한 법률」 제2조제1호에 따른 급경사지 및 같은 조 제2호에 따른 붕괴위험지역\n나. 「도로법」 제10조에 따른 도로(같은 법 제40조에 따른 접도구역을 포함한다)\n다. 「시설물의 안전 및 유지관리에 관한 특별법」 제2조제1호에 따른 시설물"⟩

/-- 제2조제10호. 정의 선언. -/
def «정의».«산림재난방지기관» : LegalTerm .forestDisasters :=
  ⟨"산림재난방지기관", "제2조제10호", "“산림재난방지기관”이란 산림재난방지에 관한 업무를 수행하는 기관으로서 지방자치단체 및 지방산림청을 말한다."⟩

/-- 제2조제11호. 정의 선언. -/
def «정의».«산림재난방지유관기관» : LegalTerm .forestDisasters :=
  ⟨"산림재난방지유관기관", "제2조제11호", "“산림재난방지유관기관”이란 산림재난방지와 관련되는 중앙행정기관과 그 소속기관 등 대통령령으로 정하는 기관을 말한다."⟩

/-- 제2조제12호. 정의 선언. -/
def «정의».«산림재난 위험도평가» : LegalTerm .forestDisasters :=
  ⟨"산림재난 위험도평가", "제2조제12호", "“산림재난 위험도평가”란 산림재난으로 인한 사회적ㆍ경제적 피해예측과 피해저감 효과를 위하여 기후ㆍ기상 등 자연 정보와 거주ㆍ교통 등 생활적 정보 및 지형ㆍ임상ㆍ토질 등 산지 정보를 활용하여 위험도를 분석ㆍ예측ㆍ평가하는 것을 말한다."⟩

/-- 제2조제13호. 정의 선언. -/
def «정의».«산림재난 위험지도» : LegalTerm .forestDisasters :=
  ⟨"산림재난 위험지도", "제2조제13호", "“산림재난 위험지도”란 산림재난 위험도평가 결과와 공간정보 기술을 활용하여 산림재난 위험등급을 표현한 지도를 말한다."⟩

/-- 제2조제14호. 정의 선언. -/
def «정의».«산림재난정보시스템» : LegalTerm .forestDisasters :=
  ⟨"산림재난정보시스템", "제2조제14호", "“산림재난정보시스템”이란 산림재난 관련 정보와 자료를 수집ㆍ가공ㆍ저장ㆍ검색, 표출, 송수신 및 활용할 수 있도록 체계적으로 구성된 기기ㆍ프로그램 및 데이터베이스 등의 결합체를 말한다."⟩

/-- 제15조제1항. 설치 선언. -/
def «설치».«중앙산불방지대책본부» : Institution .forestDisasters :=
  ⟨"중앙산불방지대책본부", "제15조제1항", .required, "산림청장은 산불조심기간 동안 시행계획의 체계적 추진과 산불방지에 필요한 조치를 신속히 마련하기 위하여 산림청에 중앙산불방지대책본부를 설치ㆍ운영하여야 한다."⟩

/-- 제15조제2항. 설치 선언. -/
def «설치».«지역산불방지대책본부» : Institution .forestDisasters :=
  ⟨"지역산불방지대책본부", "제15조제2항", .required, "산림재난방지기관의 장은 산불조심기간 동안 지역계획 및 지역시행계획의 체계적 추진과 산불방지에 필요한 조치를 신속히 마련하기 위하여 그 관할 지역에 지역산불방지대책본부를 설치ㆍ운영하여야 한다."⟩

/-- 제15조제4항. 설치 선언. -/
def «설치».«산불방지협의회» : Institution .forestDisasters :=
  ⟨"산불방지협의회", "제15조제4항", .optional, "중앙산불방지대책본부의 장과 지역산불방지대책본부의 장은 농림축산식품부령으로 정하는 바에 따라 산림재난방지유관기관 소속 공무원으로 구성된 산불방지협의회를 구성ㆍ운영할 수 있다."⟩

/-- 제19조제1항. 설치 선언. -/
def «설치».«산사태예방지원본부» : Institution .forestDisasters :=
  ⟨"산사태예방지원본부", "제19조제1항", .required, "산림청장은 「재난 및 안전관리 기본법」 제14조에 따른 중앙재난안전대책본부에서 정하는 여름철 재해대책기간 동안 시행계획의 체계적 추진과 산사태등 발생 위험 정보의 수집ㆍ전파, 신속한 대응 및 상황관리 등을 위하여 산림청장 소속으로 산사태예방지원본부를 설치ㆍ운영하여야 한다."⟩

/-- 제23조. 설치 선언. -/
def «설치».«산사태취약지역 지정위원회» : Institution .forestDisasters :=
  ⟨"산사태취약지역 지정위원회", "제23조", .required, "산림재난방지기관의 장은 제22조에 따른 산사태취약지역의 지정 또는 변경을 심의하기 위하여 산림재난방지기관의 장 소속으로 산사태취약지역 지정위원회를 구성ㆍ운영하여야 한다. 이 경우 지방산림청장 소속은 대통령령으로 정하고, 특별자치시장ㆍ특별자치도지사ㆍ시장ㆍ군수ㆍ구청장 소속은 해당 지방자치단체의 조례로 정한다."⟩

/-- 제27조제1항. 설치 선언. -/
def «설치».«중앙산림병해충예찰ㆍ방제대책본부» : Institution .forestDisasters :=
  ⟨"중앙산림병해충예찰ㆍ방제대책본부", "제27조제1항", .required, "산림청장은 산림병해충 예찰ㆍ방제에 필요한 지원을 하기 위하여 산림청에 중앙산림병해충예찰ㆍ방제대책본부를 설치ㆍ운영하여야 한다."⟩

/-- 제27조제2항. 설치 선언. -/
def «설치».«지역산림병해충예찰ㆍ방제대책본부» : Institution .forestDisasters :=
  ⟨"지역산림병해충예찰ㆍ방제대책본부", "제27조제2항", .required, "산림재난방지기관의 장은 산림병해충 예찰ㆍ방제를 효율적으로 추진하기 위하여 그 관할 지역에 지역산림병해충예찰ㆍ방제대책본부를 설치ㆍ운영하여야 한다."⟩

/-- 제58조제1항. 설치 선언. -/
def «설치».«한국산림재난안전기술공단» : Institution .forestDisasters :=
  ⟨"한국산림재난안전기술공단", "제58조제1항", .optional, "산림청장은 산림재난방지를 위한 연구ㆍ조사, 교육ㆍ훈련 및 기술ㆍ정보의 국제교류 등의 업무를 수행하게 하기 위하여 한국산림재난안전기술공단(이하 “공단”이라 한다)을 설립할 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제64조제2항. 공단의 예산 승인 신청 시 회계연도 개시 전 산림청장에게 예산안 제출. -/
abbrev budget (approvalSought submittedToForestChief : Prop) (daysBeforeYear : Nat) : Prop :=
  approvalSought → submittedToForestChief ∧ daysBeforeYear ≥ 20

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제7조제1항. 산림재난방지 기본계획 등 중 ‘5년마다’. -/
abbrev cycle7p1 (years : Nat) : Prop :=
  years = 5

/-- 제7조제4항. 산림재난방지 기본계획 등 중 ‘5년마다’. -/
abbrev cycle7p4 (years : Nat) : Prop :=
  years = 5

/-- 제7조제7항. 산림재난방지 기본계획 등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation7p7 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제8조제1항. 산림재난방지 시행계획 등 중 ‘매년’의 주기. -/
abbrev annual8p1 (years : Nat) : Prop :=
  years = 1

/-- 제8조제2항. 산림재난방지 시행계획 등 중 ‘매년’의 주기. -/
abbrev annual8p2 (years : Nat) : Prop :=
  years = 1

/-- 제8조제4항. 산림재난방지 시행계획 등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation8p4 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제11조제2항. 산림재난정보시스템 구축ㆍ운영 및 산림재난정보 공동활용 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation11p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제16조제6항. 산불 예방 등 중 ‘30일 이상’. -/
abbrev bound16p6 (days : Nat) : Prop :=
  days ≥ 30

/-- 제17조제1항. 산불 발생 위험지역에 대한 실태조사 중 ‘매년’의 주기. -/
abbrev annual17p1 (years : Nat) : Prop :=
  years = 1

/-- 제17조제2항. 산불 발생 위험지역에 대한 실태조사 중 각 호의 결합(어느 하나). -/
abbrev anyItem17p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제21조제1항. 산사태등 발생 우려지역 조사 중 ‘5년마다’. -/
abbrev cycle21p1 (years : Nat) : Prop :=
  years = 5

/-- 제21조제3항. 산사태등 발생 우려지역 조사 중 각 호의 결합(어느 하나). -/
abbrev anyItem21p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제22조제4항. 산사태취약지역 지정 및 해제 등 중 ‘20일 이내’. -/
abbrev bound22p4 (days : Nat) : Prop :=
  days ≤ 20

/-- 제22조제5항. 산사태취약지역 지정 및 해제 등 중 ‘30일 이상’. -/
abbrev bound22p5 (days : Nat) : Prop :=
  days ≥ 30

/-- 제22조제11항. 산사태취약지역 지정 및 해제 등 중 ‘2회 이상’. -/
abbrev bound22p11 (times : Nat) : Prop :=
  times ≥ 2

/-- 제25조제2항. 산사태취약지역 및 대피소 관리 등 중 ‘2회 이상’. -/
abbrev bound25p2 (times : Nat) : Prop :=
  times ≥ 2

/-- 제29조제1항. 산림병해충 발생 위험지역 실태조사 중 ‘매년’의 주기. -/
abbrev annual29p1 (years : Nat) : Prop :=
  years = 1

/-- 제33조. 대피명령 및 강제대피조치 요청 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation33 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제39조제3항. 산사태 위기경보의 발령 등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation39p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제40조제1항. 산사태등 긴급점검 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation40p1 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제43조제2항. 산림병해충 방제명령 중 ‘10일 이상’. -/
abbrev bound43p2 (days : Nat) : Prop :=
  days ≥ 10

/-- 제45조제2항. 방제사업 설계ㆍ감리 중 각 호의 결합(어느 하나). -/
abbrev anyItem45p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제51조제3항. 산사태등 피해 복구 중 ‘30일 이상’. -/
abbrev bound51p3 (days : Nat) : Prop :=
  days ≥ 30

/-- 제54조제2항. 산악기상관측망 구축ㆍ운영 중 ‘5년마다’. -/
abbrev cycle54p2 (years : Nat) : Prop :=
  years = 5

/-- 제59조제1항. 정관 중 각 호의 결합(모두). -/
abbrev allItems59p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10 ∧ item11

/-- 제64조제3항. 예산과 결산 중 ‘3개월 이내’. -/
abbrev bound64p3 (months : Nat) : Prop :=
  months ≤ 3

/-- 제76조제1항. 벌칙 중 ‘5년 이상 15년 이하’. -/
abbrev bound76p1 (years : Nat) : Prop :=
  years ≥ 5 ∧ years ≤ 15

/-- 제76조제2항. 벌칙 중 ‘2년 이상 10년 이하’. -/
abbrev bound76p2 (years : Nat) : Prop :=
  years ≥ 2 ∧ years ≤ 10

/-- 제76조제3항. 벌칙 중 ‘3년 이상 10년 이하’. -/
abbrev bound76p3 (years : Nat) : Prop :=
  years ≥ 3 ∧ years ≤ 10

/-- 제76조제4항. 벌칙 중 ‘5년 이하’. -/
abbrev bound76p4 (years : Nat) : Prop :=
  years ≤ 5

/-- 제76조제4항. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount76p4 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제77조제1항. 벌칙 중 ‘5년 이하’. -/
abbrev bound77p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제77조제1항. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount77p1 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제77조제2항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem77p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제77조제2항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount77p2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제78조제1항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount78p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제78조제2항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem78p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제78조제2항. 벌칙 중 ‘500만원 이하’(원 단위). -/
abbrev amount78p2 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제79조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount79p1 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제79조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem79p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제79조제2항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount79p2 (won : Nat) : Prop :=
  won ≤ 3000000

/-- 제79조제3항. 과태료 중 ‘200만원 이하’(원 단위). -/
abbrev amount79p3 (won : Nat) : Prop :=
  won ≤ 2000000

/-- 제79조제4항. 과태료 중 ‘100만원 이하’(원 단위). -/
abbrev amount79p4 (won : Nat) : Prop :=
  won ≤ 1000000

/-- 제79조제5항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem79p5 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제79조제5항. 과태료 중 ‘70만원 이하’(원 단위). -/
abbrev amount79p5 (won : Nat) : Prop :=
  won ≤ 700000

end KoreanLaw.ForestDisasters
