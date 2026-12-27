import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 지방행정제재ㆍ부과금의 징수 등에 관한 법률 -/

namespace KoreanLaw.LocalAdministrativeCharges

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«지방행정제재ㆍ부과금» : LegalTerm .localAdministrativeCharges :=
  ⟨"지방행정제재ㆍ부과금", "제2조제1호", "“지방행정제재ㆍ부과금”이란 지방자치단체의 장 및 그 소속 행정기관의 장이 행정목적을 달성하기 위하여 법률에 따라 부과ㆍ징수(국가기관의 장으로부터 위임ㆍ위탁받아 부과ㆍ징수하는 경우를 포함한다)하여 지방자치단체의 수입으로 하는 조세 외의 금전으로서 다음 각 목의 어느 하나에 해당되는 것을 말한다.\n가. 다른 법률에서 이 법에 따라 징수하기로 한 과징금, 이행강제금, 부담금 및 변상금\n나. 그 밖의 조세 외의 금전으로서 다른 법률에서 이 법에 따라 징수하기로 한 금전"⟩

/-- 제2조제1호의2. 정의 선언. -/
def «정의».«지방세외수입» : LegalTerm .localAdministrativeCharges :=
  ⟨"지방세외수입", "제2조제1호의2", "“지방세외수입”이란 지방행정제재ㆍ부과금과 그 밖의 다른 법률 또는 조례에 따라 부과ㆍ징수하는 지방자치단체의 조세 외의 금전 수입으로서 수수료, 재산임대수입 등 행정안전부령으로 정하는 금전 수입을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«지방행정제재ㆍ부과금관계법» : LegalTerm .localAdministrativeCharges :=
  ⟨"지방행정제재ㆍ부과금관계법", "제2조제2호", "“지방행정제재ㆍ부과금관계법”이란 지방행정제재ㆍ부과금의 부과ㆍ징수에 관한 근거를 규정한 법률로서 이 법을 제외한 법률을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«징수공무원» : LegalTerm .localAdministrativeCharges :=
  ⟨"징수공무원", "제2조제3호", "“징수공무원”이란 지방자치단체의 장 또는 지방자치단체의 장으로부터 지방행정제재ㆍ부과금의 부과ㆍ징수 등에 관한 사무를 위임받은 공무원을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«납부의무자» : LegalTerm .localAdministrativeCharges :=
  ⟨"납부의무자", "제2조제4호", "“납부의무자”란 지방행정제재ㆍ부과금관계법에 따라 지방행정제재ㆍ부과금을 납부할 의무가 있는 자를 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«체납자» : LegalTerm .localAdministrativeCharges :=
  ⟨"체납자", "제2조제5호", "“체납자”란 납부의무자로서 지방행정제재ㆍ부과금을 납부기한까지 납부하지 아니한 자를 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«가산금» : LegalTerm .localAdministrativeCharges :=
  ⟨"가산금", "제2조제6호", "“가산금”이란 납부의무자가 지방행정제재ㆍ부과금을 납부기한까지 납부하지 아니할 때에 지방행정제재ㆍ부과금관계법에 따라 지방행정제재ㆍ부과금에 가산하여 징수하는 금액과 납부기한이 지난 후 일정기한까지 납부하지 아니할 때에 그 금액에 다시 가산하여 징수하는 금액을 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«체납처분비» : LegalTerm .localAdministrativeCharges :=
  ⟨"체납처분비", "제2조제7호", "“체납처분비”란 이 법 중 체납처분에 관한 규정에 따라 재산의 압류ㆍ보관ㆍ운반과 매각에 든 비용(매각을 대행시키는 경우 그 수수료를 포함한다)을 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«지방행정제재ㆍ부과징수금» : LegalTerm .localAdministrativeCharges :=
  ⟨"지방행정제재ㆍ부과징수금", "제2조제8호", "“지방행정제재ㆍ부과징수금”이란 지방행정제재ㆍ부과금과 가산금 및 체납처분비를 말한다."⟩

/-- 제2조제9호. 정의 선언. -/
def «정의».«부과» : LegalTerm .localAdministrativeCharges :=
  ⟨"부과", "제2조제9호", "“부과”란 지방자치단체의 장이 지방행정제재ㆍ부과금관계법에 따라 납부의무자에게 지방행정제재ㆍ부과금을 부담하게 하는 것을 말한다."⟩

/-- 제2조제10호. 정의 선언. -/
def «정의».«징수» : LegalTerm .localAdministrativeCharges :=
  ⟨"징수", "제2조제10호", "“징수”란 지방자치단체의 장이 이 법 및 지방행정제재ㆍ부과금관계법에 따라 납부의무자로부터 지방행정제재ㆍ부과징수금을 거두어들이는 것을 말한다."⟩

/-- 제2조제11호. 정의 선언. -/
def «정의».«체납액» : LegalTerm .localAdministrativeCharges :=
  ⟨"체납액", "제2조제11호", "“체납액”이란 체납된 지방행정제재ㆍ부과징수금을 말한다."⟩

/-- 제2조제12호. 정의 선언. -/
def «정의».«지방세외수입정보통신망» : LegalTerm .localAdministrativeCharges :=
  ⟨"지방세외수입정보통신망", "제2조제12호", "“지방세외수입정보통신망”이란 「전자정부법」 제2조제10호에 따른 정보통신망으로서 지방자치단체의 지방세외수입의 부과ㆍ징수 및 관리에 관한 업무를 처리하기 위하여 행정안전부장관이 고시하는 정보통신망을 말한다."⟩

/-- 제2조제13호. 정의 선언. -/
def «정의».«전자납부» : LegalTerm .localAdministrativeCharges :=
  ⟨"전자납부", "제2조제13호", "“전자납부”란 지방세외수입을 지방세외수입정보통신망 또는 제22조제1항제1호에 따른 지방세외수입정보통신망과 지방세외수입수납대행기관 정보통신망의 연계 방식을 통하여 인터넷, 전화통신장치, 자동입출금기 등의 전자매체를 이용하여 납부하는 것을 말한다."⟩

/-- 제2조제14호. 정의 선언. -/
def «정의».«전자송달» : LegalTerm .localAdministrativeCharges :=
  ⟨"전자송달", "제2조제14호", "“전자송달”이란 이 법이나 지방행정제재ㆍ부과금관계법에 따라 지방세외수입정보통신망 또는 「정보통신망 이용촉진 및 정보보호 등에 관한 법률」 제2조제1항제1호의 정보통신망으로서 송달을 위하여 지방세외수입정보통신망과 연계된 정보통신망을 이용하여 송달하는 것을 말한다."⟩

/-- 제22조의3제1항. 설치 선언. -/
def «설치».«지방세외수입 정책협의회» : Institution .localAdministrativeCharges :=
  ⟨"지방세외수입 정책협의회", "제22조의3제1항", .required, "지방세외수입의 효율적인 징수 및 관리 등에 필요한 사항을 관계 행정기관 등과 협의ㆍ조정하고 관련 정책을 종합적인 관점에서 수립ㆍ추진하기 위하여 행정안전부에 지방세외수입 정책협의회(이하 “협의회”라 한다)를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제8조제1항. 지방행정제재ㆍ부과금 납부기한 경과 후 독촉장 발급. -/
abbrev reminder (notPaidInFullWhenDue issued : Prop) (days : Nat) : Prop :=
  notPaidInFullWhenDue → issued ∧ days ≤ 50

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제3항. 과세정보 등의 요구ㆍ이용 등 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation5p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제6조제1항. 체납 또는 정리보류 자료의 제공 중 각 호의 결합(어느 하나). -/
abbrev anyItem6p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제6조제1항제1호. 체납 또는 정리보류 자료의 제공 중 ‘500만원 이상’(원 단위). -/
abbrev amount6p1i1 (won : Nat) : Prop :=
  won ≥ 5000000

/-- 제6조제1항제2호. 체납 또는 정리보류 자료의 제공 중 ‘3회 이상’. -/
abbrev bound6p1i2 (times : Nat) : Prop :=
  times ≥ 3

/-- 제6조제1항제2호. 체납 또는 정리보류 자료의 제공 중 ‘500만원 이상’(원 단위). -/
abbrev amount6p1i2 (won : Nat) : Prop :=
  won ≥ 5000000

/-- 제6조제2항. 체납 또는 정리보류 자료의 제공 중 각 호의 결합(어느 하나). -/
abbrev anyItem6p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제6조제2항제1호. 체납 또는 정리보류 자료의 제공 중 ‘100만원 이상’(원 단위). -/
abbrev amount6p2i1 (won : Nat) : Prop :=
  won ≥ 1000000

/-- 제6조제2항제2호. 체납 또는 정리보류 자료의 제공 중 ‘3회 이상’. -/
abbrev bound6p2i2 (times : Nat) : Prop :=
  times ≥ 3

/-- 제6조제2항제2호. 체납 또는 정리보류 자료의 제공 중 ‘5만원 이상’(원 단위). -/
abbrev amount6p2i2 (won : Nat) : Prop :=
  won ≥ 50000

/-- 제7조. 대금지급 정지 중 ‘100만원 이상’(원 단위). -/
abbrev amount7 (won : Nat) : Prop :=
  won ≥ 1000000

/-- 제7조의2제2항. 관허사업의 제한 중 ‘3회 이상’. -/
abbrev bound7s2p2 (times : Nat) : Prop :=
  times ≥ 3

/-- 제7조의2제2항. 관허사업의 제한 중 ‘30만원 이상’(원 단위). -/
abbrev amount7s2p2 (won : Nat) : Prop :=
  won ≥ 300000

/-- 제7조의3제1항. 체납자의 명단공개 중 ‘1천만원 이상’(원 단위). -/
abbrev amount7s3p1 (won : Nat) : Prop :=
  won ≥ 10000000

/-- 제7조의3제2항. 체납자의 명단공개 중 ‘1천만원 이상’(원 단위). -/
abbrev amount7s3p2 (won : Nat) : Prop :=
  won ≥ 10000000

/-- 제7조의3제2항. 체납자의 명단공개 중 ‘3천만원 이하’(원 단위). -/
abbrev amount7s3p2n2 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제7조의3제6항. 체납자의 명단공개 중 ‘1천만원 이상’(원 단위). -/
abbrev amount7s3p6 (won : Nat) : Prop :=
  won ≥ 10000000

/-- 제7조의5. 소액 징수면제 중 ‘2천원 미만’(원 단위). -/
abbrev amount7s5 (won : Nat) : Prop :=
  won < 2000

/-- 제8조제1항. 독촉 중 ‘50일 이내’. -/
abbrev bound8p1 (days : Nat) : Prop :=
  days ≤ 50

/-- 제8조제2항. 독촉 중 ‘20일 이내’. -/
abbrev bound8p2 (days : Nat) : Prop :=
  days ≤ 20

/-- 제11조. 질문권ㆍ검사권 중 각 호의 결합(어느 하나). -/
abbrev anyItem11 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제11조제7호. 질문권ㆍ검사권 중 ‘3회 이상’. -/
abbrev bound11i7 (times : Nat) : Prop :=
  times ≥ 3

/-- 제11조제7호. 질문권ㆍ검사권 중 ‘1천만원 이상’(원 단위). -/
abbrev amount11i7 (won : Nat) : Prop :=
  won ≥ 10000000

/-- 제11조의2제2항. 수색의 권한과 방법 중 각 호의 결합(어느 하나). -/
abbrev anyItem11s2p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제12조제2항. 검사 및 수색 참여자 중 ‘2명 이상’. -/
abbrev bound12p2 (people : Nat) : Prop :=
  people ≥ 2

/-- 제13조제1항. 압류조서 중 각 호의 결합(어느 하나). -/
abbrev anyItem13p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제14조제1항. 압류해제의 요건 중 각 호의 결합(어느 하나). -/
abbrev anyItem14p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제14조제2항. 압류해제의 요건 중 각 호의 결합(어느 하나). -/
abbrev anyItem14p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제17조제1항. 체납처분 유예 중 각 호의 결합(어느 하나). -/
abbrev anyItem17p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제22조의2제1항. 지방세외수입의 분석ㆍ진단 등 중 ‘매년’의 주기. -/
abbrev annual22s2p1 (years : Nat) : Prop :=
  years = 1

/-- 제23조. 벌칙 중 ‘3년 이하’. -/
abbrev bound23 (years : Nat) : Prop :=
  years ≤ 3

/-- 제23조. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount23 (won : Nat) : Prop :=
  won ≤ 30000000

end KoreanLaw.LocalAdministrativeCharges
