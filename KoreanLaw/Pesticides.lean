import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 농약관리법 -/

namespace KoreanLaw.Pesticides

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«농약» : LegalTerm .pesticides :=
  ⟨"농약", "제2조제1호", "“농약”이란 다음 각 목에 해당하는 것을 말한다.\n가. 농작물[수목(樹木), 농산물과 임산물을 포함한다. 이하 같다]을 해치는 균(菌), 곤충, 응애, 선충(線蟲), 바이러스, 잡초, 그 밖에 농림축산식품부령으로 정하는 동식물(이하 “병해충”이라 한다)을 방제(防除)하는 데에 사용하는 살균제ㆍ살충제ㆍ제초제\n나. 농작물의 생리기능(生理機能)을 증진하거나 억제하는 데에 사용하는 약제\n다. 그 밖에 농림축산식품부령으로 정하는 약제"⟩

/-- 제2조제1호의2. 정의 선언. -/
def «정의».«천연식물보호제» : LegalTerm .pesticides :=
  ⟨"천연식물보호제", "제2조제1호의2", "“천연식물보호제”란 다음 각 목의 어느 하나에 해당하는 농약으로서 농촌진흥청장이 정하여 고시하는 기준에 적합한 것을 말한다.\n가. 진균, 세균, 바이러스 또는 원생동물 등 살아있는 미생물을 유효성분(有效成分)으로 하여 제조한 농약\n나. 자연계에서 생성된 유기화합물 또는 무기화합물을 유효성분으로 하여 제조한 농약"⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«품목» : LegalTerm .pesticides :=
  ⟨"품목", "제2조제2호", "“품목”이란 개별 유효성분의 비율과 제제(製劑) 형태가 같은 농약의 종류를 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«원제» : LegalTerm .pesticides :=
  ⟨"원제", "제2조제3호", "“원제(原劑)”란 농약의 유효성분이 농축되어 있는 물질을 말한다."⟩

/-- 제2조제3호의2. 정의 선언. -/
def «정의».«농약활용기자재» : LegalTerm .pesticides :=
  ⟨"농약활용기자재", "제2조제3호의2", "“농약활용기자재”란 다음 각 목의 어느 하나에 해당하는 것으로서 농촌진흥청장이 지정하는 것을 말한다.\n가. 농약을 원료나 재료로 하여 농작물 병해충의 방제 및 농산물의 품질관리에 이용하는 자재\n나. 살균ㆍ살충ㆍ제초ㆍ생장조절 효과를 나타내는 물질이 발생하는 기구 또는 장치"⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«제조업» : LegalTerm .pesticides :=
  ⟨"제조업", "제2조제4호", "“제조업”이란 국내에서 농약 또는 농약활용기자재(이하 “농약등”이라 한다)를 제조(가공을 포함한다. 이하 같다)하여 판매하는 업(業)을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«원제업» : LegalTerm .pesticides :=
  ⟨"원제업", "제2조제5호", "“원제업(原劑業)”이란 국내에서 원제를 생산하여 판매하는 업을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«수입업» : LegalTerm .pesticides :=
  ⟨"수입업", "제2조제6호", "“수입업”이란 농약등 또는 원제를 수입하여 판매하는 업을 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«판매업» : LegalTerm .pesticides :=
  ⟨"판매업", "제2조제7호", "“판매업”이란 제조업 및 수입업 외의 농약등을 판매하는 업을 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«방제업» : LegalTerm .pesticides :=
  ⟨"방제업", "제2조제8호", "“방제업(防除業)”이란 농약을 사용하여 병해충을 방제하거나 농작물의 생리기능을 증진하거나 억제하는 업을 말한다."⟩

/-- 제23조의4제1항. 설치 선언. -/
def «설치».«농약피해분쟁조정위원회» : Institution .pesticides :=
  ⟨"농약피해분쟁조정위원회", "제23조의4제1항", .optional, "농림축산식품부장관은 농약으로 인한 피해와 관련된 분쟁에 대하여 조정(調停) 신청이 있을 경우 농약피해분쟁조정위원회(이하 “조정위원회”라 한다)를 구성ㆍ운영할 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제23조의5제1항. 조정위원회의 구성 등. 위원장 포함 구성 인원에 한정한다. -/
abbrev board (members chairs : Nat) : Prop :=
  chairs = 1 ∧ chairs ≤ members ∧ members ≤ 30

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조. 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem4 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제5조제1항. 제조업자 등의 지위승계 중 각 호의 결합(어느 하나). -/
abbrev anyItem5p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제5조제2항. 제조업자 등의 지위승계 중 ‘6개월 이내’. -/
abbrev bound5p2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제5조제3항. 제조업자 등의 지위승계 중 ‘1개월 이내’. -/
abbrev bound5p3 (months : Nat) : Prop :=
  months ≤ 1

/-- 제7조제1항. 등록의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem7p1 (item1 item1s2 item2 item3 item4 item4s2 item5 item6 item7 item8 item9 item10 item11 item12 item13 item14 item15 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2 ∨ item3 ∨ item4 ∨ item4s2 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12 ∨ item13 ∨ item14 ∨ item15

/-- 제7조제1항. 등록의 취소 등 중 ‘1년 이내’. -/
abbrev bound7p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제7조제1항제1호의2. 등록의 취소 등 중 ‘6개월 이내’. -/
abbrev bound7p1i1s2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제7조제2항. 등록의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem7p2 (item1 item1s2 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제7조제2항. 등록의 취소 등 중 ‘1년 이내’. -/
abbrev bound7p2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제7조제2항제1호의2. 등록의 취소 등 중 ‘6개월 이내’. -/
abbrev bound7p2i1s2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제7조제3항. 등록의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem7p3 (item1 item1s2 item2 item3 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2 ∨ item3 ∨ item5 ∨ item6 ∨ item7

/-- 제7조제3항. 등록의 취소 등 중 ‘2년 이내’. -/
abbrev bound7p3 (years : Nat) : Prop :=
  years ≤ 2

/-- 제7조제3항제5호. 등록의 취소 등 중 ‘1년 이상’. -/
abbrev bound7p3i5 (years : Nat) : Prop :=
  years ≥ 1

/-- 제9조제3항. 품목등록 신청서류 등의 검토 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem9p3 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9

/-- 제13조제2항. 신청에 의한 품목변경등록 등 중 ‘30일 이내’. -/
abbrev bound13p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제14조제2항. 직권에 의한 품목등록의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem14p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제14조제10항. 직권에 의한 품목등록의 취소 등 중 ‘매년’의 주기. -/
abbrev annual14p10 (years : Nat) : Prop :=
  years = 1

/-- 제14조의2제1항. 직권 이외의 사유에 의한 품목등록의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem14s2p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제17조제4항. 수입농약 등의 등록 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem17p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제17조의5제1항. 시험연구기관의 지정취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem17s5p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제17조의5제1항. 시험연구기관의 지정취소 등 중 ‘1년 이내’. -/
abbrev bound17s5p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제21조제1항. 제조ㆍ수입ㆍ보관ㆍ진열 또는 판매의 금지 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem21p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제21조제2항. 제조ㆍ수입ㆍ보관ㆍ진열 또는 판매의 금지 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem21p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제23조제5항. 농약등의 안전사용기준 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem23p5 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제23조의5제1항. 조정위원회의 구성 등 중 ‘30명 이내’. -/
abbrev bound23s5p1 (people : Nat) : Prop :=
  people ≤ 30

/-- 제23조의5제5항. 조정위원회의 구성 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem23s5p5 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제23조의5제6항. 조정위원회의 구성 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem23s5p6 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제23조의6제1항. 위원의 제척ㆍ회피ㆍ기피 중 각 호의 결합(어느 하나). -/
abbrev anyItem23s6p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제23조의7제9항. 분쟁조정절차 및 효력 중 ‘15일 이내’. -/
abbrev bound23s7p9 (days : Nat) : Prop :=
  days ≤ 15

/-- 제23조의8제3항. 조정의 거부ㆍ중지 및 종결 중 각 호의 결합(어느 하나). -/
abbrev anyItem23s8p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제26조제1항. 이의신청 특례 중 ‘30일 이내’. -/
abbrev bound26p1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제26조제3항. 이의신청 특례 중 ‘60일 이내’. -/
abbrev bound26p3 (days : Nat) : Prop :=
  days ≤ 60

/-- 제26조제4항. 이의신청 특례 중 ‘90일 이내’. -/
abbrev bound26p4 (days : Nat) : Prop :=
  days ≤ 90

/-- 제28조제1항. 수수료 중 각 호의 결합(어느 하나). -/
abbrev anyItem28p1 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제29조. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem29 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제31조의2. 벌칙 적용에서의 공무원 의제 중 각 호의 결합(어느 하나). -/
abbrev anyItem31s2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제31조의3제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem31s3p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제31조의3제1항. 벌칙 중 ‘3년 이하’. -/
abbrev bound31s3p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제31조의3제1항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount31s3p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제31조의3제2항. 벌칙 중 ‘10년 이하’. -/
abbrev bound31s3p2 (years : Nat) : Prop :=
  years ≤ 10

/-- 제31조의3제2항. 벌칙 중 ‘1억원 이하’(원 단위). -/
abbrev amount31s3p2 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제32조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem32 (item1 item2 item4 item5 item5s2 item5s3 item6 item6s2 item7 item8 item9 item10 item11 : Prop) : Prop :=
  item1 ∨ item2 ∨ item4 ∨ item5 ∨ item5s2 ∨ item5s3 ∨ item6 ∨ item6s2 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11

/-- 제32조. 벌칙 중 ‘3년 이하’. -/
abbrev bound32 (years : Nat) : Prop :=
  years ≤ 3

/-- 제32조. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount32 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제33조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem33 (item1 item1s2 item1s3 item1s4 item1s5 item1s6 item2 item3 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item1s3 ∨ item1s4 ∨ item1s5 ∨ item1s6 ∨ item2 ∨ item3

/-- 제33조. 벌칙 중 ‘1년 이하’. -/
abbrev bound33 (years : Nat) : Prop :=
  years ≤ 1

/-- 제33조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount33 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제34조. 벌칙 중 ‘300만원 이하’(원 단위). -/
abbrev amount34 (won : Nat) : Prop :=
  won ≤ 3000000

/-- 제35조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem35 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제35조. 벌칙 중 ‘200만원 이하’(원 단위). -/
abbrev amount35 (won : Nat) : Prop :=
  won ≤ 2000000

/-- 제38조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare38 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제40조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem40p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제40조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount40p1 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제40조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem40p2 (item1 item2 item3 item3s2 item4 item5 item5s2 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item3s2 ∨ item4 ∨ item5 ∨ item5s2 ∨ item6 ∨ item7 ∨ item8

/-- 제40조제2항. 과태료 중 ‘100만원 이하’(원 단위). -/
abbrev amount40p2 (won : Nat) : Prop :=
  won ≤ 1000000

end KoreanLaw.Pesticides
