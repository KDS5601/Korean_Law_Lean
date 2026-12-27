import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 화학물질의 등록 및 평가 등에 관한 법률 -/

namespace KoreanLaw.ChemicalsRegistration

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«화학물질» : LegalTerm .chemicalsRegistration :=
  ⟨"화학물질", "제2조제1호", "“화학물질”이란 원소ㆍ화합물 및 그에 인위적인 반응을 일으켜 얻어진 물질과 자연 상태에서 존재하는 물질을 화학적으로 변형시키거나 추출 또는 정제한 것을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«혼합물» : LegalTerm .chemicalsRegistration :=
  ⟨"혼합물", "제2조제2호", "“혼합물”이란 두 가지 이상의 물질로 구성된 물질 또는 용액을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«기존화학물질» : LegalTerm .chemicalsRegistration :=
  ⟨"기존화학물질", "제2조제3호", "“기존화학물질”이란 다음 각 목의 화학물질을 말한다.\n가. 1991년 2월 2일 전에 국내에서 상업용으로 유통된 화학물질로서 기후에너지환경부장관이 고용노동부장관과 협의하여 고시한 화학물질\n나. 1991년 2월 2일 이후 종전의 「유해화학물질 관리법」에 따라 유해성심사를 받은 화학물질로서 기후에너지환경부장관이 고시한 화학물질"⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«신규화학물질» : LegalTerm .chemicalsRegistration :=
  ⟨"신규화학물질", "제2조제4호", "“신규화학물질”이란 기존화학물질을 제외한 모든 화학물질을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«인체급성유해성물질» : LegalTerm .chemicalsRegistration :=
  ⟨"인체급성유해성물질", "제2조제6호", "“인체급성유해성물질”이란 단회 또는 단시간 노출로 단기간 내에 사람의 건강에 좋지 아니한 영향을 미칠 수 있는 화학물질로서 대통령령으로 정하는 기준에 따라 기후에너지환경부장관이 지정하여 고시한 것을 말한다."⟩

/-- 제2조제6호의2. 정의 선언. -/
def «정의».«인체만성유해성물질» : LegalTerm .chemicalsRegistration :=
  ⟨"인체만성유해성물질", "제2조제6호의2", "“인체만성유해성물질”이란 반복적으로 노출되거나 노출 이후 잠복기를 거쳐 사람의 건강에 좋지 아니한 영향을 미칠 수 있는 화학물질로서 대통령령으로 정하는 기준에 따라 기후에너지환경부장관이 지정하여 고시한 것을 말한다."⟩

/-- 제2조제6호의3. 정의 선언. -/
def «정의».«생태유해성물질» : LegalTerm .chemicalsRegistration :=
  ⟨"생태유해성물질", "제2조제6호의3", "“생태유해성물질”이란 단기간 또는 장기간 노출로 인하여 수생생물 등 환경에 좋지 아니한 영향을 미칠 수 있는 화학물질로서 대통령령으로 정하는 기준에 따라 기후에너지환경부장관이 지정하여 고시한 것을 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«허가물질» : LegalTerm .chemicalsRegistration :=
  ⟨"허가물질", "제2조제7호", "“허가물질”이란 위해성이 있다고 우려되는 화학물질로서 기후에너지환경부장관의 허가를 받아 제조ㆍ수입ㆍ사용하도록 제25조에 따라 기후에너지환경부장관이 관계 중앙행정기관의 장과의 협의와 제7조에 따른 화학물질평가위원회의 심의를 거쳐 고시한 것을 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«제한물질» : LegalTerm .chemicalsRegistration :=
  ⟨"제한물질", "제2조제8호", "“제한물질”이란 특정 용도로 사용되는 경우 위해성이 크다고 인정되는 화학물질로서 그 용도로의 제조, 수입, 판매, 보관ㆍ저장, 운반 또는 사용을 금지하기 위하여 제27조에 따라 기후에너지환경부장관이 관계 중앙행정기관의 장과의 협의와 제7조에 따른 화학물질평가위원회의 심의를 거쳐 고시한 것을 말한다."⟩

/-- 제2조제9호. 정의 선언. -/
def «정의».«금지물질» : LegalTerm .chemicalsRegistration :=
  ⟨"금지물질", "제2조제9호", "“금지물질”이란 위해성이 크다고 인정되는 화학물질로서 모든 용도로의 제조, 수입, 판매, 보관ㆍ저장, 운반 또는 사용을 금지하기 위하여 제27조에 따라 기후에너지환경부장관이 관계 중앙행정기관의 장과의 협의와 제7조에 따른 화학물질평가위원회의 심의를 거쳐 고시한 것을 말한다."⟩

/-- 제2조제10호의2. 정의 선언. -/
def «정의».«중점관리물질» : LegalTerm .chemicalsRegistration :=
  ⟨"중점관리물질", "제2조제10호의2", "“중점관리물질”이란 다음 각 목의 어느 하나에 해당하는 화학물질 중에서 위해성이 있다고 우려되어 제7조에 따른 화학물질평가위원회의 심의를 거쳐 기후에너지환경부장관이 정하여 고시하는 것을 말한다.\n가. 사람 또는 동물에게 암, 돌연변이, 생식능력 이상 또는 내분비계 장애를 일으키거나 일으킬 우려가 있는 물질\n나. 사람 또는 동식물의 체내에 축적성이 높고, 환경 중에 장기간 잔류하는 물질\n다. 사람에게 노출되는 경우 폐, 간, 신장 등의 장기에 손상을 일으킬 수 있는 물질\n라. 사람 또는 동식물에게 가목부터 다목까지의 물질과 동등한 수준 또는 그 이상의 심각한 위해를 줄 수 있는 물질"⟩

/-- 제2조제10호의3. 정의 선언. -/
def «정의».«유해성미확인물질» : LegalTerm .chemicalsRegistration :=
  ⟨"유해성미확인물질", "제2조제10호의3", "“유해성미확인물질”이란 제10조에 따라 기후에너지환경부장관에게 등록ㆍ신고하였으나 유해성과 관련한 자료가 없는 등의 사유로 해당 화학물질의 유해성을 확인하기 곤란한 물질로서 기후에너지환경부령으로 정하는 기준에 해당하는 물질을 말한다."⟩

/-- 제2조제11호. 정의 선언. -/
def «정의».«유해성» : LegalTerm .chemicalsRegistration :=
  ⟨"유해성", "제2조제11호", "“유해성”이란 화학물질의 독성 등 사람의 건강이나 환경에 좋지 아니한 영향을 미치는 화학물질 고유의 성질을 말한다."⟩

/-- 제2조제12호. 정의 선언. -/
def «정의».«위해성» : LegalTerm .chemicalsRegistration :=
  ⟨"위해성", "제2조제12호", "“위해성”이란 유해성이 있는 화학물질이 노출되는 경우 사람의 건강이나 환경에 피해를 줄 수 있는 정도를 말한다."⟩

/-- 제2조제13호. 정의 선언. -/
def «정의».«총칭명» : LegalTerm .chemicalsRegistration :=
  ⟨"총칭명", "제2조제13호", "“총칭명”(總稱名)이란 자료보호를 목적으로 화학물질의 본래의 이름을 대체하여 명명한 이름을 말한다."⟩

/-- 제2조제14호. 정의 선언. -/
def «정의».«사업자» : LegalTerm .chemicalsRegistration :=
  ⟨"사업자", "제2조제14호", "“사업자”란 영업의 목적으로 화학물질을 제조ㆍ수입ㆍ사용ㆍ판매하는 자를 말한다."⟩

/-- 제2조제15호. 정의 선언. -/
def «정의».«제품» : LegalTerm .chemicalsRegistration :=
  ⟨"제품", "제2조제15호", "“제품”이란 「소비자기본법」 제2조제1호에 따른 소비자가 사용하는 물품 또는 그 부분품이나 부속품으로서 소비자에게 화학물질의 노출을 유발할 가능성이 있는 다음 각 목의 것을 말한다.\n가. 혼합물로 이루어진 제품\n나. 화학물질이 사용 과정에서 유출되지 아니하고 특정한 고체 형태로 일정한 기능을 발휘하는 제품"⟩

/-- 제2조제17호. 정의 선언. -/
def «정의».«하위사용자» : LegalTerm .chemicalsRegistration :=
  ⟨"하위사용자", "제2조제17호", "“하위사용자”란 영업활동 과정에서 화학물질 또는 혼합물을 사용하는 자(법인의 경우에는 국내에 설립된 경우로 한정한다)를 말한다. 다만, 화학물질 또는 혼합물을 제조ㆍ수입ㆍ판매하는 자 또는 소비자는 제외한다."⟩

/-- 제2조제18호. 정의 선언. -/
def «정의».«판매» : LegalTerm .chemicalsRegistration :=
  ⟨"판매", "제2조제18호", "“판매”란 화학물질, 혼합물 또는 제품을 시장에 출시하는 행위를 말한다."⟩

/-- 제2조제19호. 정의 선언. -/
def «정의».«척추동물대체시험» : LegalTerm .chemicalsRegistration :=
  ⟨"척추동물대체시험", "제2조제19호", "“척추동물대체시험”이란 화학물질의 유해성, 위해성 등에 관한 정보를 생산하는 과정에서 살아있는 척추동물의 사용을 최소화하거나 부득이하게 척추동물을 사용하는 경우 불필요한 고통을 경감시키는 시험을 말한다."⟩

/-- 제7조제1항. 설치 선언. -/
def «설치».«화학물질평가위원회» : Institution .chemicalsRegistration :=
  ⟨"화학물질평가위원회", "제7조제1항", .required, "화학물질의 등록ㆍ신고, 제품에 들어있는 중점관리물질의 신고, 유해성ㆍ위해성에 관한 심사ㆍ평가 등과 관련한 다음 각 호의 사항을 심의하기 위하여 기후에너지환경부장관 소속으로 화학물질평가위원회(이하 “평가위원회”라 한다)를 둔다.\n1. 기본계획의 수립에 관한 사항\n2. 중점관리물질의 지정에 관한 사항\n3. 허가물질, 제한물질 또는 금지물질의 지정에 관한 사항\n4. 제10조제5항에 따라 등록하여야 하는 화학물질의 지정에 관한 사항\n4의2. 제11조제1항제2호에 따라 등록 등이 면제되는 화학물질의 지정에 관한 사항\n5. 삭제\n6. 그 밖에 화학물질의 등록ㆍ신고, 유해성ㆍ위해성에 관한 심사ㆍ평가 및 안전관리 등과 관련하여 대통령령으로 정하는 사항"⟩

/-- 제7조제6항. 설치 선언. -/
def «설치».«전문위원회» : Institution .chemicalsRegistration :=
  ⟨"전문위원회", "제7조제6항", .optional, "평가위원회의 심의사항을 전문적으로 연구ㆍ검토하기 위하여 필요한 경우에는 평가위원회의 위원과 관련 분야의 전문가로 구성되는 위해성평가위원회 등의 분야별 전문위원회를 둘 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제16조의3제3항. 조정안 제시와 수락 권고가 가능한 신청 수령 후 기간과 연장 상한. -/
abbrev mediation (days extra : Nat) (unavoidable : Prop) : Prop :=
  days ≤ 90 + extra ∧ extra ≤ 90 ∧ (0 < extra → unavoidable)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조. 적용범위 중 각 호의 결합(어느 하나). -/
abbrev anyItem3 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 item13 item14 item15 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12 ∨ item13 ∨ item14 ∨ item15

/-- 제6조제1항. 화학물질의 평가 등에 관한 기본계획 중 ‘5년마다’. -/
abbrev cycle6p1 (years : Nat) : Prop :=
  years = 5

/-- 제6조제3항. 화학물질의 평가 등에 관한 기본계획 중 각 호의 결합(모두). -/
abbrev allItems6p3 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5

/-- 제7조제2항. 화학물질평가위원회 중 ‘30명 이내’. -/
abbrev bound7p2 (people : Nat) : Prop :=
  people ≤ 30

/-- 제7조제5항. 화학물질평가위원회 중 재적위원 과반수 출석과 출석위원 과반수 찬성. -/
abbrev passes7p5 (v : Vote) : Prop :=
  v.valid ∧ majority v.present v.total ∧ majority v.yes v.present

/-- 제10조제2항제3호. 화학물질의 등록 등 중 ‘31일 이내’. -/
abbrev bound10p2i3 (days : Nat) : Prop :=
  days ≤ 31

/-- 제10조제4항. 화학물질의 등록 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem10p4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제11조제1항. 화학물질의 등록 등 면제 중 각 호의 결합(어느 하나). -/
abbrev anyItem11p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제12조제1항. 변경등록ㆍ변경신고 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem12p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제12조제2항. 변경등록ㆍ변경신고 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem12p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제12조제3항. 변경등록ㆍ변경신고 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem12p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제14조제2항. 화학물질의 등록 등 신청 시 제출 자료 중 각 호의 결합(어느 하나). -/
abbrev anyItem14p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제16조의3제1항. 등록신청자료의 공동제출ㆍ공동활용에 관한 분쟁의 조정 중 각 호의 결합(어느 하나). -/
abbrev anyItem16s3p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제16조의3제3항. 등록신청자료의 공동제출ㆍ공동활용에 관한 분쟁의 조정 중 ‘90일 이내’. -/
abbrev bound16s3p3 (days : Nat) : Prop :=
  days ≤ 90

/-- 제17조제4항. 척추동물시험자료에 관한 특례 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation17p4 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제17조의2제1항. 과징금의 부과 중 각 호의 결합(어느 하나). -/
abbrev anyItem17s2p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제17조의2제1항. 과징금의 부과 중 ‘10억원 이하’(원 단위). -/
abbrev amount17s2p1 (won : Nat) : Prop :=
  won ≤ 1000000000

/-- 제17조의2제1항. 과징금의 부과 중 ‘100분의 5 이하’. -/
abbrev ratio17s2p1 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≤ 5 * base

/-- 제19조제3항. 유해성평가 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem19p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제19조의2제3항. 사용료 중 각 호의 결합(어느 하나). -/
abbrev anyItem19s2p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제22조제4항. 시험기관의 지정 등 중 ‘매년’의 주기. -/
abbrev annual22p4 (years : Nat) : Prop :=
  years = 1

/-- 제23조제1항. 시험기관의 지정취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem23p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제23조제2항. 시험기관의 지정취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem23p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제23조제2항. 시험기관의 지정취소 등 중 ‘6개월 이내’. -/
abbrev bound23p2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제23조제2항제2호. 시험기관의 지정취소 등 중 ‘2년 이내’. -/
abbrev bound23p2i2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제23조제2항제2호. 시험기관의 지정취소 등 중 ‘2년 이상’. -/
abbrev bound23p2i2n2 (years : Nat) : Prop :=
  years ≥ 2

/-- 제24조제1항. 위해성평가 중 각 호의 결합(어느 하나). -/
abbrev anyItem24p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제26조. 허가물질 지정의 해제 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem26 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제27조제1항. 제한물질 또는 금지물질의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem27p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제28조. 제한물질 또는 금지물질 지정의 해제 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem28 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제29조제1항. 화학물질의 정보제공 중 각 호의 결합(어느 하나). -/
abbrev anyItem29p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제29조제3항. 화학물질의 정보제공 중 ‘1개월 이내’. -/
abbrev bound29p3 (months : Nat) : Prop :=
  months ≤ 1

/-- 제32조제1항. 제품에 들어있는 중점관리물질의 신고 중 각 호의 결합(모두). -/
abbrev allItems32p1 (item1 item2 : Prop) : Prop :=
  item1 ∧ item2

/-- 제32조제2항. 제품에 들어있는 중점관리물질의 신고 중 각 호의 결합(어느 하나). -/
abbrev anyItem32p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제33조제1항. 제품에 들어있는 중점관리물질의 변경신고 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem33p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제41조제1항. 녹색화학센터의 지정취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem41p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제41조제1항. 녹색화학센터의 지정취소 등 중 ‘6개월 이내’. -/
abbrev bound41p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제43조의2. 자료제공의 요청 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation43s2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제44조. 서류의 기록 및 보존 중 각 호의 결합(어느 하나). -/
abbrev anyItem44 (item2 item3 item4 : Prop) : Prop :=
  item2 ∨ item3 ∨ item4

/-- 제45조의2제3항. 권리ㆍ의무의 승계 중 ‘1개월 이내’. -/
abbrev bound45s2p3 (months : Nat) : Prop :=
  months ≤ 1

/-- 제45조의2제4항. 권리ㆍ의무의 승계 중 ‘1개월 이내’. -/
abbrev bound45s2p4 (months : Nat) : Prop :=
  months ≤ 1

/-- 제45조의3제1항. 자료유출사고 중 각 호의 결합(어느 하나). -/
abbrev anyItem45s3p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제46조. 수수료 중 각 호의 결합(어느 하나). -/
abbrev anyItem46 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제48조의2. 벌칙 적용에서 공무원 의제 중 각 호의 결합(어느 하나). -/
abbrev anyItem48s2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제50조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem50 (item1 item1s2 item2 item3 item3s2 item4 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2 ∨ item3 ∨ item3s2 ∨ item4

/-- 제50조. 벌칙 중 ‘5년 이하’. -/
abbrev bound50 (years : Nat) : Prop :=
  years ≤ 5

/-- 제50조. 벌칙 중 ‘1억원 이하’(원 단위). -/
abbrev amount50 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제51조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem51 (item2 item2s2 item3 item4 item5 : Prop) : Prop :=
  item2 ∨ item2s2 ∨ item3 ∨ item4 ∨ item5

/-- 제51조. 벌칙 중 ‘3년 이하’. -/
abbrev bound51 (years : Nat) : Prop :=
  years ≤ 3

/-- 제51조. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount51 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제52조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem52 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제52조. 벌칙 중 ‘1년 이하’. -/
abbrev bound52 (years : Nat) : Prop :=
  years ≤ 1

/-- 제52조. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount52 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제53조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare53 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제54조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem54p1 (item1 item2 item3 item4 item4s2 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item4s2 ∨ item5 ∨ item6 ∨ item7

/-- 제54조제1항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount54p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제54조제2항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount54p2 (won : Nat) : Prop :=
  won ≤ 3000000

end KoreanLaw.ChemicalsRegistration
