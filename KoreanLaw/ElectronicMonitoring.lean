import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 전자장치 부착 등에 관한 법률 -/

namespace KoreanLaw.ElectronicMonitoring

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«특정범죄» : LegalTerm .electronicMonitoring :=
  ⟨"특정범죄", "제2조제1호", "“특정범죄”란 성폭력범죄, 미성년자 대상 유괴범죄, 살인범죄, 강도범죄 및 스토킹범죄를 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«성폭력범죄» : LegalTerm .electronicMonitoring :=
  ⟨"성폭력범죄", "제2조제2호", "“성폭력범죄”란 다음 각 목의 범죄를 말한다.\n가. 「형법」 제2편제32장 강간과 추행의 죄 중 제297조(강간)ㆍ제297조의2(유사강간)ㆍ제298조(강제추행)ㆍ제299조(준강간, 준강제추행)ㆍ제300조(미수범)ㆍ제301조(강간등 상해ㆍ치상)ㆍ제301조의2(강간등 살인ㆍ치사)ㆍ제302조(미성년자등에 대한 간음)ㆍ제303조(업무상위력등에 의한 간음)ㆍ제305조(미성년자에 대한 간음, 추행)ㆍ제305조의2(상습범), 제2편제38장 절도와 강도의 죄 중 제339조(강도강간)ㆍ제340조(해상강도)제3항(사람을 강간한 죄만을 말한다) 및 제342조(미수범)의 죄(제339조 및 제340조제3항 중 사람을 강간한 죄의 미수범만을 말한다)\n나. 「성폭력범죄의 처벌 등에 관한 특례법」 제3조(특수강도강간 등)부터 제10조(업무상 위력 등에 의한 추행)까지의 죄 및 제15조(미수범)의 죄(제3조부터 제9조까지의 미수범만을 말한다)\n다. 「아동ㆍ청소년의 성보호에 관한 법률」 제7조(아동ㆍ청소년에 대한 강간ㆍ강제추행 등)ㆍ제8조(장애인인 아동ㆍ청소년에 대한 간음 등)ㆍ제9조(강간 등 상해ㆍ치상) 및 제10조(강간 등 살인ㆍ치사)의 죄\n라. 가목부터 다목까지의 죄로서 다른 법률에 따라 가중 처벌되는 죄"⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«미성년자 대상 유괴범죄» : LegalTerm .electronicMonitoring :=
  ⟨"미성년자 대상 유괴범죄", "제2조제3호", "“미성년자 대상 유괴범죄”란 다음 각 목의 범죄를 말한다.\n가. 미성년자에 대한 「형법」 제287조부터 제292조까지, 제294조, 제296조, 제324조의2 및 제336조의 죄\n나. 미성년자에 대한 「특정범죄가중처벌 등에 관한 법률」 제5조의2(약취ㆍ유인죄의 가중처벌)의 죄\n다. 가목과 나목의 죄로서 다른 법률에 따라 가중 처벌되는 죄"⟩

/-- 제2조제3호의2. 정의 선언. -/
def «정의».«살인범죄» : LegalTerm .electronicMonitoring :=
  ⟨"살인범죄", "제2조제3호의2", "“살인범죄”란 다음 각 목의 범죄를 말한다.\n가. 「형법」 제2편제1장 내란의 죄 중 제88조(내란목적의 살인)ㆍ제89조(미수범)의 죄(제88조의 미수범만을 말한다), 제2편제24장 살인의 죄 중 제250조(살인, 존속살해)ㆍ제251조(영아살해)ㆍ제252조(촉탁, 승낙에 의한 살인등)ㆍ제253조(위계등에 의한 촉탁살인등)ㆍ제254조(미수범)ㆍ제255조(예비, 음모), 제2편제32장 강간과 추행의 죄 중 제301조의2(강간등 살인ㆍ치사) 전단, 제2편제37장 권리행사를 방해하는 죄 중 제324조의4(인질살해ㆍ치사) 전단ㆍ제324조의5(미수범)의 죄(제324조의4 전단의 미수범만을 말한다), 제2편제38장 절도와 강도의 죄 중 제338조(강도살인ㆍ치사) 전단ㆍ제340조(해상강도)제3항(사람을 살해한 죄만을 말한다) 및 제342조(미수범)의 죄(제338조 전단 및 제340조제3항 중 사람을 살해한 죄의 미수범만을 말한다)\n나. 「성폭력범죄의 처벌 등에 관한 특례법」 제9조(강간 등 살인ㆍ치사)제1항의 죄 및 제15조(미수범)의 죄(제9조제1항의 미수범만을 말한다)\n다. 「아동ㆍ청소년의 성보호에 관한 법률」 제10조(강간 등 살인ㆍ치사)제1항의 죄\n라. 「특정범죄 가중처벌 등에 관한 법률」 제5조의2(약취ㆍ유인죄의 가중처벌)제2항제2호의 죄 및 같은 조 제6항의 죄(같은 조 제2항제2호의 미수범만을 말한다)\n마. 가목부터 라목까지의 죄로서 다른 법률에 따라 가중처벌되는 죄"⟩

/-- 제2조제3호의3. 정의 선언. -/
def «정의».«강도범죄» : LegalTerm .electronicMonitoring :=
  ⟨"강도범죄", "제2조제3호의3", "“강도범죄”란 다음 각 목의 범죄를 말한다.\n가. 「형법」 제2편제38장 절도와 강도의 죄 중 제333조(강도)ㆍ제334조(특수강도)ㆍ제335조(준강도)ㆍ제336조(인질강도)ㆍ제337조(강도상해, 치상)ㆍ제338조(강도살인ㆍ치사)ㆍ제339조(강도강간)ㆍ제340조(해상강도)ㆍ제341조(상습범)ㆍ제342조(미수범)의 죄(제333조부터 제341조까지의 미수범만을 말한다) 및 제343조(예비, 음모)의 죄\n나. 「성폭력범죄의 처벌 등에 관한 특례법」 제3조(특수강도강간 등)제2항 및 제15조(미수범)의 죄(제3조제2항의 미수범만을 말한다)\n다. 가목과 나목의 죄로서 다른 법률에 따라 가중처벌되는 죄"⟩

/-- 제2조제3호의4. 정의 선언. -/
def «정의».«스토킹범죄» : LegalTerm .electronicMonitoring :=
  ⟨"스토킹범죄", "제2조제3호의4", "“스토킹범죄”란 「스토킹범죄의 처벌 등에 관한 법률」 제18조제1항 및 제2항의 죄를 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«위치추적 전자장치» : LegalTerm .electronicMonitoring :=
  ⟨"위치추적 전자장치", "제2조제4호", "“위치추적 전자장치(이하 \"전자장치\"라 한다)”란 전자파를 발신하고 추적하는 원리를 이용하여 위치를 확인하거나 이동경로를 탐지하는 일련의 기계적 설비로서 대통령령으로 정하는 것을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제21조의4제1항. 제21조의3 보호관찰명령 시 부과한 제9조의2제1항제4호 준수사항 시간 상한. -/
abbrev orderHours (probation fourthCondition : Prop) (hours : Nat) : Prop :=
  probation ∧ fourthCondition → hours ≤ 300

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조. 적용 범위 중 ‘19세 미만’. -/
abbrev bound4 (age : Nat) : Prop :=
  age < 19

/-- 제5조제1항. 전자장치 부착명령의 청구 중 각 호의 결합(어느 하나). -/
abbrev anyItem5p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제5조제1항제1호. 전자장치 부착명령의 청구 중 ‘10년 이내’. -/
abbrev bound5p1i1 (years : Nat) : Prop :=
  years ≤ 10

/-- 제5조제1항제3호. 전자장치 부착명령의 청구 중 ‘2회 이상’. -/
abbrev bound5p1i3 (times : Nat) : Prop :=
  times ≥ 2

/-- 제5조제4항. 전자장치 부착명령의 청구 중 각 호의 결합(어느 하나). -/
abbrev anyItem5p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제5조제4항제1호. 전자장치 부착명령의 청구 중 ‘10년 이내’. -/
abbrev bound5p4i1 (years : Nat) : Prop :=
  years ≤ 10

/-- 제5조제4항제3호. 전자장치 부착명령의 청구 중 ‘2회 이상’. -/
abbrev bound5p4i3 (times : Nat) : Prop :=
  times ≥ 2

/-- 제5조제5항. 전자장치 부착명령의 청구 중 각 호의 결합(어느 하나). -/
abbrev anyItem5p5 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제5조제5항제1호. 전자장치 부착명령의 청구 중 ‘10년 이내’. -/
abbrev bound5p5i1 (years : Nat) : Prop :=
  years ≤ 10

/-- 제5조제5항제3호. 전자장치 부착명령의 청구 중 ‘2회 이상’. -/
abbrev bound5p5i3 (times : Nat) : Prop :=
  times ≥ 2

/-- 제9조제1항. 부착명령의 판결 등 중 ‘19세 미만’. -/
abbrev bound9p1 (age : Nat) : Prop :=
  age < 19

/-- 제9조제1항제1호. 부착명령의 판결 등 중 ‘10년 이상 30년 이하’. -/
abbrev bound9p1i1 (years : Nat) : Prop :=
  years ≥ 10 ∧ years ≤ 30

/-- 제9조제1항제2호. 부착명령의 판결 등 중 ‘3년 이상’. -/
abbrev bound9p1i2 (years : Nat) : Prop :=
  years ≥ 3

/-- 제9조제1항제2호. 부착명령의 판결 등 중 ‘3년 이상 20년 이하’. -/
abbrev bound9p1i2n2 (years : Nat) : Prop :=
  years ≥ 3 ∧ years ≤ 20

/-- 제9조제1항제3호. 부착명령의 판결 등 중 ‘3년 미만’. -/
abbrev bound9p1i3 (years : Nat) : Prop :=
  years < 3

/-- 제9조제1항제3호. 부착명령의 판결 등 중 ‘1년 이상 10년 이하’. -/
abbrev bound9p1i3n2 (years : Nat) : Prop :=
  years ≥ 1 ∧ years ≤ 10

/-- 제9조제4항. 부착명령의 판결 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem9p4 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제9조의2제3항. 준수사항 중 ‘19세 미만’. -/
abbrev bound9s2p3 (age : Nat) : Prop :=
  age < 19

/-- 제10조제1항. 부착명령 판결 등에 따른 조치 중 ‘3일 이내’. -/
abbrev bound10p1 (days : Nat) : Prop :=
  days ≤ 3

/-- 제13조제6항. 부착명령의 집행 중 각 호의 결합(어느 하나). -/
abbrev anyItem13p6 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제13조제7항. 부착명령의 집행 중 각 호의 결합(어느 하나). -/
abbrev anyItem13p7 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제14조제2항. 피부착자의 의무 중 ‘10일 이내’. -/
abbrev bound14p2 (days : Nat) : Prop :=
  days ≤ 10

/-- 제14조제3항. 피부착자의 의무 중 ‘7일 이상’. -/
abbrev bound14p3 (days : Nat) : Prop :=
  days ≥ 7

/-- 제14조의2제1항. 부착기간의 연장 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem14s2p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제16조제6항. 수신자료의 보존ㆍ사용ㆍ폐기 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem16p6 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제20조. 부착명령 집행의 종료 중 각 호의 결합(어느 하나). -/
abbrev anyItem20 (item1 item2 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item4

/-- 제21조의2. 보호관찰명령의 청구 중 각 호의 결합(어느 하나). -/
abbrev anyItem21s2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제21조의3제1항. 보호관찰명령의 판결 중 ‘2년 이상 5년 이하’. -/
abbrev bound21s3p1 (years : Nat) : Prop :=
  years ≥ 2 ∧ years ≤ 5

/-- 제21조의4제2항. 준수사항 중 ‘19세 미만’. -/
abbrev bound21s4p2 (age : Nat) : Prop :=
  age < 19

/-- 제21조의6제1항. 보호관찰대상자의 의무 중 ‘10일 이내’. -/
abbrev bound21s6p1 (days : Nat) : Prop :=
  days ≤ 10

/-- 제21조의6제2항. 보호관찰대상자의 의무 중 ‘7일 이상’. -/
abbrev bound21s6p2 (days : Nat) : Prop :=
  days ≥ 7

/-- 제24조제2항. 전자장치의 부착 중 각 호의 결합(어느 하나). -/
abbrev anyItem24p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제25조. 부착집행의 종료 중 각 호의 결합(어느 하나). -/
abbrev anyItem25 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제30조. 부착명령 집행의 종료 중 각 호의 결합(어느 하나). -/
abbrev anyItem30 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제31조의5. 전자장치 부착의 종료 중 각 호의 결합(어느 하나). -/
abbrev anyItem31s5 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제31조의6제4항. 전자장치 부착의 집행 중 각 호의 결합(어느 하나). -/
abbrev anyItem31s6p4 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제31조의7. 전자장치 부착의 종료 중 각 호의 결합(어느 하나). -/
abbrev anyItem31s7 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제31조의8제4항. 스토킹행위자 수신자료의 보존ㆍ사용ㆍ폐기 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem31s8p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제32조제2항. 전자장치 부착기간의 계산 중 각 호의 결합(어느 하나). -/
abbrev anyItem32p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제36조제1항. 벌칙 중 ‘1년 이상’. -/
abbrev bound36p1 (years : Nat) : Prop :=
  years ≥ 1

/-- 제36조제2항. 벌칙 중 ‘2년 이상’. -/
abbrev bound36p2 (years : Nat) : Prop :=
  years ≥ 2

/-- 제36조제3항. 벌칙 중 ‘1년 이상’. -/
abbrev bound36p3 (years : Nat) : Prop :=
  years ≥ 1

/-- 제36조제4항. 벌칙 중 ‘3년 이하’. -/
abbrev bound36p4 (years : Nat) : Prop :=
  years ≤ 3

/-- 제36조제4항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount36p4 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제37조제1항. 벌칙 중 ‘10년 이하’. -/
abbrev bound37p1 (years : Nat) : Prop :=
  years ≤ 10

/-- 제37조제2항. 벌칙 중 ‘10년 이하’. -/
abbrev bound37p2 (years : Nat) : Prop :=
  years ≤ 10

/-- 제37조제2항. 벌칙 중 ‘10년 이하’. -/
abbrev bound37p2n2 (years : Nat) : Prop :=
  years ≤ 10

/-- 제38조제1항. 벌칙 중 ‘7년 이하’. -/
abbrev bound38p1 (years : Nat) : Prop :=
  years ≤ 7

/-- 제38조제1항. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount38p1 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제39조제1항. 벌칙 중 ‘3년 이하’. -/
abbrev bound39p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제39조제1항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount39p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제39조제2항. 벌칙 중 ‘1년 이하’. -/
abbrev bound39p2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제39조제2항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount39p2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제39조제3항. 벌칙 중 ‘1년 이하’. -/
abbrev bound39p3 (years : Nat) : Prop :=
  years ≤ 1

/-- 제39조제3항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount39p3 (won : Nat) : Prop :=
  won ≤ 10000000

end KoreanLaw.ElectronicMonitoring
