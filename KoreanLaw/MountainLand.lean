import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 산지관리법 -/

namespace KoreanLaw.MountainLand

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«산지» : LegalTerm .mountainLand :=
  ⟨"산지", "제2조제1호", "“산지”란 다음 각 목의 어느 하나에 해당하는 토지를 말한다. 다만, 주택지[주택지조성사업이 완료되어 지목이 대(垈)로 변경된 토지를 말한다] 및 대통령령으로 정하는 농지, 초지(草地), 도로, 그 밖의 토지는 제외한다.\n가. 「공간정보의 구축 및 관리 등에 관한 법률」 제67조제1항에 따른 지목이 임야인 토지\n나. 입목(立木)ㆍ대나무가 집단적으로 생육(生育)하고 있는 토지\n다. 집단적으로 생육한 입목ㆍ대나무가 일시 상실된 토지\n라. 입목ㆍ대나무의 집단적 생육에 사용하게 된 토지\n마. 임도(林道), 작업로 등 산길\n바. 나목부터 라목까지의 토지에 있는 암석지(巖石地) 및 소택지(沼澤地)"⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«산지전용» : LegalTerm .mountainLand :=
  ⟨"산지전용", "제2조제2호", "“산지전용”(山地轉用)이란 산지를 다음 각 목의 어느 하나에 해당하는 용도 외로 사용하거나 이를 위하여 산지의 형질을 변경하는 것을 말한다.\n가. 조림(造林), 숲 가꾸기, 입목의 벌채ㆍ굴취\n나. 토석 등 임산물의 채취\n다. 대통령령으로 정하는 임산물의 재배[임산물을 심거나 캐내는 행위 외에 지표면으로부터 높이 또는 깊이 50센티미터 이상의 성토(흙쌓기) 또는 절토(땅깎기) 등의 형질변경을 수반하는 경우와 시설물의 설치를 수반하는 경우는 제외한다]\n라. 산지일시사용"⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«산지일시사용» : LegalTerm .mountainLand :=
  ⟨"산지일시사용", "제2조제3호", "“산지일시사용”이란 다음 각 목의 어느 하나에 해당하는 것을 말한다.\n가. 산지로 복구할 것을 조건으로 산지를 제2호가목부터 다목까지의 어느 하나에 해당하는 용도 외의 용도로 일정 기간 동안 사용하거나 이를 위하여 산지의 형질을 변경하는 것\n나. 산지를 임도, 작업로, 임산물 운반로, 등산로ㆍ탐방로 등 숲길, 그 밖에 이와 유사한 산길로 사용하기 위하여 산지의 형질을 변경하는 것"⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«석재» : LegalTerm .mountainLand :=
  ⟨"석재", "제2조제4호", "“석재”란 산지의 토석 중 건축용, 공예용, 조경용, 쇄골재용(碎骨材用) 및 토목용으로 사용하기 위한 암석을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«토사» : LegalTerm .mountainLand :=
  ⟨"토사", "제2조제5호", "“토사”란 산지의 토석 중 제4호에 따른 석재를 제외한 것을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«산지경관» : LegalTerm .mountainLand :=
  ⟨"산지경관", "제2조제6호", "“산지경관”이란 산세 및 산줄기 등의 지형적 특징과 산지에 부속된 자연 및 인공 요소가 어우러져 심미적ㆍ생태적 가치를 지니며, 자연과 인공의 조화를 통하여 형성되는 경치를 말한다."⟩

/-- 제22조제1항. 설치 선언. -/
def «설치».«중앙산지관리위원회» : Institution .mountainLand :=
  ⟨"중앙산지관리위원회", "제22조제1항", .required, "다음 각 호의 사항을 심의하기 위하여 산림청에 중앙산지관리위원회를 둔다.\n1. 이 법 또는 다른 법률의 규정에 따라 중앙산지관리위원회의 심의대상에 해당하는 사항\n2. 산림청장의 권한에 속하는 사항 중 그 소속기관의 장에게 위임된 사항이 중앙산지관리위원회의 심의대상에 해당하는 사항\n3. 그 밖에 산지의 보전 및 이용에 관한 사항 중 대통령령으로 정하는 사항"⟩

/-- 제22조제2항. 설치 선언. -/
def «설치».«지방산지관리위원회» : Institution .mountainLand :=
  ⟨"지방산지관리위원회", "제22조제2항", .optional, "산지의 이용 및 보전에 관련된 다음 각 호의 사항을 심의하기 위하여 특별시ㆍ광역시ㆍ특별자치시ㆍ도ㆍ특별자치도(이하 “시ㆍ도”라 한다)에 지방산지관리위원회를 둘 수 있다.\n1. 이 법 또는 다른 법률의 규정에 따라 지방산지관리위원회의 심의대상에 해당하는 사항\n2. 산림청장의 권한에 속하는 사항 중 시ㆍ도지사에게 위임된 사항이 중앙산지관리위원회의 심의대상에 해당하는 경우 그 위임된 사항\n3. 그 밖에 산지의 보전 및 이용과 관련된 사항 중 대통령령으로 정하는 사항"⟩

/-- 제22조제3항. 설치 선언. -/
def «설치».«분과위원회» : Institution .mountainLand :=
  ⟨"분과위원회", "제22조제3항", .optional, "중앙산지관리위원회 또는 지방산지관리위원회는 그 심의사항을 효율적으로 처리하기 위하여 대통령령으로 정하는 바에 따라 분과위원회를 둘 수 있다. 이 경우 분과위원회에서 심의하는 사항 중 중앙산지관리위원회 또는 지방산지관리위원회가 지정하는 사항은 분과위원회의 심의를 해당 산지관리위원회의 심의로 본다."⟩

/-- 제36조의2제1항. 설치 선언. -/
def «설치».«한국산림토석협회» : Institution .mountainLand :=
  ⟨"한국산림토석협회", "제36조의2제1항", .required, "토석자원의 이용 및 개발과 관리를 위하여 정책ㆍ제도의 조사ㆍ연구와 교육ㆍ홍보 등의 사업을 하기 위하여 한국산림토석협회(이하 이 조에서 “협회”라 한다)를 둔다."⟩

/-- 제46조제1항. 설치 선언. -/
def «설치».«한국산지보전협회» : Institution .mountainLand :=
  ⟨"한국산지보전협회", "제46조제1항", .required, "산지의 보전 및 산림자원 육성을 위한 정책ㆍ제도의 조사ㆍ연구 및 교육ㆍ홍보 등의 사업을 하기 위하여 한국산지보전협회(이하 “협회”라 한다)를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제3조의2제1항. 산지관리기본계획의 수립 등. 10년 단위의 수립 의무에 한정하며 계획 내용과 절차는 별도로 확인한다. -/
abbrev planningDuty (drawnUp : Prop) (cycleYears : Nat) : Prop :=
  cycleYears = 10 ∧ drawnUp

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조의2제1항. 산지관리기본계획의 수립 등 중 ‘10년마다’. -/
abbrev cycle3s2p1 (years : Nat) : Prop :=
  years = 10

/-- 제3조의2제8항. 산지관리기본계획의 수립 등 중 ‘1년 이내’. -/
abbrev bound3s2p8 (years : Nat) : Prop :=
  years ≤ 1

/-- 제3조의3제1항. 기본계획과 지역계획의 내용 중 각 호의 결합(모두). -/
abbrev allItems3s3p1 (item1 item2 item2s2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∧ item2 ∧ item2s2 ∧ item3 ∧ item4 ∧ item5 ∧ item6

/-- 제6조제3항. 보전산지의 변경ㆍ해제 중 각 호의 결합(어느 하나). -/
abbrev anyItem6p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제9조제1항. 산지전용ㆍ일시사용제한지역의 지정 중 각 호의 결합(어느 하나). -/
abbrev anyItem9p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제10조. 산지전용ㆍ일시사용제한지역에서의 행위제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem10 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item9s2 item9s3 item10 item11 item12 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item9s2 ∨ item9s3 ∨ item10 ∨ item11 ∨ item12

/-- 제11조제1항. 산지전용ㆍ일시사용제한지역 지정의 해제 중 각 호의 결합(어느 하나). -/
abbrev anyItem11p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제12조제1항. 보전산지에서의 행위제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem12p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 item13 item14 item15 item16 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12 ∨ item13 ∨ item14 ∨ item15 ∨ item16

/-- 제12조제2항. 보전산지에서의 행위제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem12p2 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제12조제3항. 보전산지에서의 행위제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem12p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제13조의2제1항. 산지의 매수 청구 중 각 호의 결합(어느 하나). -/
abbrev anyItem13s2p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제14조제2항. 산지전용허가 중 ‘25일 이내’. -/
abbrev bound14p2 (days : Nat) : Prop :=
  days ≤ 25

/-- 제15조제1항. 산지전용신고 중 각 호의 결합(어느 하나). -/
abbrev anyItem15p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제15조제3항. 산지전용신고 중 ‘10일 이내’. -/
abbrev bound15p3 (days : Nat) : Prop :=
  days ≤ 10

/-- 제15조의2제2항. 산지일시사용허가ㆍ신고 중 ‘25일 이내’. -/
abbrev bound15s2p2 (days : Nat) : Prop :=
  days ≤ 25

/-- 제15조의2제4항. 산지일시사용허가ㆍ신고 중 각 호의 결합(어느 하나). -/
abbrev anyItem15s2p4 (item1 item2 item3 item4 item4s2 item5 item6 item7 item8 item9 item10 item11 item11s2 item12 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item4s2 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item11s2 ∨ item12

/-- 제15조의2제6항. 산지일시사용허가ㆍ신고 중 ‘10일 이내’. -/
abbrev bound15s2p6 (days : Nat) : Prop :=
  days ≤ 10

/-- 제16조제1항. 산지전용허가 등의 효력 중 각 호의 결합(모두). -/
abbrev allItems16p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3

/-- 제17조제3항. 산지전용허가 등의 기간 중 ‘5일 이내’. -/
abbrev bound17p3 (days : Nat) : Prop :=
  days ≤ 5

/-- 제18조제2항. 산지전용허가기준 등 중 각 호의 결합(모두). -/
abbrev allItems18p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3

/-- 제18조제2항제1호. 산지전용허가기준 등 중 ‘100분의 20 미만’. -/
abbrev ratio18p2i1 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part < 20 * base

/-- 제18조의5제1항. 이해관계인 등의 범위 등 중 ‘14일 이상’. -/
abbrev bound18s5p1 (days : Nat) : Prop :=
  days ≥ 14

/-- 제18조의5제2항. 이해관계인 등의 범위 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem18s5p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제18조의5제3항. 이해관계인 등의 범위 등 중 ‘30일 이내’. -/
abbrev bound18s5p3 (days : Nat) : Prop :=
  days ≤ 30

/-- 제19조제1항. 대체산림자원조성비 중 각 호의 결합(어느 하나). -/
abbrev anyItem19p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제19조제2항. 대체산림자원조성비 중 각 호의 결합(어느 하나). -/
abbrev anyItem19p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제19조제5항. 대체산림자원조성비 중 각 호의 결합(어느 하나). -/
abbrev anyItem19p5 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제19조의2제1항. 대체산림자원조성비의 환급 중 각 호의 결합(어느 하나). -/
abbrev anyItem19s2p1 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제20조제1항. 산지전용허가의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem20p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제21조제1항. 용도변경의 승인 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem21p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제25조제5항. 토석채취허가 등 중 ‘15일 이내’. -/
abbrev bound25p5 (days : Nat) : Prop :=
  days ≤ 15

/-- 제25조의2제1항. 허가ㆍ신고 없이 할 수 있는 토석채취 중 각 호의 결합(어느 하나). -/
abbrev anyItem25s2p1 (item1 item2 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item4

/-- 제25조의5제1항. 토석채취제한지역 지정의 해제 중 각 호의 결합(어느 하나). -/
abbrev anyItem25s5p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제28조제2항. 토석채취허가의 기준 중 각 호의 결합(어느 하나). -/
abbrev anyItem28p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제28조제3항. 토석채취허가의 기준 중 각 호의 결합(어느 하나). -/
abbrev anyItem28p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제29조제5항. 채석단지의 지정ㆍ해제 중 각 호의 결합(어느 하나). -/
abbrev anyItem29p5 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제30조제6항. 채석단지에서의 채석신고 중 ‘15일 이내’. -/
abbrev bound30p6 (days : Nat) : Prop :=
  days ≤ 15

/-- 제30조제6항. 채석단지에서의 채석신고 중 ‘10일 이내’. -/
abbrev bound30p6n2 (days : Nat) : Prop :=
  days ≤ 10

/-- 제31조제1항. 토석채취허가의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem31p1 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제31조제1항제2호. 토석채취허가의 취소 등 중 ‘6개월 이내’. -/
abbrev bound31p1i2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제31조제1항제2호. 토석채취허가의 취소 등 중 ‘1년 이상’. -/
abbrev bound31p1i2n2 (years : Nat) : Prop :=
  years ≥ 1

/-- 제36조제1항. 계약의 해제 또는 무상양여의 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem36p1 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제36조제1항제7호. 계약의 해제 또는 무상양여의 취소 중 ‘6개월 이내’. -/
abbrev bound36p1i7 (months : Nat) : Prop :=
  months ≤ 6

/-- 제36조제1항제7호. 계약의 해제 또는 무상양여의 취소 중 ‘1년 이상’. -/
abbrev bound36p1i7n2 (years : Nat) : Prop :=
  years ≥ 1

/-- 제37조제1항. 재해의 방지 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem37p1 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제37조제3항. 재해의 방지 등 중 ‘매년’의 주기. -/
abbrev annual37p3 (years : Nat) : Prop :=
  years = 1

/-- 제37조제5항. 재해의 방지 등 중 ‘매년’의 주기. -/
abbrev annual37p5 (years : Nat) : Prop :=
  years = 1

/-- 제38조제3항. 복구비의 예치 등 중 ‘1년 이상’. -/
abbrev bound38p3 (years : Nat) : Prop :=
  years ≥ 1

/-- 제39조제1항. 산지전용지 등의 복구 중 각 호의 결합(어느 하나). -/
abbrev anyItem39p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제39조제3항. 산지전용지 등의 복구 중 각 호의 결합(어느 하나). -/
abbrev anyItem39p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제40조의2제1항. 산지복구공사의 감리 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem40s2p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제40조의2제2항. 산지복구공사의 감리 등 중 ‘7일 이내’. -/
abbrev bound40s2p2 (days : Nat) : Prop :=
  days ≤ 7

/-- 제43조제1항. 복구비의 반환 중 각 호의 결합(어느 하나). -/
abbrev anyItem43p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제44조제1항. 불법산지전용지의 복구 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem44p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제45조제1항. 복구전문기관의 지정ㆍ육성 중 각 호의 결합(어느 하나). -/
abbrev anyItem45p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제46조의3제1항. 현장관리업무담당자의 지정 및 교육 중 각 호의 결합(어느 하나). -/
abbrev anyItem46s3p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제49조. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem49 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제50조. 수수료 중 각 호의 결합(어느 하나). -/
abbrev anyItem50 (item1 item2 item3 item4 item5 item6 item6s2 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item6s2 ∨ item7

/-- 제51조제1항. 권리ㆍ의무의 승계 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem51p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제51조제2항. 권리ㆍ의무의 승계 등 중 ‘60일 이내’. -/
abbrev bound51p2 (days : Nat) : Prop :=
  days ≤ 60

/-- 제52조의2제1항. 벌칙 적용에서 공무원 의제 중 각 호의 결합(어느 하나). -/
abbrev anyItem52s2p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제52조의3. 규제의 재검토 중 ‘5년마다’. -/
abbrev cycle52s3 (years : Nat) : Prop :=
  years = 5

/-- 제53조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem53 (item1 item2 item2s2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item2s2 ∨ item3 ∨ item4 ∨ item5

/-- 제53조. 벌칙 중 ‘5년 이하’. -/
abbrev bound53 (years : Nat) : Prop :=
  years ≤ 5

/-- 제53조. 벌칙 중 ‘3년 이하’. -/
abbrev bound53n2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제53조. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount53 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제53조. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount53n2 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제54조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem54 (item1 item2 item3 item3s2 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item3s2 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제54조. 벌칙 중 ‘3년 이하’. -/
abbrev bound54 (years : Nat) : Prop :=
  years ≤ 3

/-- 제54조. 벌칙 중 ‘2년 이하’. -/
abbrev bound54n2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제54조. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount54 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제54조. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount54n2 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제55조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem55 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10

/-- 제55조. 벌칙 중 ‘2년 이하’. -/
abbrev bound55 (years : Nat) : Prop :=
  years ≤ 2

/-- 제55조. 벌칙 중 ‘1년 이하’. -/
abbrev bound55n2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제55조. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount55 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제55조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount55n2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제56조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare56 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제57조제1항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount57p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제57조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem57p2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제57조제2항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount57p2 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.MountainLand
