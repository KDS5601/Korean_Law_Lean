import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 병역법 -/

namespace KoreanLaw.Conscription

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1항제1호. 정의 선언. -/
def «정의».«징집» : LegalTerm .conscription :=
  ⟨"징집", "제2조제1항제1호", "“징집”이란 국가가 병역의무자에게 현역(現役)에 복무할 의무를 부과하는 것을 말한다."⟩

/-- 제2조제1항제2호. 정의 선언. -/
def «정의».«소집» : LegalTerm .conscription :=
  ⟨"소집", "제2조제1항제2호", "“소집”이란 국가가 병역의무자 또는 지원에 의한 병역복무자(제3조제1항 후단에 따라 지원에 의하여 현역에 복무한 여성을 말한다) 중 예비역(豫備役), 보충역(補充役), 전시근로역 또는 대체역에 대하여 현역 복무 외의 군복무(軍服務)의무 또는 공익 분야에서의 복무의무를 부과하는 것을 말한다."⟩

/-- 제2조제1항제3호. 정의 선언. -/
def «정의».«입영» : LegalTerm .conscription :=
  ⟨"입영", "제2조제1항제3호", "“입영”이란 병역의무자가 징집(徵集)ㆍ소집(召集) 또는 지원(志願)에 의하여 군부대에 들어가는 것을 말한다."⟩

/-- 제2조제1항제4호. 정의 선언. -/
def «정의».«군간부후보생» : LegalTerm .conscription :=
  ⟨"군간부후보생", "제2조제1항제4호", "“군간부후보생”이란 장교ㆍ준사관ㆍ부사관의 병적 편입을 위하여 군사교육기관 또는 수련기관 등에서 교육이나 수련 등을 받고 있는 사람을 말한다."⟩

/-- 제2조제1항제5호. 정의 선언. -/
def «정의».«고용주» : LegalTerm .conscription :=
  ⟨"고용주", "제2조제1항제5호", "“고용주”란 「근로기준법」의 적용을 받는 공ㆍ사 기업체나 공ㆍ사 단체의 장으로서 병역의무자를 고용하고 있는 자를 말한다."⟩

/-- 제2조제1항제6호. 정의 선언. -/
def «정의».«병역판정검사전문의사» : LegalTerm .conscription :=
  ⟨"병역판정검사전문의사", "제2조제1항제6호", "“병역판정검사전문의사”란 의사 또는 치과의사 자격을 가진 사람으로서 「국가공무원법」에 따라 대통령령으로 정하는 일반직공무원으로 채용되어 신체검사업무 등에 복무하는 사람을 말한다."⟩

/-- 제2조제1항제7호. 정의 선언. -/
def «정의».«전환복무» : LegalTerm .conscription :=
  ⟨"전환복무", "제2조제1항제7호", "“전환복무”란 현역병으로 복무 중인 사람이 의무경찰대원 또는 의무소방원의 임무에 복무하도록 군인으로서의 신분을 다른 신분으로 전환하는 것을 말한다."⟩

/-- 제2조제1항제8호. 정의 선언. -/
def «정의».«상근예비역» : LegalTerm .conscription :=
  ⟨"상근예비역", "제2조제1항제8호", "“상근예비역”이란 징집에 의하여 현역병으로 입영(入營)한 사람이 일정기간을 현역병으로 복무하고 예비역에 편입된 후 지역방위(地域防衛)와 이와 관련된 업무를 지원하기 위하여 소집되어 복무하는 사람을 말한다."⟩

/-- 제2조제1항제9호. 정의 선언. -/
def «정의».«승선근무예비역» : LegalTerm .conscription :=
  ⟨"승선근무예비역", "제2조제1항제9호", "“승선근무예비역”이란 「선박직원법」 제4조제2항제1호 및 제2호에 따른 항해사 또는 기관사로서 「비상대비에 관한 법률」 또는 「비상사태등에 대비하기 위한 해운 및 항만 기능 유지에 관한 법률」에 따라 전시ㆍ사변 또는 이에 준하는 비상시에 국민경제에 긴요한 물자와 군수물자를 수송하기 위한 업무 또는 이와 관련된 업무의 지원을 위하여 소집되어 승선근무하는 사람을 말한다."⟩

/-- 제2조제1항제10호. 정의 선언. -/
def «정의».«사회복무요원» : LegalTerm .conscription :=
  ⟨"사회복무요원", "제2조제1항제10호", "“사회복무요원”(社會服務要員)이란 다음 각 목의 기관 등의 공익목적 수행에 필요한 사회복지, 보건ㆍ의료, 교육ㆍ문화, 환경ㆍ안전 등의 사회서비스업무 및 행정업무 등의 지원을 위하여 소집되어 공익 분야에 복무하는 사람을 말한다.\n가. 국가기관\n나. 지방자치단체\n다. 공공단체(公共團體)\n라. 「사회복지사업법」 제2조에 따라 설치된 사회복지시설(이하 “사회복지시설”이라 한다)"⟩

/-- 제2조제1항제10호의3. 정의 선언. -/
def «정의».«예술ㆍ체육요원» : LegalTerm .conscription :=
  ⟨"예술ㆍ체육요원", "제2조제1항제10호의3", "“예술ㆍ체육요원”이란 예술ㆍ체육 분야의 특기를 가진 사람으로서 제33조의7에 따라 편입되어 문화창달과 국위선양을 위한 예술ㆍ체육 분야의 업무에 복무하는 사람을 말한다."⟩

/-- 제2조제1항제11호. 정의 선언. -/
def «정의».«공중보건의사» : LegalTerm .conscription :=
  ⟨"공중보건의사", "제2조제1항제11호", "“공중보건의사”란 의사ㆍ치과의사 또는 한의사 자격을 가진 사람으로서 「농어촌 등 보건의료를 위한 특별조치법」에서 정하는 바에 따라 공중보건업무에 복무하는 사람을 말한다."⟩

/-- 제2조제1항제13호. 정의 선언. -/
def «정의».«공익법무관» : LegalTerm .conscription :=
  ⟨"공익법무관", "제2조제1항제13호", "“공익법무관”이란 변호사 자격을 가진 사람으로서 「공익법무관에 관한 법률」에서 정하는 바에 따라 법률구조업무 또는 국가ㆍ지방자치단체의 공공목적의 업무수행에 필요한 법률사무에 복무하는 사람을 말한다."⟩

/-- 제2조제1항제14호. 정의 선언. -/
def «정의».«병역판정검사전담의사» : LegalTerm .conscription :=
  ⟨"병역판정검사전담의사", "제2조제1항제14호", "“병역판정검사전담의사”란 의사 또는 치과의사 자격을 가진 사람으로서 제34조에 따라 병역판정검사전담의사로 편입되어 신체검사업무 등에 복무하는 사람을 말한다."⟩

/-- 제2조제1항제15호. 정의 선언. -/
def «정의».«공중방역수의사» : LegalTerm .conscription :=
  ⟨"공중방역수의사", "제2조제1항제15호", "“공중방역수의사”란 수의사 자격을 가진 사람으로서 「공중방역수의사에 관한 법률」에서 정하는 바에 따라 가축방역업무에 복무하는 사람을 말한다."⟩

/-- 제2조제1항제16호. 정의 선언. -/
def «정의».«전문연구요원» : LegalTerm .conscription :=
  ⟨"전문연구요원", "제2조제1항제16호", "“전문연구요원”이란 학문과 기술의 연구를 위하여 제36조에 따라 전문연구요원(專門硏究要員)으로 편입되어 해당 전문 분야의 연구업무에 복무하는 사람을 말한다."⟩

/-- 제2조제1항제17호. 정의 선언. -/
def «정의».«산업기능요원» : LegalTerm .conscription :=
  ⟨"산업기능요원", "제2조제1항제17호", "“산업기능요원”이란 산업을 육성하고 지원하기 위하여 제36조에 따라 산업기능요원(産業技能要員)으로 편입되어 해당 분야에 복무하는 사람을 말한다."⟩

/-- 제2조제1항제17호의2. 정의 선언. -/
def «정의».«대체복무요원» : LegalTerm .conscription :=
  ⟨"대체복무요원", "제2조제1항제17호의2", "“대체복무요원”이란 대체역으로 편입된 사람으로서 「대체역의 편입 및 복무 등에 관한 법률」에 따른 대체복무기관에 소집되어 공익 분야에 복무하는 사람을 말한다."⟩

/-- 제2조제1항제18호. 정의 선언. -/
def «정의».«병역지정업체» : LegalTerm .conscription :=
  ⟨"병역지정업체", "제2조제1항제18호", "“병역지정업체”란 전문연구요원이나 산업기능요원이 복무할 업체로서 다음 각 목의 업체를 말한다.\n가. 제36조에 따라 병무청장이 선정한 연구기관, 기간산업체 및 방위산업체\n나. 「농어업경영체 육성 및 지원에 관한 법률」 제19조에 따른 농업회사법인(이하 “농업회사법인”이라 한다)\n다. 「농업기계화 촉진법」 제11조제2항에 따른 농업기계의 사후관리업체(이하 “사후관리업체”라 한다)"⟩

/-- 제2조제1항제19호. 정의 선언. -/
def «정의».«공공단체» : LegalTerm .conscription :=
  ⟨"공공단체", "제2조제1항제19호", "“공공단체”란 공익목적을 수행하기 위하여 법률에 따라 설치된 법인 또는 단체로서 대통령령으로 정하는 법인 또는 단체를 말한다."⟩

/-- 제2조제2항. 정의 선언. -/
def «정의».«○○세부터» : LegalTerm .conscription :=
  ⟨"○○세부터", "제2조제2항", "이 법에서 병역의무의 이행시기를 연령으로 표시한 경우 “○○세부터”란 그 연령이 되는 해의 1월 1일부터를, “○○세까지”란 그 연령이 되는 해의 12월 31일까지를 말한다."⟩

/-- 제2조제2항. 정의 선언. -/
def «정의».«○○세까지» : LegalTerm .conscription :=
  ⟨"○○세까지", "제2조제2항", "이 법에서 병역의무의 이행시기를 연령으로 표시한 경우 “○○세부터”란 그 연령이 되는 해의 1월 1일부터를, “○○세까지”란 그 연령이 되는 해의 12월 31일까지를 말한다."⟩

/-- 제12조제2항. 설치 선언. -/
def «설치».«심의위원회» : Institution .conscription :=
  ⟨"심의위원회", "제12조제2항", .optional, "제1항에 따른 신체등급판정의 정확성을 심의하기 위하여 병무청ㆍ지방병무청과 신체등급판정 사무를 담당하는 병무청 소속기관에 신체등급판정 심의위원회를 둘 수 있다."⟩

/-- 제58조제7항. 설치 선언. -/
def «설치».«군종장교운영심사위원회» : Institution .conscription :=
  ⟨"군종장교운영심사위원회", "제58조제7항", .required, "제1항에 따른 군종 분야 병적편입 대상 종교의 선정 및 군종 분야 현역장교의 선발 등에 관한 사항을 심의하기 위하여 국방부에 군종장교운영심사위원회를 두며, 그 구성 및 운영 등에 필요한 사항은 대통령령으로 정한다."⟩

/-- 제81조의2제2항. 설치 선언. -/
def «설치».«병역의무기피공개심의위원회» : Institution .conscription :=
  ⟨"병역의무기피공개심의위원회", "제81조의2제2항", .required, "제1항에 따라 공개하는 인적사항과 병역의무 기피ㆍ면탈 및 감면 사항 등에 대한 공개 여부를 심의하기 위하여 관할 지방병무청(지방병무청지청을 포함한다. 이하 이 조에서 같다)에 병역의무기피공개심의위원회(이하 이 조에서 “위원회”라 한다)를 둔다."⟩

/-- 제83조의2제1항. 설치 선언. -/
def «설치».«중앙병무사범방지대책위원회» : Institution .conscription :=
  ⟨"중앙병무사범방지대책위원회", "제83조의2제1항", .required, "전시ㆍ사변이나 동원령이 선포된 경우에는 제84조부터 제89조까지, 제89조의2, 제89조의3, 제90조부터 제92조까지, 제92조의2, 제93조 및 제94조에 규정된 죄를 지은 병역기피자, 행방불명자, 그 밖의 병무사범의 발생예방과 단속 등에 관련된 다음 각 호의 사항을 심의하기 위하여 병무청에 중앙병무사범방지대책위원회를 두고, 특별시ㆍ광역시 또는 도ㆍ특별자치도에 지방병무사범방지대책위원회를 둔다.\n1. 병역기피 및 면탈행위(免脫行爲)의 예방과 단속\n2. 병역의무자 중 행방불명자의 조사 및 처리\n3. 전문연구요원 및 산업기능요원의 편입ㆍ복무의무 위반 등의 단속 및 점검\n4. 고용금지 및 복직보장 위반 등의 단속 및 지도\n5. 병역의무와 관련되는 가족관계등록 및 주민등록에 관한 사항\n6. 그 밖의 병무사범 예방ㆍ단속에 관한 사항"⟩

/-- 제83조의2제1항. 설치 선언. -/
def «설치».«지방병무사범방지대책위원회» : Institution .conscription :=
  ⟨"지방병무사범방지대책위원회", "제83조의2제1항", .required, "전시ㆍ사변이나 동원령이 선포된 경우에는 제84조부터 제89조까지, 제89조의2, 제89조의3, 제90조부터 제92조까지, 제92조의2, 제93조 및 제94조에 규정된 죄를 지은 병역기피자, 행방불명자, 그 밖의 병무사범의 발생예방과 단속 등에 관련된 다음 각 호의 사항을 심의하기 위하여 병무청에 중앙병무사범방지대책위원회를 두고, 특별시ㆍ광역시 또는 도ㆍ특별자치도에 지방병무사범방지대책위원회를 둔다.\n1. 병역기피 및 면탈행위(免脫行爲)의 예방과 단속\n2. 병역의무자 중 행방불명자의 조사 및 처리\n3. 전문연구요원 및 산업기능요원의 편입ㆍ복무의무 위반 등의 단속 및 점검\n4. 고용금지 및 복직보장 위반 등의 단속 및 지도\n5. 병역의무와 관련되는 가족관계등록 및 주민등록에 관한 사항\n6. 그 밖의 병무사범 예방ㆍ단속에 관한 사항"⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제6조제2항. 병역의무 이행일 전 통지서 송달 기한과 병력동원훈련 등 대통령령상 특례. -/
abbrev serviceNotice (prescribedCase : Prop) (daysBeforeDuty : Nat) : Prop :=
  (¬prescribedCase → daysBeforeDuty ≥ 30) ∧ (prescribedCase → daysBeforeDuty ≥ 7)

/-- 제6조제3항. 천재지변·전시·사변 등 불가피한 사유로 대통령령이 실제로 기한을
달리 정한 경우에만 제2항 대신 그 기한을 적용한다. -/
abbrev noticeDeadline (prescribedCase unavoidableCase : Prop) (overrideDays : Option Nat)
    (daysBeforeDuty : Nat) : Prop :=
  match overrideDays with
  | none => serviceNotice prescribedCase daysBeforeDuty
  | some days => unavoidableCase ∧ daysBeforeDuty ≥ days

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조제4항. 병역의무 중 ‘6년 이상’. -/
abbrev bound3p4 (years : Nat) : Prop :=
  years ≥ 6

/-- 제9조제1항. 병역준비역 편입자의 조사 중 ‘매년’의 주기. -/
abbrev annual9p1 (years : Nat) : Prop :=
  years = 1

/-- 제9조제2항. 병역준비역 편입자의 조사 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation9p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제9조제2항제1호. 병역준비역 편입자의 조사 중 ‘매년’의 주기. -/
abbrev annual9p2i1 (years : Nat) : Prop :=
  years = 1

/-- 제10조제1항. 병역판정검사 대상자의 조사 중 ‘매년’의 주기. -/
abbrev annual10p1 (years : Nat) : Prop :=
  years = 1

/-- 제12조제3항. 신체등급의 판정 중 ‘2년 이내’. -/
abbrev bound12p3 (years : Nat) : Prop :=
  years ≤ 2

/-- 제13조의2제1항. 자격ㆍ면허 등 자료의 제출 요구 등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation13s2p1 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제18조제4항. 현역의 복무 중 각 호의 결합(어느 하나). -/
abbrev anyItem18p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제18조제5항. 현역의 복무 중 ‘6개월 이내’. -/
abbrev bound18p5 (months : Nat) : Prop :=
  months ≤ 6

/-- 제18조제5항. 현역의 복무 중 ‘6개월 이하’. -/
abbrev bound18p5n2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제18조제6항. 현역의 복무 중 ‘3개월 이내’. -/
abbrev bound18p6 (months : Nat) : Prop :=
  months ≤ 3

/-- 제19조제1항제1호. 현역 복무기간의 조정 중 ‘6개월 이내’. -/
abbrev bound19p1i1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제19조제1항제2호. 현역 복무기간의 조정 중 ‘3개월 이내’. -/
abbrev bound19p1i2 (months : Nat) : Prop :=
  months ≤ 3

/-- 제19조제1항제3호. 현역 복무기간의 조정 중 ‘6개월 이내’. -/
abbrev bound19p1i3 (months : Nat) : Prop :=
  months ≤ 6

/-- 제20조제1항. 현역병의 모집 중 ‘18세 이상’. -/
abbrev bound20p1 (age : Nat) : Prop :=
  age ≥ 18

/-- 제20조의2제2항. 임기제부사관제의 운영 중 각 호의 결합(어느 하나). -/
abbrev anyItem20s2p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제20조의3제4항. 임기제부사관 전문인력 양성기관의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem20s3p4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제21조의2제1항. 승선근무예비역의 편입 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem21s2p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제23조의3. 승선근무예비역의 신상변동 통보 중 각 호의 결합(어느 하나). -/
abbrev anyItem23s3 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제23조의3. 승선근무예비역의 신상변동 통보 중 ‘14일 이내’. -/
abbrev bound23s3 (days : Nat) : Prop :=
  days ≤ 14

/-- 제23조의3제5호. 승선근무예비역의 신상변동 통보 중 ‘5년 이내’. -/
abbrev bound23s3i5 (years : Nat) : Prop :=
  years ≤ 5

/-- 제23조의4제1항. 승선근무예비역의 편입취소 및 의무부과 중 각 호의 결합(어느 하나). -/
abbrev anyItem23s4p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제23조의4제1항제3호. 승선근무예비역의 편입취소 및 의무부과 중 ‘5년 이내’. -/
abbrev bound23s4p1i3 (years : Nat) : Prop :=
  years ≤ 5

/-- 제23조의4제2항. 승선근무예비역의 편입취소 및 의무부과 중 ‘6개월 미만’. -/
abbrev bound23s4p2 (months : Nat) : Prop :=
  months < 6

/-- 제23조의5제1항. 승선근무예비역의 실태조사 등 중 ‘매년’의 주기. -/
abbrev annual23s5p1 (years : Nat) : Prop :=
  years = 1

/-- 제23조의5제2항. 승선근무예비역의 실태조사 등 중 ‘1회 이상’. -/
abbrev bound23s5p2 (times : Nat) : Prop :=
  times ≥ 1

/-- 제25조제1항. 추천에 의한 전환복무 중 각 호의 결합(어느 하나). -/
abbrev anyItem25p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제25조제3항. 추천에 의한 전환복무 중 각 호의 결합(어느 하나). -/
abbrev anyItem25p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제26조제1항. 사회복무요원의 업무 및 소집 대상 중 각 호의 결합(어느 하나). -/
abbrev anyItem26p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제31조의3제1항. 사회복무요원의 분할복무 중 각 호의 결합(어느 하나). -/
abbrev anyItem31s3p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제32조제1항. 사회복무요원의 신상변동 통보 중 각 호의 결합(어느 하나). -/
abbrev anyItem32p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제32조제1항. 사회복무요원의 신상변동 통보 중 ‘14일 이내’. -/
abbrev bound32p1 (days : Nat) : Prop :=
  days ≤ 14

/-- 제32조제2항. 사회복무요원의 신상변동 통보 중 ‘14일 이내’. -/
abbrev bound32p2 (days : Nat) : Prop :=
  days ≤ 14

/-- 제32조제4항. 사회복무요원의 신상변동 통보 중 ‘14일 이내’. -/
abbrev bound32p4 (days : Nat) : Prop :=
  days ≤ 14

/-- 제32조의2제1항. 수사기관의 수사 개시ㆍ종료 통보 등 중 ‘10일 이내’. -/
abbrev bound32s2p1 (days : Nat) : Prop :=
  days ≤ 10

/-- 제33조제2항. 사회복무요원의 연장복무 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem33p2 (item1 item2 item3 item3s2 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item3s2 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제33조의2제3항. 복무기본교육 및 직무교육 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem33s2p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제33조의7제1항. 예술ㆍ체육요원의 편입 중 각 호의 결합(어느 하나). -/
abbrev anyItem33s7p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제33조의9. 예술ㆍ체육요원의 신상변동 통보 중 ‘14일 이내’. -/
abbrev bound33s9 (days : Nat) : Prop :=
  days ≤ 14

/-- 제33조의10제2항. 예술ㆍ체육요원의 연장복무 및 편입취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem33s10p2 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제33조의10제4항. 예술ㆍ체육요원의 연장복무 및 편입취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem33s10p4 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제33조의10제4항제7호. 예술ㆍ체육요원의 연장복무 및 편입취소 등 중 ‘1년 이내’. -/
abbrev bound33s10p4i7 (years : Nat) : Prop :=
  years ≤ 1

/-- 제33조의10제5항. 예술ㆍ체육요원의 연장복무 및 편입취소 등 중 ‘6개월 미만’. -/
abbrev bound33s10p5 (months : Nat) : Prop :=
  months < 6

/-- 제34조제1항. 공중보건의사 등의 편입 중 각 호의 결합(어느 하나). -/
abbrev anyItem34p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제34조의3. 병역판정검사전담의사의 신분 박탈 중 각 호의 결합(어느 하나). -/
abbrev anyItem34s3 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제34조의3제3호. 병역판정검사전담의사의 신분 박탈 중 ‘8일 이상’. -/
abbrev bound34s3i3 (days : Nat) : Prop :=
  days ≥ 8

/-- 제34조의3제4호. 병역판정검사전담의사의 신분 박탈 중 ‘1년 이내’. -/
abbrev bound34s3i4 (years : Nat) : Prop :=
  years ≤ 1

/-- 제34조의3제4호. 병역판정검사전담의사의 신분 박탈 중 ‘3개월 이내’. -/
abbrev bound34s3i4n2 (months : Nat) : Prop :=
  months ≤ 3

/-- 제34조의4제3항. 병역판정검사전담의사의 복무기간 연장 등 중 ‘1개월 이상’. -/
abbrev bound34s4p3 (months : Nat) : Prop :=
  months ≥ 1

/-- 제34조의4제4항. 병역판정검사전담의사의 복무기간 연장 등 중 ‘7일 이내’. -/
abbrev bound34s4p4 (days : Nat) : Prop :=
  days ≤ 7

/-- 제34조의4제4항. 병역판정검사전담의사의 복무기간 연장 등 중 ‘3분의 1 이하’. -/
abbrev ratio34s4p4 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≤ 1 * base

/-- 제34조의6제1항. 공익법무관의 편입 중 각 호의 결합(어느 하나). -/
abbrev anyItem34s6p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제34조의7제1항. 공중방역수의사의 편입 중 각 호의 결합(어느 하나). -/
abbrev anyItem34s7p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제35조제1항. 공중보건의사 등의 신상변동 통보 및 처리 중 각 호의 결합(어느 하나). -/
abbrev anyItem35p1 (item1 item2 item3 item4 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item6

/-- 제35조제1항. 공중보건의사 등의 신상변동 통보 및 처리 중 ‘14일 이내’. -/
abbrev bound35p1 (days : Nat) : Prop :=
  days ≤ 14

/-- 제35조제1항제3호. 공중보건의사 등의 신상변동 통보 및 처리 중 ‘8일 이상’. -/
abbrev bound35p1i3 (days : Nat) : Prop :=
  days ≥ 8

/-- 제35조제1항제4호. 공중보건의사 등의 신상변동 통보 및 처리 중 ‘7일 이내’. -/
abbrev bound35p1i4 (days : Nat) : Prop :=
  days ≤ 7

/-- 제35조제3항. 공중보건의사 등의 신상변동 통보 및 처리 중 ‘6개월 미만’. -/
abbrev bound35p3 (months : Nat) : Prop :=
  months < 6

/-- 제35조의2제1항. 공익법무관의 신상변동 통보 및 처리 중 각 호의 결합(어느 하나). -/
abbrev anyItem35s2p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제35조의2제1항. 공익법무관의 신상변동 통보 및 처리 중 ‘14일 이내’. -/
abbrev bound35s2p1 (days : Nat) : Prop :=
  days ≤ 14

/-- 제35조의2제1항제3호. 공익법무관의 신상변동 통보 및 처리 중 ‘8일 이상’. -/
abbrev bound35s2p1i3 (days : Nat) : Prop :=
  days ≥ 8

/-- 제35조의2제1항제4호. 공익법무관의 신상변동 통보 및 처리 중 ‘7일 이내’. -/
abbrev bound35s2p1i4 (days : Nat) : Prop :=
  days ≤ 7

/-- 제35조의2제3항. 공익법무관의 신상변동 통보 및 처리 중 ‘6개월 미만’. -/
abbrev bound35s2p3 (months : Nat) : Prop :=
  months < 6

/-- 제35조의3제1항. 공중방역수의사의 신상변동 통보 및 처리 중 각 호의 결합(어느 하나). -/
abbrev anyItem35s3p1 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제35조의3제1항. 공중방역수의사의 신상변동 통보 및 처리 중 ‘14일 이내’. -/
abbrev bound35s3p1 (days : Nat) : Prop :=
  days ≤ 14

/-- 제35조의3제1항제6호. 공중방역수의사의 신상변동 통보 및 처리 중 ‘7일 이내’. -/
abbrev bound35s3p1i6 (days : Nat) : Prop :=
  days ≤ 7

/-- 제35조의3제1항제7호. 공중방역수의사의 신상변동 통보 및 처리 중 ‘7일 이내’. -/
abbrev bound35s3p1i7 (days : Nat) : Prop :=
  days ≤ 7

/-- 제35조의3제2항. 공중방역수의사의 신상변동 통보 및 처리 중 ‘6개월 미만’. -/
abbrev bound35s3p2 (months : Nat) : Prop :=
  months < 6

/-- 제36조제5항. 병역지정업체의 선정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem36p5 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제37조제1항. 전문연구요원 편입 대상 중 각 호의 결합(어느 하나). -/
abbrev anyItem37p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제37조제3항. 전문연구요원 편입 대상 중 ‘2년 이내’. -/
abbrev bound37p3 (years : Nat) : Prop :=
  years ≤ 2

/-- 제37조제4항. 전문연구요원 편입 대상 중 ‘2년 이내’. -/
abbrev bound37p4 (years : Nat) : Prop :=
  years ≤ 2

/-- 제38조제1항. 산업기능요원 편입 대상 중 각 호의 결합(어느 하나). -/
abbrev anyItem38p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제40조. 전문연구요원과 산업기능요원의 신상변동 통보 중 각 호의 결합(어느 하나). -/
abbrev anyItem40 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제40조. 전문연구요원과 산업기능요원의 신상변동 통보 중 ‘14일 이내’. -/
abbrev bound40 (days : Nat) : Prop :=
  days ≤ 14

/-- 제40조제3호. 전문연구요원과 산업기능요원의 신상변동 통보 중 ‘8일 이상’. -/
abbrev bound40i3 (days : Nat) : Prop :=
  days ≥ 8

/-- 제41조제1항. 전문연구요원과 산업기능요원의 편입취소 및 의무부과 중 각 호의 결합(어느 하나). -/
abbrev anyItem41p1 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제41조제2항. 전문연구요원과 산업기능요원의 편입취소 및 의무부과 중 각 호의 결합(어느 하나). -/
abbrev anyItem41p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제41조제2항제3호. 전문연구요원과 산업기능요원의 편입취소 및 의무부과 중 ‘8일 미만’. -/
abbrev bound41p2i3 (days : Nat) : Prop :=
  days < 8

/-- 제41조제3항. 전문연구요원과 산업기능요원의 편입취소 및 의무부과 중 ‘6개월 미만’. -/
abbrev bound41p3 (months : Nat) : Prop :=
  months < 6

/-- 제42조제1항. 사회복무요원 등의 복무기간 조정 중 각 호의 결합(어느 하나). -/
abbrev anyItem42p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제43조제1항. 사회복무요원 등의 실태조사 등 중 ‘매년’의 주기. -/
abbrev annual43p1 (years : Nat) : Prop :=
  years = 1

/-- 제47조제1항. 병력동원소집 입영신체검사 및 귀가 중 ‘2일 이내’. -/
abbrev bound47p1 (days : Nat) : Prop :=
  days ≤ 2

/-- 제47조제2항. 병력동원소집 입영신체검사 및 귀가 중 ‘15일 이상’. -/
abbrev bound47p2 (days : Nat) : Prop :=
  days ≥ 15

/-- 제49조제1항. 병력동원훈련소집 대상 등 중 ‘30일 이내’. -/
abbrev bound49p1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제49조제1항. 병력동원훈련소집 대상 등 중 ‘180일 이내’. -/
abbrev bound49p1n2 (days : Nat) : Prop :=
  days ≤ 180

/-- 제51조제1항. 병력동원훈련소집 입영신체검사 및 귀가 중 ‘2일 이내’. -/
abbrev bound51p1 (days : Nat) : Prop :=
  days ≤ 2

/-- 제52조제2항. 병력동원훈련소집된 사람의 복무 중 ‘3분의 1 이상’. -/
abbrev ratio52p2 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 1 * base

/-- 제53조제1항. 전시근로소집 대상 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem53p1 (item1 item2 item2s2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item2s2 ∨ item3

/-- 제53조제2항. 전시근로소집 대상 등 중 ‘2일 이내’. -/
abbrev bound53p2 (days : Nat) : Prop :=
  days ≤ 2

/-- 제55조제1항. 군사교육소집 대상 등 중 ‘60일 이내’. -/
abbrev bound55p1 (days : Nat) : Prop :=
  days ≤ 60

/-- 제55조제2항. 군사교육소집 대상 등 중 ‘120일 이내’. -/
abbrev bound55p2 (days : Nat) : Prop :=
  days ≤ 120

/-- 제56조제2항. 입영신체검사 및 복무 등 중 ‘15일 이상’. -/
abbrev bound56p2 (days : Nat) : Prop :=
  days ≥ 15

/-- 제56조제2항. 입영신체검사 및 복무 등 중 ‘7일 이상’. -/
abbrev bound56p2n2 (days : Nat) : Prop :=
  days ≥ 7

/-- 제58조제1항. 의무ㆍ법무ㆍ군종ㆍ수의장교 등의 병적 편입 중 각 호의 결합(어느 하나). -/
abbrev anyItem58p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제58조제2항. 의무ㆍ법무ㆍ군종ㆍ수의장교 등의 병적 편입 중 각 호의 결합(어느 하나). -/
abbrev anyItem58p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제58조제5항. 의무ㆍ법무ㆍ군종ㆍ수의장교 등의 병적 편입 중 ‘15일 이상’. -/
abbrev bound58p5 (days : Nat) : Prop :=
  days ≥ 15

/-- 제58조제5항. 의무ㆍ법무ㆍ군종ㆍ수의장교 등의 병적 편입 중 ‘15일 이상’. -/
abbrev bound58p5n2 (days : Nat) : Prop :=
  days ≥ 15

/-- 제58조제6항. 의무ㆍ법무ㆍ군종ㆍ수의장교 등의 병적 편입 중 ‘3개월 미만’. -/
abbrev bound58p6 (months : Nat) : Prop :=
  months < 3

/-- 제59조. 5급 공개경쟁 채용시험 합격자 등의 기본병과장교 병적 편입 중 각 호의 결합(어느 하나). -/
abbrev anyItem59 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제60조제1항. 병역판정검사 및 입영 등의 연기 중 각 호의 결합(어느 하나). -/
abbrev anyItem60p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제60조제2항. 병역판정검사 및 입영 등의 연기 중 각 호의 결합(어느 하나). -/
abbrev anyItem60p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제61조제3항. 의무이행일의 연기 중 각 호의 결합(어느 하나). -/
abbrev anyItem61p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제65조제7항. 병역처분 변경 등 중 ‘3년 이상’. -/
abbrev bound65p7 (years : Nat) : Prop :=
  years ≥ 3

/-- 제65조제8항. 병역처분 변경 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem65p8 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제67조제2항. 병력동원소집 또는 전시근로소집 순위의 후순위 조정 중 ‘14일 이내’. -/
abbrev bound67p2 (days : Nat) : Prop :=
  days ≤ 14

/-- 제69조제1항. 거주지이동 신고 등 중 ‘14일 이내’. -/
abbrev bound69p1 (days : Nat) : Prop :=
  days ≤ 14

/-- 제70조제1항. 국외여행의 허가 및 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem70p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제71조제2항. 입영의무 등의 감면 중 ‘36세 이상’. -/
abbrev bound71p2 (age : Nat) : Prop :=
  age ≥ 36

/-- 제74조의2제2항. 채용 시의 우대 등 중 ‘6개월 이내’. -/
abbrev bound74s2p2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제75조제1항. 보상 및 치료 중 각 호의 결합(어느 하나). -/
abbrev anyItem75p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제75조제6항. 보상 및 치료 중 각 호의 결합(어느 하나). -/
abbrev anyItem75p6 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제75조의3제2항. 보험가입 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem75s3p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제75조의3제3항. 보험가입 등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation75s3p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제76조제1항. 병역의무 불이행자에 대한 제재 중 각 호의 결합(어느 하나). -/
abbrev anyItem76p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제77조의2제1항. 확인신체검사 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem77s2p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제77조의4제1항. 공직자 등의 병적 관리 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem77s4p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제77조의4제2항. 공직자 등의 병적 관리 등 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation77s4p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제77조의4제3항. 공직자 등의 병적 관리 등 중 ‘14일 이내’. -/
abbrev bound77s4p3 (days : Nat) : Prop :=
  days ≤ 14

/-- 제77조의6제1항. 병역판정검사 결과 등의 공개 중 ‘매년’의 주기. -/
abbrev annual77s6p1 (years : Nat) : Prop :=
  years = 1

/-- 제77조의6제2항. 병역판정검사 결과 등의 공개 중 각 호의 결합(모두). -/
abbrev allItems77s6p2 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7

/-- 제79조제3항. 여비 등의 국고부담 중 각 호의 결합(어느 하나). -/
abbrev anyItem79p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제81조제2항. 병무사범의 예방 및 단속 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation81p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제81조의2제1항. 병역의무 기피자의 인적사항 등의 공개 중 각 호의 결합(어느 하나). -/
abbrev anyItem81s2p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제83조제1항제3호. 전시특례 중 ‘40세 이하’. -/
abbrev bound83p1i3 (age : Nat) : Prop :=
  age ≤ 40

/-- 제83조제1항제6호. 전시특례 중 ‘40세 이하’. -/
abbrev bound83p1i6 (age : Nat) : Prop :=
  age ≤ 40

/-- 제83조제1항제7호. 전시특례 중 ‘40세 이하’. -/
abbrev bound83p1i7 (age : Nat) : Prop :=
  age ≤ 40

/-- 제83조제2항제7호. 전시특례 중 ‘7일 이내’. -/
abbrev bound83p2i7 (days : Nat) : Prop :=
  days ≤ 7

/-- 제84조제1항. 신상변동 통보 불이행 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem84p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제84조제1항. 신상변동 통보 불이행 등 중 ‘6개월 이하’. -/
abbrev bound84p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제84조제1항. 신상변동 통보 불이행 등 중 ‘2천만원 이하’(원 단위). -/
abbrev amount84p1 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제84조제2항. 신상변동 통보 불이행 등 중 ‘200만원 이하’(원 단위). -/
abbrev amount84p2 (won : Nat) : Prop :=
  won ≤ 2000000

/-- 제85조. 병역의무부과 통지서 수령 거부 중 ‘6개월 이하’. -/
abbrev bound85 (months : Nat) : Prop :=
  months ≤ 6

/-- 제85조. 병역의무부과 통지서 수령 거부 중 ‘500만원 이하’(원 단위). -/
abbrev amount85 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제86조. 도망ㆍ신체손상 등 중 ‘1년 이상 5년 이하’. -/
abbrev bound86 (years : Nat) : Prop :=
  years ≥ 1 ∧ years ≤ 5

/-- 제87조제1항. 병역판정검사의 기피 등 중 ‘1년 이상 3년 이하’. -/
abbrev bound87p1 (years : Nat) : Prop :=
  years ≥ 1 ∧ years ≤ 3

/-- 제87조제3항. 병역판정검사의 기피 등 중 ‘6개월 이하’. -/
abbrev bound87p3 (months : Nat) : Prop :=
  months ≤ 6

/-- 제87조의2. 병역의무 기피ㆍ감면 등 관련 정보의 게시ㆍ유통금지 위반 중 ‘2년 이하’. -/
abbrev bound87s2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제87조의2. 병역의무 기피ㆍ감면 등 관련 정보의 게시ㆍ유통금지 위반 중 ‘2천만원 이하’(원 단위). -/
abbrev amount87s2 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제88조제1항. 입영의 기피 등 중 ‘3년 이하’. -/
abbrev bound88p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제88조제1항. 입영의 기피 등 중 ‘6개월 이하’. -/
abbrev bound88p1n2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제88조제1항. 입영의 기피 등 중 ‘500만원 이하’(원 단위). -/
abbrev amount88p1 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제88조제2항. 입영의 기피 등 중 ‘1년 이상 3년 이하’. -/
abbrev bound88p2 (years : Nat) : Prop :=
  years ≥ 1 ∧ years ≤ 3

/-- 제88조제2항. 입영의 기피 등 중 ‘1년 이하’. -/
abbrev bound88p2n2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제88조의2. 대체역 편입의 허위 중 ‘1년 이상 5년 이하’. -/
abbrev bound88s2 (years : Nat) : Prop :=
  years ≥ 1 ∧ years ≤ 5

/-- 제89조. 사회복무요원 등의 대리복무 중 ‘1년 이상 3년 이하’. -/
abbrev bound89 (years : Nat) : Prop :=
  years ≥ 1 ∧ years ≤ 3

/-- 제89조의2. 사회복무요원 등의 복무이탈 중 각 호의 결합(어느 하나). -/
abbrev anyItem89s2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제89조의2. 사회복무요원 등의 복무이탈 중 ‘3년 이하’. -/
abbrev bound89s2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제89조의2제1호. 사회복무요원 등의 복무이탈 중 ‘8일 이상’. -/
abbrev bound89s2i1 (days : Nat) : Prop :=
  days ≥ 8

/-- 제89조의2제2호. 사회복무요원 등의 복무이탈 중 ‘8일 이상’. -/
abbrev bound89s2i2 (days : Nat) : Prop :=
  days ≥ 8

/-- 제89조의2제3호. 사회복무요원 등의 복무이탈 중 ‘8일 이상’. -/
abbrev bound89s2i3 (days : Nat) : Prop :=
  days ≥ 8

/-- 제89조의2제4호. 사회복무요원 등의 복무이탈 중 ‘8일 이상’. -/
abbrev bound89s2i4 (days : Nat) : Prop :=
  days ≥ 8

/-- 제89조의2제5호. 사회복무요원 등의 복무이탈 중 ‘8일 이상’. -/
abbrev bound89s2i5 (days : Nat) : Prop :=
  days ≥ 8

/-- 제89조의3. 사회복무요원 등의 복무의무 위반 중 각 호의 결합(어느 하나). -/
abbrev anyItem89s3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제89조의3. 사회복무요원 등의 복무의무 위반 중 ‘1년 이하’. -/
abbrev bound89s3 (years : Nat) : Prop :=
  years ≤ 1

/-- 제89조의3제1호. 사회복무요원 등의 복무의무 위반 중 ‘2회 이상’. -/
abbrev bound89s3i1 (times : Nat) : Prop :=
  times ≥ 2

/-- 제89조의3제2호. 사회복무요원 등의 복무의무 위반 중 ‘4회 이상’. -/
abbrev bound89s3i2 (times : Nat) : Prop :=
  times ≥ 4

/-- 제89조의3제3호. 사회복무요원 등의 복무의무 위반 중 ‘8회 이상’. -/
abbrev bound89s3i3 (times : Nat) : Prop :=
  times ≥ 8

/-- 제89조의4. 사회복무요원의 개인정보 유출 또는 이용 중 ‘5년 이하’. -/
abbrev bound89s4 (years : Nat) : Prop :=
  years ≤ 5

/-- 제89조의4. 사회복무요원의 개인정보 유출 또는 이용 중 ‘5천만원 이하’(원 단위). -/
abbrev amount89s4 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제90조제1항. 병력동원훈련소집 등의 기피 중 각 호의 결합(어느 하나). -/
abbrev anyItem90p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제90조제1항. 병력동원훈련소집 등의 기피 중 ‘1년 이하’. -/
abbrev bound90p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제90조제1항. 병력동원훈련소집 등의 기피 중 ‘1천만원 이하’(원 단위). -/
abbrev amount90p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제90조제2항. 병력동원훈련소집 등의 기피 중 각 호의 결합(어느 하나). -/
abbrev anyItem90p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제90조제2항. 병력동원훈련소집 등의 기피 중 ‘2년 이하’. -/
abbrev bound90p2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제90조의2. 예비군대체복무 소집된 사람의 복무의무 위반 중 각 호의 결합(어느 하나). -/
abbrev anyItem90s2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제90조의2. 예비군대체복무 소집된 사람의 복무의무 위반 중 ‘1년 이하’. -/
abbrev bound90s2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제91조. 허위증명서 등의 발급 중 ‘1년 이상 10년 이하’. -/
abbrev bound91 (years : Nat) : Prop :=
  years ≥ 1 ∧ years ≤ 10

/-- 제91조. 허위증명서 등의 발급 중 ‘10년 이하’. -/
abbrev bound91n2 (years : Nat) : Prop :=
  years ≤ 10

/-- 제91조의2제1항. 대체역의 허위증명서 등의 발급 중 ‘1년 이상 10년 이하’. -/
abbrev bound91s2p1 (years : Nat) : Prop :=
  years ≥ 1 ∧ years ≤ 10

/-- 제91조의2제1항. 대체역의 허위증명서 등의 발급 중 ‘10년 이하’. -/
abbrev bound91s2p1n2 (years : Nat) : Prop :=
  years ≤ 10

/-- 제91조의2제2항. 대체역의 허위증명서 등의 발급 중 ‘1년 이상 5년 이하’. -/
abbrev bound91s2p2 (years : Nat) : Prop :=
  years ≥ 1 ∧ years ≤ 5

/-- 제91조의2제2항. 대체역의 허위증명서 등의 발급 중 ‘3천만원 이하’(원 단위). -/
abbrev amount91s2p2 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제92조제1항. 전문연구요원 등의 편입 및 복무의무위반 등 중 ‘200만원 이상’(원 단위). -/
abbrev amount92p1 (won : Nat) : Prop :=
  won ≥ 2000000

/-- 제92조제1항. 전문연구요원 등의 편입 및 복무의무위반 등 중 ‘2천만원 이하’(원 단위). -/
abbrev amount92p1n2 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제92조제2항. 전문연구요원 등의 편입 및 복무의무위반 등 중 ‘3년 이하’. -/
abbrev bound92p2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제92조제3항. 전문연구요원 등의 편입 및 복무의무위반 등 중 ‘3년 이하’. -/
abbrev bound92p3 (years : Nat) : Prop :=
  years ≤ 3

/-- 제92조제4항. 전문연구요원 등의 편입 및 복무의무위반 등 중 ‘3년 이하’. -/
abbrev bound92p4 (years : Nat) : Prop :=
  years ≤ 3

/-- 제92조제4항. 전문연구요원 등의 편입 및 복무의무위반 등 중 ‘3천만원 이하’(원 단위). -/
abbrev amount92p4 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제92조제5항. 전문연구요원 등의 편입 및 복무의무위반 등 중 ‘1년 이하’. -/
abbrev bound92p5 (years : Nat) : Prop :=
  years ≤ 1

/-- 제92조제5항. 전문연구요원 등의 편입 및 복무의무위반 등 중 ‘1천만원 이하’(원 단위). -/
abbrev amount92p5 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제92조의2. 복무기관의 복무관리 위반 중 ‘6개월 이하’. -/
abbrev bound92s2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제92조의2. 복무기관의 복무관리 위반 중 ‘2천만원 이하’(원 단위). -/
abbrev amount92s2 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제93조제1항. 고용금지 및 복직보장 위반 등 중 ‘6개월 이하’. -/
abbrev bound93p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제93조제1항. 고용금지 및 복직보장 위반 등 중 ‘200만원 이상’(원 단위). -/
abbrev amount93p1 (won : Nat) : Prop :=
  won ≥ 2000000

/-- 제93조제1항. 고용금지 및 복직보장 위반 등 중 ‘2천만원 이하’(원 단위). -/
abbrev amount93p1n2 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제93조제3항. 고용금지 및 복직보장 위반 등 중 ‘300만원 이상’(원 단위). -/
abbrev amount93p3 (won : Nat) : Prop :=
  won ≥ 3000000

/-- 제93조제3항. 고용금지 및 복직보장 위반 등 중 ‘3천만원 이하’(원 단위). -/
abbrev amount93p3n2 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제93조의2. 병력동원소집등 관련 학업 및 직장 보장의 위반 중 ‘2년 이하’. -/
abbrev bound93s2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제93조의2. 병력동원소집등 관련 학업 및 직장 보장의 위반 중 ‘2천만원 이하’(원 단위). -/
abbrev amount93s2 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제94조제1항. 국외여행허가 의무 위반 중 ‘1년 이상 5년 이하’. -/
abbrev bound94p1 (years : Nat) : Prop :=
  years ≥ 1 ∧ years ≤ 5

/-- 제94조제2항. 국외여행허가 의무 위반 중 ‘3년 이하’. -/
abbrev bound94p2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제95조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem95p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제95조제1항. 과태료 중 ‘2천만원 이하’(원 단위). -/
abbrev amount95p1 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제95조제2항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount95p2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제95조제3항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem95p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제95조제3항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount95p3 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제95조제4항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount95p4 (won : Nat) : Prop :=
  won ≤ 3000000

/-- 제95조제5항. 과태료 중 ‘100만원 이하’(원 단위). -/
abbrev amount95p5 (won : Nat) : Prop :=
  won ≤ 1000000

/-- 제96조. 양벌규정 중 각 호의 결합(어느 하나). -/
abbrev anyItem96 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제96조. 양벌규정 중 ‘300만원 이상’(원 단위). -/
abbrev amount96 (won : Nat) : Prop :=
  won ≥ 3000000

/-- 제96조. 양벌규정 중 ‘3천만원 이하’(원 단위). -/
abbrev amount96n2 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제96조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare96 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제97조. 전시 등에서의 형의 가중 중 ‘7년 이하’. -/
abbrev bound97 (years : Nat) : Prop :=
  years ≤ 7

end KoreanLaw.Conscription
