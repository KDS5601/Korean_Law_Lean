"""Generate law-scoped Lean symbols. Only explicit naming or establishment creates a symbol."""
from collections import Counter
from dataclasses import dataclass
from itertools import chain
import json
import re

BEGIN = "-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)"
END = "-- 법정 용어와 설치기관 선언 끝"
LABEL = re.compile(r'^(?:정의(?: 등)?|定義|용어의 (?:정의|뜻)|.+의 정의(?: 등| 및 구분)?)$')
PREFIX = re.compile(r'^(?:[①-⑳㉑-㉟㊱-㊿]|\d+(?:의\d+)?\.)\s*')
CLEAN = str.maketrans({"“": '"', "”": '"'})
# Hanja glosses and embedded abbreviations do not belong to the name.
QUOTED = re.compile(
    r'(?P<words>"[^"]+"(?:\s*(?:또는|및|,|ㆍ)\s*"[^"]+")*)'
    r'(?:\([^()"]+\))?\s*(?:이?란|이?라 함은|은 |는 )')
HEADER = re.compile(r'(?:이 (?:법|영|규칙|편|장|절|조|항)에서(?: 사용하는)?|본법에서|'
                    r'제[^"()]{1,60}(?:에서|의))\s*(?=")')
NAMED = r'(?P<name>[가-힣0-9ㆍ·]*위원회)(?:\(이하 [^)]*?"(?P<alias>[^"]+)"이?라 한다\))?'
COMMITTEE = re.compile(
    NAMED + r'(?:를\s*(?:각각 |각 |지정 또는 )?|는 (?:[^.,()]+ 경우에 )?[가-힣ㆍ ]+ 소속으로 )'
    r'(?P<verb>둔다|두어야 한다|둘 수 있다|설치(?:ㆍ운영)?'
    r'(?:한다|할 수 있다|하여야 한다|해야 한다|하고|하며)|두고|두며|두되)(?=[., ]|$)(?! 있)')
# 지방자치법 제166조처럼 두 소속에 각각 둔 위원회도 설치 서술어를 공유한다.
PAIRED = re.compile(NAMED + r'(?:와 | 및 | 또는 |를, 시ㆍ도에 )$')
COUNCIL = re.compile(
    r'(?P<name>[가-힣ㆍ·]+(?:심의회|협의회))(?:\(이하 [^)]*?"(?P<alias>[^"]+)"이?라 한다\))?'
    r'(?:를 (?:각각 )?|는 [^.,()]{1,60} 단위로 )(?P<verb>둔다|둘 수 있다|구성하여야 한다|설치하여야 한다)\.')
# 조례에 의한 두 위원회의 설치를 하나의 서술어로 정하는 경우.
LOCAL_COUNCILS = re.compile(
    r'시ㆍ군ㆍ구 (?P<local>[가-힣]+위원회)(?:\(이하 "[^"]+"라 한다\))?를, '
    r'시ㆍ도지사 소속으로 시ㆍ도 (?P<regional>[가-힣]+위원회)(?:\(이하 "[^"]+"라 한다\))?를 '
    r'조례로 정하는 바에 따라 둘 수 있다\.')
BODY = re.compile(
    r'(?P<name>[가-힣ㆍ·]+(?:재단|공사|진흥원|평가원|지원단|감독원|연구원|안전원|공단|조사처|정책처|공제회|센터|교육원))'
    r'(?:\(이하 [^)]*?"(?P<alias>[^"]+)"이?라 한다\))?'
    r'(?P<verb>[을를] 설립한다|는 국회의장(?:\(이하 "의장"이라 한다\))? 소속하에 둔다)\.')
# The subject or object can be the institution, including a separately named
# regional office. Do not infer establishment from an office holder or a citation.
OFFICE_NAME = (
    r'(?<![가-힣0-9ㆍ·])(?P<name>[가-힣0-9ㆍ·]+(?:센터|본부|사령부|기획단|협의체|공단|중앙회|체육회|협회|'
    r'기록관|재단|진흥원|교육원|관리원|심판원|도서관|진흥회|외교원|학습원|문학관|'
    r'구조대|항공청|수사청|협의회|위원회|건설청|지원청|시험소|측정소|연합회|'
    r'기술원|품질원|(?<!재판)연구원|거래소|관세사회|수의사회|지도사회)|대한민국 재외공관|한국방송통신대학교|'
    r'기술보증기금|국군간호사관학교|경찰대학|도시형캠퍼스|공공미술은행|보훈병원|'
    r'원자력안전전문기관|기술사회|연구회|공제조합|직능단체 연합회|사업자단체|영업자단체|'
    r'소화물배송대행서비스(?:인증사업자|종사자) 관련 협회|기록관리단|'
    r'국가정보원|국회기록원|합동참모회의|해병대|경호ㆍ안전 대책기구|'
    r'국가필수의약품 안정공급 협의회|부동산 융ㆍ복합 협의체)'
    r'(?:\(이하 [^)]*?"(?P<alias>[^"]+)"이?라 한다\))?')
OFFICE = re.compile(
    OFFICE_NAME + r'(?:[을를] (?:[가-힣]+에 |각각 )?|[은는] (?:[가-힣]+에 |'
    r'특별시ㆍ광역시ㆍ특별자치시ㆍ도 및 특별자치도에 |'
    r'[가-힣]+(?:\(이하 "의장"이라 한다\))? 소속으로 ))'
    r'(?P<verb>둔다|두고|두며|두되|둘 수 있다|설립(?:한다|하여야 한다|할 수 있다)|설치하고 운영하여야 한다|'
    r'(?:설치|구성)(?:ㆍ운영)?(?:한다|하여야 한다|할 수 있다))(?=[.,]|$)')
PAIRED_OFFICE = re.compile(OFFICE_NAME + r'(?:와 | 및 )$')
# Article 14 of the Armed Forces Organization Act lists three headquarters
# before a single verb and then establishes the Marine Corps command.
HEADQUARTERS = re.compile(r'(?:^|, )([가-힣]+)에 (\1본부)(?=, |를 두고,)')
ALLOCATED = re.compile(r'두는 ([가-힣]+위원회)에서 심리ㆍ재결한다\.')
OLD = re.compile(r'^(?:본법에서 |본장에서 )?([가-힣 ]+?)이?(?:라 함은|란) ')
# Full names printed in installation clauses but abbreviated or absent in headings.
FULL_NAMES = (
    "청소년수련활동 인증위원회", "지역 공공건축지원센터", "혁신도시 발전지원센터",
    "고교학점제 지원센터", "자율협력주행 인증관리센터", "해양폐기물 및 해양오염퇴적물 관리센터",
    "대규모유통업거래 분쟁조정협의회", "분담금 관리위원회", "중요지표 관리위원회",
    "정보보호산업 분쟁조정위원회", "건축물관리점검 평가위원회", "남북방송통신교류 추진위원회",
    "고위감사공무원단 적격심사위원회", "공립대학교육공무원 고충심사위원회",
    "공립대학교육공무원 보통고충심사위원회", "상습체불건설사업자명단 공표심의위원회",
    "보조금부정수급자명단 공표심의위원회", "결과보고서 작성 준수사항 위반자 명단 공표심의위원회",
    "피해자 지원 분과위원회", "희생자 추모사업 분과위원회",
    "예술인 권리보장 분과위원회", "예술인 성희롱ㆍ성폭력 피해구제 분과위원회",
)


@dataclass(frozen=True)
class Symbol:
    ref: str
    name: str
    kind: str
    wording: str


def defined_names(label, text):
    """Do not interpret references or embedded '이하' aliases as new definitions."""
    in_definition = bool(LABEL.fullmatch(label))
    text = PREFIX.sub("", text.translate(CLEAN))
    text = re.sub(r'\(이하 "[^"]+"이?라 한다\)|\([一-龥豈-﫿]+\)', '', text)
    # 제목 없는 옛 조문과 “본법에서 A라 함은 … 말하며 B라 함은 …”의 병렬 정의.
    if re.match(r'본법에서 [가-힣]+라 함은 ', text):
        return re.findall(r'(?:^본법에서 |말하며,? )([가-힣]+?)이?라 함은 ', text)
    intro = HEADER.match(text)
    start = intro.end() if intro else 0
    if in_definition and '"' in text:
        start = text.index('"')
    if (in_definition or intro) and (m := QUOTED.match(text, start)):
        if m[0].endswith(("은 ", "는 ")) and not (in_definition and ("말하" in text or "말한다" in text)):
            return []
        names = re.findall(r'"([^"]+)"', m['words'])
        for other in re.finditer(r'말하며,\s*', text[m.end():]):
            if nxt := QUOTED.match(text, m.end() + other.end()):
                names.extend(re.findall(r'"([^"]+)"', nxt['words']))
        # 병역법 제2조제2항처럼 서술어 '말한다'를 공유하는 병렬 정의.
        if text.endswith("말한다."):
            names.extend(re.findall(r'[을를],\s*"([^"]+)"이?란 ', text[m.end():]))
        return names
    if not in_definition and text.startswith('"') and (m := QUOTED.match(text)):
        if '말한다' in text and ('란' in m[0] or '라 함은' in m[0]):
            return re.findall(r'"([^"]+)"', m['words'])
    if not in_definition:
        # '이 경우'의 정의는 해당 문언과 함께 보존하고 법 전체로 확장하지 않는다.
        if m := re.search(r'\. 이 경우 "([^"]+)"(?:이?란|이?라 함은) .+말한다\.$', text):
            return [m[1]]
        return []
    if m := OLD.match(text):
        return [m[1]]
    if m := re.fullmatch(r'([가-힣ㆍ]+)의 종류는 다음 각 목과 같다\.', text):
        return [m[1]]
    if label.endswith("의 정의"):
        subject = label.removesuffix("의 정의")
        if text.startswith(subject + "은 다음") or subject + "으로 한다." in text:
            return [subject]
        return re.findall(r'([가-힣]+)이라 (?:하고|한다\.)', text)
    return []


def institution_names(label, head, match):
    """Keep a multi-word title when the heading and the actual installation agree."""
    stem = match["name"]
    before = head[:match.start()]
    name = stem
    if stem in label:
        words = label.split(stem, 1)[0].split()
        for i in range(len(words)):
            candidate = " ".join(words[i:] + [stem])
            if (before + stem).endswith(candidate):
                name = candidate
                break
    for full in FULL_NAMES:
        if len(full) > len(name) and (before + stem).endswith(full):
            name = full
    prefix = (before + stem).removesuffix(name)
    # 중앙/지방 공동주택관리 분쟁조정위원회 등은 같은 항에도 따로 설치된다.
    if m := re.search(r'(?:^| )(중앙|지방|시ㆍ도|시ㆍ군ㆍ구|교육공무원|공립대학) $', prefix):
        name = m[1] + " " + name
        prefix = prefix[:m.start(1)]
    if name == "위원회":
        name = match["alias"]
    if name and name != "위원회":
        yield name
    if other := PAIRED.search(prefix) or (stem.endswith(("센터", "측정소")) and PAIRED_OFFICE.search(prefix)):
        yield from institution_names(label, prefix, other)


def symbols(clauses):
    for ref, _, label, lines in clauses:
        item = ""
        for i, (kind, text) in enumerate(lines):
            if kind.startswith("detail "):
                continue
            clean = text.split(" <")[0]
            loc = ref
            if kind.startswith("item "):
                n, sub = re.findall(r'\d+', kind)
                item = f"제{n}호" + (f"의{sub}" if sub != "0" else "")
                loc += item
            elif kind.startswith("subitem "):
                loc += item + kind.split('"')[1] + "목"
                clean = re.sub(r'^[가-힣]\.\s*', '', clean)
            names = defined_names(label, clean)
            if names:
                parts = [PREFIX.sub("", clean)]
                for part, detail in lines[i + 1:]:
                    if (i and part.startswith("item ")) or (kind.startswith("subitem ") and part.startswith("subitem ")):
                        break
                    parts.append(detail.split(" <")[0])
                for name in names:
                    yield Symbol(loc, name, "term", "\n".join(parts))
            if i or label in ("목적", "설립 절차"):
                continue
            head = PREFIX.sub("", clean)
            wording = "\n".join([head, *(s.split(" <")[0] for _, s in lines[1:])])
            modes = {}
            normalized = head.translate(CLEAN)
            for match in chain(COMMITTEE.finditer(normalized), COUNCIL.finditer(normalized),
                               BODY.finditer(normalized), OFFICE.finditer(normalized)):
                for name in institution_names(label, normalized, match):
                    mode = "optional" if "수 있다" in match["verb"] else "required"
                    if ("다만," in head or "필요한 경우에" in match[0]
                            or name in modes and modes[name] != mode):
                        mode = "qualified"
                    modes[name] = mode
            if "본부를 두고," in normalized:
                for _, name in HEADQUARTERS.findall(normalized):
                    modes[name] = "required"
            if pair := LOCAL_COUNCILS.search(normalized):
                modes["시ㆍ군ㆍ구 " + pair["local"]] = "optional"
                modes["시ㆍ도 " + pair["regional"]] = "optional"
            if '군사경찰실이나 군사경찰단을 둔다.' in normalized:
                modes["군사경찰실"] = modes["군사경찰단"] = "qualified"
            if '그린리모델링 창조센터를 설립하거나' in normalized and '창조센터로 지정할 수 있다.' in normalized:
                modes["그린리모델링 창조센터"] = "qualified"
            if '시험소의 지소를 설치할 수 있다.' in normalized:
                modes["시험소의 지소"] = "optional"
            if '연구원의 지원(支院)을 설치할 수 있다.' in normalized:
                modes["연구원의 지원"] = "optional"
            if '5ㆍ18민주화운동부상자회, 5ㆍ18민주유공자유족회, 5ㆍ18민주화운동공로자회(이하 "각 단체"라 한다)를 둔다.' in normalized:
                for name in ("5ㆍ18민주화운동부상자회", "5ㆍ18민주유공자유족회", "5ㆍ18민주화운동공로자회"):
                    modes[name] = "required"
            if '보건소(보건의료원을 포함한다. 이하 같다)를 설치한다.' in normalized:
                modes["보건소"] = "qualified" if "추가로 설치할 수 있다" in normalized else "required"
            if '보건소의 지소(이하 "보건지소"라 한다)를 설치할 수 있다.' in normalized:
                modes["보건지소"] = "optional"
            if '건강생활지원센터를' in normalized and normalized.endswith("조례로 설치할 수 있다."):
                modes["건강생활지원센터"] = "optional"
            if '협의체(이하 "지역인재채용협의체"라 한다)를 둔다.' in normalized:
                modes["지역인재채용협의체"] = "required"
            if normalized.endswith("에 대응하여 각각 설치한다."):
                for name in re.findall(r"(?:^|, )([가-힣]+청)은 ", normalized):
                    modes[name] = "required"
            if branch := re.search(r'이에 대응하여 ([가-힣]+청 지청)(?:\([一-龥]+\))?'
                                   r'(?:\(이하 "지청"이라 한다\))?을 둘 수 있다\.', normalized):
                modes[branch[1]] = "optional"
            for name, mode in modes.items():
                yield Symbol(ref, name, mode, wording)
            if m := ALLOCATED.search(head):
                yield Symbol(ref, m[1], "jurisdiction", wording)


def render(module, clauses):
    entries = list(symbols(clauses))
    counts = Counter((e.kind == "term", e.name) for e in entries)
    seen = set()
    code = module[0].lower() + module[1:]
    for e in entries:
        is_term = e.kind == "term"
        group, ty = ("정의", "LegalTerm") if is_term else ("설치", "Institution")
        name = e.name if counts[is_term, e.name] == 1 else f"{e.name}_{e.ref}"
        if any(c in name for c in "«»\n") or (group, name) in seen:
            raise ValueError(f"{module} {e.ref} {name}")
        seen.add((group, name))
        mode = "" if is_term else f".{e.kind}, "
        word = json.dumps(e.name, ensure_ascii=False)
        wording = json.dumps(e.wording, ensure_ascii=False)
        yield (f"/-- {e.ref}. {group} 선언. -/\n"
               f"def «{group}».«{name}» : {ty} .{code} :=\n"
               f'  ⟨{word}, "{e.ref}", {mode}{wording}⟩')


def refresh(module, old, clauses):
    if BEGIN in old or END in old:
        if old.count(BEGIN) != 1 or old.count(END) != 1:
            raise ValueError(f"{module}: broken declaration boundary")
        before, _, rest = old.partition(BEGIN)
        _, _, after = rest.partition(END + "\n\n")
        if not after:
            raise ValueError(f"{module}: missing end of declaration section")
        old = before + after
    definitions = list(render(module, clauses))
    if not definitions:
        return old
    start = f"namespace KoreanLaw.{module}\n\n"
    if start not in old:
        raise ValueError(f"{module}: missing namespace")
    if "import KoreanLaw.Declaration\n" not in old:
        old = "import KoreanLaw.Declaration\n" + old
    block = "\n\n".join([BEGIN, *definitions, END]) + "\n\n"
    return old.replace(start, start + block, 1)
