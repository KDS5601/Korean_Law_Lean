import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 생물다양성 보전 및 이용에 관한 법률 -/

namespace KoreanLaw.Biodiversity

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«생물다양성» : LegalTerm .biodiversity :=
  ⟨"생물다양성", "제2조제1호", "\"생물다양성\"이란 육상생태계 및 수생생태계와 이들의 복합생태계를 포함하는 모든 원천에서 발생한 생물체의 다양성을 말하며, 종내(種內)ㆍ종간(種間) 및 생태계의 다양성을 포함한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«생태계» : LegalTerm .biodiversity :=
  ⟨"생태계", "제2조제2호", "\"생태계\"란 식물ㆍ동물 및 미생물 군집(群集)들과 무생물 환경이 기능적인 단위로 상호작용하는 역동적인 복합체를 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«생물자원» : LegalTerm .biodiversity :=
  ⟨"생물자원", "제2조제3호", "\"생물자원\"이란 사람을 위하여 가치가 있거나 실제적 또는 잠재적 용도가 있는 유전자원, 생물체, 생물체의 부분, 개체군 또는 생물의 구성요소를 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«유전자원» : LegalTerm .biodiversity :=
  ⟨"유전자원", "제2조제4호", "\"유전자원\"이란 유전(遺傳)의 기능적 단위를 포함하는 식물ㆍ동물ㆍ미생물 또는 그 밖에 유전적 기원이 되는 유전물질 중 실질적 또는 잠재적 가치를 지닌 물질을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«지속가능한 이용» : LegalTerm .biodiversity :=
  ⟨"지속가능한 이용", "제2조제5호", "\"지속가능한 이용\"이란 현재 세대와 미래 세대가 동등한 기회를 가지고 생물자원을 이용하여 그 혜택을 누릴 수 있도록 생물다양성의 감소를 유발하지 아니하는 방식과 속도로 생물다양성의 구성요소를 이용하는 것을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«전통지식» : LegalTerm .biodiversity :=
  ⟨"전통지식", "제2조제6호", "\"전통지식\"이란 생물다양성의 보전 및 생물자원의 지속가능한 이용에 적합한 전통적 생활양식을 유지하여 온 개인 또는 지역사회의 지식, 기술 및 관행(慣行) 등을 말한다."⟩

/-- 제2조제6호의2. 정의 선언. -/
def «정의».«유입주의 생물» : LegalTerm .biodiversity :=
  ⟨"유입주의 생물", "제2조제6호의2", "\"유입주의 생물\"이란 국내에 유입(流入)될 경우 생태계에 위해(危害)를 미칠 우려가 있는 생물로서 기후에너지환경부장관이 지정ㆍ고시하는 것을 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«외래생물» : LegalTerm .biodiversity :=
  ⟨"외래생물", "제2조제7호", "\"외래생물\"이란 외국으로부터 인위적 또는 자연적으로 유입되어 그 본래의 원산지 또는 서식지를 벗어나 존재하게 된 생물을 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«생태계교란 생물» : LegalTerm .biodiversity :=
  ⟨"생태계교란 생물", "제2조제8호", "\"생태계교란 생물\"이란 다음 각 목의 어느 하나에 해당하는 생물로서 제21조의2제1항에 따른 위해성평가 결과 생태계 등에 미치는 위해가 큰 것으로 판단되어 기후에너지환경부장관이 지정ㆍ고시하는 것을 말한다.\n가. 유입주의 생물 및 외래생물 중 생태계의 균형을 교란하거나 교란할 우려가 있는 생물\n나. 유입주의 생물이나 외래생물에 해당하지 아니하는 생물 중 특정 지역에서 생태계의 균형을 교란하거나 교란할 우려가 있는 생물\n다. 삭제"⟩

/-- 제2조제8호의2. 정의 선언. -/
def «정의».«생태계위해우려 생물» : LegalTerm .biodiversity :=
  ⟨"생태계위해우려 생물", "제2조제8호의2", "\"생태계위해우려 생물\"이란 다음 각 목의 어느 하나에 해당하는 생물로서 제21조의2제1항에 따른 위해성평가 결과 생태계 등에 유출될 경우 위해를 미칠 우려가 있어 관리가 필요하다고 판단되어 기후에너지환경부장관이 지정ㆍ고시하는 것을 말한다.\n가. 「야생생물 보호 및 관리에 관한 법률」 제2조제2호에 따른 멸종위기 야생생물 등 특정 생물의 생존이나 「자연환경보전법」 제12조제1항에 따른 생태ㆍ경관보전지역 등 특정 지역의 생태계에 부정적 영향을 주거나 줄 우려가 있는 생물\n나. 제8호 각 목의 어느 하나에 해당하는 생물 중 산업용으로 사용 중인 생물로서 다른 생물 등으로 대체가 곤란한 생물"⟩

/-- 제2조제9호. 정의 선언. -/
def «정의».«외국인» : LegalTerm .biodiversity :=
  ⟨"외국인", "제2조제9호", "\"외국인\"이란 다음 각 목의 어느 하나에 해당하는 자를 말한다.\n가. 대한민국 국적을 가지지 아니한 사람\n나. 외국의 법률에 따라 설립된 법인(외국에 본점 또는 주된 사무소를 가진 법인으로서 대한민국의 법률에 따라 설립된 법인을 포함한다)"⟩

/-- 제2조제10호. 정의 선언. -/
def «정의».«생태계서비스» : LegalTerm .biodiversity :=
  ⟨"생태계서비스", "제2조제10호", "\"생태계서비스\"란 인간이 생태계로부터 얻는 다음 각 목의 어느 하나에 해당하는 혜택을 말한다.\n가. 식량, 수자원, 목재 등 유형적 생산물을 제공하는 공급서비스\n나. 대기 정화, 탄소 흡수, 기후 조절, 재해 방지 등의 환경조절서비스\n다. 생태 관광, 아름답고 쾌적한 경관, 휴양 등의 문화서비스\n라. 토양 형성, 서식지 제공, 물질 순환 등 자연을 유지하는 지지서비스"⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제16조제3항. 생태계서비스지불제계약 불이행 또는 해지 시 상대방 통보 기한. -/
abbrev contractNotice (nonperformance intendsTermination otherPartyNotified : Prop) (monthsBefore :
    Nat) : Prop :=
  nonperformance ∨ intendsTermination → otherPartyNotified ∧ monthsBefore ≥ 3

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제7조제1항. 국가생물다양성전략의 수립 중 ‘5년마다’. -/
abbrev cycle7p1 (years : Nat) : Prop :=
  years = 5

/-- 제7조제2항. 국가생물다양성전략의 수립 중 각 호의 결합(모두). -/
abbrev allItems7p2 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8

/-- 제8조제1항. 국가생물다양성전략 시행계획의 수립ㆍ시행 중 ‘매년’의 주기. -/
abbrev annual8p1 (years : Nat) : Prop :=
  years = 1

/-- 제11조제3항. 생물자원의 국외반출 중 각 호의 결합(어느 하나). -/
abbrev anyItem11p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제12조제1항. 생물자원의 국외반출 승인취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem12p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제14조제1항. 생물다양성 감소 등에 대한 긴급 조치 중 각 호의 결합(어느 하나). -/
abbrev anyItem14p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제16조의2제1항. 생태계서비스지불제계약의 민간 참여 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem16s2p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제16조의3제4항. 생태계서비스지불제계약 지원센터 지정ㆍ운영 중 각 호의 결합(어느 하나). -/
abbrev anyItem16s3p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제22조의2제2항. 유입주의 생물의 관리 중 특별한 사정이 없는 경우의 요청 이행. -/
abbrev cooperation22s2p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제25조제1항. 승인ㆍ허가의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem25p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제28조의2. 전문인력 양성기관의 지정취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem28s2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제28조의2제2호. 전문인력 양성기관의 지정취소 중 ‘1년 이상’. -/
abbrev bound28s2i2 (years : Nat) : Prop :=
  years ≥ 1

/-- 제30조제1항. 보고 및 검사 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem30p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9

/-- 제32조. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem32 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제35조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem35 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제35조. 벌칙 중 ‘2년 이하’. -/
abbrev bound35 (years : Nat) : Prop :=
  years ≤ 2

/-- 제35조. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount35 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제36조. 몰수 중 각 호의 결합(어느 하나). -/
abbrev anyItem36 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제37조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare37 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제38조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem38p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제38조제1항. 과태료 중 ‘200만원 이하’(원 단위). -/
abbrev amount38p1 (won : Nat) : Prop :=
  won ≤ 2000000

end KoreanLaw.Biodiversity
