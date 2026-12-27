"""Convert pinned National Law Information Center editions to Lean data.

Run from any directory with Python 3.10+, beautifulsoup4 and lxml.
The offline directory holds lsInfoR HTML or archived Markdown files by lsiSeq.
"""
import argparse
import json
from pathlib import Path
import re
from urllib.parse import quote
import urllib.request
import unicodedata

from bs4 import BeautifulSoup

ROOT = Path(__file__).resolve().parents[1] / "KoreanLaw" / "Source"
# Each row holds module, title, lsiSeq, efYd, last number, articles, deletions,
# addenda, and source (html, archive at the pinned revision, or an older commit).
CATALOG = Path(__file__).with_name("editions.json")
GROUPS = json.loads(CATALOG.read_text(encoding="utf-8"))
ARCHIVE_REVISION = "9f6eee86c0bd8e90bee596abc8c286645d31c2ef"
HTML_EDITIONS, ARCHIVE_EDITIONS, ARCHIVE_PREVIOUS = [], [], {}
for rows in GROUPS.values():
    for *fields, source in rows:
        if source == "html":
            HTML_EDITIONS.append(tuple(fields))
        else:
            if source != "archive":
                if not re.fullmatch(r"[a-f0-9]{40}", source):
                    raise ValueError(f"unknown source for {fields[0]}")
                ARCHIVE_PREVIOUS[fields[0]] = source
            ARCHIVE_EDITIONS.append(tuple(fields))
EDITIONS = HTML_EDITIONS + ARCHIVE_EDITIONS

# 세법의 세율표·공제표 등. 센터가 표 전체를 alt로 제공한 이미지에 한정한다.
ACCESSIBLE_TABLES = {
    "22219434", "22219563", "22218837", "136120505", "22218832",
    "151111067", "22185071", "22185101", "123529667", "22185936", "123278409",
    "22185317", "22185366", "39763405", "73631051", "123529917", "123529897",
    "147191637", "91482959", "159513073", "22186230",
}

TABLES = {
    # 병역법 부칙의 종전 처분과 개정 후 처분 대응표.
    "24731169": (
        "교육소집 | 군사교육소집",
        "신체등위 | 신체등급",
        "제1국민역 | 병역준비역",
        "제2국민역 | 전시근로역",
        "징병검사 | 병역판정검사",
        "재징병검사 | 재병역판정검사",
    ),
    # 장사 등에 관한 법률 부칙에서 토지이용규제 기본법 별표에 추가한 행.
    "13171873": ("206 | 「장사 등에 관한 법률」 제17조 | 묘지등설치제한지역",),
    # 철도안전법의 '소훼' 병기.
    "117710477": ("燒燬",),
    # 소득세법 부칙의 퇴직소득 산출세액에 관한 특례.
    "18912138": (
        "퇴직일이 속하는 과세기간 | 퇴직소득 산출세액",
        *(f"{y}년 1월 1일부터 {y}년 12월 31일까지 | 종전 규정에 따른 퇴직소득 산출세액 × {100-r}퍼센트"
          f" + 개정규정에 따른 퇴직소득 산출세액 × {r}퍼센트"
          for y, r in [(2016, 20), (2017, 40), (2018, 60), (2019, 80)]),
    ),
    # 폐기물관리법 부칙의 종전 허가와 개정 허가 대응표.
    "6002307": (
        "폐기물 수집ㆍ운반업 | 폐기물 수집ㆍ운반업",
        "폐기물 중간처리업(환경부령으로 정하는 재활용을 위한 폐기물 중간처리업은 제외한다) | 폐기물 중간처분업",
        "폐기물 최종처리업 | 폐기물 최종처분업",
        "폐기물 종합처리업(환경부령으로 정하는 재활용을 위한 폐기물 종합처리업은 제외한다) | 폐기물 종합처분업",
    ),
    # 부칙이 인용한 법률명과 본문에 이미지로 끼워 넣은 한자.
    "33920973": ("嬰幼兒保育法",),
    "37964601": ("嬰幼兒",),
    "40058321": ("嬰幼兒",),
    "55701391": ("重症 後遺障礙人",),
    "99676289": ("畫",),
    # 한부모가족지원법 부칙. 오른쪽 열의 병합된 셀을 각 행에 반복한다.
    "40707155": (
        "모자보호시설 | 모자가족복지시설",
        "모자자립시설 | 모자가족복지시설",
        "모자 공동생활가정 | 모자가족복지시설",
        "부자보호시설 | 부자가족복지시설",
        "부자자립시설 | 부자가족복지시설",
        "부자 공동생활가정 | 부자가족복지시설",
        "미혼모자시설 | 미혼모자가족복지시설",
        "미혼모자 공동생활가정 | 미혼모자가족복지시설",
        "미혼모 공동생활가정 | 미혼모자가족복지시설",
        "일시보호시설 | 일시지원복지시설",
    ),
    # 환경정책기본법 부칙에서 개정한 토지이용규제 기본법 별표 연번 235의 근거 법률란.
    "6186609": ("「환경정책기본법」 제38조",),
    # Rows 245 and 246 in two images, retained in their historical wording.
    "8435303": (
        "245 | 「2018 평창 동계올림픽대회 및 장애인동계올림픽대회 지원 등에 관한 특별법」 제32조 | 대회관련시설 설치ㆍ이용지역",
        "246 | 「2018 평창 동계올림픽대회 및 장애인동계올림픽대회 지원 등에 관한 특별법」 제45조 | 2018 평창동계올림픽 특별구역",
    ),
    "24738852": (
        "245 | 「2018 평창 동계올림픽대회 및 동계패럴림픽대회 지원 등에 관한 특별법」 제32조 | 대회관련시설 설치ㆍ이용지역",
        "246 | 「2018 평창 동계올림픽대회 및 동계패럴림픽대회 지원 등에 관한 특별법」 제45조 | 2018 평창동계올림픽 특별구역",
    ),
    # 정부조직법 부칙에 이미지로 실린 표. 각 행의 두 열을 | 로 구분한다.
    "13364974": (
        "국무총리실의 소관사무 중 이 법 제20조제1항에 규정된 사무 | 국무조정실",
        "국무총리실의 소관사무 중 이 법 제21조제1항에 규정된 사무 | 국무총리비서실",
        "특임장관의 소관사무 | 국무총리비서실",
        "기획재정부장관의 소관사무 중 무역협정 국내대책에 관한 사무 | 산업통상자원부장관",
        "교육과학기술부장관의 소관사무 중 이 법 제28조에 규정된 사무 | 미래창조과학부장관",
        "교육과학기술부장관의 소관사무 중 이 법 제29조제1항에 규정된 사무 | 교육부장관",
        "외교통상부장관의 소관사무 중 이 법 제30조제1항에 규정된 사무 | 외교부장관",
        "외교통상부장관의 소관사무 중 이 법 제37조제1항에 규정된 사무 | 산업통상자원부장관",
        "행정안전부장관의 소관사무 중 이 법 제28조에 규정된 사무 | 미래창조과학부장관",
        "행정안전부장관의 소관사무 중 이 법 제34조제1항에 규정된 사무 | 안전행정부장관",
        "문화체육관광부장관의 소관사무 중 디지털콘텐츠에 관한 사무 | 미래창조과학부장관",
        "문화체육관광부장관의 소관사무 중 해양 레저스포츠에 관한 사무 | 해양수산부장관",
        "농림수산식품부장관의 소관사무 중 이 법 제25조제1항에 규정된 사무 | 식품의약품안전처장",
        "농림수산식품부장관의 소관사무 중 이 법 제36조제1항에 규정된 사무 | 농림축산식품부장관",
        "농림수산식품부장관의 소관사무 중 이 법 제43조제1항에 규정된 사무 | 해양수산부장관",
        "지식경제부장관의 소관사무 중 이 법 제28조에 규정된 사무 | 미래창조과학부장관",
        "지식경제부장관의 소관사무 중 이 법 제37조제1항에 규정된 사무 | 산업통상자원부장관",
        "지식경제부장관의 소관사무 중 이 법 제37조제3항에 규정된 사무 | 중소기업청장",
        "보건복지부장관의 소관사무 중 이 법 제25조제1항에 규정된 사무 | 식품의약품안전처장",
        "식품의약품안전청장의 소관사무 중 이 법 제25조제1항에 규정된 사무 | 식품의약품안전처장",
        "국토해양부장관의 소관사무 중 이 법 제42조제1항에 규정된 사무 | 국토교통부장관",
        "국토해양부장관의 소관사무 중 이 법 제43조제1항에 규정된 사무 | 해양수산부장관",
        "방송통신위원회의 소관사무 중 이 법 제28조에 규정된 사무 | 미래창조과학부장관",
        "국가과학기술위원회의 소관사무 중 이 법 제28조에 규정된 사무 | 미래창조과학부장관",
    ),
    "13364998": (
        "대통령실 | 대통령령으로 정하는 바에 따라 대통령비서실 또는 국가안보실",
        "경호처 | 대통령령으로 정하는 바에 따라 대통령경호실",
        "국무총리실 | 대통령령으로 정하는 바에 따라 국무조정실 또는 국무총리비서실",
        "특임장관실 | 대통령령으로 정하는 바에 따라 국무조정실 또는 국무총리비서실",
        "기획재정부 | 대통령령으로 정하는 바에 따라 기획재정부 또는 산업통상자원부",
        "교육과학기술부 | 대통령령으로 정하는 바에 따라 미래창조과학부 또는 교육부",
        "외교통상부 | 대통령령으로 정하는 바에 따라 외교부 또는 산업통상자원부",
        "행정안전부 | 대통령령으로 정하는 바에 따라 미래창조과학부 또는 안전행정부",
        "문화체육관광부 | 대통령령으로 정하는 바에 따라 미래창조과학부ㆍ문화체육관광부 또는 해양수산부",
        "농림수산식품부 | 대통령령으로 정하는 바에 따라 농림축산식품부ㆍ해양수산부 또는 식품의약품안전처",
        "지식경제부 | 대통령령으로 정하는 바에 따라 미래창조과학부ㆍ산업통상자원부 또는 중소기업청",
        "보건복지부 | 대통령령으로 정하는 바에 따라 보건복지부 또는 식품의약품안전처",
        "국토해양부 | 대통령령으로 정하는 바에 따라 국토교통부 또는 해양수산부",
        "식품의약품안전청 | 대통령령으로 정하는 바에 따라 식품의약품안전처",
        "방송통신위원회 | 대통령령으로 정하는 바에 따라 미래창조과학부 또는 방송통신위원회",
        "국가과학기술위원회 | 대통령령으로 정하는 바에 따라 미래창조과학부",
    ),
    "13365012": (
        "국무위원 후보자(기획재정부장관) | 국무위원 후보자(부총리 겸 기획재정부장관)",
        "국무위원 후보자(교육과학기술부장관) | 국무위원 후보자(교육부장관)",
        "국무위원 후보자(외교통상부장관) | 국무위원 후보자(외교부장관)",
        "국무위원 후보자(통일부장관) | 국무위원 후보자(통일부장관)",
        "국무위원 후보자(법무부장관) | 국무위원 후보자(법무부장관)",
        "국무위원 후보자(국방부장관) | 국무위원 후보자(국방부장관)",
        "국무위원 후보자(행정안전부장관) | 국무위원 후보자(안전행정부장관)",
        "국무위원 후보자(문화체육관광부장관) | 국무위원 후보자(문화체육관광부장관)",
        "국무위원 후보자(농림수산식품부장관) | 국무위원 후보자(농림축산식품부장관)",
        "국무위원 후보자(지식경제부장관) | 국무위원 후보자(산업통상자원부장관)",
        "국무위원 후보자(보건복지부장관) | 국무위원 후보자(보건복지부장관)",
        "국무위원 후보자(환경부장관) | 국무위원 후보자(환경부장관)",
        "국무위원 후보자(고용노동부장관) | 국무위원 후보자(고용노동부장관)",
        "국무위원 후보자(여성가족부장관) | 국무위원 후보자(여성가족부장관)",
        "국무위원 후보자(국토해양부장관) | 국무위원 후보자(국토교통부장관)",
    ),
    "18536510": (
        "안전행정부장관의 소관사무 중 이 법 제22조의2 제1항에 규정된 사무 | 국민안전처장관",
        "안전행정부장관의 소관사무 중 이 법 제22조의3 제1항에 규정된 사무 | 인사혁신처장",
        "안전행정부장관의 소관사무 중 이 법 제34조제1항에 규정된 사무 | 행정자치부장관",
        "해양수산부장관의 소관사무 중 해상교통관제센터에 관한 사무 | 국민안전처장관",
        "소방방재청장의 소관사무 | 국민안전처장관",
        "해양경찰청장의 소관사무 중 이 법 제22조의2제1항에 규정된 사무 | 국민안전처장관",
        "해양경찰청장의 소관사무 중 수사 및 정보에 관한 사무(해상에서 발생한 사건의 수사 및 정보에 관한 사무는 제외) | 경찰청장",
    ),
    "18536535": (
        "안전행정부 | 대통령령으로 정하는 바에 따라 행정자치부, 국민안전처 또는 인사혁신처",
        "해양수산부 | 대통령령으로 정하는 바에 따라 해양수산부 또는 국민안전처",
        "소방방재청 | 대통령령으로 정하는 바에 따라 국민안전처",
        "해양경찰청 | 대통령령으로 정하는 바에 따라 국민안전처 또는 경찰청",
    ),
    "18536536": (
        "국무위원 후보자(교육부장관) | 국무위원 후보자(부총리 겸 교육부장관)",
    ),
    "30587837": (
        "대통령경호실장의 소관사무 | 대통령경호처장",
        "국민안전처장관의 소관사무 중 이 법 제34조제1항에 규정된 사무 | 행정안전부장관",
        "국민안전처장관의 소관사무 중 이 법 제34조제7항에 규정된 사무 | 소방청장",
        "국민안전처장관의 소관사무 중 이 법 제43조제2항에 규정된 사무 | 해양경찰청장",
        "미래창조과학부장관의 소관사무 | 과학기술정보통신부장관",
        "미래창조과학부장관의 소관사무 중 기술창업활성화 관련 창조경제 진흥에 관한 사무 | 중소벤처기업부장관",
        "행정자치부장관의 소관사무 | 행정안전부장관",
        "산업통상자원부장관의 소관사무 중 이 법 제44조에 규정된 사무 및 지역산업 지원에 관한 사무 | 중소벤처기업부장관",
        "경찰청장의 소관사무 중 이 법 제43조제2항에 규정된 사무(법률 제12844호 정부조직법 일부개정법률 부칙 제2조제1항에 따라 경찰청장이 승계한 사무를 말한다) | 해양경찰청장",
        "중소기업청장의 소관사무 중 이 법 제37조제1항에 규정된 사무 | 산업통상자원부장관",
        "중소기업청장의 소관사무 중 이 법 제44조에 규정된 사무 | 중소벤처기업부장관",
        "금융위원회의 소관사무 중 기술보증기금 관리에 관한 사무 | 중소벤처기업부장관",
    ),
    "30587838": (
        "대통령경호실 | 대통령령으로 정하는 바에 따라 대통령경호처",
        "국민안전처 | 대통령령으로 정하는 바에 따라 행정안전부ㆍ소방청 또는 해양경찰청",
        "미래창조과학부 | 대통령령으로 정하는 바에 따라 과학기술정보통신부 또는 중소벤처기업부",
        "행정자치부 | 대통령령으로 정하는 바에 따라 행정안전부",
        "산업통상자원부 | 대통령령으로 정하는 바에 따라 산업통상자원부 또는 중소벤처기업부",
        "경찰청 | 대통령령으로 정하는 바에 따라 경찰청 또는 해양경찰청",
        "중소기업청 | 대통령령으로 정하는 바에 따라 산업통상자원부 또는 중소벤처기업부",
        "금융위원회 | 대통령령으로 정하는 바에 따라 중소벤처기업부 또는 금융위원회",
    ),
    "30587839": (
        "국무위원 후보자(미래창조과학부장관) | 국무위원 후보자(과학기술정보통신부장관)",
        "국무위원 후보자(행정자치부장관) | 국무위원 후보자(행정안전부장관)",
        "국무위원 후보자(산업통상자원부장관) | 국무위원 후보자(산업통상자원부장관)",
    ),
    "34746684": (
        "국토교통부장관의 소관사무 중 이 법 제39조제1항에 규정된 사무 | 환경부장관",
    ),
    "91780267": (
        "국토교통부장관의 소관사무 중 이 법 제39조제1항에 규정된 사무 | 환경부장관",
    ),
    "125689249": (
        "국가보훈처장의 소관사무 | 국가보훈부장관",
        "외교부장관의 소관사무 중 이 법 제30조제3항에 규정된 사무 | 재외동포청장",
    ),
    "125689355": (
        "국가보훈처 | 대통령령으로 정하는 바에 따라 국가보훈부",
        "외교부 | 대통령령으로 정하는 바에 따라 외교부 또는 재외동포청",
    ),
    "135560601": (
        "보건복지부장관의 소관사무 중 이 법 제28조제1항에 규정된 사무 | 교육부장관",
    ),
    "156623127": (
        "기획재정부장관의 소관사무 중 이 법 제23조제1항에 규정된 사무 | 기획예산처장관",
        "기획재정부장관의 소관사무 중 이 법 제30조제1항에 규정된 사무 | 재정경제부장관",
        "과학기술정보통신부장관의 소관사무 중 이 법 제28조제1항에 규정된 사무 | 지식재산처장",
        "산업통상자원부장관의 소관사무 중 이 법 제41조제1항에 규정된 사무 | 산업통상부장관",
        "산업통상자원부장관의 소관사무 중 이 법 제43조제1항에 규정된 사무 | 기후에너지환경부장관",
        "환경부장관의 소관사무 | 기후에너지환경부장관",
        "고용노동부장관의 소관사무 중 이 법 제45조에 규정된 사무 | 성평등가족부장관",
        "여성가족부장관의 소관사무 | 성평등가족부장관",
        "통계청장의 소관사무 | 국가데이터처장",
        "특허청장의 소관사무 | 지식재산처장",
    ),
    "156623129": (
        "기획재정부 | 대통령령으로 정하는 바에 따라 기획예산처 또는 재정경제부",
        "과학기술정보통신부 | 대통령령으로 정하는 바에 따라 과학기술정보통신부 또는 지식재산처",
        "산업통상자원부 | 대통령령으로 정하는 바에 따라 산업통상부 또는 기후에너지환경부",
        "환경부 | 기후에너지환경부",
        "고용노동부 | 대통령령으로 정하는 바에 따라 고용노동부 또는 성평등가족부",
        "여성가족부 | 성평등가족부",
        "통계청 | 국가데이터처",
        "특허청 | 지식재산처",
    ),
    "156623131": (
        "국무위원 후보자(부총리 겸 기획재정부장관) | 국무위원 후보자(부총리 겸 재정경제부장관)",
        "국무위원 후보자(부총리 겸 교육부장관) | 국무위원 후보자(교육부장관)",
        "국무위원 후보자(과학기술정보통신부장관) | 국무위원 후보자(부총리 겸 과학기술정보통신부장관)",
        "국무위원 후보자(산업통상자원부장관) | 국무위원 후보자(산업통상부장관)",
        "국무위원 후보자(환경부장관) | 국무위원 후보자(기후에너지환경부장관)",
        "국무위원 후보자(여성가족부장관) | 국무위원 후보자(성평등가족부장관)",
    ),
}


# 부칙의 개정표, 기표 기호, 세율표 등은 센터의 flSeq를 키로 보존한다.
# 같은 표가 여러 법의 부칙에 실려 있어도 번호가 다르면 별도로 대조한다.
_tables = json.loads(Path(__file__).with_name("table_text.json").read_text(encoding="utf-8"))
ACCESSIBLE_TABLES.update(_tables["accessible"])
TABLES.update(_tables["transcriptions"])


def quoted(text):
    return json.dumps(text, ensure_ascii=False)


def lines(node):
    # Keep paragraph and line boundaries, including amendment notes.
    for br in node.select("br"):
        br.replace_with("\n")
    return "\n".join(line for p in node.select("p") for part in p.text.split("\n")
                     if (line := " ".join(part.split())))


def split_article(body, text):
    """Use the source layout, not punctuation inside a legal sentence."""
    heading = " ".join(body.select_one("label").text.split())
    # A transferred provision may have only a number and an editorial note.
    # Preserve the number without making the transfer into a new legal rule.
    if re.fullmatch(r'제\d+조(?:의\d+)?', heading) and text.startswith(heading + "\n"):
        note = text[len(heading) + 1:]
        if re.fullmatch(r'\[(?:(?:종전(?:의)? )?제\d+조(?:의\d+)?[은는] )?제\d+조(?:의\d+)?으?로 이동 <[\d. ]+>\]', note):
            return quoted(heading) + ", #[\n    ⟨.note, " + quoted(note) + "⟩]"
    result, rendered = [], []
    kind = ""
    for tag in body.select("p"):
        part = "\n".join(s for line in tag.text.split("\n") if (s := " ".join(line.split())))
        if not part:
            continue
        style, = tag["class"]
        if style == "pty1_de4_1" and re.match(r"^[가-힣]\)", part):
            # 조세특례제한법 제10조 등의 2)가)·나)는 2)의 하위 내용이다.
            if not kind.startswith(".detail "):
                raise ValueError(f"Unattached lettered detail in {heading}")
            rendered[-1] += "\n" + part
            result[-1] = f"    ⟨{kind}, {quoted(rendered[-1])}⟩"
            continue
        if style == "pty1_de3" and not re.match(r"^[가-힣]\.", part):
            # Unnumbered text and rate tables continue the preceding 목 or detail.
            if not result or not kind.startswith((".subitem ", ".detail ")):
                raise ValueError(f"Unattached formula in {heading}")
            rendered[-1] += "\n" + part
            result[-1] = f"    ⟨{kind}, {quoted(rendered[-1])}⟩"
            continue
        if style == "pty1_p4":
            part = part.removeprefix(heading).strip()
            kind = ".paragraph 1" if part.startswith("①") else ".body"
        elif style == "pty1_de2_1":
            if not ("②" <= part[0] <= "⑳" or "㉑" <= part[0] <= "㉟" or "㊱" <= part[0] <= "㊿"):
                raise ValueError(f"Check paragraph: {part}")
            kind = f".paragraph {int(unicodedata.numeric(part[0]))}"
        elif style == "pty1_de2h":
            number, sub = re.match(r"^(\d+)(?:의(\d+))?\.", part).groups()
            kind = f".item ⟨{number}, {sub or 0}⟩"
        elif style == "pty1_de3":
            kind = ".subitem " + quoted(re.match(r"^([가-힣])\.", part)[1])
        elif style == "pty1_de4_1":
            # The same detail level uses both "1)" and "(1)" in official HTML.
            match = re.match(r"^\(?(\d+)\)", part)
            if not match:
                raise ValueError(f"Check detail: {part}")
            kind = ".detail " + match[1]
        elif style == "pty1_de2":
            kind = ".note"
        else:
            raise ValueError(f"Unknown style {style}")
        result.append(f"    ⟨{kind}, {quoted(part)}⟩")
        rendered.append(part)
    if not result or heading + " " + "\n".join(rendered) != text:
        raise ValueError(f"Lost text: {text[:100]}")
    return quoted(heading) + ", #[\n" + ",\n".join(result) + "]"


def marked_deleted(body):
    # Some older deletions have a normal checkbox and only a dated deletion in the text.
    if body.select_one('input[id^="delJo"]'):
        return True
    first = body.select_one("p")
    return bool(first and re.fullmatch(r"제\d+조(?:의\d+)?\s*삭제\s*<\d{4}ㆍ\d{1,2}ㆍ\d{1,2}>",
                                      " ".join(first.text.split())))


def accessible_table(key, alt):
    # Some rows mix ordinary text and multiple inline formulae.
    table = re.sub(r"@@LATEX@@(.+?)@@/LATEX@@", r"\1", alt, flags=re.S)
    # 소득세법 제55조제1항 원본 표의 마지막 행. alt에는 기본세액이 빠져 있다.
    if key == "123278409":
        table = table.replace("10억원 초과 10억원을 초과하는 금액의 45퍼센트",
                              "10억원 초과 3억8,406만원 + (10억원을 초과하는 금액의 45퍼센트)")
        if "3억8,406만원" not in table:
            raise ValueError("Check the highest income tax bracket against image 123278409")
    if key == "22185936":
        table = table.replace(r"\left((3억원초과분", r"\left(3억원초과분")
    if "\n" not in table.strip() or "@@" in table:
        raise ValueError(f"Incomplete table in {key}")
    return table


def convert(html, module, title, seq, effective, last, count, deleted_count, supplements):
    soup = BeautifulSoup(html, "lxml")
    for key, expected in [("lsNm", title), ("lsiSeq", str(seq)), ("efYd", effective)]:
        if soup.select_one("#" + key)["value"] != expected:
            raise ValueError(f"{title} {key} mismatch")
    for image in soup.select("div.lawcon img, #arDivArea p:not(.pty3) img"):
        if image.get("alt") == "위임행정규칙" and image.find_parent("div", class_="btn_rule"):
            continue
        key = image["src"].split("flSeq=")[-1]
        alt = image.get("alt", "")
        if key == "155609083" and alt == r"각교섭단체별추천인수 = 6 \times 해당교섭단체의석수 \div 각교섭단체의석수의합계":
            # 방송법의 산식은 별도 LATEX 태그 없이 alt에 있다.
            image.replace_with("\n" + alt + "\n")
            continue
        if key in ACCESSIBLE_TABLES:
            table = accessible_table(key, alt)
            image.replace_with("\n" + table + "\n")
            continue
        if alt.startswith("@@LATEX@@"):
            # Preserve the official accessible formula and the definitions of its variables.
            formula, end, definitions = alt.removeprefix("@@LATEX@@").partition("@@/LATEX@@")
            if not end or not formula:
                raise ValueError(f"Incomplete formula in {key}")
            image.replace_with("\n" + formula + definitions + "\n")
            continue
        if key not in TABLES:
            raise ValueError(f"Check for text in {image['src']}")
        image.replace_with("\n".join(TABLES[key]))
    description = " ".join(soup.select_one("#conTop .ct_sub").text.split())
    articles, preamble, headings = [], [], {}
    numbers, deleted = [], 0
    levels = "편장절관항목"
    for group in soup.select("#conScroll > div.pgroup"):
        heading = group.select_one("p.gtit")
        if heading:
            label = " ".join(heading.text.split())
            level = levels.index(re.match(r"제\d+(.)", label)[1])
            headings = {k: v for k, v in headings.items() if k < level}
            headings[level] = label
            continue
        body = group.select_one("div.lawcon")
        box = body.select_one("input[name=joNoList]")
        text = lines(body)
        if not box or box["value"].startswith("0:"):
            if last == 0 and count == 1 and not articles and text and not box:
                # 원문에는 제1조도 제1항도 없다. 본문은 표시용 이름이다.
                if len([p for p in body.select("p") if p.get_text(strip=True)]) != 1 or body.select_one("label"):
                    raise ValueError(f"{title} 단일 본문 확인 필요")
                # 개정 주석이 p의 형제로 놓인 경우도 포함한다.
                text = " ".join(body.get_text(" ", strip=True).split())
                numbers.append((0, 0))
                articles.append('  ⟨⟨0, 0⟩, false, "", "본문", #[\n    ⟨.body, ' + quoted(text) + '⟩]⟩')
                continue
            if module != "Constitution" or articles:
                raise ValueError(f"Unnumbered provision: {text[:50]}")
            preamble.append(text)
            continue
        n, sub = map(int, box["value"].split(":")[:2])
        number = f"제{n}조" + (f"의{sub}" if sub else "")
        if not text.startswith(number) or len(text) <= len(number):
            raise ValueError(f"Check {number}: {text[:50]}")
        numbers.append((n, sub))
        removed = marked_deleted(body)
        if removed != text[len(number):].strip().startswith("삭제"):
            raise ValueError(f"Check deletion marker: {text[:50]}")
        deleted += removed
        path = " / ".join(headings.values())
        content = split_article(body, text)
        articles.append(f"  ⟨⟨{n}, {sub}⟩, {str(removed).lower()}, {quoted(path)}, {content}⟩")
    addenda = [lines(group) for group in soup.select("#arDivArea > div.pgroup")]
    return render_edition(module, title, seq, effective, last, count, deleted_count, supplements,
                          description, preamble, articles, numbers, deleted, addenda)


def render_edition(module, title, seq, effective, last, count, deleted_count, supplements,
                   description, preamble, articles, numbers, deleted, addenda, *, archived=False):
    expected = list(range(1, last + 1)) if last else [0]
    if numbers != sorted(set(numbers)) or [n for n, sub in numbers if not sub] != expected:
        raise ValueError(f"{title}: missing, duplicate or unsorted article")
    if (len(articles), deleted, len(addenda)) != (count, deleted_count, supplements):
        raise ValueError(f"{title}: got {len(articles)}, {deleted}, {len(addenda)}")
    if module == "Constitution" and len(preamble) != 3:
        raise ValueError("Check preamble")

    code = module[0].lower() + module[1:]
    out = ["import KoreanLaw.Source.Types", "",
           ("-- 국가법령정보센터 원문 보관본(legalize-kr)에서 scripts/import_laws.py로 생성한 자료입니다."
            if archived else "-- 국가법령정보센터 시행본에서 scripts/import_laws.py로 생성한 자료입니다."),
           f"namespace KoreanLaw.Source.{module}", ""]
    # Bounded literals also keep Lean's generated functions small.
    chunks = []
    for i in range(0, len(articles), 32):
        name = f"part{len(chunks)}"
        chunks.append(name)
        out += [f"private def {name} : Array Article := #[",
                ",\n".join(articles[i:i + 32]), "]", ""]
    out += ["def edition : Edition where", f"  code := .{code}", f"  seq := {seq}",
            f"  effective := {quoted(effective)}", f"  description := {quoted(description)}",
            "  preamble := " + quoted("\n".join(preamble)),
            "  articles := " + " ++ ".join(chunks),
            "  addenda := #[", ",\n".join("    " + quoted(x) for x in addenda),
            "  ]", "", f"end KoreanLaw.Source.{module}", ""]
    return "\n".join(out)


def archive_url(module, title):
    revision = ARCHIVE_PREVIOUS.get(module, ARCHIVE_REVISION)
    # 폐지된 동명 법률과 별도로 수록된 현행본의 파일명.
    filename = "법률(법률).md" if module in {"LaborStandards", "LaborRelations"} else "법률.md"
    path = quote(title.replace(" ", "") + "/" + filename)
    return f"https://raw.githubusercontent.com/legalize-kr/legalize-kr/{revision}/kr/{path}"


def archive_lines(body, heading):
    # 국민건강보험법의 산식은 원문 보관본이 제공하는 텍스트를 보존한다.
    body = re.sub(r'\s*<img [^>]*>\s*┌─+┐\s*│([^│]+)│\s*└─+┘\s*</img>', r' \1', body)
    if "<img" in body:
        raise ValueError(f"{heading}: unsupported image")
    result = []
    for raw in body.splitlines():
        line = " ".join(raw.split()).replace(r"\.", ".")
        if not line:
            continue
        if m := re.fullmatch(r"\*\*([①-⑳㉑-㉟])\*\*(.*)", line):
            ch, content = m.groups()
            n = ord(ch) - ord("①") + 1 if ch <= "⑳" else ord(ch) - ord("㉑") + 21
            line = ch + content
            kind = f".paragraph {n}"
        elif m := re.match(r"^(\d+)(?:의(\d+))?\.", line):
            kind = f".item ⟨{m[1]}, {m[2] or 0}⟩"
        elif m := re.match(r"^([가-힣])\.", line):
            kind = ".subitem " + quoted(m[1])
        elif m := re.match(r"^(\d+)\)", line):
            kind = ".detail " + m[1]
        elif not result:
            kind = ".body"
        else:
            raise ValueError(f"{heading}: unsupported line structure")
        result.append(f"    ⟨{kind}, {quoted(line)}⟩")
    if not result:
        raise ValueError(f"{heading}: empty article")
    return quoted(heading) + ", #[\n" + ",\n".join(result) + "]"


def convert_archive(text, module, title, seq, effective, last, count, deleted_count, supplements):
    _, metadata, text = text.split("---\n", 2)

    def field(name):
        match = re.search(rf"^{name}: (.+)$", metadata, re.M)
        if not match:
            raise ValueError(f"{title}: missing {name}")
        return match[1].strip("'\"")

    if (field("제목") != title or field("법령구분") != "법률" or field("상태") != "시행"
            or int(field("법령MST")) != seq or field("시행일자").replace("-", "") != effective):
        raise ValueError(f"{title}: check edition")
    description = (f"[시행 {field('시행일자')}] [법률 제{int(field('공포번호'))}호, "
                   f"{field('공포일자')}, 공포]")
    body, annex = text.split("\n## 부칙\n")
    parts = re.split(r"(?m)^(?=부칙(?:[ \t]*\([^\n<]*\))?[ \t]*<)", annex)
    if parts[0].strip():
        raise ValueError(f"{title}: unexpected addendum heading")
    addenda = ["\n".join(line.strip() for line in part.splitlines() if line.strip())
               for part in parts[1:]]
    levels, headings = "편장절관", {}
    articles, numbers, deleted = [], [], 0
    sections = re.split(r"(?m)^#{1,5} ", body)
    if sections[0].strip() or sections[1].strip() != title:
        raise ValueError(f"{title}: unexpected preamble")
    for section in sections[2:]:
        label, _, content = section.partition("\n")
        if m := re.match(r"제\d+([편장절관])", label):
            if content.strip():
                raise ValueError(f"{title}: unexpected section text")
            level = levels.index(m[1])
            headings = {k: v for k, v in headings.items() if k < level}
            headings[level] = label.strip()
            continue
        m = re.fullmatch(r"(제(\d+)조(?:의(\d+))?)\s*(.*)", label)
        if not m:
            raise ValueError(f"{title}: unexpected article heading")
        n, sub = int(m[2]), int(m[3] or 0)
        heading = m[1] + m[4]
        removed = content.lstrip().startswith("삭제")
        numbers.append((n, sub))
        deleted += removed
        path = " / ".join(headings.values())
        article = archive_lines(content, heading)
        articles.append(f"  ⟨⟨{n}, {sub}⟩, {str(removed).lower()}, {quoted(path)}, {article}⟩")
    return render_edition(module, title, seq, effective, last, count, deleted_count, supplements,
                          description, [], articles, numbers, deleted, addenda, archived=True)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--html-dir", type=Path, help="read <lsiSeq>.html and <lsiSeq>.md files offline")
    parser.add_argument("--check", action="store_true", help="fail on any difference without writing")
    args = parser.parse_args()
    for spec in EDITIONS:
        module, title, seq, effective, *_ = spec
        archived = spec in ARCHIVE_EDITIONS
        if args.html_dir:
            suffix = ".md" if archived else ".html"
            raw = (args.html_dir / f"{seq}{suffix}").read_text(encoding="utf-8")
        else:
            if archived:
                url = archive_url(module, title)
            else:
                url = (f"https://www.law.go.kr/LSW/lsInfoR.do?lsiSeq={seq}&efYd={effective}"
                       "&chrClsCd=010202&urlMode=lsInfoP")
            with urllib.request.urlopen(url, timeout=60) as response:
                raw = response.read().decode("utf-8")
        source = (convert_archive if archived else convert)(raw, *spec)
        path = ROOT / f"{module}.lean"
        if args.check:
            if path.read_text(encoding="utf-8") != source:
                raise SystemExit(f"{path} differs")
        else:
            path.write_text(source, encoding="utf-8")
        print(title, seq, effective, path.name)


if __name__ == "__main__":
    main()
