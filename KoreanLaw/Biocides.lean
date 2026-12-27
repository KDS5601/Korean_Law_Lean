import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 생활화학제품 및 살생물제의 안전관리에 관한 법률 -/

namespace KoreanLaw.Biocides

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제3조제1호. 정의 선언. -/
def «정의».«화학물질» : LegalTerm .biocides :=
  ⟨"화학물질", "제3조제1호", "“화학물질”이란 원소ㆍ화합물 및 그에 인위적인 반응을 일으켜 얻은 물질과 자연 상태에서 존재하는 물질을 화학적으로 변형시키거나 추출 또는 정제한 것을 말한다."⟩

/-- 제3조제2호. 정의 선언. -/
def «정의».«위해성» : LegalTerm .biocides :=
  ⟨"위해성", "제3조제2호", "“위해성”이란 화학물질 또는 살생물물질이 노출될 경우 사람의 건강이나 환경에 피해를 줄 수 있는 정도를 말한다."⟩

/-- 제3조제3호. 정의 선언. -/
def «정의».«생활화학제품» : LegalTerm .biocides :=
  ⟨"생활화학제품", "제3조제3호", "“생활화학제품”이란 가정, 사무실, 다중이용시설 등 일상적인 생활공간에서 사용되는 화학제품으로서 사람이나 환경에 화학물질의 노출을 유발할 가능성이 있는 것을 말한다."⟩

/-- 제3조제4호. 정의 선언. -/
def «정의».«안전확인대상생활화학제품» : LegalTerm .biocides :=
  ⟨"안전확인대상생활화학제품", "제3조제4호", "“안전확인대상생활화학제품”이란 기후에너지환경부장관이 제8조제1항에 따른 위해성평가를 한 결과 위해성이 있다고 인정되어 같은 조 제3항 본문에 따라 지정ㆍ고시한 생활화학제품을 말한다."⟩

/-- 제3조제5호. 정의 선언. -/
def «정의».«유해생물» : LegalTerm .biocides :=
  ⟨"유해생물", "제3조제5호", "“유해생물”이란 사람이나 동물에게 직접적 또는 간접적으로 해로운 영향을 주는 생물을 말한다."⟩

/-- 제3조제6호. 정의 선언. -/
def «정의».«살생물제» : LegalTerm .biocides :=
  ⟨"살생물제", "제3조제6호", "“살생물제”(殺生物劑)란 살생물물질, 살생물제품 및 살생물처리제품을 말한다."⟩

/-- 제3조제7호. 정의 선언. -/
def «정의».«살생물물질» : LegalTerm .biocides :=
  ⟨"살생물물질", "제3조제7호", "“살생물물질”이란 유해생물을 제거, 무해화(無害化) 또는 억제(이하 “제거등”이라 한다)하는 기능으로 사용하는 화학물질, 천연물질 또는 미생물을 말한다."⟩

/-- 제3조제8호. 정의 선언. -/
def «정의».«살생물제품» : LegalTerm .biocides :=
  ⟨"살생물제품", "제3조제8호", "“살생물제품”이란 유해생물의 제거등을 주된 목적으로 하는 다음 각 목의 어느 하나에 해당하는 제품을 말한다.\n가. 한 가지 이상의 살생물물질로 구성되거나 살생물물질과 살생물물질이 아닌 화학물질ㆍ천연물질 또는 미생물이 혼합된 제품\n나. 화학물질 또는 화학물질ㆍ천연물질 또는 미생물의 혼합물로부터 살생물물질을 생성하는 제품"⟩

/-- 제3조제9호. 정의 선언. -/
def «정의».«살생물처리제품» : LegalTerm .biocides :=
  ⟨"살생물처리제품", "제3조제9호", "“살생물처리제품”이란 제품의 주된 목적 외에 유해생물 제거등의 부수적인 목적을 위하여 살생물제품을 사용한 제품을 말한다."⟩

/-- 제3조제10호. 정의 선언. -/
def «정의».«나노물질» : LegalTerm .biocides :=
  ⟨"나노물질", "제3조제10호", "“나노물질”이란 다음 각 목의 어느 하나에 해당하는 물질을 말한다.\n가. 3차원의 외형치수 중 최소 1차원의 크기가 1나노미터에서 100나노미터인 입자의 개수가 50퍼센트 이상 분포하는 물질\n나. 3차원의 외형치수 중 최소 1차원의 크기가 1나노미터 이하인 풀러렌(fullerene), 그래핀 플레이크(graphene flake) 또는 단일벽 탄소나노튜브"⟩

/-- 제3조제11호. 정의 선언. -/
def «정의».«물질동등성» : LegalTerm .biocides :=
  ⟨"물질동등성", "제3조제11호", "“물질동등성”이란 서로 다른 살생물물질 간에 화학적 조성(組成), 위해성 및 유해생물 제거등의 효과ㆍ효능이 기술적으로 동등한 성질을 말한다."⟩

/-- 제3조제12호. 정의 선언. -/
def «정의».«제품유사성» : LegalTerm .biocides :=
  ⟨"제품유사성", "제3조제12호", "“제품유사성”이란 서로 다른 살생물제품 간에 동일한 살생물물질(물질동등성을 인정받은 것을 포함한다)이 들어있고, 살생물제품에 들어있는 물질의 성분ㆍ배합비율, 살생물제품의 용도, 위해성 및 유해생물 제거등의 효과ㆍ효능이 유사한 성질을 말한다."⟩

/-- 제3조제13호. 정의 선언. -/
def «정의».«유족» : LegalTerm .biocides :=
  ⟨"유족", "제3조제13호", "“유족”이란 사망한 사람의 배우자(사실상 혼인 관계에 있는 사람을 포함한다)ㆍ자녀ㆍ부모ㆍ손자녀ㆍ조부모 또는 형제자매를 말한다."⟩

/-- 제3조제14호. 정의 선언. -/
def «정의».«화학물질저감 우수제품» : LegalTerm .biocides :=
  ⟨"화학물질저감 우수제품", "제3조제14호", "“화학물질저감 우수제품”이란 생활화학제품 또는 살생물제 중 위해성이 있는 화학물질의 사용을 현저히 줄이거나 인체에 해로운 화학물질을 보다 위해성이 낮은 화학물질로 대체한 제품으로서 기후에너지환경부장관이 정하여 고시하는 선정 기준에 적합한 제품을 말한다."⟩

/-- 제6조제1항. 설치 선언. -/
def «설치».«생활화학제품 및 살생물제 관리위원회» : Institution .biocides :=
  ⟨"생활화학제품 및 살생물제 관리위원회", "제6조제1항", .required, "생활화학제품 및 살생물제의 관리에 관한 다음 각 호의 사항을 심의하기 위하여 기후에너지환경부장관 소속으로 생활화학제품 및 살생물제 관리위원회(이하 “관리위원회”라 한다)를 둔다.\n1. 제4조제1항에 따른 종합계획의 수립에 관한 사항\n2. 제8조제3항 본문에 따른 안전확인대상생활화학제품의 지정에 관한 사항\n3. 제9조제1항에 따른 안전기준, 제10조제8항에 따른 표시기준에 관한 사항\n4. 제12조제1항 본문에 따른 살생물물질의 승인, 제16조제2항 전단에 따른 물질동등성의 인정(이하 “물질동등성 인정”이라 한다) 및 제17조제1항ㆍ제2항에 따른 승인ㆍ인정의 취소 등에 관한 사항\n5. 제20조제1항에 따른 살생물제품의 승인, 제25조제2항 전단에 따른 제품유사성의 인정(이하 “제품유사성 인정”이라 한다) 및 제26조제1항ㆍ제2항에 따른 승인ㆍ인정의 취소 등에 관한 사항\n6. 제30조제4항에 따른 살생물처리제품에 대한 정보 제공 또는 열람 명령에 관한 사항\n7. 제31조제2항에 따른 자료의 비공개에 관한 사항\n8. 삭제\n9. 그 밖에 생활화학제품 및 살생물제의 안전관리와 관련하여 관리위원회의 위원장이 심의에 부치는 사항"⟩

/-- 제6조제6항. 설치 선언. -/
def «설치».«전문위원회» : Institution .biocides :=
  ⟨"전문위원회", "제6조제6항", .optional, "관리위원회의 심의사항을 전문적으로 연구ㆍ검토하기 위하여 필요한 경우에는 기후에너지환경부령으로 정하는 바에 따라 관리위원회의 위원과 관련 분야의 전문가로 구성되는 분야별 전문위원회를 둘 수 있다."⟩

/-- 제48조의15제5항. 설치 선언. -/
def «설치».«구제계정운용위원회» : Institution .biocides :=
  ⟨"구제계정운용위원회", "제48조의15제5항", .required, "제4항에 따라 구제계정의 관리ㆍ운용에 관한 업무를 위탁받은 운영기관의 장은 구제계정의 관리ㆍ운용 등을 위하여 구제계정운용위원회를 구성ㆍ운영하여야 한다."⟩

/-- 제48조의16제3항. 정의 선언. -/
def «정의».«원인제품사용비율» : LegalTerm .biocides :=
  ⟨"원인제품사용비율", "제48조의16제3항", "제2항에서 “원인제품사용비율”이란 조사단의 조사를 통하여 확인된 총 구제급여 대상자가 사용한 원인제품 중 개별 제조ㆍ수입업자의 점유율을 말하며, 구체적인 산정 방법은 대통령령으로 정한다."⟩

/-- 제48조의16제4항. 정의 선언. -/
def «정의».«원인제품판매비율» : LegalTerm .biocides :=
  ⟨"원인제품판매비율", "제48조의16제4항", "제2항에서 “원인제품판매비율”이란 원인제품의 총 판매량 중 개별 제조ㆍ수입사업자의 판매량 점유율을 말하며, 구체적인 산정 방법은 대통령령으로 정한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제4조제1항. 생활화학제품 및 살생물제 관리에 관한 종합계획의 수립. 5년 단위의 수립 의무에 한정하며 계획 내용과 절차는 별도로 확인한다. -/
abbrev planningDuty (drawnUp : Prop) (cycleYears : Nat) : Prop :=
  cycleYears = 5 ∧ drawnUp

/-- 제6조제5항. 생활화학제품 및 살생물제 관리위원회의 의결. 재적 과반수 출석과 출석 과반수 찬성을 각각 계산한다. -/
abbrev resolution (seats attending approval : Nat) : Prop :=
  0 < seats ∧ approval ≤ attending ∧ attending ≤ seats ∧
    majority attending seats ∧ majority approval attending

/-- 제33조제4항. 척추동물 시험자료에 관한 특례. 해당 자료요청을 받은 자의 이행 의무와 정당한 사유의 예외. -/
abbrev responseRequired (withinScope requestReceived validExcuse complied : Prop) : Prop :=
  withinScope ∧ requestReceived ∧ ¬validExcuse → complied

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조제1항. 생활화학제품 및 살생물제 관리에 관한 종합계획의 수립 중 ‘5년마다’. -/
abbrev cycle4p1 (years : Nat) : Prop :=
  years = 5

/-- 제4조제3항. 생활화학제품 및 살생물제 관리에 관한 종합계획의 수립 중 각 호의 결합(모두). -/
abbrev allItems4p3 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6

/-- 제5조제1항. 적용 범위 중 각 호의 결합(어느 하나). -/
abbrev anyItem5p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12

/-- 제5조제2항. 적용 범위 중 각 호의 결합(어느 하나). -/
abbrev anyItem5p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제6조제2항. 생활화학제품 및 살생물제 관리위원회 중 ‘20명 이내’. -/
abbrev bound6p2 (people : Nat) : Prop :=
  people ≤ 20

/-- 제6조제5항. 생활화학제품 및 살생물제 관리위원회 중 재적위원 과반수 출석과 출석위원 과반수 찬성. -/
abbrev passes6p5 (v : Vote) : Prop :=
  v.valid ∧ majority v.present v.total ∧ majority v.yes v.present

/-- 제8조제1항. 위해성평가 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem8p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제9조제2항. 안전확인대상생활화학제품의 안전기준 중 각 호의 결합(모두). -/
abbrev allItems9p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4

/-- 제11조제1항. 안전확인대상생활화학제품의 제조ㆍ수입 금지 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem11p1 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제12조제3항. 살생물물질의 승인 중 각 호의 결합(어느 하나). -/
abbrev anyItem12p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제12조제4항. 살생물물질의 승인 중 ‘10년 이내’. -/
abbrev bound12p4 (years : Nat) : Prop :=
  years ≤ 10

/-- 제12조제4항. 살생물물질의 승인 중 ‘7년 이내’. -/
abbrev bound12p4n2 (years : Nat) : Prop :=
  years ≤ 7

/-- 제13조제2항. 물질승인의 신청 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem13p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제14조제3항. 물질승인의 절차 등 중 ‘30일 이상’. -/
abbrev bound14p3 (days : Nat) : Prop :=
  days ≥ 30

/-- 제14조제3항. 물질승인의 절차 등 중 ‘30일 이내’. -/
abbrev bound14p3n2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제14조제3항. 물질승인의 절차 등 중 ‘30일 이내’. -/
abbrev bound14p3n3 (days : Nat) : Prop :=
  days ≤ 30

/-- 제14조제4항. 물질승인의 절차 등 중 ‘30일 이내’. -/
abbrev bound14p4 (days : Nat) : Prop :=
  days ≤ 30

/-- 제14조제5항. 물질승인의 절차 등 중 ‘30일 이내’. -/
abbrev bound14p5 (days : Nat) : Prop :=
  days ≤ 30

/-- 제14조제5항. 물질승인의 절차 등 중 ‘30일 이내’. -/
abbrev bound14p5n2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제17조제1항. 물질승인의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem17p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제17조제1항. 물질승인의 취소 등 중 ‘1년 이내’. -/
abbrev bound17p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제17조제2항. 물질승인의 취소 등 중 ‘1년 이내’. -/
abbrev bound17p2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제18조제3항. 기존살생물물질의 승인유예 중 ‘6개월 이내’. -/
abbrev bound18p3 (months : Nat) : Prop :=
  months ≤ 6

/-- 제18조제4항. 기존살생물물질의 승인유예 중 ‘10년 이내’. -/
abbrev bound18p4 (years : Nat) : Prop :=
  years ≤ 10

/-- 제19조제1항. 물질승인 신청계획서 등의 제출 중 ‘1년 이내’. -/
abbrev bound19p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제20조제5항. 살생물제품의 승인 중 ‘10년 이내’. -/
abbrev bound20p5 (years : Nat) : Prop :=
  years ≤ 10

/-- 제20조제5항. 살생물제품의 승인 중 ‘5년 이내’. -/
abbrev bound20p5n2 (years : Nat) : Prop :=
  years ≤ 5

/-- 제21조제2항. 제품승인의 신청 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem21p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제22조제3항. 제품승인의 절차 등 중 ‘30일 이상’. -/
abbrev bound22p3 (days : Nat) : Prop :=
  days ≥ 30

/-- 제22조제3항. 제품승인의 절차 등 중 ‘30일 이내’. -/
abbrev bound22p3n2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제22조제3항. 제품승인의 절차 등 중 ‘30일 이내’. -/
abbrev bound22p3n3 (days : Nat) : Prop :=
  days ≤ 30

/-- 제22조제4항. 제품승인의 절차 등 중 ‘30일 이내’. -/
abbrev bound22p4 (days : Nat) : Prop :=
  days ≤ 30

/-- 제22조제5항. 제품승인의 절차 등 중 ‘30일 이내’. -/
abbrev bound22p5 (days : Nat) : Prop :=
  days ≤ 30

/-- 제22조제5항. 제품승인의 절차 등 중 ‘30일 이내’. -/
abbrev bound22p5n2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제24조제1항. 제품승인의 특례 중 각 호의 결합(모두). -/
abbrev allItems24p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4

/-- 제26조제1항. 제품승인의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem26p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제26조제1항. 제품승인의 취소 등 중 ‘1년 이내’. -/
abbrev bound26p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제26조제2항. 제품승인의 취소 등 중 ‘1년 이내’. -/
abbrev bound26p2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제31조제1항. 자료의 보호 중 ‘15년 이내’. -/
abbrev bound31p1 (years : Nat) : Prop :=
  years ≤ 15

/-- 제31조제2항. 자료의 보호 중 각 호의 결합(어느 하나). -/
abbrev anyItem31p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제33조제4항. 척추동물 시험자료에 관한 특례 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation33p4 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제35조제1항. 판매 등의 금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem35p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제36조제1항. 새로운 위해성 등에 대한 보고 및 조치 권고 중 각 호의 결합(어느 하나). -/
abbrev anyItem36p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제37조제1항. 회수명령 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem37p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제38조제1항. 과징금의 부과 중 각 호의 결합(어느 하나). -/
abbrev anyItem38p1 (item1 item1s2 item2 item3 item3s2 item4 item5 item5s2 item6 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2 ∨ item3 ∨ item3s2 ∨ item4 ∨ item5 ∨ item5s2 ∨ item6

/-- 제38조제1항. 과징금의 부과 중 ‘10억원 이하’(원 단위). -/
abbrev amount38p1 (won : Nat) : Prop :=
  won ≤ 1000000000

/-- 제42조. 시험ㆍ검사기관의 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem42 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제43조제1항. 시험ㆍ검사기관의 지정 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem43p1 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제43조제1항. 시험ㆍ검사기관의 지정 취소 등 중 ‘1년 이내’. -/
abbrev bound43p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제43조제1항제5호. 시험ㆍ검사기관의 지정 취소 등 중 ‘6개월 이내’. -/
abbrev bound43p1i5 (months : Nat) : Prop :=
  months ≤ 6

/-- 제43조제1항제7호. 시험ㆍ검사기관의 지정 취소 등 중 ‘3년 이상’. -/
abbrev bound43p1i7 (years : Nat) : Prop :=
  years ≥ 3

/-- 제47조제3항. 생활화학제품 등의 정보망 구축 등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation47p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제48조의2제1항. 구제급여의 지급 대상 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem48s2p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제48조의4제2항. 구제급여 지급 신청 등 중 ‘30일 이내’. -/
abbrev bound48s4p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제48조의4제4항. 구제급여 지급 신청 등 중 ‘90일 이내’. -/
abbrev bound48s4p4 (days : Nat) : Prop :=
  days ≤ 90

/-- 제48조의7제1항. 구제급여의 지급 중 ‘30일 이내’. -/
abbrev bound48s7p1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제48조의8제3항. 미지급 진료비의 지급 중 ‘2명 이상’. -/
abbrev bound48s8p3 (people : Nat) : Prop :=
  people ≥ 2

/-- 제48조의9제3항. 구제급여 지급중단 및 부당이득의 환수 중 각 호의 결합(어느 하나). -/
abbrev anyItem48s9p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제48조의13제1항. 재심사 청구 중 각 호의 결합(어느 하나). -/
abbrev anyItem48s13p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제48조의13제2항. 재심사 청구 중 ‘90일 이내’. -/
abbrev bound48s13p2 (days : Nat) : Prop :=
  days ≤ 90

/-- 제48조의13제3항. 재심사 청구 중 ‘30일 이내’. -/
abbrev bound48s13p3 (days : Nat) : Prop :=
  days ≤ 30

/-- 제48조의16제7항. 살생물제품피해구제분담금 중 ‘30일 이상’. -/
abbrev bound48s16p7 (days : Nat) : Prop :=
  days ≥ 30

/-- 제48조의16제9항. 살생물제품피해구제분담금 중 ‘30일 이내’. -/
abbrev bound48s16p9 (days : Nat) : Prop :=
  days ≤ 30

/-- 제48조의16제9항. 살생물제품피해구제분담금 중 ‘30일 이내’. -/
abbrev bound48s16p9n2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제48조의18제1항. 구제급여의 일시 중지 중 각 호의 결합(어느 하나). -/
abbrev anyItem48s18p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제49조제2항. 기록 및 보고 중 ‘2년마다’. -/
abbrev cycle49p2 (years : Nat) : Prop :=
  years = 2

/-- 제51조제2항. 권리ㆍ의무의 승계 중 ‘1개월 이내’. -/
abbrev bound51p2 (months : Nat) : Prop :=
  months ≤ 1

/-- 제52조. 수수료 중 각 호의 결합(어느 하나). -/
abbrev anyItem52 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제52조의2제1항. 포상금 중 각 호의 결합(어느 하나). -/
abbrev anyItem52s2p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제53조. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem53 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제55조. 벌칙 적용에서 공무원 의제 중 각 호의 결합(어느 하나). -/
abbrev anyItem55 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제56조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem56p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 item13 item14 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12 ∨ item13 ∨ item14

/-- 제56조제1항. 벌칙 중 ‘7년 이하’. -/
abbrev bound56p1 (years : Nat) : Prop :=
  years ≤ 7

/-- 제56조제1항. 벌칙 중 ‘7천만원 이하’(원 단위). -/
abbrev amount56p1 (won : Nat) : Prop :=
  won ≤ 70000000

/-- 제56조제3항. 벌칙 중 ‘10년 이하’. -/
abbrev bound56p3 (years : Nat) : Prop :=
  years ≤ 10

/-- 제56조제3항. 벌칙 중 ‘1억원 이하’(원 단위). -/
abbrev amount56p3 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제57조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem57p1 (item1 item1s2 item1s3 item2 item2s2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 item13 item14 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item1s3 ∨ item2 ∨ item2s2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12 ∨ item13 ∨ item14

/-- 제57조제1항. 벌칙 중 ‘5년 이하’. -/
abbrev bound57p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제57조제1항. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount57p1 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제57조제3항. 벌칙 중 ‘7년 이하’. -/
abbrev bound57p3 (years : Nat) : Prop :=
  years ≤ 7

/-- 제57조제3항. 벌칙 중 ‘7천만원 이하’(원 단위). -/
abbrev amount57p3 (won : Nat) : Prop :=
  won ≤ 70000000

/-- 제58조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem58 (item1 item2 item3 item4 item5 item5s2 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item5s2 ∨ item6 ∨ item7

/-- 제58조. 벌칙 중 ‘3년 이하’. -/
abbrev bound58 (years : Nat) : Prop :=
  years ≤ 3

/-- 제58조. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount58 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제58조의2. 벌칙 중 ‘2년 이하’. -/
abbrev bound58s2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제58조의2. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount58s2 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제59조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare59 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제60조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem60p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12

/-- 제60조제1항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount60p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제60조제2항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount60p2 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.Biocides
