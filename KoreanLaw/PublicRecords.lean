import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 공공기록물 관리에 관한 법률 -/

namespace KoreanLaw.PublicRecords

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제3조제1호. 정의 선언. -/
def «정의».«공공기관» : LegalTerm .publicRecords :=
  ⟨"공공기관", "제3조제1호", "\"공공기관\"이란 국가기관, 지방자치단체, 그 밖에 대통령령으로 정하는 기관을 말한다."⟩

/-- 제3조제2호. 정의 선언. -/
def «정의».«기록물» : LegalTerm .publicRecords :=
  ⟨"기록물", "제3조제2호", "\"기록물\"이란 공공기관이 업무와 관련하여 생산하거나 접수한 문서ㆍ도서ㆍ대장ㆍ카드ㆍ도면ㆍ시청각물ㆍ전자문서 등 모든 형태의 기록정보 자료와 행정박물(行政博物)을 말한다."⟩

/-- 제3조제3호. 정의 선언. -/
def «정의».«기록물관리» : LegalTerm .publicRecords :=
  ⟨"기록물관리", "제3조제3호", "\"기록물관리\"란 기록물의 생산ㆍ분류ㆍ정리ㆍ이관(移管)ㆍ수집ㆍ평가ㆍ폐기ㆍ보존ㆍ공개ㆍ활용 및 이에 부수되는 모든 업무를 말한다."⟩

/-- 제3조제4호. 정의 선언. -/
def «정의».«기록물관리기관» : LegalTerm .publicRecords :=
  ⟨"기록물관리기관", "제3조제4호", "\"기록물관리기관\"이란 일정한 시설 및 장비와 이를 운영하기 위한 전문인력을 갖추고 기록물관리 업무를 수행하는 기관을 말하며, 영구기록물관리기관, 기록관 및 특수기록관으로 구분한다."⟩

/-- 제3조제5호. 정의 선언. -/
def «정의».«영구기록물관리기관» : LegalTerm .publicRecords :=
  ⟨"영구기록물관리기관", "제3조제5호", "\"영구기록물관리기관\"이란 기록물의 영구보존에 필요한 시설 및 장비와 이를 운영하기 위한 전문인력을 갖추고 기록물을 영구적으로 관리하는 기관을 말하며, 중앙기록물관리기관, 헌법기관기록물관리기관, 지방기록물관리기관 및 대통령기록관으로 구분한다."⟩

/-- 제14조제1항. 설치 선언. -/
def «설치».«특수기록관» : Institution .publicRecords :=
  ⟨"특수기록관", "제14조제1항", .optional, "통일ㆍ외교ㆍ안보ㆍ수사ㆍ정보 분야의 기록물을 생산하는 공공기관의 장은 소관 기록물을 장기간 관리하려는 경우에는 중앙기록물관리기관의 장과 협의하여 특수기록관을 설치ㆍ운영할 수 있다."⟩

/-- 제15조제1항. 설치 선언. -/
def «설치».«국가기록관리위원회» : Institution .publicRecords :=
  ⟨"국가기록관리위원회", "제15조제1항", .required, "다음 각 호의 사항을 심의하기 위하여 행정안전부장관 소속으로 국가기록관리위원회(이하 \"위원회\"라 한다)를 둔다.\n1. 국가 기록물관리에 관한 기본정책의 수립\n2. 기록물관리 표준의 제정ㆍ개정 및 폐지\n3. 영구기록물관리기관 간의 협력 및 협조 사항\n4. 대통령 기록물의 관리\n5. 제19조제5항 및 제6항에 따른 비공개 기록물의 이관시기 연장 승인 및 제35조제4항에 따른 비공개 기록물의 비공개 기간 연장\n6. 국가지정기록물의 지정 및 해제\n7. 그 밖에 기록물관리와 관련하여 위원회의 위원장이 심의에 부치는 사항"⟩

/-- 제15조제8항. 설치 선언. -/
def «설치».«특별위원회» : Institution .publicRecords :=
  ⟨"특별위원회", "제15조제8항", .required, "위원회의 효율적인 운영을 위하여 위원회에 전문위원회나 특별위원회를 둔다."⟩

/-- 제46조의3제1항. 설치 선언. -/
def «설치».«유네스코 국제기록유산센터» : Institution .publicRecords :=
  ⟨"유네스코 국제기록유산센터", "제46조의3제1항", .required, "세계의 기록유산 관리 및 보존에 관한 연구, 교육, 훈련 및 정책 개발을 위하여 유네스코 국제기록유산센터(이하 \"기록유산센터\"라 한다)를 설립한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제5조. 기록물 관리의 원칙. -/
abbrev management (authenticity integrity reliability usability : Prop) : Prop :=
  authenticity ∧ integrity ∧ reliability ∧ usability

/-- 제6조. 전자적 기록물 생산·관리. -/
abbrev electronicRecords (electronicMeasures effortsForPaperRecords : Prop) : Prop :=
  electronicMeasures ∧ effortsForPaperRecords

/-- 제7조. 기록물 표준화 정책. -/
abbrev standardization (established implemented : Prop) : Prop := established ∧ implemented

/-- 제15조제2항. 국가기록관리위원회의 구성. -/
abbrev committee (members chairs deputies : Nat) : Prop :=
  chairs = 1 ∧ deputies = 1 ∧ 2 ≤ members ∧ members ≤ 20

/-- 제15조제4항. 국가기록관리위원회의 임기 연수. -/
def termYears15p4 : Nat := 3

/-- 제15조제5항. 국가기록관리위원회 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem15p5
    (item1 : Prop) -- 심신장애로 인하여 직무를 수행할 수 없게 된 경우
    (item2 : Prop) -- 직무와 관련한 형사사건으로 기소된 경우
    (item3 : Prop) -- 위원 스스로 직무를 수행하는 것이 곤란하다고 의사를 밝히는 경우
    (item4 : Prop) -- 직무태만, 품위손상이나 그 밖의 사유로 인하여 위원으로 적합하지 아니하다고 인정되는 경우
    : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제19조제3항. 기록물의 관리 등의 수치 요건 ‘30년 이상’. -/
abbrev bound19p3 (years : Nat) : Prop := years ≥ 30

/-- 제25조제1항. 폐지기관의 기록물관리 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem25p1
    (item1 : Prop) -- 국가 또는 지방자치단체의 기관이 제3조제1호에 따른 대통령령으로 정하는 기관 또는 민간기관으로 전환되는 경우
    (item2 : Prop) -- 제3조제1호에 따른 대통령령으로 정하는 기관이 민간기관으로 전환되는 경우
    : Prop :=
  item1 ∨ item2

/-- 제30조의3. 기록물의 부기 또는 정정 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem30a3
    (item1 : Prop) -- 「가족관계의 등록 등에 관한 법률」 제18조, 제99조, 제100조, 제104조, 제105조 또는 제107조에 따라 가족관계등록부가 정정되는 경우
    (item2 : Prop) -- 「사면법」 제25조에 따라 판결원본에 그 사유를 덧붙여야 할 경우
    (item3 : Prop) -- 「주민등록법」 제7조의3 또는 제7조의4에 따라 주민등록번호가 정정 또는 변경되는 경우
    (item4 : Prop) -- 그 밖에 제1호부터 제3호까지의 규정과 유사한 경우로서 대통령령으로 정하는 경우
    : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제35조제2항. 기록물의 공개 여부 분류의 주기 중 ‘5년마다’. -/
def intervalYears35p2 : Nat := 5

/-- 제35조제3항. 기록물의 공개 여부 분류의 수치 요건 ‘30년 이상’. -/
abbrev bound35p3 (years : Nat) : Prop := years ≥ 30

/-- 제35조제4항. 기록물의 공개 여부 분류의 주기 중 ‘5년마다’. -/
def intervalYears35p4 : Nat := 5

/-- 제37조제1항. 비공개 기록물의 열람 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem37p1
    (item1 : Prop) -- 개인에 관한 정보로서 본인(상속인을 포함한다) 또는 본인의 위임을 받은 대리인이 열람을 청구한 경우
    (item2 : Prop) -- 개인이나 단체가 권리구제 등을 위하여 열람을 청구한 경우로서 해당 기록물이 아니면 관련 정보의 확인이 불가능하다고 인정되는 경우
    (item3 : Prop) -- 공공기관에서 직무수행상 필요에 따라 열람을 청구한 경우로서 해당 기록물이 아니면 관련 정보의 확인이 불가능하다고 인정되는 경우
    (item4 : Prop) -- 개인이나 단체가 학술연구 등 비영리 목적으로 열람을 청구한 경우로서 해당 기록물이 아니면 관련 정보의 확인이 불가능하다고 인정되는 경우
    : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제38조제2항. 기록물공개심의회의 구성과 임기. -/
abbrev disclosurePanel (members chairs termYears : Nat) : Prop :=
  members = 7 ∧ chairs = 1 ∧ termYears = 2

/-- 제44조. 국가지정기록물의 변동사항 관리 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem44
    (item1 : Prop) -- 국가지정기록물의 처분ㆍ증여 또는 양도 등으로 소유자가 변경된 경우
    (item2 : Prop) -- 소유자가 관리자를 선임하거나 해임한 경우
    (item3 : Prop) -- 소유자나 관리자의 성명ㆍ주소(단체의 경우에는 그 명칭 및 주된 사무소의 소재지를 말한다) 및 보관 장소가 변경된 경우
    (item4 : Prop) -- 국가지정기록물이 멸실ㆍ도난 또는 훼손된 경우
    : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제46조의4제1항. 기록의 날 지정의 월과 일. -/
def calendarDate46a4p1 : Nat × Nat := (6, 9)

/-- 제50조. 벌칙 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem50
    (item1 : Prop) -- 제19조의2를 위반하여 기록물을 국외로 반출한 사람
    (item2 : Prop) -- 제27조제1항 또는 제2항을 위반하여 심사와 심의를 거치지 아니하거나 기준과 절차를 준수하지 아니하고 기록물을 폐기한 사람
    (item3 : Prop) -- 제27조의3제1항에 따라 폐기 금지의 통보를 받은 기록물을 폐기한 사람
    : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제50조. 벌칙의 수치 요건 ‘7년 이하’. -/
abbrev bound50 (years : Nat) : Prop := years ≤ 7

/-- 제51조. 벌칙 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem51
    (item1 : Prop) -- 제19조의2를 위반하여 기록물을 은닉하거나 유출한 사람
    (item2 : Prop) -- 기록물을 중과실로 멸실시킨 자
    (item3 : Prop) -- 기록물을 고의 또는 중과실로 그 일부 내용이 파악되지 못하도록 손상시킨 자
    (item4 : Prop) -- 제37조제2항을 위반하여 비공개 기록물에 관한 정보를 목적 외의 용도로 사용한 자
    : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제51조. 벌칙의 수치 요건 ‘3년 이하’. -/
abbrev bound51 (years : Nat) : Prop := years ≤ 3

/-- 제52조. 벌칙 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem52
    (item1 : Prop) -- 정당한 사유 없이 제26조제2항에 따른 조사를 거부ㆍ방해 또는 기피한 자
    (item2 : Prop) -- 제47조를 위반하여 업무처리 중 알게 된 비밀을 누설한 자
    : Prop :=
  item1 ∨ item2

/-- 제52조. 벌칙의 수치 요건 ‘2년 이하’. -/
abbrev bound52 (years : Nat) : Prop := years ≤ 2

/-- 제53조제1항. 과태료 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem53p1
    (item1 : Prop) -- 제43조제3항에 따른 조사를 거부ㆍ방해 또는 기피한 자
    (item2 : Prop) -- 제44조에 따른 신고를 하지 아니한 자
    : Prop :=
  item1 ∨ item2

end KoreanLaw.PublicRecords
