# -*- coding: utf-8; -*-
#
# This file is part of Superdesk.
#
# Copyright 2021 Sourcefabric z.u. and contributors.
#
# For the full copyright and license information, please see the
# AUTHORS and LICENSE files distributed with this source code, or
# at https://www.sourcefabric.org/superdesk/license

FIXTURES = {
    "categories": [
        {"name": "Australian General News", "is_active": True, "qcode": "a"},
        {
            "name": "Australian Weather",
            "is_active": True,
            "subject": "17000000",
            "qcode": "b",
        },
        {"name": "General Features", "is_active": True, "qcode": "c"},
        {"name": "Reserved (obsolete/unused)", "is_active": False, "qcode": "d"},
        {
            "name": "Entertainment",
            "is_active": True,
            "subject": "01000000",
            "qcode": "e",
        },
        {"name": "Finance", "is_active": True, "subject": "04000000", "qcode": "f"},
        {"name": "SportSet", "is_active": False, "qcode": "g"},
        {"name": "FormGuide", "is_active": True, "qcode": "h"},
        {"name": "International News", "is_active": True, "qcode": "i"},
        {"name": "Supplementary Traffic", "is_active": True, "qcode": "k"},
        {"name": "Press Release Service", "is_active": True, "qcode": "j"},
        {"name": "Lotteries", "is_active": True, "qcode": "l"},
        {"name": "Line Check Messages", "is_active": True, "qcode": "m"},
        {"name": "NZN", "is_active": True, "qcode": "n"},
        {
            "name": "State Parliaments",
            "is_active": True,
            "subject": "11000000",
            "qcode": "o",
        },
        {
            "name": "Federal Parliament",
            "is_active": True,
            "subject": "11000000",
            "qcode": "p",
        },
        {"name": "Stockset", "is_active": True, "subject": "04000000", "qcode": "q"},
        {
            "name": "Racing (Turf)",
            "is_active": True,
            "subject": "15030001",
            "qcode": "r",
        },
        {
            "name": "Overseas Sport",
            "is_active": True,
            "subject": "15000000",
            "qcode": "s",
        },
        {
            "name": "Domestic Sport",
            "is_active": True,
            "subject": "15000000",
            "qcode": "t",
        },
        {"name": "Medianet Emergency News Wire", "is_active": True, "qcode": "u"},
        {"name": "Advisories", "is_active": True, "qcode": "v"},
        {"name": "Medianet NZ Wire", "is_active": True, "qcode": "w"},
        {
            "name": "Special Events (olympics/ Aus elections)",
            "is_active": True,
            "qcode": "x",
        },
        {"name": "Special Events (obsolete/unused)", "is_active": False, "qcode": "y"},
        {"name": "Supplementary Traffic", "is_active": False, "qcode": "z"},
    ],
    "newscoveragestatus": [
        {"is_active": True, "qcode": "ncostat:int", "name": "coverage intended", "label": "Planned"},
        {"is_active": True, "qcode": "ncostat:notdec", "name": "coverage not decided yet", "label": "On merit"},
        {"is_active": True, "qcode": "ncostat:notint", "name": "coverage not intended", "label": "Not planned"},
        {"is_active": True, "qcode": "ncostat:onreq", "name": "coverage upon request", "label": "On request"},
    ],
    "genre": [
        {"is_active": True, "name": "Article (news)", "qcode": "Article"},
        {"is_active": True, "name": "Sidebar", "qcode": "Sidebar"},
        {"is_active": True, "name": "Factbox", "qcode": "Factbox"},
        {"is_active": True, "name": "Feature", "qcode": "Feature"},
        {"is_active": True, "name": "Newsfeature", "qcode": "Newsfeature"},
        {"is_active": True, "name": "Backgrounder", "qcode": "Backgrounder"},
        {"is_active": True, "name": "Opinion", "qcode": "Opinion"},
        {"is_active": True, "name": "View (incl parly sketch)", "qcode": "View"},
        {"is_active": True, "name": "Modular", "qcode": "Modular"},
        {"is_active": True, "name": "Broadcast Script", "qcode": "Broadcast Script"},
        {"is_active": True, "name": "Briefs", "qcode": "Briefs"},
        {"is_active": True, "name": "Colour piece", "qcode": "Colour piece"},
        {"is_active": True, "name": "Obituary", "qcode": "Obituary"},
        {"is_active": True, "name": "Analysis", "qcode": "Analysis"},
        {"is_active": True, "name": "Timeline", "qcode": "Timeline"},
        {"is_active": True, "name": "Chronology", "qcode": "Chronology"},
        {"is_active": True, "name": "Interview", "qcode": "Interview"},
        {"is_active": True, "name": "Results (sport)", "qcode": "Results (sport)"},
        {"is_active": True, "name": "Market Open", "qcode": "Market Open"},
        {"is_active": True, "name": "Market Close", "qcode": "Market Close"},
        {"is_active": True, "name": "Market Report", "qcode": "Market Report"},
        {"is_active": True, "name": "Review", "qcode": "Review"},
        {"is_active": True, "name": "Preview", "qcode": "Preview"},
    ],
}
