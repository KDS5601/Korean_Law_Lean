import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 하천법 -/

namespace KoreanLaw.Rivers

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«하천» : LegalTerm .rivers :=
  ⟨"하천", "제2조제1호", "“하천”이라 함은 지표면에 내린 빗물 등이 모여 흐르는 물길로서 공공의 이해와 밀접한 관계가 있어 제7조제2항 및 제3항에 따라 국가하천 또는 지방하천으로 지정된 것을 말하며, 하천구역과 하천시설을 포함한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«하천구역» : LegalTerm .rivers :=
  ⟨"하천구역", "제2조제2호", "“하천구역”이라 함은 제10조제1항에 따라 결정된 토지의 구역을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«하천시설» : LegalTerm .rivers :=
  ⟨"하천시설", "제2조제3호", "“하천시설”이라 함은 하천의 기능을 보전하고 효용을 증진하며 홍수피해를 줄이기 위하여 설치하는 다음 각 목의 시설을 말한다. 다만, 하천관리청이 아닌 자가 설치한 시설에 관하여는 하천관리청이 해당 시설을 하천시설로 관리하기 위하여 그 시설을 설치한 자의 동의를 얻은 것에 한정한다.\n가. 제방ㆍ호안(護岸)ㆍ수제(水制) 등 물길의 안정을 위한 시설\n나. 댐ㆍ하구둑(「방조제관리법」에 따라 설치한 방조제를 포함한다)ㆍ홍수조절지ㆍ저류지ㆍ지하하천ㆍ방수로ㆍ배수펌프장(「농어촌정비법」에 따른 농업생산기반시설인 배수장과 「하수도법」에 따른 하수를 배제(排除)하기 위하여 설치한 펌프장은 제외한다)ㆍ수문(水門) 등 하천수위의 조절을 위한 시설\n다. 운하ㆍ안벽(岸壁)ㆍ물양장(物揚場)ㆍ선착장ㆍ갑문 등 선박의 운항과 관련된 시설\n라. 그 밖에 대통령령으로 정하는 시설"⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«하천관리청» : LegalTerm .rivers :=
  ⟨"하천관리청", "제2조제4호", "“하천관리청”이라 함은 하천에 관한 계획의 수립과 하천의 지정ㆍ사용 및 보전 등을 하는 기후에너지환경부장관, 특별시장ㆍ광역시장ㆍ특별자치시장ㆍ도지사ㆍ특별자치도지사(이하 “시ㆍ도지사”라 한다)를 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«하천공사» : LegalTerm .rivers :=
  ⟨"하천공사", "제2조제5호", "“하천공사”라 함은 하천의 기능을 높이거나 자연성을 보전ㆍ회복하기 위하여 하천의 신설ㆍ증설ㆍ개량ㆍ보수 및 복원 등을 하는 공사를 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«유지ㆍ보수» : LegalTerm .rivers :=
  ⟨"유지ㆍ보수", "제2조제6호", "“유지ㆍ보수”라 함은 하천의 기능이 정상적으로 유지될 수 있도록 실시하는 점검ㆍ정비 등의 활동을 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«하천수» : LegalTerm .rivers :=
  ⟨"하천수", "제2조제8호", "“하천수”라 함은 하천의 지표면에 흐르거나 하천 바닥에 스며들어 흐르는 물 또는 하천에 저장되어 있는 물을 말한다."⟩

/-- 제53조제3항. 설치 선언. -/
def «설치».«하천수조정협의회» : Institution .rivers :=
  ⟨"하천수조정협의회", "제53조제3항", .optional, "기후에너지환경부장관은 제1항에 따라 허가수량을 조정하기 전에 지역주민 등의 의견을 반영하기 위하여 대통령령으로 정하는 바에 따라 하천수조정협의회를 구성ㆍ운영할 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제54조제5항. 국가수자원관리위원회의 조정안 작성 기한과 연장 사유·의결. -/
abbrev mediation (days extra : Nat) (unavoidable voted : Prop) : Prop :=
  days ≤ 90 + extra ∧ extra ≤ 60 ∧ (0 < extra → unavoidable ∧ voted)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제3항. 권리ㆍ의무의 승계 등 중 ‘7일 이내’. -/
abbrev bound5p3 (days : Nat) : Prop :=
  days ≤ 7

/-- 제7조제2항. 하천의 구분 및 지정 중 각 호의 결합(어느 하나). -/
abbrev anyItem7p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제10조제1항. 하천구역의 결정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem10p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제10조제1항제6호. 하천구역의 결정 등 중 ‘1회 이상’. -/
abbrev bound10p1i6 (times : Nat) : Prop :=
  times ≥ 1

/-- 제10조제1항제6호. 하천구역의 결정 등 중 ‘매년’의 주기. -/
abbrev annual10p1i6 (years : Nat) : Prop :=
  years = 1

/-- 제12조제1항. 홍수관리구역 중 각 호의 결합(어느 하나). -/
abbrev anyItem12p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제21조의2제2항. 하상변동조사의 실시 중 각 호의 결합(어느 하나). -/
abbrev anyItem21s2p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제25조제3항. 하천기본계획 중 ‘5년마다’. -/
abbrev cycle25p3 (years : Nat) : Prop :=
  years = 5

/-- 제25조제4항. 하천기본계획 중 각 호의 결합(모두). -/
abbrev allItems25p4 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7

/-- 제27조제7항. 하천관리청의 하천공사 및 유지ㆍ보수 중 각 호의 결합(어느 하나). -/
abbrev anyItem27p7 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제29조제1항. 공사원인자의 공사 시행 중 각 호의 결합(어느 하나). -/
abbrev anyItem29p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제30조제6항. 하천관리청이 아닌 자의 하천공사 중 ‘20일 이내’. -/
abbrev bound30p6 (days : Nat) : Prop :=
  days ≤ 20

/-- 제32조제4항. 다른 법률에 따른 인ㆍ허가등의 의제 중 각 호의 결합(어느 하나). -/
abbrev anyItem32p4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제33조제1항. 하천의 점용허가 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem33p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제33조제4항. 하천의 점용허가 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem33p4 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제37조제5항. 점용료등의 징수 및 감면 중 각 호의 결합(어느 하나). -/
abbrev anyItem37p5 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제39조제1항. 댐등 설치자 또는 관리자의 재해방지시설의 설치 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem39p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제46조. 하천 안에서의 금지행위 중 각 호의 결합(어느 하나). -/
abbrev anyItem46 (item1 item2 item3 item4 item5 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item7

/-- 제48조제2항. 원상회복의무 중 ‘15일 이내’. -/
abbrev bound48p2 (days : Nat) : Prop :=
  days ≤ 15

/-- 제50조제3항. 하천수의 사용허가 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem50p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제50조제5항. 하천수의 사용허가 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem50p5 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제50조의2제2항. 일시적 하천수의 사용신고 등 중 ‘5일 이내’. -/
abbrev bound50s2p2 (days : Nat) : Prop :=
  days ≤ 5

/-- 제53조제1항. 하천수 사용의 조정 중 각 호의 결합(어느 하나). -/
abbrev anyItem53p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제54조제1항. 하천수 분쟁조정의 신청 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem54p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제54조제5항. 하천수 분쟁조정의 신청 등 중 ‘90일 이내’. -/
abbrev bound54p5 (days : Nat) : Prop :=
  days ≤ 90

/-- 제56조제2항. 하천수 분쟁조정의 효력 등 중 ‘15일 이내’. -/
abbrev bound56p2 (days : Nat) : Prop :=
  days ≤ 15

/-- 제64조. 비용보조 중 각 호의 결합(어느 하나). -/
abbrev anyItem64 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제69조제1항. 법령위반자 등에 대한 처분 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem69p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제70조제1항. 공익을 위한 처분 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem70p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제71조제1항. 하천관리청에 대한 감독 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem71p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제73조제1항. 행정대집행의 적용 특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem73p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제78조제1항. 토지 등의 수용ㆍ사용 중 각 호의 결합(어느 하나). -/
abbrev anyItem78p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제78조제3항. 토지 등의 수용ㆍ사용 중 각 호의 결합(어느 하나). -/
abbrev anyItem78p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제79조제1항. 토지등의 매수청구 중 각 호의 결합(어느 하나). -/
abbrev anyItem79p1 (item1 item2 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item4

/-- 제80조제1항. 매수청구의 절차 등 중 ‘6개월 이내’. -/
abbrev bound80p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제84조제1항. 폐천부지등의 관리 중 ‘3년 이내’. -/
abbrev bound84p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제93조. 벌칙 중 ‘10년 이하’. -/
abbrev bound93 (years : Nat) : Prop :=
  years ≤ 10

/-- 제93조. 벌칙 중 ‘1억원 이하’(원 단위). -/
abbrev amount93 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제94조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem94 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제94조. 벌칙 중 ‘5년 이하’. -/
abbrev bound94 (years : Nat) : Prop :=
  years ≤ 5

/-- 제94조. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount94 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제95조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem95 (item3 item4 item5 item8 item9 item10 : Prop) : Prop :=
  item3 ∨ item4 ∨ item5 ∨ item8 ∨ item9 ∨ item10

/-- 제95조. 벌칙 중 ‘2년 이하’. -/
abbrev bound95 (years : Nat) : Prop :=
  years ≤ 2

/-- 제95조. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount95 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제96조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem96 (item1 item2 item3 item4 item5 item5s2 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item5s2 ∨ item6

/-- 제96조. 벌칙 중 ‘1년 이하’. -/
abbrev bound96 (years : Nat) : Prop :=
  years ≤ 1

/-- 제96조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount96 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제98조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount98p1 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제98조제2항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount98p2 (won : Nat) : Prop :=
  won ≤ 3000000

/-- 제98조제3항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem98p3 (item1 item3 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item3 ∨ item5 ∨ item6 ∨ item7

/-- 제98조제3항. 과태료 중 ‘100만원 이하’(원 단위). -/
abbrev amount98p3 (won : Nat) : Prop :=
  won ≤ 1000000

/-- 제99조제1항. 이행강제금 중 ‘1천만원 이하’(원 단위). -/
abbrev amount99p1 (won : Nat) : Prop :=
  won ≤ 10000000

end KoreanLaw.Rivers
