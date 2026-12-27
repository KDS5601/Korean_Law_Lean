import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 성폭력범죄의 처벌 등에 관한 특례법 -/

namespace KoreanLaw.SexualViolence

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1항. 정의 선언. -/
def «정의».«성폭력범죄» : LegalTerm .sexualViolence :=
  ⟨"성폭력범죄", "제2조제1항", "이 법에서 \"성폭력범죄\"란 다음 각 호의 어느 하나에 해당하는 죄를 말한다.\n1. 「형법」 제2편제22장 성풍속에 관한 죄 중 제242조(음행매개), 제243조(음화반포등), 제244조(음화제조등) 및 제245조(공연음란)의 죄\n2. 「형법」 제2편제31장 약취(略取), 유인(誘引) 및 인신매매의 죄 중 추행, 간음 또는 성매매와 성적 착취를 목적으로 범한 제288조 또는 추행, 간음 또는 성매매와 성적 착취를 목적으로 범한 제289조, 제290조(추행, 간음 또는 성매매와 성적 착취를 목적으로 제288조 또는 추행, 간음 또는 성매매와 성적 착취를 목적으로 제289조의 죄를 범하여 약취, 유인, 매매된 사람을 상해하거나 상해에 이르게 한 경우에 한정한다), 제291조(추행, 간음 또는 성매매와 성적 착취를 목적으로 제288조 또는 추행, 간음 또는 성매매와 성적 착취를 목적으로 제289조의 죄를 범하여 약취, 유인, 매매된 사람을 살해하거나 사망에 이르게 한 경우에 한정한다), 제292조[추행, 간음 또는 성매매와 성적 착취를 목적으로 한 제288조 또는 추행, 간음 또는 성매매와 성적 착취를 목적으로 한 제289조의 죄로 약취, 유인, 매매된 사람을 수수(授受) 또는 은닉한 죄, 추행, 간음 또는 성매매와 성적 착취를 목적으로 한 제288조 또는 추행, 간음 또는 성매매와 성적 착취를 목적으로 한 제289조의 죄를 범할 목적으로 사람을 모집, 운송, 전달한 경우에 한정한다] 및 제294조(추행, 간음 또는 성매매와 성적 착취를 목적으로 범한 제288조의 미수범 또는 추행, 간음 또는 성매매와 성적 착취를 목적으로 범한 제289조의 미수범, 추행, 간음 또는 성매매와 성적 착취를 목적으로 제288조 또는 추행, 간음 또는 성매매와 성적 착취를 목적으로 제289조의 죄를 범하여 발생한 제290조제1항의 미수범 또는 추행, 간음 또는 성매매와 성적 착취를 목적으로 제288조 또는 추행, 간음 또는 성매매와 성적 착취를 목적으로 제289조의 죄를 범하여 발생한 제291조제1항의 미수범 및 제292조제1항의 미수범 중 추행, 간음 또는 성매매와 성적 착취를 목적으로 약취, 유인, 매매된 사람을 수수, 은닉한 죄의 미수범으로 한정한다)의 죄\n3. 「형법」 제2편제32장 강간과 추행의 죄 중 제297조(강간), 제297조의2(유사강간), 제298조(강제추행), 제299조(준강간, 준강제추행), 제300조(미수범), 제301조(강간등 상해ㆍ치상), 제301조의2(강간등 살인ㆍ치사), 제302조(미성년자등에 대한 간음), 제303조(업무상위력등에 의한 간음) 및 제305조(미성년자에 대한 간음, 추행)의 죄\n4. 「형법」 제339조(강도강간)의 죄 및 제342조(제339조의 미수범으로 한정한다)의 죄\n5. 이 법 제3조(특수강도강간 등)부터 제14조(카메라 등을 이용한 촬영)까지, 제14조의2(허위영상물 등의 반포등), 제14조의3(촬영물과 편집물 등을 이용한 협박ㆍ강요) 및 제15조(미수범)의 죄"⟩

-- 법정 용어와 설치기관 선언 끝

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제2조제1항. 정의 중 각 호의 결합(어느 하나). -/
abbrev anyItem2p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제3조제1항. 특수강도강간 등 중 ‘7년 이상’. -/
abbrev bound3p1 (years : Nat) : Prop :=
  years ≥ 7

/-- 제3조제2항. 특수강도강간 등 중 ‘10년 이상’. -/
abbrev bound3p2 (years : Nat) : Prop :=
  years ≥ 10

/-- 제4조제1항. 특수강간 등 중 ‘2명 이상’. -/
abbrev bound4p1 (people : Nat) : Prop :=
  people ≥ 2

/-- 제4조제1항. 특수강간 등 중 ‘7년 이상’. -/
abbrev bound4p1n2 (years : Nat) : Prop :=
  years ≥ 7

/-- 제4조제2항. 특수강간 등 중 ‘5년 이상’. -/
abbrev bound4p2 (years : Nat) : Prop :=
  years ≥ 5

/-- 제5조제1항. 친족관계에 의한 강간 등 중 ‘7년 이상’. -/
abbrev bound5p1 (years : Nat) : Prop :=
  years ≥ 7

/-- 제5조제2항. 친족관계에 의한 강간 등 중 ‘5년 이상’. -/
abbrev bound5p2 (years : Nat) : Prop :=
  years ≥ 5

/-- 제6조제1항. 장애인에 대한 강간ㆍ강제추행 등 중 ‘7년 이상’. -/
abbrev bound6p1 (years : Nat) : Prop :=
  years ≥ 7

/-- 제6조제2항. 장애인에 대한 강간ㆍ강제추행 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem6p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제6조제2항. 장애인에 대한 강간ㆍ강제추행 등 중 ‘5년 이상’. -/
abbrev bound6p2 (years : Nat) : Prop :=
  years ≥ 5

/-- 제6조제3항. 장애인에 대한 강간ㆍ강제추행 등 중 ‘3년 이상’. -/
abbrev bound6p3 (years : Nat) : Prop :=
  years ≥ 3

/-- 제6조제3항. 장애인에 대한 강간ㆍ강제추행 등 중 ‘3천만원 이상’(원 단위). -/
abbrev amount6p3 (won : Nat) : Prop :=
  won ≥ 30000000

/-- 제6조제3항. 장애인에 대한 강간ㆍ강제추행 등 중 ‘5천만원 이하’(원 단위). -/
abbrev amount6p3n2 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제6조제5항. 장애인에 대한 강간ㆍ강제추행 등 중 ‘5년 이상’. -/
abbrev bound6p5 (years : Nat) : Prop :=
  years ≥ 5

/-- 제6조제6항. 장애인에 대한 강간ㆍ강제추행 등 중 ‘1년 이상’. -/
abbrev bound6p6 (years : Nat) : Prop :=
  years ≥ 1

/-- 제6조제6항. 장애인에 대한 강간ㆍ강제추행 등 중 ‘1천만원 이상’(원 단위). -/
abbrev amount6p6 (won : Nat) : Prop :=
  won ≥ 10000000

/-- 제6조제6항. 장애인에 대한 강간ㆍ강제추행 등 중 ‘3천만원 이하’(원 단위). -/
abbrev amount6p6n2 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제7조제1항. 13세 미만의 미성년자에 대한 강간, 강제추행 등 중 ‘13세 미만’. -/
abbrev bound7p1 (age : Nat) : Prop :=
  age < 13

/-- 제7조제1항. 13세 미만의 미성년자에 대한 강간, 강제추행 등 중 ‘10년 이상’. -/
abbrev bound7p1n2 (years : Nat) : Prop :=
  years ≥ 10

/-- 제7조제2항. 13세 미만의 미성년자에 대한 강간, 강제추행 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem7p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제7조제2항. 13세 미만의 미성년자에 대한 강간, 강제추행 등 중 ‘13세 미만’. -/
abbrev bound7p2 (age : Nat) : Prop :=
  age < 13

/-- 제7조제2항. 13세 미만의 미성년자에 대한 강간, 강제추행 등 중 ‘7년 이상’. -/
abbrev bound7p2n2 (years : Nat) : Prop :=
  years ≥ 7

/-- 제7조제3항. 13세 미만의 미성년자에 대한 강간, 강제추행 등 중 ‘13세 미만’. -/
abbrev bound7p3 (age : Nat) : Prop :=
  age < 13

/-- 제7조제3항. 13세 미만의 미성년자에 대한 강간, 강제추행 등 중 ‘5년 이상’. -/
abbrev bound7p3n2 (years : Nat) : Prop :=
  years ≥ 5

/-- 제7조제4항. 13세 미만의 미성년자에 대한 강간, 강제추행 등 중 ‘13세 미만’. -/
abbrev bound7p4 (age : Nat) : Prop :=
  age < 13

/-- 제7조제5항. 13세 미만의 미성년자에 대한 강간, 강제추행 등 중 ‘13세 미만’. -/
abbrev bound7p5 (age : Nat) : Prop :=
  age < 13

/-- 제8조제1항. 강간 등 상해ㆍ치상 중 ‘10년 이상’. -/
abbrev bound8p1 (years : Nat) : Prop :=
  years ≥ 10

/-- 제8조제2항. 강간 등 상해ㆍ치상 중 ‘7년 이상’. -/
abbrev bound8p2 (years : Nat) : Prop :=
  years ≥ 7

/-- 제9조제2항. 강간 등 살인ㆍ치사 중 ‘10년 이상’. -/
abbrev bound9p2 (years : Nat) : Prop :=
  years ≥ 10

/-- 제9조제3항. 강간 등 살인ㆍ치사 중 ‘10년 이상’. -/
abbrev bound9p3 (years : Nat) : Prop :=
  years ≥ 10

/-- 제10조제1항. 업무상 위력 등에 의한 추행 중 ‘3년 이하’. -/
abbrev bound10p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제10조제2항. 업무상 위력 등에 의한 추행 중 ‘5년 이하’. -/
abbrev bound10p2 (years : Nat) : Prop :=
  years ≤ 5

/-- 제10조제2항. 업무상 위력 등에 의한 추행 중 ‘2천만원 이하’(원 단위). -/
abbrev amount10p2 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제11조. 공중 밀집 장소에서의 추행 중 ‘3년 이하’. -/
abbrev bound11 (years : Nat) : Prop :=
  years ≤ 3

/-- 제11조. 공중 밀집 장소에서의 추행 중 ‘3천만원 이하’(원 단위). -/
abbrev amount11 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제12조. 성적 목적을 위한 다중이용장소 침입행위 중 ‘1년 이하’. -/
abbrev bound12 (years : Nat) : Prop :=
  years ≤ 1

/-- 제12조. 성적 목적을 위한 다중이용장소 침입행위 중 ‘1천만원 이하’(원 단위). -/
abbrev amount12 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제13조. 통신매체를 이용한 음란행위 중 ‘2년 이하’. -/
abbrev bound13 (years : Nat) : Prop :=
  years ≤ 2

/-- 제13조. 통신매체를 이용한 음란행위 중 ‘2천만원 이하’(원 단위). -/
abbrev amount13 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제14조제1항. 카메라 등을 이용한 촬영 중 ‘7년 이하’. -/
abbrev bound14p1 (years : Nat) : Prop :=
  years ≤ 7

/-- 제14조제1항. 카메라 등을 이용한 촬영 중 ‘5천만원 이하’(원 단위). -/
abbrev amount14p1 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제14조제2항. 카메라 등을 이용한 촬영 중 ‘7년 이하’. -/
abbrev bound14p2 (years : Nat) : Prop :=
  years ≤ 7

/-- 제14조제2항. 카메라 등을 이용한 촬영 중 ‘5천만원 이하’(원 단위). -/
abbrev amount14p2 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제14조제3항. 카메라 등을 이용한 촬영 중 ‘3년 이상’. -/
abbrev bound14p3 (years : Nat) : Prop :=
  years ≥ 3

/-- 제14조제4항. 카메라 등을 이용한 촬영 중 ‘3년 이하’. -/
abbrev bound14p4 (years : Nat) : Prop :=
  years ≤ 3

/-- 제14조제4항. 카메라 등을 이용한 촬영 중 ‘3천만원 이하’(원 단위). -/
abbrev amount14p4 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제14조의2제1항. 허위영상물 등의 반포등 중 ‘7년 이하’. -/
abbrev bound14s2p1 (years : Nat) : Prop :=
  years ≤ 7

/-- 제14조의2제1항. 허위영상물 등의 반포등 중 ‘5천만원 이하’(원 단위). -/
abbrev amount14s2p1 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제14조의2제2항. 허위영상물 등의 반포등 중 ‘7년 이하’. -/
abbrev bound14s2p2 (years : Nat) : Prop :=
  years ≤ 7

/-- 제14조의2제2항. 허위영상물 등의 반포등 중 ‘5천만원 이하’(원 단위). -/
abbrev amount14s2p2 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제14조의2제3항. 허위영상물 등의 반포등 중 ‘3년 이상’. -/
abbrev bound14s2p3 (years : Nat) : Prop :=
  years ≥ 3

/-- 제14조의2제4항. 허위영상물 등의 반포등 중 ‘3년 이하’. -/
abbrev bound14s2p4 (years : Nat) : Prop :=
  years ≤ 3

/-- 제14조의2제4항. 허위영상물 등의 반포등 중 ‘3천만원 이하’(원 단위). -/
abbrev amount14s2p4 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제14조의3제1항. 촬영물과 편집물 등을 이용한 협박ㆍ강요 중 ‘1년 이상’. -/
abbrev bound14s3p1 (years : Nat) : Prop :=
  years ≥ 1

/-- 제14조의3제2항. 촬영물과 편집물 등을 이용한 협박ㆍ강요 중 ‘3년 이상’. -/
abbrev bound14s3p2 (years : Nat) : Prop :=
  years ≥ 3

/-- 제15조의2. 예비, 음모 중 ‘3년 이하’. -/
abbrev bound15s2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제16조제5항. 형벌과 수강명령 등의 병과 중 ‘6개월 이내’. -/
abbrev bound16p5 (months : Nat) : Prop :=
  months ≤ 6

/-- 제21조제3항. 공소시효에 관한 특례 중 ‘13세 미만’. -/
abbrev bound21p3 (age : Nat) : Prop :=
  age < 13

/-- 제22조의4제2항. 디지털 성범죄에 대한 긴급 신분비공개수사 중 ‘48시간 이내’. -/
abbrev bound22s4p2 (hours : Nat) : Prop :=
  hours ≤ 48

/-- 제22조의5제2항. 디지털 성범죄에 대한 긴급 신분위장수사 중 ‘48시간 이내’. -/
abbrev bound22s5p2 (hours : Nat) : Prop :=
  hours ≤ 48

/-- 제22조의6. 디지털 성범죄에 대한 신분비공개수사 또는 신분위장수사로 수집한 증거 및 자료 등의 사용제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem22s6 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제23조의2제1항. 디지털 성범죄의 피해확대 방지 및 피해자 보호 등을 위한 조치 중 각 호의 결합(어느 하나). -/
abbrev anyItem23s2p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제26조제4항. 성폭력범죄의 피해자에 대한 전담조사제 중 ‘19세 미만’. -/
abbrev bound26p4 (age : Nat) : Prop :=
  age < 19

/-- 제26조제4항. 성폭력범죄의 피해자에 대한 전담조사제 중 ‘19세미만’. -/
abbrev bound26p4n2 (age : Nat) : Prop :=
  age < 19

/-- 제27조제6항. 성폭력범죄 피해자에 대한 변호사 선임의 특례 중 ‘19세미만’. -/
abbrev bound27p6 (age : Nat) : Prop :=
  age < 19

/-- 제29조제3항. 수사 및 재판절차 등에서의 배려 중 ‘19세미만’. -/
abbrev bound29p3 (age : Nat) : Prop :=
  age < 19

/-- 제29조제3항제5호. 수사 및 재판절차 등에서의 배려 중 ‘19세미만’. -/
abbrev bound29p3i5 (age : Nat) : Prop :=
  age < 19

/-- 제30조제1항. 19세미만피해자등 진술 내용 등의 영상녹화 및 보존 등 중 ‘19세미만’. -/
abbrev bound30p1 (age : Nat) : Prop :=
  age < 19

/-- 제30조제2항. 19세미만피해자등 진술 내용 등의 영상녹화 및 보존 등 중 ‘19세미만’. -/
abbrev bound30p2 (age : Nat) : Prop :=
  age < 19

/-- 제30조제3항. 19세미만피해자등 진술 내용 등의 영상녹화 및 보존 등 중 ‘19세미만’. -/
abbrev bound30p3 (age : Nat) : Prop :=
  age < 19

/-- 제30조제7항. 19세미만피해자등 진술 내용 등의 영상녹화 및 보존 등 중 ‘19세미만’. -/
abbrev bound30p7 (age : Nat) : Prop :=
  age < 19

/-- 제30조의2제1항. 영상녹화물의 증거능력 특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem30s2p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제30조의2제1항. 영상녹화물의 증거능력 특례 중 ‘19세미만’. -/
abbrev bound30s2p1 (age : Nat) : Prop :=
  age < 19

/-- 제30조의2제2항. 영상녹화물의 증거능력 특례 중 ‘19세미만’. -/
abbrev bound30s2p2 (age : Nat) : Prop :=
  age < 19

/-- 제33조제4항. 전문가의 의견 조회 중 ‘13세 미만’. -/
abbrev bound33p4 (age : Nat) : Prop :=
  age < 13

/-- 제34조제1항. 신뢰관계에 있는 사람의 동석 중 각 호의 결합(어느 하나). -/
abbrev anyItem34p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제35조의2. 진술조력인의 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem35s2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제35조의3제1항. 진술조력인의 자격취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem35s3p1 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제36조제1항. 진술조력인의 사실관계 확인 또는 수사과정 참여 중 ‘19세미만’. -/
abbrev bound36p1 (age : Nat) : Prop :=
  age < 19

/-- 제37조제1항. 진술조력인의 재판과정 참여 중 ‘19세미만’. -/
abbrev bound37p1 (age : Nat) : Prop :=
  age < 19

/-- 제40조의2제1항. 19세미만피해자등에 대한 증인신문을 위한 공판준비절차 중 ‘19세미만’. -/
abbrev bound40s2p1 (age : Nat) : Prop :=
  age < 19

/-- 제40조의2제1항. 19세미만피해자등에 대한 증인신문을 위한 공판준비절차 중 ‘19세미만’. -/
abbrev bound40s2p1n2 (age : Nat) : Prop :=
  age < 19

/-- 제40조의2제4항. 19세미만피해자등에 대한 증인신문을 위한 공판준비절차 중 ‘19세미만’. -/
abbrev bound40s2p4 (age : Nat) : Prop :=
  age < 19

/-- 제40조의2제6항. 19세미만피해자등에 대한 증인신문을 위한 공판준비절차 중 ‘19세미만’. -/
abbrev bound40s2p6 (age : Nat) : Prop :=
  age < 19

/-- 제40조의3제1항. 19세미만피해자등의 증인신문 장소 등에 대한 특례 중 ‘19세미만’. -/
abbrev bound40s3p1 (age : Nat) : Prop :=
  age < 19

/-- 제40조의3제2항. 19세미만피해자등의 증인신문 장소 등에 대한 특례 중 ‘19세미만’. -/
abbrev bound40s3p2 (age : Nat) : Prop :=
  age < 19

/-- 제40조의3제3항. 19세미만피해자등의 증인신문 장소 등에 대한 특례 중 ‘19세미만’. -/
abbrev bound40s3p3 (age : Nat) : Prop :=
  age < 19

/-- 제41조제1항. 증거보전의 특례 중 ‘19세미만’. -/
abbrev bound41p1 (age : Nat) : Prop :=
  age < 19

/-- 제41조제2항. 증거보전의 특례 중 ‘19세미만’. -/
abbrev bound41p2 (age : Nat) : Prop :=
  age < 19

/-- 제42조제4항. 신상정보 등록대상자 중 ‘14일 이내’. -/
abbrev bound42p4 (days : Nat) : Prop :=
  days ≤ 14

/-- 제43조제1항. 신상정보의 제출 의무 중 ‘30일 이내’. -/
abbrev bound43p1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제43조제3항. 신상정보의 제출 의무 중 ‘20일 이내’. -/
abbrev bound43p3 (days : Nat) : Prop :=
  days ≤ 20

/-- 제43조제4항. 신상정보의 제출 의무 중 ‘매년’의 주기. -/
abbrev annual43p4 (years : Nat) : Prop :=
  years = 1

/-- 제43조의2제1항. 출입국 시 신고의무 등 중 ‘6개월 이상’. -/
abbrev bound43s2p1 (months : Nat) : Prop :=
  months ≥ 6

/-- 제43조의2제2항. 출입국 시 신고의무 등 중 ‘14일 이내’. -/
abbrev bound43s2p2 (days : Nat) : Prop :=
  days ≤ 14

/-- 제43조의2제2항. 출입국 시 신고의무 등 중 ‘6개월 이상’. -/
abbrev bound43s2p2n2 (months : Nat) : Prop :=
  months ≥ 6

/-- 제45조제1항제1호. 등록정보의 관리 중 ‘10년 초과’. -/
abbrev bound45p1i1 (years : Nat) : Prop :=
  years > 10

/-- 제45조제1항제2호. 등록정보의 관리 중 ‘3년 초과 10년 이하’. -/
abbrev bound45p1i2 (years : Nat) : Prop :=
  years > 3 ∧ years ≤ 10

/-- 제45조제1항제3호. 등록정보의 관리 중 ‘3년 이하’. -/
abbrev bound45p1i3 (years : Nat) : Prop :=
  years ≤ 3

/-- 제45조제8항. 등록정보의 관리 중 ‘3개월마다’. -/
abbrev cycle45p8 (months : Nat) : Prop :=
  months = 3

/-- 제45조의2제3항. 신상정보 등록의 면제 중 각 호의 결합(모두). -/
abbrev allItems45s2p3 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5

/-- 제45조의3제1항. 신상정보 등록의 종료 중 각 호의 결합(어느 하나). -/
abbrev anyItem45s3p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제50조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem50p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제50조제1항. 벌칙 중 ‘5년 이하’. -/
abbrev bound50p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제50조제1항. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount50p1 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제50조제2항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem50p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제50조제2항. 벌칙 중 ‘3년 이하’. -/
abbrev bound50p2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제50조제2항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount50p2 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제50조제3항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem50p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제50조제3항. 벌칙 중 ‘1년 이하’. -/
abbrev bound50p3 (years : Nat) : Prop :=
  years ≤ 1

/-- 제50조제3항. 벌칙 중 ‘500만원 이하’(원 단위). -/
abbrev amount50p3 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제50조제5항제1호. 벌칙 중 ‘500만원 이하’(원 단위). -/
abbrev amount50p5i1 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제50조제5항제2호. 벌칙 중 ‘1년 이하’. -/
abbrev bound50p5i2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제50조제5항제2호. 벌칙 중 ‘5백만원 이하’(원 단위). -/
abbrev amount50p5i2 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제51조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare51 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제52조제1항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount52p1 (won : Nat) : Prop :=
  won ≤ 3000000

end KoreanLaw.SexualViolence
