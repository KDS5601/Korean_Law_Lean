import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 약사법 -/

namespace KoreanLaw.Pharmaceuticals

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«약사_제2조제1호» : LegalTerm .pharmaceuticals :=
  ⟨"약사", "제2조제1호", "“약사(藥事)”란 의약품ㆍ의약외품의 제조ㆍ조제ㆍ감정(鑑定)ㆍ보관ㆍ수입ㆍ판매[수여(授與)를 포함한다. 이하 같다]와 그 밖의 약학 기술에 관련된 사항을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«약사_제2조제2호» : LegalTerm .pharmaceuticals :=
  ⟨"약사", "제2조제2호", "“약사(藥師)”란 한약에 관한 사항 외의 약사(藥事)에 관한 업무(한약제제에 관한 사항을 포함한다)를 담당하는 자로서, “한약사”란 한약과 한약제제에 관한 약사(藥事) 업무를 담당하는 자로서 각각 보건복지부장관의 면허를 받은 자를 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«약국» : LegalTerm .pharmaceuticals :=
  ⟨"약국", "제2조제3호", "“약국”이란 약사나 한약사가 수여할 목적으로 의약품 조제 업무[약국제제(藥局製劑)를 포함한다]를 하는 장소(그 개설자가 의약품 판매업을 겸하는 경우에는 그 판매업에 필요한 장소를 포함한다)를 말한다. 다만, 의료기관의 조제실은 예외로 한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«의약품» : LegalTerm .pharmaceuticals :=
  ⟨"의약품", "제2조제4호", "“의약품”이란 다음 각 목의 어느 하나에 해당하는 물품을 말한다.\n가. 대한민국약전(大韓民國藥典)에 실린 물품 중 의약외품이 아닌 것\n나. 사람이나 동물의 질병을 진단ㆍ치료ㆍ경감ㆍ처치 또는 예방할 목적으로 사용하는 물품 중 기구ㆍ기계 또는 장치가 아닌 것\n다. 사람이나 동물의 구조와 기능에 약리학적(藥理學的) 영향을 줄 목적으로 사용하는 물품 중 기구ㆍ기계 또는 장치가 아닌 것"⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«한약» : LegalTerm .pharmaceuticals :=
  ⟨"한약", "제2조제5호", "“한약”이란 동물ㆍ식물 또는 광물에서 채취된 것으로 주로 원형대로 건조ㆍ절단 또는 정제된 생약(生藥)을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«한약제제» : LegalTerm .pharmaceuticals :=
  ⟨"한약제제", "제2조제6호", "“한약제제(韓藥製劑)”란 한약을 한방원리에 따라 배합하여 제조한 의약품을 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«의약외품» : LegalTerm .pharmaceuticals :=
  ⟨"의약외품", "제2조제7호", "“의약외품(醫藥外品)”이란 다음 각 목의 어느 하나에 해당하는 물품(제4호나목 또는 다목에 따른 목적으로 사용되는 물품은 제외한다)으로서 식품의약품안전처장이 지정하는 것을 말한다.\n가. 사람이나 동물의 질병을 치료ㆍ경감(輕減)ㆍ처치 또는 예방할 목적으로 사용되는 섬유ㆍ고무제품 또는 이와 유사한 것\n나. 인체에 대한 작용이 약하거나 인체에 직접 작용하지 아니하며, 기구 또는 기계가 아닌 것과 이와 유사한 것\n다. 감염병 예방을 위하여 살균ㆍ살충 및 이와 유사한 용도로 사용되는 제제"⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«신약» : LegalTerm .pharmaceuticals :=
  ⟨"신약", "제2조제8호", "“신약”이란 화학구조나 본질 조성이 전혀 새로운 신물질의약품 또는 신물질을 유효성분으로 함유한 복합제제 의약품으로서 식품의약품안전처장이 지정하는 의약품을 말한다."⟩

/-- 제2조제9호. 정의 선언. -/
def «정의».«일반의약품» : LegalTerm .pharmaceuticals :=
  ⟨"일반의약품", "제2조제9호", "“일반의약품”이란 다음 각 목의 어느 하나에 해당하는 것으로서 보건복지부장관과 협의하여 식품의약품안전처장이 정하여 고시하는 기준에 해당하는 의약품을 말한다.\n가. 오용ㆍ남용될 우려가 적고, 의사나 치과의사의 처방 없이 사용하더라도 안전성 및 유효성을 기대할 수 있는 의약품\n나. 질병 치료를 위하여 의사나 치과의사의 전문지식이 없어도 사용할 수 있는 의약품\n다. 의약품의 제형(劑型)과 약리작용상 인체에 미치는 부작용이 비교적 적은 의약품"⟩

/-- 제2조제10호. 정의 선언. -/
def «정의».«전문의약품» : LegalTerm .pharmaceuticals :=
  ⟨"전문의약품", "제2조제10호", "“전문의약품”이란 일반의약품이 아닌 의약품을 말한다."⟩

/-- 제2조제11호. 정의 선언. -/
def «정의».«조제» : LegalTerm .pharmaceuticals :=
  ⟨"조제", "제2조제11호", "“조제”란 일정한 처방에 따라서 두 가지 이상의 의약품을 배합하거나 한 가지 의약품을 그대로 일정한 분량으로 나누어서 특정한 용법에 따라 특정인의 특정된 질병을 치료하거나 예방하는 등의 목적으로 사용하도록 약제를 만드는 것을 말한다."⟩

/-- 제2조제12호. 정의 선언. -/
def «정의».«복약지도» : LegalTerm .pharmaceuticals :=
  ⟨"복약지도", "제2조제12호", "“복약지도(服藥指導)”란 다음 각 목의 어느 하나에 해당하는 것을 말한다.\n가. 의약품의 명칭, 용법ㆍ용량, 효능ㆍ효과, 저장 방법, 부작용, 상호 작용이나 성상(性狀) 등의 정보를 제공하는 것\n나. 일반의약품을 판매할 때 진단적 판단을 하지 아니하고 구매자가 필요한 의약품을 선택할 수 있도록 도와주는 것"⟩

/-- 제2조제13호. 정의 선언. -/
def «정의».«안전용기ㆍ포장» : LegalTerm .pharmaceuticals :=
  ⟨"안전용기ㆍ포장", "제2조제13호", "“안전용기ㆍ포장”이란 5세 미만 어린이가 열기 어렵게 설계ㆍ고안된 용기나 포장을 말한다."⟩

/-- 제2조제14호. 정의 선언. -/
def «정의».«위탁제조판매업» : LegalTerm .pharmaceuticals :=
  ⟨"위탁제조판매업", "제2조제14호", "“위탁제조판매업”이란 제조시설을 갖추지 아니하고 식품의약품안전처장으로부터 제조판매품목허가를 받은 의약품을 의약품제조업자에게 위탁하여 제조판매하는 영업을 말한다."⟩

/-- 제2조제15호. 정의 선언. -/
def «정의».«임상시험» : LegalTerm .pharmaceuticals :=
  ⟨"임상시험", "제2조제15호", "“임상시험”이란 의약품 등의 안전성과 유효성을 증명하기 위하여 사람을 대상으로 해당 약물의 약동(藥動)ㆍ약력(藥力)ㆍ약리ㆍ임상적 효과를 확인하고 이상반응을 조사하는 시험(생물학적 동등성시험을 포함한다)을 말한다. 다만, 「첨단재생의료 및 첨단바이오의약품 안전 및 지원에 관한 법률」 제2조제3호에 따른 첨단재생의료 임상연구는 제외한다."⟩

/-- 제2조제16호. 정의 선언. -/
def «정의».«비임상시험» : LegalTerm .pharmaceuticals :=
  ⟨"비임상시험", "제2조제16호", "“비임상시험”이란 사람의 건강에 영향을 미치는 시험물질의 성질이나 안전성에 관한 각종 자료를 얻기 위하여 실험실과 같은 조건에서 동물ㆍ식물ㆍ미생물과 물리적ㆍ화학적 매체 또는 이들의 구성 성분으로 이루어진 것을 사용하여 실시하는 시험을 말한다."⟩

/-- 제2조제17호. 정의 선언. -/
def «정의».«생물학적 동등성시험» : LegalTerm .pharmaceuticals :=
  ⟨"생물학적 동등성시험", "제2조제17호", "“생물학적 동등성시험”이란 임상시험 중 생물학적 동등성을 입증하기 위한 생체시험으로서 동일 주성분을 함유한 두 제제의 생체이용률이 통계학적으로 동등하다는 것을 보여주는 시험을 말한다."⟩

/-- 제2조제18호. 정의 선언. -/
def «정의».«희귀의약품» : LegalTerm .pharmaceuticals :=
  ⟨"희귀의약품", "제2조제18호", "“희귀의약품”이란 제4호에 따른 의약품 중 다음 각 목의 어느 하나에 해당하는 의약품으로서 식품의약품안전처장의 지정을 받은 의약품을 말한다.\n가. 「희귀질환관리법」 제2조제1호에 따른 희귀질환을 진단하거나 치료하기 위한 목적으로 사용되는 의약품\n나. 적용 대상이 드문 의약품으로서 대체 가능한 의약품이 없거나 대체 가능한 의약품보다 현저히 안전성 또는 유효성이 개선된 의약품"⟩

/-- 제2조제19호. 정의 선언. -/
def «정의».«국가필수의약품» : LegalTerm .pharmaceuticals :=
  ⟨"국가필수의약품", "제2조제19호", "“국가필수의약품”이란 안정적인 공급이 필요한 다음 각 목의 어느 하나에 해당하는 의약품으로서 제83조의5제1항에 따른 국가필수의약품 안정공급 협의회의 협의를 거쳐 보건복지부장관과 식품의약품안전처장이 지정하는 의약품을 말한다.\n가. 질병 관리, 방사능 방재 등 국가 보건체계 유지를 위하여 필수적인 의약품\n나. 보건의료상 필수적임에도 대체제가 없거나 시장 기능만으로는 안정적 공급이 어려운 의약품"⟩

/-- 제2조제20호. 정의 선언. -/
def «정의».«천연물» : LegalTerm .pharmaceuticals :=
  ⟨"천연물", "제2조제20호", "“천연물”이란 육상 및 해양에 살고 있는 동물ㆍ식물 등의 생물과 생물의 세포 또는 조직배양 산물(産物) 등 생물을 기원(基源)으로 하는 산물을 말한다."⟩

/-- 제11조제5항. 설치 선언. -/
def «설치».«윤리위원회_제11조제5항» : Institution .pharmaceuticals :=
  ⟨"윤리위원회", "제11조제5항", .required, "약사회는 제79조의2에 따른 면허취소 및 자격정지 처분 요구에 대한 심의ㆍ의결을 위하여 윤리위원회를 둔다."⟩

/-- 제12조제5항. 설치 선언. -/
def «설치».«윤리위원회_제12조제5항» : Institution .pharmaceuticals :=
  ⟨"윤리위원회", "제12조제5항", .required, "한약사회는 제79조의2에 따른 면허취소 및 자격정지 처분 요구에 대한 심의ㆍ의결을 위하여 윤리위원회를 둔다."⟩

/-- 제18조제1항. 설치 선언. -/
def «설치».«중앙약사심의위원회» : Institution .pharmaceuticals :=
  ⟨"중앙약사심의위원회", "제18조제1항", .required, "보건복지부장관과 식품의약품안전처장의 자문에 응하게 하기 위하여 식품의약품안전처에 중앙약사심의위원회(이하 이 조에서 “위원회”라 한다)를 둔다."⟩

/-- 제18조제6항. 설치 선언. -/
def «설치».«분과위원회» : Institution .pharmaceuticals :=
  ⟨"분과위원회", "제18조제6항", .optional, "위원회의 업무를 효율적으로 수행하기 위하여 분야별로 분과위원회를 둘 수 있다."⟩

/-- 제23조의3제4항. 설치 선언. -/
def «설치».«운영위원회» : Institution .pharmaceuticals :=
  ⟨"운영위원회", "제23조의3제4항", .optional, "보건복지부장관은 제1항에 따른 정보시스템의 원활한 운영을 위하여 의약품안전사용정보시스템 운영위원회(이하 이 조에서 “운영위원회”라 한다)를 설치ㆍ운영할 수 있다."⟩

/-- 제34조의5제2항. 설치 선언. -/
def «설치».«중앙임상시험심사위원회» : Institution .pharmaceuticals :=
  ⟨"중앙임상시험심사위원회", "제34조의5제2항", .optional, "제1항에 따른 임상시험안전지원기관은 제34조의2제3항제5호 단서에 따라 위탁받은 임상시험 실시에 관한 심사 업무를 수행하게 하기 위하여 중앙임상시험심사위원회(이하 “중앙심사위원회”라 한다)를 구성ㆍ운영할 수 있다."⟩

/-- 제68조의3제1항. 설치 선언. -/
def «설치».«한국의약품안전관리원» : Institution .pharmaceuticals :=
  ⟨"한국의약품안전관리원", "제68조의3제1항", .required, "의약품등으로 인한 부작용 및 품목허가정보ㆍ품목신고정보 등 의약품등의 안전과 관련한 각종 정보(이하 “의약품안전정보”라 한다)의 수집ㆍ관리ㆍ분석ㆍ평가 및 제공 업무를 효율적이고 체계적으로 수행하기 위하여 한국의약품안전관리원(이하 “의약품안전관리원”이라 한다)을 설립한다."⟩

/-- 제68조의11제1항. 설치 선언. -/
def «설치».«의약품부작용 심의위원회» : Institution .pharmaceuticals :=
  ⟨"의약품부작용 심의위원회", "제68조의11제1항", .required, "다음 각 호의 사항을 심의하기 위하여 식품의약품안전처에 의약품부작용 심의위원회(이하 “심의위원회”라 한다)를 둔다.\n1. 의약품등의 부작용ㆍ위해가능성의 판단 등에 관한 사항\n2. 의약품등 부작용의 인과관계 규명, 그 밖에 약화사고 등의 원인규명에 관한 사항\n3. 제86조의3제1항에 따른 피해구제급여 등 의약품 피해구제에 관한 사항"⟩

/-- 제68조의11제5항. 설치 선언. -/
def «설치».«전문위원회» : Institution .pharmaceuticals :=
  ⟨"전문위원회", "제68조의11제5항", .optional, "심의위원회는 제1항 각 호의 사항을 전문적으로 심의하도록 하기 위하여 전문위원회를 둘 수 있다."⟩

/-- 제83조의5제1항. 설치 선언. -/
def «설치».«국가필수의약품 안정공급 협의회» : Institution .pharmaceuticals :=
  ⟨"국가필수의약품 안정공급 협의회", "제83조의5제1항", .required, "국가필수의약품 및 국가필수의약품으로 지정되지는 아니하였으나 일시적인 수요 증가 등 총리령으로 정하는 사유로 인하여 안정적인 공급이 필요하게 된 의약품(이하 “국가필수의약품등”이라 한다)에 관하여 다음 각 호의 사항을 관계 중앙행정기관이나 관련 기관ㆍ단체 등과 협의하기 위하여 식품의약품안전처에 국가필수의약품 안정공급 협의회(이하 “협의회”라 한다)를 둔다.\n1. 국가필수의약품등의 안정적인 제조, 수입, 유통 및 공급을 위한 조치 및 관련 제도의 개선에 관한 사항\n2. 국가필수의약품의 지정 및 지정해제에 관한 사항\n3. 제83조의4제1항 각 호에 따른 업무에 관한 사항"⟩

/-- 제83조의5제5항. 설치 선언. -/
def «설치».«분과협의회» : Institution .pharmaceuticals :=
  ⟨"분과협의회", "제83조의5제5항", .optional, "협의회의 업무를 효율적으로 수행하기 위하여 필요한 경우 협의회에 분과협의회를 둘 수 있다."⟩

/-- 제86조의2제4항. 설치 선언. -/
def «설치».«재정운용위원회» : Institution .pharmaceuticals :=
  ⟨"재정운용위원회", "제86조의2제4항", .required, "제1항 후단에 따라 부과ㆍ징수 업무를 위탁받은 의약품안전관리원의 장은 부담금을 다른 회계와 구분하여 회계처리하여야 하며, 부담금의 부과ㆍ징수 및 운용을 위하여 대통령령으로 정하는 바에 따라 재정운용위원회를 구성ㆍ운영하여야 한다."⟩

/-- 제90조의2제1항. 설치 선언. -/
def «설치».«백신안전기술지원센터» : Institution .pharmaceuticals :=
  ⟨"백신안전기술지원센터", "제90조의2제1항", .required, "백신의 품질확보 및 제품화 기술지원 등에 관한 업무를 수행하기 위하여 백신안전기술지원센터(이하 “백신센터”라 한다)를 둔다."⟩

/-- 제90조의4제1항. 설치 선언. -/
def «설치».«천연물안전관리연구원» : Institution .pharmaceuticals :=
  ⟨"천연물안전관리연구원", "제90조의4제1항", .required, "천연물을 원료로 하는 의약품의 안전 및 품질관리 지원 등에 관한 업무를 수행하기 위하여 천연물안전관리연구원(이하 “천연물연구원”이라 한다)을 설립한다."⟩

/-- 제91조제1항. 설치 선언. -/
def «설치».«한국희귀ㆍ필수의약품센터» : Institution .pharmaceuticals :=
  ⟨"한국희귀ㆍ필수의약품센터", "제91조제1항", .required, "다음 각 호의 의약품에 대한 각종 정보 제공 및 공급(조제 및 투약 업무를 포함한다. 이하 같다) 등에 관한 업무를 하기 위하여 한국희귀ㆍ필수의약품센터(이하 “센터”라 한다)를 둔다.\n1. 희귀의약품\n2. 국가필수의약품\n3. 그 밖에 국민 보건상 긴급하게 도입할 필요가 있거나 안정적 공급 지원이 필요한 의약품으로서 식품의약품안전처장이 필요하다고 인정하는 의약품"⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제20조제1항. 약국 개설의 인적 필요조건. 자격만으로 개설이 허용되지는 않는다. -/
abbrev qualification (opens pharmacist herbalPharmacist : Prop) : Prop :=
  opens → pharmacist ∨ herbalPharmacist

/-- 제20조제2항. 약국 개설 또는 등록사항 변경 시 관할청 등록 의무. -/
abbrev registration (intendsOpening changes registered : Prop) : Prop :=
  intendsOpening ∨ changes → registered

/-- 제44조의2제2항. 안전상비의약품 판매자 등록 시 연중무휴 24시간 점포와 부령상 기준을 요구한다. -/
abbrev store (roundClock everyDay ministryCriteria : Prop) : Prop :=
  roundClock ∧ everyDay ∧ ministryCriteria

/-- 제44조의2제4항. 안전상비의약품 판매업 폐업·휴업·재개 신고와 1개월 미만 휴업 예외. -/
abbrev reportRequired (closure suspension resumption underMonth : Prop) : Prop :=
  closure ∨ ((suspension ∨ resumption) ∧ ¬underMonth)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제2조제13호. ‘안전용기ㆍ포장’의 정의 중 ‘5세 미만’. -/
abbrev bound2i13 (age : Nat) : Prop :=
  age < 5

/-- 제2조의2제1항. 약의 날 중 ‘매년’의 주기. -/
abbrev annual2s2p1 (years : Nat) : Prop :=
  years = 1

/-- 제3조제2항. 약사 자격과 면허 중 각 호의 결합(어느 하나). -/
abbrev anyItem3p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제5조. 결격 사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem5 (item1 item2 item3 item4 item4s2 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item4s2 ∨ item5

/-- 제7조제1항. 약사ㆍ한약사 신고 중 ‘3년마다’. -/
abbrev cycle7p1 (years : Nat) : Prop :=
  years = 3

/-- 제8조제1항. 약사ㆍ한약사 국가시험 등 중 ‘1회 이상’. -/
abbrev bound8p1 (times : Nat) : Prop :=
  times ≥ 1

/-- 제8조제1항. 약사ㆍ한약사 국가시험 등 중 ‘매년’의 주기. -/
abbrev annual8p1 (years : Nat) : Prop :=
  years = 1

/-- 제18조제2항. 중앙약사심의위원회 중 ‘300명 이내’. -/
abbrev bound18p2 (people : Nat) : Prop :=
  people ≤ 300

/-- 제20조제5항. 약국 개설등록 중 각 호의 결합(어느 하나). -/
abbrev anyItem20p5 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제21조의2제1항. 약국개설자의 지위 승계 중 ‘1개월 이내’. -/
abbrev bound21s2p1 (months : Nat) : Prop :=
  months ≤ 1

/-- 제21조의3제5항. 공공심야약국의 지정ㆍ운영 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem21s3p5 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제21조의3제7항. 공공심야약국의 지정ㆍ운영 등 중 ‘1년 이내’. -/
abbrev bound21s3p7 (years : Nat) : Prop :=
  years ≤ 1

/-- 제22조. 폐업 등의 신고 중 ‘7일 이내’. -/
abbrev bound22 (days : Nat) : Prop :=
  days ≤ 7

/-- 제22조. 폐업 등의 신고 중 ‘1개월 미만’. -/
abbrev bound22n2 (months : Nat) : Prop :=
  months < 1

/-- 제23조제4항. 의약품 조제 중 각 호의 결합(어느 하나). -/
abbrev anyItem23p4 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 item13 item14 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12 ∨ item13 ∨ item14

/-- 제23조의3제3항. 의약품안전사용정보시스템의 구축ㆍ운영 등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation23s3p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제24조제2항. 의무 및 준수 사항 중 각 호의 결합(어느 하나). -/
abbrev anyItem24p2 (item1 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item3 ∨ item4 ∨ item5

/-- 제24조의3제2항. 책임의 감면 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem24s3p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제26조제2항. 처방의 변경ㆍ수정 중 각 호의 결합(어느 하나). -/
abbrev anyItem26p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제27조제2항. 대체조제 중 각 호의 결합(어느 하나). -/
abbrev anyItem27p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제31조제3항. 제조업 허가 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem31p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제31조제8항. 제조업 허가 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem31p8 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제31조제14항. 제조업 허가 등 중 각 호의 결합(모두). -/
abbrev allItems31p14 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4

/-- 제31조제16항. 제조업 허가 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem31p16 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제31조의6제1항. 허가 시 제출된 임상시험자료의 보호 중 각 호의 결합(어느 하나). -/
abbrev anyItem31s6p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제31조의6제2항. 허가 시 제출된 임상시험자료의 보호 중 각 호의 결합(어느 하나). -/
abbrev anyItem31s6p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제32조의2제1항. 신약 등의 위해성 관리 중 각 호의 결합(어느 하나). -/
abbrev anyItem32s2p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제34조의2제1항. 임상시험실시기관 등의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem34s2p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제34조의2제3항제4호. 임상시험실시기관 등의 지정 등 중 ‘6개월 이내’. -/
abbrev bound34s2p3i4 (months : Nat) : Prop :=
  months ≤ 6

/-- 제34조의6제1항. 임상시험용의약품의 치료목적 사용승인 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem34s6p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제35조제2항. 조건부 허가 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem35p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제35조의3. 조건부 허가의 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem35s3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제35조의4제2항. 우선심사 대상 지정 중 각 호의 결합(어느 하나). -/
abbrev anyItem35s4p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제35조의4제3항. 우선심사 대상 지정 중 ‘30일 이내’. -/
abbrev bound35s4p3 (days : Nat) : Prop :=
  days ≤ 30

/-- 제35조의5. 우선심사 대상 지정의 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem35s5 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제37조의2제3항. 제조관리자 등에 대한 교육 중 ‘6개월 이내’. -/
abbrev bound37s2p3 (months : Nat) : Prop :=
  months ≤ 6

/-- 제37조의2제3항. 제조관리자 등에 대한 교육 중 ‘2년 이내’. -/
abbrev bound37s2p3n2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제37조의4제3항. 안전관리책임자에 대한 교육 중 ‘6개월 이내’. -/
abbrev bound37s4p3 (months : Nat) : Prop :=
  months ≤ 6

/-- 제37조의4제3항. 안전관리책임자에 대한 교육 중 ‘2년 이내’. -/
abbrev bound37s4p3n2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제38조의3제3항. 적합판정 확인ㆍ조사 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem38s3p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제39조제1항. 위해의약품등의 회수 중 각 호의 결합(어느 하나). -/
abbrev anyItem39p1 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제40조제1항. 폐업 등의 신고 중 각 호의 결합(어느 하나). -/
abbrev anyItem40p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제40조제1항. 폐업 등의 신고 중 ‘7일 이내’. -/
abbrev bound40p1 (days : Nat) : Prop :=
  days ≤ 7

/-- 제40조제1항. 폐업 등의 신고 중 ‘1개월 미만’. -/
abbrev bound40p1n2 (months : Nat) : Prop :=
  months < 1

/-- 제40조제3항. 폐업 등의 신고 중 ‘1년 미만’. -/
abbrev bound40p3 (years : Nat) : Prop :=
  years < 1

/-- 제42조제2항. 의약품등의 수입허가 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem42p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제42조제4항. 의약품등의 수입허가 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem42p4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제42조제7항. 의약품등의 수입허가 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem42p7 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제44조제2항. 의약품 판매 중 각 호의 결합(어느 하나). -/
abbrev anyItem44p2 (item1 item1s2 item2 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2

/-- 제44조의2제4항. 안전상비의약품 판매자의 등록 중 ‘1개월 미만’. -/
abbrev bound44s2p4 (months : Nat) : Prop :=
  months < 1

/-- 제44조의5제1항. 안전상비의약품 판매자의 지위 승계 중 ‘1개월 이내’. -/
abbrev bound44s5p1 (months : Nat) : Prop :=
  months ≤ 1

/-- 제45조제5항. 의약품 판매업의 허가 중 각 호의 결합(어느 하나). -/
abbrev anyItem45p5 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제46조. 한약업사 또는 의약품 도매상 허가의 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem46 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제46조의2제2항. 의약품 판촉영업자 신고 중 각 호의 결합(어느 하나). -/
abbrev anyItem46s2p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제46조의2제2항. 의약품 판촉영업자 신고 중 ‘1개월 미만’. -/
abbrev bound46s2p2 (months : Nat) : Prop :=
  months < 1

/-- 제46조의2제3항. 의약품 판촉영업자 신고 중 각 호의 결합(어느 하나). -/
abbrev anyItem46s2p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제46조의2제4항. 의약품 판촉영업자 신고 중 ‘3일 이내’. -/
abbrev bound46s2p4 (days : Nat) : Prop :=
  days ≤ 3

/-- 제46조의3제3항. 의약품 판촉영업자에 대한 교육 중 각 호의 결합(어느 하나). -/
abbrev anyItem46s3p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제46조의3제3항제2호. 의약품 판촉영업자에 대한 교육 중 ‘6개월 이상’. -/
abbrev bound46s3p3i2 (months : Nat) : Prop :=
  months ≥ 6

/-- 제46조의3제3항제3호. 의약품 판촉영업자에 대한 교육 중 ‘3개월 이상’. -/
abbrev bound46s3p3i3 (months : Nat) : Prop :=
  months ≥ 3

/-- 제47조제1항. 의약품등의 판매 질서 중 각 호의 결합(어느 하나). -/
abbrev anyItem47p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제47조제7항. 의약품등의 판매 질서 중 각 호의 결합(어느 하나). -/
abbrev anyItem47p7 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제47조제8항. 의약품등의 판매 질서 중 ‘6개월 이내’. -/
abbrev bound47p8 (months : Nat) : Prop :=
  months ≤ 6

/-- 제47조제9항. 의약품등의 판매 질서 중 ‘100분의 20 이내’. -/
abbrev ratio47p9 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≤ 20 * base

/-- 제47조의2제1항. 경제적 이익등 제공 내역에 관한 지출보고서 제출 등 중 ‘3개월 이내’. -/
abbrev bound47s2p1 (months : Nat) : Prop :=
  months ≤ 3

/-- 제47조의3제3항. 의약품관리종합정보센터의 지정ㆍ운영 등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation47s3p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제47조의4. 전문의약품 유통 질서 확립을 위한 특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem47s4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제50조의2제2항. 의약품에 관한 특허권의 등재 중 ‘30일 이내’. -/
abbrev bound50s2p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제50조의3제2항. 등재사항의 변경 등 중 ‘30일 이내’. -/
abbrev bound50s3p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제50조의3제2항. 등재사항의 변경 등 중 ‘30일 이내’. -/
abbrev bound50s3p2n2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제50조의3제4항. 등재사항의 변경 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem50s3p4 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제50조의4제4항. 품목허가 등 신청사실의 통지 중 ‘20일 이내’. -/
abbrev bound50s4p4 (days : Nat) : Prop :=
  days ≤ 20

/-- 제50조의5제1항. 판매금지 신청 중 ‘45일 이내’. -/
abbrev bound50s5p1 (days : Nat) : Prop :=
  days ≤ 45

/-- 제50조의5제2항. 판매금지 신청 중 각 호의 결합(어느 하나). -/
abbrev anyItem50s5p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제50조의6제1항. 판매금지 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem50s6p1 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제50조의7제1항. 우선판매품목허가의 신청 중 각 호의 결합(모두). -/
abbrev allItems50s7p1 (item1 item2 : Prop) : Prop :=
  item1 ∧ item2

/-- 제50조의7제2항. 우선판매품목허가의 신청 중 각 호의 결합(어느 하나). -/
abbrev anyItem50s7p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제50조의8제1항. 우선판매품목허가 중 각 호의 결합(모두). -/
abbrev allItems50s8p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3

/-- 제50조의9제1항. 동일의약품 등에 대한 판매금지 등 중 각 호의 결합(모두). -/
abbrev allItems50s9p1 (item1 item2 : Prop) : Prop :=
  item1 ∧ item2

/-- 제50조의10제2항. 동일의약품 등에 대한 판매금지 효력의 소멸 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem50s10p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제50조의10제2항제2호. 동일의약품 등에 대한 판매금지 효력의 소멸 등 중 ‘2개월 이내’. -/
abbrev bound50s10p2i2 (months : Nat) : Prop :=
  months ≤ 2

/-- 제50조의10제4항. 동일의약품 등에 대한 판매금지 효력의 소멸 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem50s10p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제50조의10제4항제2호. 동일의약품 등에 대한 판매금지 효력의 소멸 등 중 ‘2개월 이내’. -/
abbrev bound50s10p4i2 (months : Nat) : Prop :=
  months ≤ 2

/-- 제50조의11제2항. 영향평가 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation50s11p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제50조의12제3항. 등재의약품의 관리 등 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation50s12p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제53조제1항. 국가출하승인의약품 중 각 호의 결합(어느 하나). -/
abbrev anyItem53p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제61조의2제2항. 의약품 불법판매 및 알선ㆍ광고 금지 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem61s2p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제61조의2제3항. 의약품 불법판매 및 알선ㆍ광고 금지 등 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation61s2p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제61조의2제5항. 의약품 불법판매 및 알선ㆍ광고 금지 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem61s2p5 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제61조의2제5항. 의약품 불법판매 및 알선ㆍ광고 금지 등 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation61s2p5 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제62조. 제조 등의 금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem62 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11

/-- 제68조제6항. 과장광고 등의 금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem68p6 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제68조의7제1항. 자료제공의 요청 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation68s7p1 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제68조의11제2항. 의약품부작용 심의위원회의 설치 중 ‘10명 이상 15명 이내’. -/
abbrev bound68s11p2 (people : Nat) : Prop :=
  people ≥ 10 ∧ people ≤ 15

/-- 제68조의11제3항. 의약품부작용 심의위원회의 설치 중 각 호의 결합(어느 하나). -/
abbrev anyItem68s11p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제68조의11제3항. 의약품부작용 심의위원회의 설치 중 ‘1명 이상’. -/
abbrev bound68s11p3 (people : Nat) : Prop :=
  people ≥ 1

/-- 제69조의3. 합의 사항의 보고 중 각 호의 결합(어느 하나). -/
abbrev anyItem69s3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제69조의3. 합의 사항의 보고 중 ‘15일 이내’. -/
abbrev bound69s3 (days : Nat) : Prop :=
  days ≤ 15

/-- 제69조의4. 시정명령 중 각 호의 결합(어느 하나). -/
abbrev anyItem69s4 (item1 item1s2 item2 item3 item3s2 item4 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2 ∨ item3 ∨ item3s2 ∨ item4

/-- 제69조의5제1항. 해외제조소에 대한 현지실사 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem69s5p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제72조제3항. 의약품등의 회수 등 사실 공표 중 각 호의 결합(어느 하나). -/
abbrev anyItem72p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제75조의2. 시정명령 중 ‘3개월 이내’. -/
abbrev bound75s2 (months : Nat) : Prop :=
  months ≤ 3

/-- 제76조제1항제1호. 허가취소와 업무정지 등 중 ‘6개월 이내’. -/
abbrev bound76p1i1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제76조제1항제2호. 허가취소와 업무정지 등 중 ‘6개월 이내’. -/
abbrev bound76p1i2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제76조의2제1항. 임상시험실시기관 등의 지정취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem76s2p1 (item1 item2 item2s2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item2s2 ∨ item3 ∨ item4 ∨ item5

/-- 제76조의2제2항. 임상시험실시기관 등의 지정취소 등 중 ‘2년 이내’. -/
abbrev bound76s2p2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제76조의3제1항. 안전상비의약품 판매자의 등록취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem76s3p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11

/-- 제76조의3제1항제6호. 안전상비의약품 판매자의 등록취소 중 ‘1년 이내’. -/
abbrev bound76s3p1i6 (years : Nat) : Prop :=
  years ≤ 1

/-- 제76조의3제1항제6호. 안전상비의약품 판매자의 등록취소 중 ‘3회 이상’. -/
abbrev bound76s3p1i6n2 (times : Nat) : Prop :=
  times ≥ 3

/-- 제76조의3제2항. 안전상비의약품 판매자의 등록취소 중 ‘1년 이내’. -/
abbrev bound76s3p2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제77조. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem77 (item1 item1s2 item1s3 item2 item3 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item1s3 ∨ item2 ∨ item3

/-- 제79조제2항. 약사ㆍ한약사 면허의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem79p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제79조제2항. 약사ㆍ한약사 면허의 취소 등 중 ‘1년 이내’. -/
abbrev bound79p2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제79조제3항. 약사ㆍ한약사 면허의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem79p3 (item1 item1s2 item2 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2

/-- 제79조제3항. 약사ㆍ한약사 면허의 취소 등 중 ‘1년 이내’. -/
abbrev bound79p3 (years : Nat) : Prop :=
  years ≤ 1

/-- 제79조의2제1항. 약사회 및 한약사회의 면허취소 또는 자격정지 처분 요구 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem79s2p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제81조제5항. 업무정지 처분을 갈음하여 부과하는 과징금 처분 중 각 호의 결합(어느 하나). -/
abbrev anyItem81p5 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제81조제5항. 업무정지 처분을 갈음하여 부과하는 과징금 처분 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation81p5 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제81조의2제1항. 위해 의약품 제조 등에 대한 과징금 부과 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem81s2p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제81조의2제1항. 위해 의약품 제조 등에 대한 과징금 부과 등 중 ‘2배 이하’. -/
abbrev bound81s2p1 (multiple : Nat) : Prop :=
  multiple ≤ 2

/-- 제81조의2제1항제1호. 위해 의약품 제조 등에 대한 과징금 부과 등 중 ‘3개월 이상’. -/
abbrev bound81s2p1i1 (months : Nat) : Prop :=
  months ≥ 3

/-- 제81조의2제1항제1호. 위해 의약품 제조 등에 대한 과징금 부과 등 중 ‘6개월 이상’. -/
abbrev bound81s2p1i1n2 (months : Nat) : Prop :=
  months ≥ 6

/-- 제83조의5제2항. 국가필수의약품 안정공급 협의회 중 ‘30명 이내’. -/
abbrev bound83s5p2 (people : Nat) : Prop :=
  people ≤ 30

/-- 제83조의5제4항. 국가필수의약품 안정공급 협의회 중 각 호의 결합(어느 하나). -/
abbrev anyItem83s5p4 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제83조의8제1항. 의약품 안전관리 종합계획 등 중 ‘5년마다’. -/
abbrev cycle83s8p1 (years : Nat) : Prop :=
  years = 5

/-- 제83조의8제2항. 의약품 안전관리 종합계획 등 중 각 호의 결합(모두). -/
abbrev allItems83s8p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5

/-- 제83조의8제3항. 의약품 안전관리 종합계획 등 중 ‘매년’의 주기. -/
abbrev annual83s8p3 (years : Nat) : Prop :=
  years = 1

/-- 제83조의9제2항. 의약품통합정보시스템의 구축ㆍ운영 등 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation83s9p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제85조제2항. 동물용 의약품 등에 대한 특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem85p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제85조제6항. 동물용 의약품 등에 대한 특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem85p6 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제85조제8항. 동물용 의약품 등에 대한 특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem85p8 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제85조의3제2항. 「인삼산업법」에 따른 인삼류에 관한 특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem85s3p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제86조의2제5항. 의약품 부작용 피해구제 부담금 중 ‘30일 이상’. -/
abbrev bound86s2p5 (days : Nat) : Prop :=
  days ≥ 30

/-- 제86조의3제1항. 의약품 부작용 피해구제급여 중 각 호의 결합(어느 하나). -/
abbrev anyItem86s3p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제86조의3제2항. 의약품 부작용 피해구제급여 중 각 호의 결합(어느 하나). -/
abbrev anyItem86s3p2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제86조의4제3항. 의약품 부작용 피해구제 절차 등 중 ‘90일 이내’. -/
abbrev bound86s4p3 (days : Nat) : Prop :=
  days ≤ 90

/-- 제86조의4제4항. 의약품 부작용 피해구제 절차 등 중 ‘30일 이내’. -/
abbrev bound86s4p4 (days : Nat) : Prop :=
  days ≤ 30

/-- 제86조의4제8항. 의약품 부작용 피해구제 절차 등 중 ‘30일 이내’. -/
abbrev bound86s4p8 (days : Nat) : Prop :=
  days ≤ 30

/-- 제86조의5제2항. 피해구제급여의 지급중단 결정 및 부당이득의 징수 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem86s5p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제86조의5제2항. 피해구제급여의 지급중단 결정 및 부당이득의 징수 등 중 ‘5배 이내’. -/
abbrev bound86s5p2 (multiple : Nat) : Prop :=
  multiple ≤ 5

/-- 제89조제3항. 제조업자 등의 지위 승계 등 중 ‘1개월 이내’. -/
abbrev bound89p3 (months : Nat) : Prop :=
  months ≤ 1

/-- 제89조제3항. 제조업자 등의 지위 승계 등 중 ‘6개월 이내’. -/
abbrev bound89p3n2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제90조의4제3항. 천연물안전관리연구원의 설립 중 각 호의 결합(모두). -/
abbrev allItems90s4p3 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10 ∧ item11

/-- 제92조의2. 벌칙 적용 시의 공무원 의제 중 각 호의 결합(어느 하나). -/
abbrev anyItem92s2 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제92조의3. 규제의 재검토 중 ‘3년마다’. -/
abbrev cycle92s3 (years : Nat) : Prop :=
  years = 3

/-- 제93조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem93p1 (item1 item1s2 item2 item2s2 item2s3 item3 item4 item4s2 item4s3 item4s4 item4s5 item4s6 item5 item5s2 item6 item6s2 item7 item8 item8s2 item8s3 item9 item10 item11 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2 ∨ item2s2 ∨ item2s3 ∨ item3 ∨ item4 ∨ item4s2 ∨ item4s3 ∨ item4s4 ∨ item4s5 ∨ item4s6 ∨ item5 ∨ item5s2 ∨ item6 ∨ item6s2 ∨ item7 ∨ item8 ∨ item8s2 ∨ item8s3 ∨ item9 ∨ item10 ∨ item11

/-- 제93조제1항. 벌칙 중 ‘5년 이하’. -/
abbrev bound93p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제93조제1항. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount93p1 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제94조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem94p1 (item1 item2 item2s2 item3 item3s2 item3s3 item3s4 item3s5 item4 item4s2 item5 item5s2 item5s3 item5s4 item5s5 item7 item8 item9 item9s2 item10 item11 item12 : Prop) : Prop :=
  item1 ∨ item2 ∨ item2s2 ∨ item3 ∨ item3s2 ∨ item3s3 ∨ item3s4 ∨ item3s5 ∨ item4 ∨ item4s2 ∨ item5 ∨ item5s2 ∨ item5s3 ∨ item5s4 ∨ item5s5 ∨ item7 ∨ item8 ∨ item9 ∨ item9s2 ∨ item10 ∨ item11 ∨ item12

/-- 제94조제1항. 벌칙 중 ‘3년 이하’. -/
abbrev bound94p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제94조제1항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount94p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제95조제1항. 벌칙 중 ‘1년 이하’. -/
abbrev bound95p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제95조제1항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount95p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제95조제3항. 벌칙 중 ‘3년 이내’. -/
abbrev bound95p3 (years : Nat) : Prop :=
  years ≤ 3

/-- 제95조의2. 벌칙 중 ‘300만원 이하’(원 단위). -/
abbrev amount95s2 (won : Nat) : Prop :=
  won ≤ 3000000

/-- 제96조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem96 (item1 item2 item3 item3s2 item3s3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item3s2 ∨ item3s3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제96조. 벌칙 중 ‘200만원 이하’(원 단위). -/
abbrev amount96 (won : Nat) : Prop :=
  won ≤ 2000000

/-- 제97조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare97 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제97조의2제1항. 과태료 중 ‘5천만원 이하’(원 단위). -/
abbrev amount97s2p1 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제97조의3제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount97s3p1 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제98조제1항. 과태료 중 ‘100만원 이하’(원 단위). -/
abbrev amount98p1 (won : Nat) : Prop :=
  won ≤ 1000000

end KoreanLaw.Pharmaceuticals
