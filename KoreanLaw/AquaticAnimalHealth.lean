import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 수산생물질병 관리법 -/

namespace KoreanLaw.AquaticAnimalHealth

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«수산생물» : LegalTerm .aquaticAnimalHealth :=
  ⟨"수산생물", "제2조제1호", "\"수산생물\"이란 수산동물과 수산식물을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«수산동물» : LegalTerm .aquaticAnimalHealth :=
  ⟨"수산동물", "제2조제2호", "\"수산동물\"이란 살아 있는 어류, 패류, 갑각류, 그 밖에 대통령령으로 정하는 것과 그 정액(精液) 또는 알을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«수산식물» : LegalTerm .aquaticAnimalHealth :=
  ⟨"수산식물", "제2조제3호", "\"수산식물\"이란 살아 있는 해조류, 그 밖에 대통령령으로 정하는 것과 그 포자(胞子)를 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«수산생물질병» : LegalTerm .aquaticAnimalHealth :=
  ⟨"수산생물질병", "제2조제4호", "\"수산생물질병\"이란 병원체 감염이나 그 밖의 원인에 의하여 수산생물에 이상이 초래된 상태를 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«수산생물전염병» : LegalTerm .aquaticAnimalHealth :=
  ⟨"수산생물전염병", "제2조제5호", "\"수산생물전염병\"이란 수산동물전염병과 수산식물전염병을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«수산동물전염병» : LegalTerm .aquaticAnimalHealth :=
  ⟨"수산동물전염병", "제2조제6호", "\"수산동물전염병\"이란 노랑머리병, 잉어봄바이러스병, 잉어허피스바이러스병, 참돔이리도바이러스병, 바이러스성출혈성패혈증, 유행성궤양증후군, 타우라증후군, 흰반점병과 그 밖에 전염속도가 빠르고 대량폐사를 일으켜 지속적인 감시 및 관리가 필요한 수산동물질병으로서 해양수산부령으로 정하는 것을 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«수산식물전염병» : LegalTerm .aquaticAnimalHealth :=
  ⟨"수산식물전염병", "제2조제7호", "\"수산식물전염병\"이란 전염속도가 빠르고 대량폐사를 일으켜 지속적인 감시 및 관리가 필요한 수산식물질병으로서 해양수산부령으로 정하는 것을 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«병성감정» : LegalTerm .aquaticAnimalHealth :=
  ⟨"병성감정", "제2조제8호", "\"병성감정\"(病性鑑定)이란 수산생물전염병이 발생하였다고 믿을 만한 상당한 이유가 있는 수산생물을 부검 또는 그 밖의 생화화적 실험 등을 통하여 그 전염병의 원인을 규명하려는 병리진단학적 행위를 말한다."⟩

/-- 제2조제9호. 정의 선언. -/
def «정의».«역학조사» : LegalTerm .aquaticAnimalHealth :=
  ⟨"역학조사", "제2조제9호", "\"역학조사\"란 수산생물전염병이 발생하였거나 발생할 우려가 있다고 인정되는 경우에 그 전염병의 예방과 확산방지 등을 위하여 수행하는 다음 각 목의 활동을 말한다.\n가. 전염병의 발생규모 파악\n나. 전염병의 감염원 추적\n다. 전염병 예방접종 후 이상반응 사례가 발생한 경우 그 원인규명을 위한 활동"⟩

/-- 제2조제10호. 정의 선언. -/
def «정의».«수산생물양식시설» : LegalTerm .aquaticAnimalHealth :=
  ⟨"수산생물양식시설", "제2조제10호", "\"수산생물양식시설\"이란 수산생물의 양식을 위하여 사용되는 양식장이나 저수지에 설치된 수조(水槽, 유수식 수조를 포함한다)ㆍ배관, 그 밖의 양식용 구조물 등을 말한다."⟩

/-- 제2조제11호. 정의 선언. -/
def «정의».«수산생물집합시설» : LegalTerm .aquaticAnimalHealth :=
  ⟨"수산생물집합시설", "제2조제11호", "\"수산생물집합시설\"이란 활어공판장ㆍ수산물도매시장 등 수산생물의 매매ㆍ교환 등을 위하여 수산생물이 취합ㆍ교류되는 시설로서 해양수산부령으로 정하는 것을 말한다."⟩

/-- 제2조제12호. 정의 선언. -/
def «정의».«검역시행장» : LegalTerm .aquaticAnimalHealth :=
  ⟨"검역시행장", "제2조제12호", "\"검역시행장\"이란 수출입되는 수산생물 중 제23조에 따른 지정검역물에 대하여 검역을 실시하는 장소를 말한다."⟩

/-- 제2조제13호. 정의 선언. -/
def «정의».«수산질병관리사» : LegalTerm .aquaticAnimalHealth :=
  ⟨"수산질병관리사", "제2조제13호", "\"수산질병관리사\"란 수산생물을 진료(사체의 검안을 포함한다. 이하 같다)하거나 수산생물의 질병을 예방하는 업무를 담당하는 사람으로서 제37조의2에 따라 해양수산부장관의 면허를 받은 사람을 말한다."⟩

/-- 제2조제14호. 정의 선언. -/
def «정의».«수산생물진료업» : LegalTerm .aquaticAnimalHealth :=
  ⟨"수산생물진료업", "제2조제14호", "\"수산생물진료업\"이란 수산생물을 진료하거나 수산생물의 질병을 예방하는 업을 말한다."⟩

/-- 제2조제15호. 정의 선언. -/
def «정의».«수산생물관련단체» : LegalTerm .aquaticAnimalHealth :=
  ⟨"수산생물관련단체", "제2조제15호", "\"수산생물관련단체\"란 「수산업협동조합법」에 따른 수산업협동조합중앙회, 「민법」 제32조에 따라 설립된 대한수산질병관리사회, 「수의사법」 제23조에 따라 설립된 대한수의사회, 그 밖에 수산생물질병과 그 방역 등에 관한 업무를 수행하는 법인 또는 단체로서 해양수산부장관이 정하여 고시하는 것을 말한다."⟩

/-- 제2조제16호. 정의 선언. -/
def «정의».«간이진단키트» : LegalTerm .aquaticAnimalHealth :=
  ⟨"간이진단키트", "제2조제16호", "\"간이진단키트\"란 「의료기기법」에 따른 의료기기로서 수산동물의 생리학적 또는 병리학적 상태를 신속하게 진단할 목적으로 사용되는 기구, 재료 등의 제품을 말한다."⟩

/-- 제58조제1항. 정의 선언. -/
def «정의».«범칙행위» : LegalTerm .aquaticAnimalHealth :=
  ⟨"범칙행위", "제58조제1항", "이 장에서 \"범칙행위\"란 제54조제7호의 죄에 해당하는 행위를 말한다."⟩

/-- 제58조제2항. 정의 선언. -/
def «정의».«범칙자» : LegalTerm .aquaticAnimalHealth :=
  ⟨"범칙자", "제58조제2항", "이 장에서 \"범칙자\"란 범칙행위를 한 사람으로서 다음 각 호의 어느 하나에 해당하지 아니하는 사람을 말한다.\n1. 범칙행위를 한 날부터 1년 이내에 동일한 위반행위를 한 사람\n2. 죄를 저지른 동기ㆍ수단 및 결과 등을 고려할 때 제59조에 따른 통고처분을 함이 상당하지 아니하다고 인정되는 사람"⟩

/-- 제58조제3항. 정의 선언. -/
def «정의».«범칙금» : LegalTerm .aquaticAnimalHealth :=
  ⟨"범칙금", "제58조제3항", "이 장에서 \"범칙금\"이란 범칙자가 제59조에 따라 국고에 납입하여야 할 금전을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제37조의14. 수산질병관리원 개설자의 관할 지자체 신고 기한 및 30일 이내 휴업 제외. -/
abbrev closure (closed suspended reported : Prop) (breakDays daysToReport : Nat) : Prop :=
  closed ∨ (suspended ∧ breakDays > 30) → reported ∧ daysToReport ≤ 7

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조제1항. 수산생물질병관리대책 중 ‘5년마다’. -/
abbrev cycle3p1 (years : Nat) : Prop :=
  years = 5

/-- 제3조제2항. 수산생물질병관리대책 중 각 호의 결합(모두). -/
abbrev allItems3p2 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7

/-- 제10조제5항. 병성감정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem10p5 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제10조제5항. 병성감정 등 중 ‘6개월 이내’. -/
abbrev bound10p5 (months : Nat) : Prop :=
  months ≤ 6

/-- 제15조제3항. 수산생물의 격리ㆍ이동제한 등 중 ‘6개월 이내’. -/
abbrev bound15p3 (months : Nat) : Prop :=
  months ≤ 6

/-- 제15조제3항. 수산생물의 격리ㆍ이동제한 등 중 ‘6개월 이내’. -/
abbrev bound15p3n2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제15조제5항. 수산생물의 격리ㆍ이동제한 등 중 ‘6개월 이내’. -/
abbrev bound15p5 (months : Nat) : Prop :=
  months ≤ 6

/-- 제16조제2항. 살처분명령 중 각 호의 결합(어느 하나). -/
abbrev anyItem16p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제19조제1항. 발굴의 금지 중 ‘2년 이내’. -/
abbrev bound19p1 (years : Nat) : Prop :=
  years ≤ 2

/-- 제21조의2제5항. 수출수산생물생산시설의 등록 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem21s2p5 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제23조. 지정검역물 중 각 호의 결합(어느 하나). -/
abbrev anyItem23 (item1 item1s2 item2 item3 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2 ∨ item3

/-- 제24조제1항. 수입금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem24p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제25조제1항. 수입금지물건 등에 대한 조치 중 각 호의 결합(어느 하나). -/
abbrev anyItem25p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제25조의2제5항. 해외수산생물생산시설의 등록 중 각 호의 결합(어느 하나). -/
abbrev anyItem25s2p5 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제25조의3제1항. 해외수산생물생산시설의 현지실사 중 각 호의 결합(어느 하나). -/
abbrev anyItem25s3p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제28조제1항. 파견검역 중 각 호의 결합(어느 하나). -/
abbrev anyItem28p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제32조제5항. 검역시행장 중 각 호의 결합(어느 하나). -/
abbrev anyItem32p5 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제32조제6항. 검역시행장 중 각 호의 결합(어느 하나). -/
abbrev anyItem32p6 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제32조제6항. 검역시행장 중 ‘6개월 이내’. -/
abbrev bound32p6 (months : Nat) : Prop :=
  months ≤ 6

/-- 제33조제3항. 보관관리인의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem33p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제33조제4항. 보관관리인의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem33p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제33조제5항. 보관관리인의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem33p5 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제35조제1항. 재검역 중 ‘14일 이내’. -/
abbrev bound35p1 (days : Nat) : Prop :=
  days ≤ 14

/-- 제35조제2항. 재검역 중 각 호의 결합(어느 하나). -/
abbrev anyItem35p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제37조의3. 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem37s3 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제37조의5제1항. 수산질병관리사 국가시험 중 ‘매년’의 주기. -/
abbrev annual37s5p1 (years : Nat) : Prop :=
  years = 1

/-- 제37조의6. 응시자격 중 ‘6개월 이내’. -/
abbrev bound37s6 (months : Nat) : Prop :=
  months ≤ 6

/-- 제37조의12제2항. 수산질병관리원의 개설 중 각 호의 결합(어느 하나). -/
abbrev anyItem37s12p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제37조의12제4항. 수산질병관리원의 개설 중 ‘5일 이내’. -/
abbrev bound37s12p4 (days : Nat) : Prop :=
  days ≤ 5

/-- 제37조의14. 휴업ㆍ폐업의 신고 중 ‘7일 이내’. -/
abbrev bound37s14 (days : Nat) : Prop :=
  days ≤ 7

/-- 제37조의14. 휴업ㆍ폐업의 신고 중 ‘30일 이내’. -/
abbrev bound37s14n2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제37조의16제1항. 면허의 취소 및 정지 중 각 호의 결합(어느 하나). -/
abbrev anyItem37s16p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제37조의16제1항. 면허의 취소 및 정지 중 ‘1년 이내’. -/
abbrev bound37s16p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제37조의16제1항제4호. 면허의 취소 및 정지 중 ‘3회 이상’. -/
abbrev bound37s16p1i4 (times : Nat) : Prop :=
  times ≥ 3

/-- 제37조의16제2항. 면허의 취소 및 정지 중 각 호의 결합(어느 하나). -/
abbrev anyItem37s16p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11

/-- 제37조의16제2항. 면허의 취소 및 정지 중 ‘1년 이내’. -/
abbrev bound37s16p2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제37조의17. 업무정지 중 각 호의 결합(어느 하나). -/
abbrev anyItem37s17 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제37조의17. 업무정지 중 ‘1년 이내’. -/
abbrev bound37s17 (years : Nat) : Prop :=
  years ≤ 1

/-- 제37조의17제4호. 업무정지 중 ‘3개월 이내’. -/
abbrev bound37s17i4 (months : Nat) : Prop :=
  months ≤ 3

/-- 제45조의3제2항. 행정기관 간의 업무협조 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation45s3p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제51조. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem51 (item1 item2 item3 item3s2 item3s3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item3s2 ∨ item3s3 ∨ item4 ∨ item5 ∨ item6

/-- 제52조의2. 벌칙 적용에서 공무원 의제 중 각 호의 결합(어느 하나). -/
abbrev anyItem52s2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제53조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem53 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10

/-- 제53조. 벌칙 중 ‘3년 이하’. -/
abbrev bound53 (years : Nat) : Prop :=
  years ≤ 3

/-- 제53조. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount53 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제53조의2. 벌칙 중 ‘2년 이하’. -/
abbrev bound53s2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제53조의2. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount53s2 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제54조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem54 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 item13 item14 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12 ∨ item13 ∨ item14

/-- 제54조. 벌칙 중 ‘1년 이하’. -/
abbrev bound54 (years : Nat) : Prop :=
  years ≤ 1

/-- 제54조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount54 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제55조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem55 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제55조. 벌칙 중 ‘300만원 이하’(원 단위). -/
abbrev amount55 (won : Nat) : Prop :=
  won ≤ 3000000

/-- 제55조제4호. 벌칙 중 ‘2년 이내’. -/
abbrev bound55i4 (years : Nat) : Prop :=
  years ≤ 2

/-- 제56조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare56 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제57조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount57p1 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제57조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem57p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제57조제2항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount57p2 (won : Nat) : Prop :=
  won ≤ 3000000

/-- 제57조제3항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem57p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제57조제3항. 과태료 중 ‘200만원 이하’(원 단위). -/
abbrev amount57p3 (won : Nat) : Prop :=
  won ≤ 2000000

/-- 제57조제4항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem57p4 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제57조제4항. 과태료 중 ‘100만원 이하’(원 단위). -/
abbrev amount57p4 (won : Nat) : Prop :=
  won ≤ 1000000

/-- 제58조제2항. 통칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem58p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제58조제2항제1호. 통칙 중 ‘1년 이내’. -/
abbrev bound58p2i1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제60조제1항. 범칙금의 납부 중 ‘10일 이내’. -/
abbrev bound60p1 (days : Nat) : Prop :=
  days ≤ 10

/-- 제60조제1항. 범칙금의 납부 중 ‘5일 이내’. -/
abbrev bound60p1n2 (days : Nat) : Prop :=
  days ≤ 5

/-- 제61조제2항. 통고처분의 효과 중 각 호의 결합(어느 하나). -/
abbrev anyItem61p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

end KoreanLaw.AquaticAnimalHealth
