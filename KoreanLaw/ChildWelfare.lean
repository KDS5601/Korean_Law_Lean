import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 아동복지법 -/

namespace KoreanLaw.ChildWelfare

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제3조제1호. 정의 선언. -/
def «정의».«아동» : LegalTerm .childWelfare :=
  ⟨"아동", "제3조제1호", "“아동”이란 18세 미만인 사람을 말한다."⟩

/-- 제3조제2호. 정의 선언. -/
def «정의».«아동복지» : LegalTerm .childWelfare :=
  ⟨"아동복지", "제3조제2호", "“아동복지”란 아동이 행복한 삶을 누릴 수 있는 기본적인 여건을 조성하고 조화롭게 성장ㆍ발달할 수 있도록 하기 위한 경제적ㆍ사회적ㆍ정서적 지원을 말한다."⟩

/-- 제3조제3호. 정의 선언. -/
def «정의».«보호자» : LegalTerm .childWelfare :=
  ⟨"보호자", "제3조제3호", "“보호자”란 친권자, 후견인, 아동을 보호ㆍ양육ㆍ교육하거나 그러한 의무가 있는 자 또는 업무ㆍ고용 등의 관계로 사실상 아동을 보호ㆍ감독하는 자를 말한다."⟩

/-- 제3조제4호. 정의 선언. -/
def «정의».«보호대상아동» : LegalTerm .childWelfare :=
  ⟨"보호대상아동", "제3조제4호", "“보호대상아동”이란 보호자가 없거나 보호자로부터 이탈된 아동 또는 보호자가 아동을 학대하는 경우 등 그 보호자가 아동을 양육하기에 적당하지 아니하거나 양육할 능력이 없는 경우의 아동을 말한다."⟩

/-- 제3조제5호. 정의 선언. -/
def «정의».«지원대상아동» : LegalTerm .childWelfare :=
  ⟨"지원대상아동", "제3조제5호", "“지원대상아동”이란 아동이 조화롭고 건강하게 성장하는 데에 필요한 기초적인 조건이 갖추어지지 아니하여 사회적ㆍ경제적ㆍ정서적 지원이 필요한 아동을 말한다."⟩

/-- 제3조제6호. 정의 선언. -/
def «정의».«가정위탁» : LegalTerm .childWelfare :=
  ⟨"가정위탁", "제3조제6호", "“가정위탁”이란 보호대상아동의 보호를 위하여 성범죄, 가정폭력, 아동학대, 정신질환 등의 전력이 없는 보건복지부령으로 정하는 기준에 적합한 가정에 보호대상아동을 일정 기간 위탁하는 것을 말한다."⟩

/-- 제3조제7호. 정의 선언. -/
def «정의».«아동학대» : LegalTerm .childWelfare :=
  ⟨"아동학대", "제3조제7호", "“아동학대”란 보호자를 포함한 성인이 아동의 건강 또는 복지를 해치거나 정상적 발달을 저해할 수 있는 신체적ㆍ정신적ㆍ성적 폭력이나 가혹행위를 하는 것과 아동의 보호자가 아동을 유기하거나 방임하는 것을 말한다."⟩

/-- 제3조제7호의2. 정의 선언. -/
def «정의».«아동학대관련범죄» : LegalTerm .childWelfare :=
  ⟨"아동학대관련범죄", "제3조제7호의2", "“아동학대관련범죄”란 다음 각 목의 어느 하나에 해당하는 죄를 말한다.\n가. 「아동학대범죄의 처벌 등에 관한 특례법」 제2조제4호에 따른 아동학대범죄\n나. 아동에 대한 「형법」 제2편제24장 살인의 죄 중 제250조부터 제255조까지의 죄"⟩

/-- 제3조제8호. 정의 선언. -/
def «정의».«피해아동» : LegalTerm .childWelfare :=
  ⟨"피해아동", "제3조제8호", "“피해아동”이란 아동학대로 인하여 피해를 입은 아동을 말한다."⟩

/-- 제3조제8호의2. 정의 선언. -/
def «정의».«아동학대사례관리대상자» : LegalTerm .childWelfare :=
  ⟨"아동학대사례관리대상자", "제3조제8호의2", "“아동학대사례관리대상자”란 특별시장ㆍ광역시장ㆍ도지사ㆍ특별자치도지사(이하 “시ㆍ도지사”라 한다) 또는 시장ㆍ군수ㆍ구청장(자치구의 구청장을 말한다. 이하 같다)이 아동학대로 판단한 사례에서 아동학대를 행한 자를 말한다."⟩

/-- 제3조제10호. 정의 선언. -/
def «정의».«아동복지시설» : LegalTerm .childWelfare :=
  ⟨"아동복지시설", "제3조제10호", "“아동복지시설”이란 제50조에 따라 설치된 시설을 말한다."⟩

/-- 제3조제11호. 정의 선언. -/
def «정의».«아동복지시설 종사자» : LegalTerm .childWelfare :=
  ⟨"아동복지시설 종사자", "제3조제11호", "“아동복지시설 종사자”란 아동복지시설에서 아동의 상담ㆍ지도ㆍ치료ㆍ양육, 그 밖에 아동의 복지에 관한 업무를 담당하는 사람을 말한다."⟩

/-- 제10조제1항. 설치 선언. -/
def «설치».«아동정책조정위원회» : Institution .childWelfare :=
  ⟨"아동정책조정위원회", "제10조제1항", .required, "아동의 권리증진과 건강한 출생 및 성장을 위하여 종합적인 아동정책을 수립하고 관계 부처의 의견을 조정하며 그 정책의 이행을 감독하고 평가하기 위하여 국무총리 소속으로 아동정책조정위원회(이하 “위원회”라 한다)를 둔다."⟩

/-- 제10조제4항. 설치 선언. -/
def «설치».«특별위원회» : Institution .childWelfare :=
  ⟨"특별위원회", "제10조제4항", .optional, "위원회는 아동정책과 관련한 특정 사안을 효율적으로 심의ㆍ의결하기 위하여 특별위원회를 둘 수 있다. 이 경우 제3항에도 불구하고 대통령령으로 정하는 바에 따라 특별위원회의 위원을 달리 구성할 수 있다."⟩

/-- 제12조제1항. 설치 선언. -/
def «설치».«아동복지심의위원회» : Institution .childWelfare :=
  ⟨"아동복지심의위원회", "제12조제1항", .required, "시ㆍ도지사, 시장ㆍ군수ㆍ구청장은 다음 각 호의 사항을 심의하기 위하여 그 소속으로 아동복지심의위원회(이하 “심의위원회”라 한다)를 각각 둔다. 이 경우 제2호부터 제8호까지의 사항에 관한 심의 업무를 효율적으로 수행하기 위하여 대통령령으로 정하는 바에 따라 심의위원회 소속으로 사례결정위원회를 두고, 사례결정위원회의 심의를 거친 사항은 심의위원회의 심의를 거친 사항으로 본다.\n1. 제8조에 따른 시행계획 수립 및 시행에 관한 사항\n2. 제15조에 따른 보호조치에 관한 사항\n3. 제16조에 따른 퇴소조치에 관한 사항\n4. 제16조의3에 따른 보호기간의 연장 및 보호조치의 종료에 관한 사항\n4의2. 제16조의4에 따른 재보호조치 및 보호조치의 종료에 관한 사항\n5. 제18조제1항 각 호에 따른 선고 청구에 관한 사항\n6. 제19조에 따른 아동의 후견인의 선임이나 변경 청구에 관한 사항\n7. 지원대상아동의 선정과 그 지원에 관한 사항\n8. 그 밖에 아동의 보호 및 지원서비스를 위하여 시ㆍ도지사 또는 시장ㆍ군수ㆍ구청장이 필요하다고 인정하는 사항"⟩

/-- 제12조제1항. 설치 선언. -/
def «설치».«사례결정위원회» : Institution .childWelfare :=
  ⟨"사례결정위원회", "제12조제1항", .required, "시ㆍ도지사, 시장ㆍ군수ㆍ구청장은 다음 각 호의 사항을 심의하기 위하여 그 소속으로 아동복지심의위원회(이하 “심의위원회”라 한다)를 각각 둔다. 이 경우 제2호부터 제8호까지의 사항에 관한 심의 업무를 효율적으로 수행하기 위하여 대통령령으로 정하는 바에 따라 심의위원회 소속으로 사례결정위원회를 두고, 사례결정위원회의 심의를 거친 사항은 심의위원회의 심의를 거친 사항으로 본다.\n1. 제8조에 따른 시행계획 수립 및 시행에 관한 사항\n2. 제15조에 따른 보호조치에 관한 사항\n3. 제16조에 따른 퇴소조치에 관한 사항\n4. 제16조의3에 따른 보호기간의 연장 및 보호조치의 종료에 관한 사항\n4의2. 제16조의4에 따른 재보호조치 및 보호조치의 종료에 관한 사항\n5. 제18조제1항 각 호에 따른 선고 청구에 관한 사항\n6. 제19조에 따른 아동의 후견인의 선임이나 변경 청구에 관한 사항\n7. 지원대상아동의 선정과 그 지원에 관한 사항\n8. 그 밖에 아동의 보호 및 지원서비스를 위하여 시ㆍ도지사 또는 시장ㆍ군수ㆍ구청장이 필요하다고 인정하는 사항"⟩

/-- 제22조제6항. 설치 선언. -/
def «설치».«아동학대사례판단위원회» : Institution .childWelfare :=
  ⟨"아동학대사례판단위원회", "제22조제6항", .optional, "시ㆍ도지사 또는 시장ㆍ군수ㆍ구청장은 아동학대사례판단을 위하여 그 소속으로 아동학대사례판단위원회를 둘 수 있다. 이 경우 아동학대사례판단위원회의 조직ㆍ구성 및 운영 등에 필요한 사항은 대통령령으로 정하는 기준에 따라 해당 지방자치단체의 조례로 정한다."⟩

/-- 제29조의9제2항. 설치 선언. -/
def «설치».«아동학대의심사망사건분석특별위원회» : Institution .childWelfare :=
  ⟨"아동학대의심사망사건분석특별위원회", "제29조의9제2항", .optional, "대상 선정 등 아동학대의심사망사건 분석에 관한 사항 및 아동학대로 인한 아동 사망 사건의 재발 방지를 위한 제도 개선에 관한 사항을 심의하기 위하여 위원회에 아동학대의심사망사건분석특별위원회를 둘 수 있다. 이 경우 아동학대의심사망사건분석특별위원회의 구성 및 운영에 관한 사항은 대통령령으로 정한다."⟩

/-- 제41조제1항. 설치 선언. -/
def «설치».«아동자립지원추진협의회» : Institution .childWelfare :=
  ⟨"아동자립지원추진협의회", "제41조제1항", .optional, "보건복지부장관은 지원대상아동의 자립지원 정책을 효율적으로 수행하기 위하여 관계 행정기관의 공무원으로 구성되는 아동자립지원추진협의회를 둘 수 있다."⟩

/-- 제44조의2제1항. 설치 선언. -/
def «설치».«다함께돌봄센터» : Institution .childWelfare :=
  ⟨"다함께돌봄센터", "제44조의2제1항", .optional, "시ㆍ도지사 및 시장ㆍ군수ㆍ구청장은 초등학교의 정규교육 이외의 시간 동안 다음 각 호의 돌봄서비스(이하 “방과 후 돌봄서비스”라 한다)를 실시하기 위하여 다함께돌봄센터를 설치ㆍ운영할 수 있다.\n1. 아동의 안전한 보호\n2. 안전하고 균형 있는 급식 및 간식의 제공\n3. 등ㆍ하교 전후, 야간 또는 긴급상황 발생 시 돌봄서비스 제공\n4. 체험활동 등 교육ㆍ문화ㆍ예술ㆍ체육 프로그램의 연계ㆍ제공\n5. 돌봄 상담, 관련 정보의 제공 및 서비스의 연계\n6. 그 밖에 보건복지부령으로 정하는 방과 후 돌봄서비스의 제공"⟩

/-- 제48조제2항. 설치 선언. -/
def «설치».«가정위탁지원센터» : Institution .childWelfare :=
  ⟨"가정위탁지원센터", "제48조제2항", .qualified, "지방자치단체는 보호대상아동에 대한 가정위탁사업을 활성화하기 위하여 시ㆍ도 및 시ㆍ군ㆍ구에 가정위탁지원센터를 둔다. 다만, 시ㆍ도지사는 조례로 정하는 바에 따라 둘 이상의 시ㆍ군ㆍ구를 통합하여 하나의 가정위탁지원센터를 설치ㆍ운영할 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제3조. 제1호의 아동 연령 기준. -/
abbrev child (age : Nat) : Prop :=
  age < 18

/-- 제5조제2항. 보호자의 신체적ㆍ정신적 고통 부과 금지. -/
abbrev guardianDuty (physicalPain mentalPain : Prop) : Prop :=
  ¬physicalPain ∧ ¬mentalPain

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조제1호. ‘아동’의 정의 중 ‘18세 미만’. -/
abbrev bound3i1 (age : Nat) : Prop :=
  age < 18

/-- 제6조. 어린이날 및 어린이주간 중 ‘매년’의 주기. -/
abbrev annual6 (years : Nat) : Prop :=
  years = 1

/-- 제7조제1항. 아동정책기본계획의 수립 중 ‘5년마다’. -/
abbrev cycle7p1 (years : Nat) : Prop :=
  years = 5

/-- 제7조제2항. 아동정책기본계획의 수립 중 각 호의 결합(모두). -/
abbrev allItems7p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5

/-- 제8조제1항. 연도별 시행계획의 수립ㆍ시행 등 중 ‘매년’의 주기. -/
abbrev annual8p1 (years : Nat) : Prop :=
  years = 1

/-- 제8조제2항. 연도별 시행계획의 수립ㆍ시행 등 중 ‘매년’의 주기. -/
abbrev annual8p2 (years : Nat) : Prop :=
  years = 1

/-- 제9조제2항. 계획수립의 협조 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation9p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제10조제3항. 아동정책조정위원회 중 ‘25명 이내’. -/
abbrev bound10p3 (people : Nat) : Prop :=
  people ≤ 25

/-- 제10조제3항제2호. 아동정책조정위원회 중 ‘15명 이내’. -/
abbrev bound10p3i2 (people : Nat) : Prop :=
  people ≤ 15

/-- 제11조제1항. 아동종합실태조사 중 ‘3년마다’. -/
abbrev cycle11p1 (years : Nat) : Prop :=
  years = 3

/-- 제11조제2항. 아동종합실태조사 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation11p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제15조제6항. 보호조치 중 각 호의 결합(어느 하나). -/
abbrev anyItem15p6 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제15조제6항제1호. 보호조치 중 ‘2회 이상’. -/
abbrev bound15p6i1 (times : Nat) : Prop :=
  times ≥ 2

/-- 제15조제10항. 보호조치 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation15p10 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제15조의2제2항. 아동통합정보시스템의 구축ㆍ운영 중 각 호의 결합(어느 하나). -/
abbrev anyItem15s2p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 item13 item14 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12 ∨ item13 ∨ item14

/-- 제15조의3제1항. 보호대상아동의 양육상황 점검 중 ‘매년’의 주기. -/
abbrev annual15s3p1 (years : Nat) : Prop :=
  years = 1

/-- 제15조의4제1항제2호. 아동보호 사각지대 발굴 및 실태조사 중 ‘6세 미만’. -/
abbrev bound15s4p1i2 (age : Nat) : Prop :=
  age < 6

/-- 제16조의3제3항. 보호기간의 연장 중 각 호의 결합(어느 하나). -/
abbrev anyItem16s3p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제16조의4제1항. 재보호조치 중 각 호의 결합(어느 하나). -/
abbrev anyItem16s4p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제17조. 금지행위 중 각 호의 결합(어느 하나). -/
abbrev anyItem17 (item1 item2 item3 item5 item6 item7 item8 item9 item10 item11 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11

/-- 제18조제1항. 친권상실 선고의 청구 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem18p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제19조제1항. 아동의 후견인의 선임 청구 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem19p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제22조의3제1항. 피해아동 등에 대한 신분조회 등 조치 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation22s3p1 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제23조제1항. 아동학대예방의 날 중 ‘매년’의 주기. -/
abbrev annual23p1 (years : Nat) : Prop :=
  years = 1

/-- 제26조의2제1항. 아동학대 예방교육의 실시 중 ‘1회 이상’. -/
abbrev bound26s2p1 (times : Nat) : Prop :=
  times ≥ 1

/-- 제28조의2제3항. 아동학대정보의 관리 및 제공 중 각 호의 결합(어느 하나). -/
abbrev anyItem28s2p3 (item1 item2 item2s2 item2s3 item3 item4 item4s2 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∨ item2 ∨ item2s2 ∨ item2s3 ∨ item3 ∨ item4 ∨ item4s2 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9

/-- 제29조제7항. 피해아동 및 그 가족 등에 대한 지원 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation29p7 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제29조의4제1항. 취업제한명령을 선고받은 자에 대한 취업 등의 점검ㆍ확인 중 ‘1회 이상’. -/
abbrev bound29s4p1 (times : Nat) : Prop :=
  times ≥ 1

/-- 제29조의5제3항. 취업자의 해임요구 등 중 ‘1개월 이내’. -/
abbrev bound29s5p3 (months : Nat) : Prop :=
  months ≤ 1

/-- 제29조의7제3항. 아동학대 전담의료기관의 지정 중 각 호의 결합(어느 하나). -/
abbrev anyItem29s7p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제29조의9제1항. 아동학대의심사망사건의 사례 분석 중 각 호의 결합(어느 하나). -/
abbrev anyItem29s9p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제29조의10제1항. 아동학대의심사망사건 관련 면담 및 자료 요청 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem29s10p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제29조의10제2항. 아동학대의심사망사건 관련 면담 및 자료 요청 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem29s10p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제29조의10제2항. 아동학대의심사망사건 관련 면담 및 자료 요청 등 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation29s10p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제29조의11제2항. 형사사법정보의 제공 요청 등 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation29s11p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제31조제1항. 아동의 안전에 대한 교육 중 ‘매년’의 주기. -/
abbrev annual31p1 (years : Nat) : Prop :=
  years = 1

/-- 제31조제2항. 아동의 안전에 대한 교육 중 ‘매년’의 주기. -/
abbrev annual31p2 (years : Nat) : Prop :=
  years = 1

/-- 제31조제3항. 아동의 안전에 대한 교육 중 ‘매년’의 주기. -/
abbrev annual31p3 (years : Nat) : Prop :=
  years = 1

/-- 제32조제1항. 아동보호구역에서의 고정형 영상정보처리기기 설치 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem32p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제35조제3항. 건강한 심신의 보존 중 ‘매년’의 주기. -/
abbrev annual35p3 (years : Nat) : Prop :=
  years = 1

/-- 제38조제2항. 자립지원 중 각 호의 결합(어느 하나). -/
abbrev anyItem38p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제38조의2제1항. 자립지원 실태조사 중 ‘3년마다’. -/
abbrev cycle38s2p1 (years : Nat) : Prop :=
  years = 3

/-- 제38조의2제2항. 자립지원 실태조사 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation38s2p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제39조제1항. 자립지원계획의 수립 등 중 ‘15세 이상’. -/
abbrev bound39p1 (age : Nat) : Prop :=
  age ≥ 15

/-- 제39조제1항. 자립지원계획의 수립 등 중 ‘매년’의 주기. -/
abbrev annual39p1 (years : Nat) : Prop :=
  years = 1

/-- 제47조제1항. 아동보호전문기관의 성과평가 등 중 ‘3년마다’. -/
abbrev cycle47p1 (years : Nat) : Prop :=
  years = 3

/-- 제54조의2제1항. 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem54s2p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제54조의2제2항. 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem54s2p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제56조제1항. 시설의 개선, 사업의 정지, 시설의 폐쇄 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem56p1 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제56조제1항. 시설의 개선, 사업의 정지, 시설의 폐쇄 등 중 ‘6개월 이내’. -/
abbrev bound56p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제59조. 비용 보조 중 각 호의 결합(어느 하나). -/
abbrev anyItem59 (item1 item2 item3 item4s2 item4s3 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4s2 ∨ item4s3 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제61조. 보조금의 반환명령 중 각 호의 결합(어느 하나). -/
abbrev anyItem61 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제65조의2제1항. 연차보고서 중 ‘매년’의 주기. -/
abbrev annual65s2p1 (years : Nat) : Prop :=
  years = 1

/-- 제65조의2제2항. 연차보고서 중 각 호의 결합(모두). -/
abbrev allItems65s2p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5

/-- 제65조의2제3항. 연차보고서 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation65s2p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제71조제1항제1호. 벌칙 중 ‘10년 이하’. -/
abbrev bound71p1i1 (years : Nat) : Prop :=
  years ≤ 10

/-- 제71조제1항제1호의2. 벌칙 중 ‘10년 이하’. -/
abbrev bound71p1i1s2 (years : Nat) : Prop :=
  years ≤ 10

/-- 제71조제1항제1호의2. 벌칙 중 ‘1억원 이하’(원 단위). -/
abbrev amount71p1i1s2 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제71조제1항제2호. 벌칙 중 ‘5년 이하’. -/
abbrev bound71p1i2 (years : Nat) : Prop :=
  years ≤ 5

/-- 제71조제1항제2호. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount71p1i2 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제71조제1항제3호. 벌칙 중 ‘3년 이하’. -/
abbrev bound71p1i3 (years : Nat) : Prop :=
  years ≤ 3

/-- 제71조제1항제3호. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount71p1i3 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제71조제1항제4호. 벌칙 중 ‘1년 이하’. -/
abbrev bound71p1i4 (years : Nat) : Prop :=
  years ≤ 1

/-- 제71조제1항제4호. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount71p1i4 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제71조제2항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem71p2 (item1 item1s2 item1s3 item2 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item1s3 ∨ item2

/-- 제71조제2항. 벌칙 중 ‘3년 이하’. -/
abbrev bound71p2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제71조제2항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount71p2 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제71조제3항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem71p3 (item1 item2 item3 item4 item5 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item7

/-- 제71조제3항. 벌칙 중 ‘1년 이하’. -/
abbrev bound71p3 (years : Nat) : Prop :=
  years ≤ 1

/-- 제71조제3항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount71p3 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제74조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare74 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제75조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem75p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제75조제1항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount75p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제75조제1항제2호. 과태료 중 ‘1개월 이내’. -/
abbrev bound75p1i2 (months : Nat) : Prop :=
  months ≤ 1

/-- 제75조제2항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount75p2 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제75조제3항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem75p3 (item1s2 item1s3 item1s4 item1s5 item2 item3 item4 : Prop) : Prop :=
  item1s2 ∨ item1s3 ∨ item1s4 ∨ item1s5 ∨ item2 ∨ item3 ∨ item4

/-- 제75조제3항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount75p3 (won : Nat) : Prop :=
  won ≤ 3000000

end KoreanLaw.ChildWelfare
