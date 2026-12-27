import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 생명윤리 및 안전에 관한 법률 -/

namespace KoreanLaw.Bioethics

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«인간대상연구» : LegalTerm .bioethics :=
  ⟨"인간대상연구", "제2조제1호", "\"인간대상연구\"란 사람을 대상으로 물리적으로 개입하거나 의사소통, 대인 접촉 등의 상호작용을 통하여 수행하는 연구 또는 개인을 식별할 수 있는 정보를 이용하는 연구로서 보건복지부령으로 정하는 연구를 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«연구대상자» : LegalTerm .bioethics :=
  ⟨"연구대상자", "제2조제2호", "\"연구대상자\"란 인간대상연구의 대상이 되는 사람을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«배아» : LegalTerm .bioethics :=
  ⟨"배아", "제2조제3호", "\"배아\"(胚芽)란 인간의 수정란 및 수정된 때부터 발생학적(發生學的)으로 모든 기관(器官)이 형성되기 전까지의 분열된 세포군(細胞群)을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«잔여배아» : LegalTerm .bioethics :=
  ⟨"잔여배아", "제2조제4호", "\"잔여배아\"란 체외수정(體外受精)으로 생성된 배아 중 임신의 목적으로 이용하고 남은 배아를 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«잔여난자» : LegalTerm .bioethics :=
  ⟨"잔여난자", "제2조제5호", "\"잔여난자\"란 체외수정에 이용하고 남은 인간의 난자를 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«체세포핵이식행위» : LegalTerm .bioethics :=
  ⟨"체세포핵이식행위", "제2조제6호", "\"체세포핵이식행위\"란 핵이 제거된 인간의 난자에 인간의 체세포 핵을 이식하는 것을 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«단성생식행위» : LegalTerm .bioethics :=
  ⟨"단성생식행위", "제2조제7호", "\"단성생식행위\"란 인간의 난자가 수정 과정 없이 세포분열하여 발생하도록 하는 것을 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«체세포복제배아» : LegalTerm .bioethics :=
  ⟨"체세포복제배아", "제2조제8호", "\"체세포복제배아\"(體細胞複製胚芽)란 체세포핵이식행위에 의하여 생성된 세포군을 말한다."⟩

/-- 제2조제9호. 정의 선언. -/
def «정의».«단성생식배아» : LegalTerm .bioethics :=
  ⟨"단성생식배아", "제2조제9호", "\"단성생식배아\"(單性生殖胚芽)란 단성생식행위에 의하여 생성된 세포군을 말한다."⟩

/-- 제2조제10호. 정의 선언. -/
def «정의».«배아줄기세포주» : LegalTerm .bioethics :=
  ⟨"배아줄기세포주", "제2조제10호", "\"배아줄기세포주\"(Embryonic stem cell lines)란 배아, 체세포복제배아, 단성생식배아 등으로부터 유래한 것으로서, 배양 가능한 조건에서 지속적으로 증식(增殖)할 수 있고 다양한 세포로 분화(分化)할 수 있는 세포주(細胞株)를 말한다."⟩

/-- 제2조제11호. 정의 선언. -/
def «정의».«인체유래물» : LegalTerm .bioethics :=
  ⟨"인체유래물", "제2조제11호", "\"인체유래물\"(人體由來物)이란 인체로부터 수집하거나 채취한 조직ㆍ세포ㆍ혈액ㆍ체액 등 인체 구성물 또는 이들로부터 분리된 혈청, 혈장, 염색체, DNA(Deoxyribonucleic acid), RNA(Ribonucleic acid), 단백질 등을 말한다."⟩

/-- 제2조제12호. 정의 선언. -/
def «정의».«인체유래물연구» : LegalTerm .bioethics :=
  ⟨"인체유래물연구", "제2조제12호", "\"인체유래물연구\"란 인체유래물을 직접 조사ㆍ분석하는 연구를 말한다."⟩

/-- 제2조제13호. 정의 선언. -/
def «정의».«인체유래물은행» : LegalTerm .bioethics :=
  ⟨"인체유래물은행", "제2조제13호", "\"인체유래물은행\"이란 인체유래물 또는 유전정보와 그에 관련된 역학정보(疫學情報), 임상정보 등을 수집ㆍ보존하여 이를 직접 이용하거나 타인에게 제공하는 기관을 말한다."⟩

/-- 제2조제14호. 정의 선언. -/
def «정의».«유전정보» : LegalTerm .bioethics :=
  ⟨"유전정보", "제2조제14호", "\"유전정보\"란 인체유래물을 분석하여 얻은 개인의 유전적 특징에 관한 정보를 말한다."⟩

/-- 제2조제15호. 정의 선언. -/
def «정의».«유전자검사» : LegalTerm .bioethics :=
  ⟨"유전자검사", "제2조제15호", "\"유전자검사\"란 인체유래물로부터 유전정보를 얻는 행위로서 개인의 식별 또는 질병의 예방ㆍ진단ㆍ치료 등을 위하여 하는 검사를 말한다."⟩

/-- 제2조제16호. 정의 선언. -/
def «정의».«유전자치료» : LegalTerm .bioethics :=
  ⟨"유전자치료", "제2조제16호", "\"유전자치료\"란 질병의 예방 또는 치료를 목적으로 인체 내에서 유전적 변이를 일으키거나, 유전물질 또는 유전물질이 도입된 세포를 인체로 전달하는 일련의 행위를 말한다."⟩

/-- 제2조제17호. 정의 선언. -/
def «정의».«개인식별정보» : LegalTerm .bioethics :=
  ⟨"개인식별정보", "제2조제17호", "\"개인식별정보\"란 연구대상자와 배아ㆍ난자ㆍ정자 또는 인체유래물의 기증자(이하 \"연구대상자등\"이라 한다)의 성명ㆍ주민등록번호 등 개인을 식별할 수 있는 정보를 말한다."⟩

/-- 제2조제18호. 정의 선언. -/
def «정의».«개인정보» : LegalTerm .bioethics :=
  ⟨"개인정보", "제2조제18호", "\"개인정보\"란 개인식별정보, 유전정보 또는 건강에 관한 정보 등 개인에 관한 정보를 말한다."⟩

/-- 제2조제19호. 정의 선언. -/
def «정의».«익명화» : LegalTerm .bioethics :=
  ⟨"익명화", "제2조제19호", "\"익명화\"(匿名化)란 개인식별정보를 영구적으로 삭제하거나, 개인식별정보의 전부 또는 일부를 해당 기관의 고유식별기호로 대체하는 것을 말한다."⟩

/-- 제7조제1항. 설치 선언. -/
def «설치».«국가생명윤리심의위원회» : Institution .bioethics :=
  ⟨"국가생명윤리심의위원회", "제7조제1항", .required, "생명윤리 및 안전에 관한 다음 각 호의 사항을 심의하기 위하여 대통령 소속으로 국가생명윤리심의위원회(이하 \"국가위원회\"라 한다)를 둔다.\n1. 국가의 생명윤리 및 안전에 관한 기본 정책의 수립에 관한 사항\n2. 제12조제1항제3호에 따른 공용기관생명윤리위원회의 업무에 관한 사항\n3. 제15조제2항에 따른 인간대상연구의 심의 면제에 관한 사항\n4. 제19조제3항에 따른 기록ㆍ보관 및 정보 공개에 관한 사항\n5. 제29조제1항제3호에 따른 잔여배아를 이용할 수 있는 연구에 관한 사항\n6. 제31조제2항에 따른 연구의 종류ㆍ대상 및 범위에 관한 사항\n7. 제35조제1항제3호에 따른 배아줄기세포주를 이용할 수 있는 연구에 관한 사항\n8. 제36조제2항에 따른 인체유래물연구의 심의 면제에 관한 사항\n9. 제50조제1항에 따른 유전자검사의 제한에 관한 사항\n10. 그 밖에 생명윤리 및 안전에 관하여 사회적으로 심각한 영향을 미칠 수 있다고 판단하여 국가위원회의 위원장이 회의에 부치는 사항"⟩

/-- 제9조제1항. 설치 선언. -/
def «설치».«전문위원회» : Institution .bioethics :=
  ⟨"전문위원회", "제9조제1항", .optional, "국가위원회의 효율적인 운영을 위하여 국가위원회에 분야별 전문위원회를 둘 수 있다."⟩

/-- 제10조제1항. 설치 선언. -/
def «설치».«기관생명윤리위원회» : Institution .bioethics :=
  ⟨"기관생명윤리위원회", "제10조제1항", .required, "생명윤리 및 안전을 확보하기 위하여 다음 각 호의 기관은 기관생명윤리위원회(이하 \"기관위원회\"라 한다)를 설치하여야 한다.\n1. 인간대상연구를 수행하는 자(이하 \"인간대상연구자\"라 한다)가 소속된 교육ㆍ연구 기관 또는 병원 등\n2. 인체유래물연구를 수행하는 자(이하 \"인체유래물연구자\"라 한다)가 소속된 교육ㆍ연구 기관 또는 병원 등\n3. 제22조제1항에 따라 지정된 배아생성의료기관\n4. 제29조제2항에 따라 등록한 배아연구기관\n5. 제31조제3항에 따라 등록한 체세포복제배아등의 연구기관\n6. 제41조제1항에 따라 보건복지부장관의 허가를 받은 인체유래물은행\n7. 그 밖에 생명윤리 및 안전에 관하여 사회적으로 심각한 영향을 미칠 수 있는 기관으로서 보건복지부령으로 정하는 기관"⟩

-- 법정 용어와 설치기관 선언 끝

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조제1항. 적용 범위 중 다른 법률의 특별 규정이 없는 경우. -/
abbrev application4p1 (withinScope specialRule applies : Prop) : Prop :=
  withinScope ∧ ¬specialRule → applies

/-- 제7조제2항. 국가생명윤리심의위원회의 설치 및 기능 중 ‘3분의 1 이상’. -/
abbrev ratio7p2 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 1 * base

/-- 제8조제1항. 국가위원회의 구성 중 ‘16명 이상 20명 이하’. -/
abbrev bound8p1 (people : Nat) : Prop :=
  people ≥ 16 ∧ people ≤ 20

/-- 제8조제3항제2호. 국가위원회의 구성 중 ‘7명 이내’. -/
abbrev bound8p3i2 (people : Nat) : Prop :=
  people ≤ 7

/-- 제8조제3항제3호. 국가위원회의 구성 중 ‘7명 이내’. -/
abbrev bound8p3i3 (people : Nat) : Prop :=
  people ≤ 7

/-- 제11조제1항. 기관위원회의 구성 및 운영 등 중 ‘5명 이상’. -/
abbrev bound11p1 (people : Nat) : Prop :=
  people ≥ 5

/-- 제11조제1항. 기관위원회의 구성 및 운영 등 중 ‘1명 이상’. -/
abbrev bound11p1n2 (people : Nat) : Prop :=
  people ≥ 1

/-- 제11조제1항. 기관위원회의 구성 및 운영 등 중 ‘1명 이상’. -/
abbrev bound11p1n3 (people : Nat) : Prop :=
  people ≥ 1

/-- 제14조제4항. 기관위원회의 평가 및 인증 중 각 호의 결합(어느 하나). -/
abbrev anyItem14p4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제16조제3항. 인간대상연구의 동의 중 각 호의 결합(모두). -/
abbrev allItems16p3 (item1 item2 : Prop) : Prop :=
  item1 ∧ item2

/-- 제23조제2항. 배아의 생성에 관한 준수사항 중 각 호의 결합(어느 하나). -/
abbrev anyItem23p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제25조제1항. 배아의 보존 및 폐기 중 ‘5년 미만’. -/
abbrev bound25p1 (years : Nat) : Prop :=
  years < 5

/-- 제25조제2항. 배아의 보존 및 폐기 중 ‘5년 이상’. -/
abbrev bound25p2 (years : Nat) : Prop :=
  years ≥ 5

/-- 제47조제1항. 유전자치료 및 연구 중 각 호의 결합(어느 하나). -/
abbrev anyItem47p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제49조의2제4항. 유전자검사기관의 평가 및 인증 중 각 호의 결합(어느 하나). -/
abbrev anyItem49s2p4 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제51조제5항. 유전자검사의 동의 중 각 호의 결합(어느 하나). -/
abbrev anyItem51p5 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제56조제1항. 등록 등의 취소와 업무의 정지 중 각 호의 결합(어느 하나). -/
abbrev anyItem56p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제56조제1항. 등록 등의 취소와 업무의 정지 중 ‘1년 이내’. -/
abbrev bound56p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제58조제1항. 과징금 중 각 호의 결합(어느 하나). -/
abbrev anyItem58p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제58조제1항. 과징금 중 ‘2억원 이하’(원 단위). -/
abbrev amount58p1 (won : Nat) : Prop :=
  won ≤ 200000000

/-- 제61조제2항. 위임 및 위탁 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem61p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제64조제1항. 벌칙 중 ‘10년 이하’. -/
abbrev bound64p1 (years : Nat) : Prop :=
  years ≤ 10

/-- 제65조제1항. 벌칙 중 ‘5년 이하’. -/
abbrev bound65p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제66조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem66p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제66조제1항. 벌칙 중 ‘3년 이하’. -/
abbrev bound66p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제66조제2항. 벌칙 중 ‘3년 이하’. -/
abbrev bound66p2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제66조제2항. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount66p2 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제67조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem67p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9

/-- 제67조제1항. 벌칙 중 ‘2년 이하’. -/
abbrev bound67p1 (years : Nat) : Prop :=
  years ≤ 2

/-- 제67조제1항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount67p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제67조제2항. 벌칙 중 ‘2년 이하’. -/
abbrev bound67p2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제67조제2항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount67p2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제68조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem68 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item9s2 item9s3 item10 item11 item12 item13 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item9s2 ∨ item9s3 ∨ item10 ∨ item11 ∨ item12 ∨ item13

/-- 제68조. 벌칙 중 ‘1년 이하’. -/
abbrev bound68 (years : Nat) : Prop :=
  years ≤ 1

/-- 제68조. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount68 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제69조제1항. 양벌규정 중 ‘5천만원 이하’(원 단위). -/
abbrev amount69p1 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제69조제1항. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare69p1 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제69조제2항. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare69p2 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제70조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem70p1 (item1 item2 item3 item4 item5 item6 item6s2 item6s3 item6s4 item7 item10 item11 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item6s2 ∨ item6s3 ∨ item6s4 ∨ item7 ∨ item10 ∨ item11

/-- 제70조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount70p1 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제70조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem70p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제70조제2항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount70p2 (won : Nat) : Prop :=
  won ≤ 3000000

/-- 제70조제3항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem70p3 (item1 item2 item3 item4 item5 item5s2 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item5s2 ∨ item6 ∨ item7

/-- 제70조제3항. 과태료 중 ‘200만원 이하’(원 단위). -/
abbrev amount70p3 (won : Nat) : Prop :=
  won ≤ 2000000

end KoreanLaw.Bioethics
