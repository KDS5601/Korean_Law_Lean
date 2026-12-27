import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 기후변화대응 기술개발 촉진법 -/

namespace KoreanLaw.ClimateTechnology

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«기후변화대응» : LegalTerm .climateTechnology :=
  ⟨"기후변화대응", "제2조제1호", "“기후변화대응”이란 다양한 경제ㆍ사회적 분야에서 온실가스 감축과 기후변화 적응을 위하여 수행하는 활동을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«온실가스» : LegalTerm .climateTechnology :=
  ⟨"온실가스", "제2조제2호", "“온실가스”란 「기후위기 대응을 위한 탄소중립ㆍ녹색성장 기본법」 제2조제5호에 따른 온실가스를 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«온실가스 배출» : LegalTerm .climateTechnology :=
  ⟨"온실가스 배출", "제2조제3호", "“온실가스 배출”이란 「기후위기 대응을 위한 탄소중립ㆍ녹색성장 기본법」 제2조제6호에 따른 온실가스 배출을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«온실가스 감축» : LegalTerm .climateTechnology :=
  ⟨"온실가스 감축", "제2조제4호", "“온실가스 감축”이란 온실가스의 배출을 줄이거나 온실가스를 흡수하는 활동을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«기후변화 적응» : LegalTerm .climateTechnology :=
  ⟨"기후변화 적응", "제2조제5호", "“기후변화 적응”이란 현재 나타나고 있거나 미래에 나타날 것으로 예상되는 기후변화의 부정적인 영향을 최소화하거나 기후변화를 유익한 기회로 촉진하는 활동을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«기후변화대응 기술» : LegalTerm .climateTechnology :=
  ⟨"기후변화대응 기술", "제2조제6호", "“기후변화대응 기술”이란 다음 각 목의 어느 하나에 해당하는 것을 말한다.\n가. 온실가스 감축에 관한 기술로서 과학기술정보통신부령으로 정하는 기술\n나. 기후변화 적응에 기여하는 기술로서 과학기술정보통신부령으로 정하는 기술"⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«기술지원체제» : LegalTerm .climateTechnology :=
  ⟨"기술지원체제", "제2조제7호", "“기술지원체제” 란 「기후변화에 관한 국제연합 기본협약」 및 「파리협정」에 따른 기술지원체제를 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제5조제1항. 과학기술정보통신부장관의 기후변화대응 기술개발 기본계획 수립·시행 주기. -/
abbrev basicPlan (established implemented : Prop) (intervalYears : Nat) : Prop :=
  established ∧ implemented ∧ intervalYears = 5

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제1항. 기본계획의 수립ㆍ시행 중 ‘5년마다’. -/
abbrev cycle5p1 (years : Nat) : Prop :=
  years = 5

/-- 제5조제2항. 기본계획의 수립ㆍ시행 중 각 호의 결합(모두). -/
abbrev allItems5p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9

/-- 제5조제6항. 기본계획의 수립ㆍ시행 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation5p6 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제7조제2항. 기술개발 활동조사 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation7p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제9조제1항. 기술개발사업의 위탁 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem9p1 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제15조제3항. 전담기관의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem15p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

end KoreanLaw.ClimateTechnology
