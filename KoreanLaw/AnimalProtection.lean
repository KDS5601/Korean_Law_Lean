import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 동물보호법 -/

namespace KoreanLaw.AnimalProtection

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«동물» : LegalTerm .animalProtection :=
  ⟨"동물", "제2조제1호", "“동물”이란 고통을 느낄 수 있는 신경체계가 발달한 척추동물로서 다음 각 목의 어느 하나에 해당하는 동물을 말한다.\n가. 포유류\n나. 조류\n다. 파충류ㆍ양서류ㆍ어류 중 농림축산식품부장관이 관계 중앙행정기관의 장과의 협의를 거쳐 대통령령으로 정하는 동물"⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«소유자등» : LegalTerm .animalProtection :=
  ⟨"소유자등", "제2조제2호", "“소유자등”이란 동물의 소유자와 일시적 또는 영구적으로 동물을 사육ㆍ관리 또는 보호하는 사람을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«유실ㆍ유기동물» : LegalTerm .animalProtection :=
  ⟨"유실ㆍ유기동물", "제2조제3호", "“유실ㆍ유기동물”이란 도로ㆍ공원 등의 공공장소, 동물병원 또는 제73조제1항제2호에 따른 동물위탁관리업을 영위하는 업체에서 소유자등이 없이 배회하거나 내버려진 동물을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«피학대동물» : LegalTerm .animalProtection :=
  ⟨"피학대동물", "제2조제4호", "“피학대동물”이란 제10조제2항 및 같은 조 제4항제2호의2에 따른 학대를 받은 동물을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«맹견» : LegalTerm .animalProtection :=
  ⟨"맹견", "제2조제5호", "“맹견”이란 다음 각 목의 어느 하나에 해당하는 개를 말한다.\n가. 도사견, 핏불테리어, 로트와일러 등 사람의 생명이나 신체 또는 동물에 위해를 가할 우려가 있는 개로서 농림축산식품부령으로 정하는 개\n나. 사람의 생명이나 신체 또는 동물에 위해를 가할 우려가 있어 제24조제3항에 따라 시ㆍ도지사가 맹견으로 지정한 개"⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«봉사동물» : LegalTerm .animalProtection :=
  ⟨"봉사동물", "제2조제6호", "“봉사동물”이란 「장애인복지법」 제40조에 따른 장애인 보조견 등 사람이나 국가를 위하여 봉사하고 있거나 봉사한 동물로서 대통령령으로 정하는 동물을 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«반려동물» : LegalTerm .animalProtection :=
  ⟨"반려동물", "제2조제7호", "“반려동물”이란 반려(伴侶)의 목적으로 기르는 개, 고양이 등 농림축산식품부령으로 정하는 동물을 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«등록대상동물» : LegalTerm .animalProtection :=
  ⟨"등록대상동물", "제2조제8호", "“등록대상동물”이란 동물의 보호, 유실ㆍ유기(遺棄) 방지, 질병의 관리, 공중위생상의 위해 방지 등을 위하여 등록이 필요하다고 인정하여 대통령령으로 정하는 동물을 말한다."⟩

/-- 제2조제9호. 정의 선언. -/
def «정의».«동물학대» : LegalTerm .animalProtection :=
  ⟨"동물학대", "제2조제9호", "“동물학대”란 동물을 대상으로 정당한 사유 없이 불필요하거나 피할 수 있는 고통과 스트레스를 주는 행위 및 굶주림, 질병 등에 대하여 적절한 조치를 게을리하거나 방치하는 행위를 말한다."⟩

/-- 제2조제9호의2. 정의 선언. -/
def «정의».«동물학대범죄» : LegalTerm .animalProtection :=
  ⟨"동물학대범죄", "제2조제9호의2", "“동물학대범죄”란 다음 각 목의 어느 하나에 해당하는 죄를 말한다.\n가. 제97조제1항제1호 및 제2호의 죄\n나. 제97조제2항제1호의 죄(제10조제2항을 위반한 경우에 한정한다)\n다. 제97조제2항제3호의 죄"⟩

/-- 제2조제10호. 정의 선언. -/
def «정의».«기질평가» : LegalTerm .animalProtection :=
  ⟨"기질평가", "제2조제10호", "“기질평가”란 동물의 건강상태, 행동양태 및 소유자등의 통제능력 등을 종합적으로 분석하여 평가 대상 동물의 공격성을 판단하는 것을 말한다."⟩

/-- 제2조제11호. 정의 선언. -/
def «정의».«반려동물행동지도사» : LegalTerm .animalProtection :=
  ⟨"반려동물행동지도사", "제2조제11호", "“반려동물행동지도사”란 반려동물의 행동분석ㆍ평가 및 훈련 등에 전문지식과 기술을 가진 사람으로서 제31조제1항에 따른 자격시험에 합격한 사람을 말한다."⟩

/-- 제2조제12호. 정의 선언. -/
def «정의».«동물실험» : LegalTerm .animalProtection :=
  ⟨"동물실험", "제2조제12호", "“동물실험”이란 「실험동물에 관한 법률」 제2조제1호에 따른 동물실험을 말한다."⟩

/-- 제2조제13호. 정의 선언. -/
def «정의».«동물실험시행기관» : LegalTerm .animalProtection :=
  ⟨"동물실험시행기관", "제2조제13호", "“동물실험시행기관”이란 동물실험을 실시하는 법인ㆍ단체 또는 기관으로서 대통령령으로 정하는 법인ㆍ단체 또는 기관을 말한다."⟩

/-- 제7조제1항. 설치 선언. -/
def «설치».«동물복지위원회» : Institution .animalProtection :=
  ⟨"동물복지위원회", "제7조제1항", .qualified, "농림축산식품부장관의 다음 각 호의 자문에 응하도록 하기 위하여 농림축산식품부에 동물복지위원회(이하 이 조에서 “위원회”라 한다)를 둔다. 다만, 제1호는 심의사항으로 한다.\n1. 종합계획의 수립에 관한 사항\n2. 동물복지정책의 수립, 집행, 조정 및 평가 등에 관한 사항\n3. 다른 중앙행정기관의 업무 중 동물의 보호ㆍ복지와 관련된 사항\n4. 그 밖에 동물의 보호ㆍ복지에 관한 사항"⟩

/-- 제7조제4항. 설치 선언. -/
def «설치».«분과위원회» : Institution .animalProtection :=
  ⟨"분과위원회", "제7조제4항", .optional, "위원회는 위원회의 업무를 효율적으로 수행하기 위하여 위원회에 분과위원회를 둘 수 있다."⟩

/-- 제8조제1항. 설치 선언. -/
def «설치».«시ㆍ도 동물복지위원회» : Institution .animalProtection :=
  ⟨"시ㆍ도 동물복지위원회", "제8조제1항", .qualified, "시ㆍ도지사는 제6조제3항에 따른 시ㆍ도 단위의 동물복지계획의 수립, 동물의 적정한 보호ㆍ관리 및 동물복지에 관한 정책을 종합ㆍ조정하기 위하여 시ㆍ도 동물복지위원회를 설치ㆍ운영할 수 있다. 다만, 시ㆍ도에 동물복지위원회와 성격 및 기능이 유사한 위원회가 설치되어 있는 경우 해당 시ㆍ도의 조례로 정하는 바에 따라 그 위원회가 동물복지위원회의 기능을 대신할 수 있다."⟩

/-- 제26조제1항. 설치 선언. -/
def «설치».«기질평가위원회» : Institution .animalProtection :=
  ⟨"기질평가위원회", "제26조제1항", .required, "시ㆍ도지사는 다음 각 호의 업무를 수행하기 위하여 시ㆍ도에 기질평가위원회를 둔다.\n1. 제2조제5호가목에 따른 맹견 종(種)의 판정\n2. 제18조제3항에 따른 맹견의 기질평가\n3. 제18조제4항에 따른 인도적인 처리에 대한 심의\n4. 제24조제3항에 따른 맹견이 아닌 개에 대한 기질평가\n5. 그 밖에 시ㆍ도지사가 요청하는 사항"⟩

/-- 제35조제1항. 설치 선언. -/
def «설치».«동물보호센터» : Institution .animalProtection :=
  ⟨"동물보호센터", "제35조제1항", .optional, "시ㆍ도지사와 시장ㆍ군수ㆍ구청장은 제34조에 따른 동물의 구조ㆍ보호 등을 위하여 농림축산식품부령으로 정하는 시설 및 인력 기준에 맞는 동물보호센터를 설치ㆍ운영할 수 있다."⟩

/-- 제35조제6항. 설치 선언. -/
def «설치».«운영위원회» : Institution .animalProtection :=
  ⟨"운영위원회", "제35조제6항", .qualified, "동물보호센터 운영의 공정성과 투명성을 확보하기 위하여 농림축산식품부령으로 정하는 일정 규모 이상의 동물보호센터는 농림축산식품부령으로 정하는 바에 따라 운영위원회를 구성ㆍ운영하여야 한다. 다만, 시ㆍ도 또는 시ㆍ군ㆍ구에 운영위원회와 성격 및 기능이 유사한 위원회가 설치되어 있는 경우 해당 시ㆍ도 또는 시ㆍ군ㆍ구의 조례로 정하는 바에 따라 그 위원회가 운영위원회의 기능을 대신할 수 있다."⟩

/-- 제51조제1항. 설치 선언. -/
def «설치».«동물실험윤리위원회» : Institution .animalProtection :=
  ⟨"동물실험윤리위원회", "제51조제1항", .required, "동물실험시행기관의 장은 실험동물의 보호와 윤리적인 취급을 위하여 제53조에 따라 동물실험윤리위원회(이하 “윤리위원회”라 한다)를 설치ㆍ운영하여야 한다."⟩

/-- 제52조제1항. 설치 선언. -/
def «설치».«공용동물실험윤리위원회» : Institution .animalProtection :=
  ⟨"공용동물실험윤리위원회", "제52조제1항", .optional, "농림축산식품부장관은 동물실험시행기관 또는 연구자가 공동으로 이용할 수 있는 공용동물실험윤리위원회(이하 “공용윤리위원회”라 한다)를 지정 또는 설치할 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제15조제2항. 등록동물 소유자의 분실 신고와 대통령령상 등록사항 변경 신고의 각 기한. -/
abbrev reporting (lost changed : Prop) (daysToLossReport daysToChangeReport : Nat) : Prop :=
  (lost → daysToLossReport ≤ 10) ∧ (changed → daysToChangeReport ≤ 30)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조의2제1항. 동물보호의 날 중 ‘매년’의 주기. -/
abbrev annual4s2p1 (years : Nat) : Prop :=
  years = 1

/-- 제6조제1항. 동물복지종합계획 중 ‘5년마다’. -/
abbrev cycle6p1 (years : Nat) : Prop :=
  years = 5

/-- 제6조제3항. 동물복지종합계획 중 ‘5년마다’. -/
abbrev cycle6p3 (years : Nat) : Prop :=
  years = 5

/-- 제7조제2항. 동물복지위원회 중 ‘20명 이내’. -/
abbrev bound7p2 (people : Nat) : Prop :=
  people ≤ 20

/-- 제10조제3항. 동물학대 등의 금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem10p3 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제15조제2항. 등록대상동물의 등록 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem15p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제15조제2항제1호. 등록대상동물의 등록 등 중 ‘10일 이내’. -/
abbrev bound15p2i1 (days : Nat) : Prop :=
  days ≤ 10

/-- 제15조제2항제2호. 등록대상동물의 등록 등 중 ‘30일 이내’. -/
abbrev bound15p2i2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제15조제3항. 등록대상동물의 등록 등 중 ‘30일 이내’. -/
abbrev bound15p3 (days : Nat) : Prop :=
  days ≤ 30

/-- 제15조제5항. 등록대상동물의 등록 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem15p5 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제16조제4항. 등록대상동물의 관리 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem16p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제16조의7제1항. 동물사육금지명령의 판결 등 중 ‘1년 이상 5년 이하’. -/
abbrev bound16s7p1 (years : Nat) : Prop :=
  years ≥ 1 ∧ years ≤ 5

/-- 제16조의7제4항. 동물사육금지명령의 판결 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem16s7p4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제16조의8제1항. 동물사육금지명령의 판결 등에 따른 조치 중 ‘3일 이내’. -/
abbrev bound16s8p1 (days : Nat) : Prop :=
  days ≤ 3

/-- 제16조의11. 동물사육금지명령 집행의 종료 중 각 호의 결합(어느 하나). -/
abbrev anyItem16s11 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제18조제6항. 맹견사육허가 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem18p6 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제18조의2제1항. 맹견사육허가의 갱신 중 ‘3년마다’. -/
abbrev cycle18s2p1 (years : Nat) : Prop :=
  years = 3

/-- 제19조. 맹견사육허가의 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem19 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제19조제1호. 맹견사육허가의 결격사유 중 ‘19세 미만’. -/
abbrev bound19i1 (age : Nat) : Prop :=
  age < 19

/-- 제20조제2항. 맹견사육허가의 철회 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem20p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제21조제1항제2호. 맹견의 관리 중 ‘3개월 이상’. -/
abbrev bound21p1i2 (months : Nat) : Prop :=
  months ≥ 3

/-- 제22조. 맹견의 출입금지 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem22 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11

/-- 제23조제3항. 보험의 가입 등 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation23p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제26조제2항. 기질평가위원회 중 ‘3명 이상’. -/
abbrev bound26p2 (people : Nat) : Prop :=
  people ≥ 3

/-- 제26조제3항. 기질평가위원회 중 각 호의 결합(어느 하나). -/
abbrev anyItem26p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제31조제3항. 반려동물행동지도사 자격시험 중 각 호의 결합(어느 하나). -/
abbrev anyItem31p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제31조제4항. 반려동물행동지도사 자격시험 중 각 호의 결합(어느 하나). -/
abbrev anyItem31p4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제32조제1항. 반려동물행동지도사의 결격사유 및 자격취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem32p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제32조제2항. 반려동물행동지도사의 결격사유 및 자격취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem32p2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제32조제2항. 반려동물행동지도사의 결격사유 및 자격취소 등 중 ‘2년 이내’. -/
abbrev bound32p2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제34조제1항. 동물의 구조ㆍ보호 중 각 호의 결합(어느 하나). -/
abbrev anyItem34p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제36조제4항. 동물보호센터의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem36p4 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제36조제4항제7호. 동물보호센터의 지정 등 중 ‘3회 이상’. -/
abbrev bound36p4i7 (times : Nat) : Prop :=
  times ≥ 3

/-- 제36조제5항. 동물보호센터의 지정 등 중 ‘1년 이내’. -/
abbrev bound36p5 (years : Nat) : Prop :=
  years ≤ 1

/-- 제36조제5항. 동물보호센터의 지정 등 중 ‘5년 이내’. -/
abbrev bound36p5n2 (years : Nat) : Prop :=
  years ≤ 5

/-- 제37조의2제1항. 민간동물보호시설의 신고에 관한 특례 중 각 호의 결합(모두). -/
abbrev allItems37s2p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4

/-- 제38조제2항. 시정명령 및 시설폐쇄 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem38p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제38조제2항제3호. 시정명령 및 시설폐쇄 등 중 ‘2년 이내’. -/
abbrev bound38p2i3 (years : Nat) : Prop :=
  years ≤ 2

/-- 제38조제2항제3호. 시정명령 및 시설폐쇄 등 중 ‘3회 이상’. -/
abbrev bound38p2i3n2 (times : Nat) : Prop :=
  times ≥ 3

/-- 제39조제1항. 신고 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem39p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제39조제2항. 신고 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem39p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9

/-- 제40조. 공고 중 ‘7일 이상’. -/
abbrev bound40 (days : Nat) : Prop :=
  days ≥ 7

/-- 제41조제1항. 동물의 반환 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem41p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제45조의2제2항. 결격사유 확인을 위한 범죄경력조회 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation45s2p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제51조제2항. 동물실험윤리위원회의 설치 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem51p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제53조제1항. 윤리위원회의 구성 중 ‘3명 이상’. -/
abbrev bound53p1 (people : Nat) : Prop :=
  people ≥ 3

/-- 제53조제3항. 윤리위원회의 구성 중 ‘1명 이상’. -/
abbrev bound53p3 (people : Nat) : Prop :=
  people ≥ 1

/-- 제53조제4항. 윤리위원회의 구성 중 ‘3분의 1 이상’. -/
abbrev ratio53p4 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 1 * base

/-- 제59조제6항. 동물복지축산농장의 인증 중 ‘30일 이내’. -/
abbrev bound59p6 (days : Nat) : Prop :=
  days ≤ 30

/-- 제59조제7항. 동물복지축산농장의 인증 중 ‘7일 이내’. -/
abbrev bound59p7 (days : Nat) : Prop :=
  days ≤ 7

/-- 제61조제1항. 인증기관의 지정취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem61p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제61조제1항. 인증기관의 지정취소 등 중 ‘6개월 이내’. -/
abbrev bound61p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제65조제2항. 인증취소 등 중 ‘1년 이내’. -/
abbrev bound65p2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제66조제1항. 사후관리 중 ‘매년’의 주기. -/
abbrev annual66p1 (years : Nat) : Prop :=
  years = 1

/-- 제68조제1항. 인증의 승계 중 각 호의 결합(어느 하나). -/
abbrev anyItem68p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제68조제2항. 인증의 승계 중 ‘30일 이내’. -/
abbrev bound68p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제70조제3항. 맹견취급영업의 특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem70p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제72조. 동물장묘시설의 설치 제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem72 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제72조의2제2항. 장묘정보시스템의 구축ㆍ운영 등 중 각 호의 결합(모두). -/
abbrev allItems72s2p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3

/-- 제74조. 허가 또는 등록의 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem74 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제75조제2항. 영업승계 중 각 호의 결합(어느 하나). -/
abbrev anyItem75p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제75조제3항. 영업승계 중 ‘30일 이내’. -/
abbrev bound75p3 (days : Nat) : Prop :=
  days ≤ 30

/-- 제78조제2항제1호. 영업자 등의 준수사항 중 ‘12개월 미만’. -/
abbrev bound78p2i1 (months : Nat) : Prop :=
  months < 12

/-- 제78조제4항제1호. 영업자 등의 준수사항 중 ‘2개월 미만’. -/
abbrev bound78p4i1 (months : Nat) : Prop :=
  months < 2

/-- 제83조제1항. 허가 또는 등록의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem83p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9

/-- 제83조제1항. 허가 또는 등록의 취소 등 중 ‘6개월 이내’. -/
abbrev bound83p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제84조제1항. 과징금의 부과 중 ‘1억원 이하’(원 단위). -/
abbrev amount84p1 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제85조제1항. 영업장의 폐쇄 중 각 호의 결합(어느 하나). -/
abbrev anyItem85p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제86조제2항. 출입ㆍ검사 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem86p2 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제86조제3항. 출입ㆍ검사 등 중 ‘1회 이상’. -/
abbrev bound86p3 (times : Nat) : Prop :=
  times ≥ 1

/-- 제86조제4항. 출입ㆍ검사 등 중 ‘1회 이상’. -/
abbrev bound86p4 (times : Nat) : Prop :=
  times ≥ 1

/-- 제87조제1항. 고정형 영상정보처리기기의 설치 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem87p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제87조제4항. 고정형 영상정보처리기기의 설치 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem87p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제91조. 수수료 중 각 호의 결합(어느 하나). -/
abbrev anyItem91 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제92조. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem92 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제97조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem97p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제97조제1항. 벌칙 중 ‘3년 이하’. -/
abbrev bound97p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제97조제1항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount97p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제97조제2항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem97p2 (item1 item2 item3 item4 item4s2 item5 item6 item7 item8 item9 item10 item11 item12 item13 item14 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item4s2 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12 ∨ item13 ∨ item14

/-- 제97조제2항. 벌칙 중 ‘2년 이하’. -/
abbrev bound97p2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제97조제2항. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount97p2 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제97조제3항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem97p3 (item1 item1s2 item1s3 item1s4 item2 item3 item4 item5 item6 item7 item7s2 item8 item9 item10 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item1s3 ∨ item1s4 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item7s2 ∨ item8 ∨ item9 ∨ item10

/-- 제97조제3항. 벌칙 중 ‘1년 이하’. -/
abbrev bound97p3 (years : Nat) : Prop :=
  years ≤ 1

/-- 제97조제3항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount97p3 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제97조제4항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem97p4 (item1 item1s2 item1s3 item1s4 item1s5 item1s6 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item1s3 ∨ item1s4 ∨ item1s5 ∨ item1s6 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제97조제4항. 벌칙 중 ‘500만원 이하’(원 단위). -/
abbrev amount97p4 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제97조제4항제5호. 벌칙 중 ‘12개월 미만’. -/
abbrev bound97p4i5 (months : Nat) : Prop :=
  months < 12

/-- 제97조제5항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem97p5 (item5s2 item6 item7 item8 item9 item10 item11 item12 : Prop) : Prop :=
  item5s2 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12

/-- 제97조제5항. 벌칙 중 ‘300만원 이하’(원 단위). -/
abbrev amount97p5 (won : Nat) : Prop :=
  won ≤ 3000000

/-- 제97조제5항제11호. 벌칙 중 ‘2개월 미만’. -/
abbrev bound97p5i11 (months : Nat) : Prop :=
  months < 2

/-- 제98조제1호. 벌칙 중 ‘500만원 이하’(원 단위). -/
abbrev amount98i1 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제98조제2호. 벌칙 중 ‘1년 이하’. -/
abbrev bound98i2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제98조제2호. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount98i2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제99조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare99 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제100조제4항. 형벌과 수강명령 등의 병과 중 ‘6개월 이내’. -/
abbrev bound100p4 (months : Nat) : Prop :=
  months ≤ 6

/-- 제101조제1항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount101p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제101조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem101p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10

/-- 제101조제2항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount101p2 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제101조제3항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem101p3 (item1 item1s2 item2 item4 item5 item6 item7 item8 item9 item10 item12 item13 item14 item15 item16 item17 item18 item19 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item12 ∨ item13 ∨ item14 ∨ item15 ∨ item16 ∨ item17 ∨ item18 ∨ item19

/-- 제101조제3항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount101p3 (won : Nat) : Prop :=
  won ≤ 3000000

/-- 제101조제3항제9호. 과태료 중 ‘3회 이상’. -/
abbrev bound101p3i9 (times : Nat) : Prop :=
  times ≥ 3

/-- 제101조제4항. 과태료 중 ‘100만원 이하’(원 단위). -/
abbrev amount101p4 (won : Nat) : Prop :=
  won ≤ 1000000

/-- 제101조제5항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem101p5 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제101조제5항. 과태료 중 ‘50만원 이하’(원 단위). -/
abbrev amount101p5 (won : Nat) : Prop :=
  won ≤ 500000

/-- 제101조제5항제2호. 과태료 중 ‘30일 이내’. -/
abbrev bound101p5i2 (days : Nat) : Prop :=
  days ≤ 30

end KoreanLaw.AnimalProtection
