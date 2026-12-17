Feature: Planning Usage Report
    Background: Setup CVs
        Given the vocab fixture "newscoveragestatus"
        And the vocab fixture "genre"
        And "desks"
        """
        [{"name": "Politic Desk", "members": [{"user": "#CONTEXT_USER_ID#"}]}]
        """

    @auth
    Scenario: Reports Event creations
        When we post to "/events"
        """
        [{
            "name": "Test Event",
            "dates": {
                "start": "2019-11-21T12:00:00.000Z",
                "end": "2019-11-21T17:00:00.000Z"
            }
        }]
        """
        Then we get OK response
        When we get "/planning_usage_report?params={"min": 0}"
        Then we get list with 1 items
        """
        {"_items": [{
            "group": {
                "#CONTEXT_USER_ID#": {
                    "events": 1,
                    "planning": 0,
                    "coverages": 0,
                    "assignments": 0
                }
            },
            "subgroup": {
                "events": 1,
                "planning": 0,
                "coverages": 0,
                "assignments": 0
            }
        }]}
        """

    @auth
    Scenario: Reports Planning, Coverage and Assignment creations
        When we post to "/planning"
        """
        [{
            "name": "Test Planning",
            "slugline": "Slugger",
            "planning_date": "2029-11-21T14:00:00.000Z"
        }]
        """
        Then we get OK response
        When we get "/planning_usage_report?params={"min": 0}"
        Then we get list with 1 items
        """
        {"_items": [{
            "group": {
                "#CONTEXT_USER_ID#": {
                    "events": 0,
                    "planning": 1,
                    "coverages": 0,
                    "assignments": 0
                }
            },
            "subgroup": {
                "events": 0,
                "planning": 1,
                "coverages": 0,
                "assignments": 0
            }
        }]}
        """
        When we patch "/planning/#planning._id#"
        """
        {
            "coverages": [{
                "news_coverage_status": {"qcode": "ncostat:int", "name": "coverage intended", "label": "Planned"},
                "planning": {
                    "slugline": "Slugger",
                    "g2_content_type": "text"
                }
            }]
        }
        """
        Then we get OK response
        When we get "/planning_usage_report?params={"min": 0}"
        Then we get list with 1 items
        """
        {"_items": [{
            "group": {
                "#CONTEXT_USER_ID#": {
                    "events": 0,
                    "planning": 1,
                    "coverages": 1,
                    "assignments": 0
                }
            },
            "subgroup": {
                "events": 0,
                "planning": 1,
                "coverages": 1,
                "assignments": 0
            }
        }]}
        """
        When we patch "/planning/#planning._id#"
        """
        {
            "coverages": [{
                "news_coverage_status": {"qcode": "ncostat:int", "name": "coverage intended", "label": "Planned"},
                "planning": {
                    "slugline": "Slugger",
                    "g2_content_type": "text"
                },
                "assigned_to": {
                    "desk": "#desks._id#",
                    "user": "#CONTEXT_USER_ID#",
                    "coverage_provider": {
                        "qcode": "stringer",
                        "name": "Stringer"}
                },
                "workflow_status": "draft"
            }]
        }
        """
        Then we get OK response
        When we get "/planning_usage_report?params={"min": 0}"
        Then we get list with 1 items
        """
        {"_items": [{
            "group": {
                "#CONTEXT_USER_ID#": {
                    "events": 0,
                    "planning": 1,
                    "coverages": 1,
                    "assignments": 1
                }
            },
            "subgroup": {
                "events": 0,
                "planning": 1,
                "coverages": 1,
                "assignments": 1
            }
        }]}
        """

    @auth
    Scenario: Reports Event, Coverage and Assignments creations
        When we post to "/events"
        """
        [{
            "name": "Test Event",
            "dates": {
                "start": "2050-11-21T12:00:00+0000",
                "end": "2050-11-21T17:00:00+0000"
            }
        }]
        """
        Then we get OK response
        When we get "/planning_usage_report?params={"min": 0}"
        Then we get list with 1 items
        """
        {"_items": [{
            "group": {
                "#CONTEXT_USER_ID#": {
                    "events": 1,
                    "planning": 0,
                    "coverages": 0,
                    "assignments": 0
                }
            },
            "subgroup": {
                "events": 1,
                "planning": 0,
                "coverages": 0,
                "assignments": 0
            }
        }]}
        """
        When we patch "/events/#events._id#"
        """
        {
            "coverages": [{
                "news_coverage_status": {"qcode": "ncostat:int", "name": "coverage intended", "label": "Planned"},
                "planning": {
                    "slugline": "Slugger",
                    "g2_content_type": "text"
                }
            }]
        }
        """
        Then we get OK response
        When we get "/planning_usage_report?params={"min": 0}"
        Then we get list with 1 items
        """
        {"_items": [{
            "group": {
                "#CONTEXT_USER_ID#": {
                    "events": 1,
                    "planning": 0,
                    "coverages": 1,
                    "assignments": 0
                }
            },
            "subgroup": {
                "events": 1,
                "planning": 0,
                "coverages": 1,
                "assignments": 0
            }
        }]}
        """
        When we patch "/events/#events._id#"
        """
        {
            "coverages": [{
                "news_coverage_status": {"qcode": "ncostat:int", "name": "coverage intended", "label": "Planned"},
                "planning": {
                    "slugline": "Slugger",
                    "g2_content_type": "text"
                },
                "assigned_to": {
                    "desk": "#desks._id#",
                    "user": "#CONTEXT_USER_ID#",
                    "coverage_provider": {
                        "qcode": "stringer",
                        "name": "Stringer"}
                },
                "workflow_status": "draft"
            }]
        }
        """
        Then we get OK response
        When we get "/planning_usage_report?params={"min": 0}"
        Then we get list with 1 items
        """
        {"_items": [{
            "group": {
                "#CONTEXT_USER_ID#": {
                    "events": 1,
                    "planning": 0,
                    "coverages": 1,
                    "assignments": 1
                }
            },
            "subgroup": {
                "events": 1,
                "planning": 0,
                "coverages": 1,
                "assignments": 1
            }
        }]}
        """

    @auth
    Scenario: Include items in response
        When we post to "/events"
        """
        [{
            "name": "Test Event",
            "dates": {
                "start": "2019-11-21T12:00:00.000Z",
                "end": "2019-11-21T17:00:00.000Z"
            },
            "coverages": [{
                "news_coverage_status": {"qcode": "ncostat:int", "name": "coverage intended", "label": "Planned"},
                "planning": {
                    "slugline": "Slugger",
                    "g2_content_type": "text"
                }
            }]
        }]
        """
        Then we get OK response
        When we post to "/planning"
        """
        [{
            "name": "Test Planning",
            "slugline": "Slugger",
            "planning_date": "2029-11-21T14:00:00.000Z",
            "coverages": [{
                "news_coverage_status": {"qcode": "ncostat:int", "name": "coverage intended", "label": "Planned"},
                "planning": {
                    "slugline": "Slugger",
                    "g2_content_type": "text"
                }
            }]
        }]
        """
        Then we get OK response
        When we get "/planning_usage_report?params={"min": 0}&include_items=0"
        Then we get list with 1 items
        """
        {"_items": [{
            "group": {
                "#CONTEXT_USER_ID#": {
                    "events": 1,
                    "planning": 1,
                    "coverages": 2,
                    "assignments": 0
                }
            },
            "subgroup": {
                "events": 1,
                "planning": 1,
                "coverages": 2,
                "assignments": 0
            },
            "_items": "__no_value__"
        }]}
        """
        When we get "/planning_usage_report?params={"min": 0}&include_items=1"
        Then we get list with 1 items
        """
        {"_items": [{
            "group": {
                "#CONTEXT_USER_ID#": {
                    "events": 1,
                    "planning": 1,
                    "coverages": 2,
                    "assignments": 0
                }
            },
            "subgroup": {
                "events": 1,
                "planning": 1,
                "coverages": 2,
                "assignments": 0
            },
            "_items": [
                {"_id": "#events._id#"},
                {"_id": "#planning._id#"}
            ]
        }]}
        """

    @auth
    Scenario: Filters resources by repos param
        When we post to "/events"
        """
        [{
            "name": "Test Event",
            "dates": {
                "start": "2050-11-21T12:00:00+0000",
                "end": "2050-11-21T17:00:00+0000"
            },
            "coverages": [{
                "news_coverage_status": {"qcode": "ncostat:int", "name": "coverage intended", "label": "Planned"},
                "planning": {
                    "slugline": "Slugger",
                    "g2_content_type": "text"
                },
                "assigned_to": {
                    "desk": "#desks._id#",
                    "user": "#CONTEXT_USER_ID#"
                },
                "workflow_status": "draft"
            }]
        }]
        """
        Then we get OK response
        When we post to "/planning"
        """
        [{
            "name": "Test Planning",
            "slugline": "Slugger",
            "planning_date": "2029-11-21T14:00:00.000Z",
            "coverages": [{
                "news_coverage_status": {"qcode": "ncostat:int", "name": "coverage intended", "label": "Planned"},
                "planning": {
                    "slugline": "Slugger",
                    "g2_content_type": "text"
                },
                "assigned_to": {
                    "desk": "#desks._id#",
                    "user": "#CONTEXT_USER_ID#"
                },
                "workflow_status": "draft"
            }, {
                "news_coverage_status": {"qcode": "ncostat:int", "name": "coverage intended", "label": "Planned"},
                "planning": {
                    "slugline": "Slugger",
                    "g2_content_type": "text"
                },
                "workflow_status": "draft"
            }]
        }]
        """
        Then we get OK response
        When we get "/planning_usage_report?params={"min": 0}"
        Then we get list with 1 items
        """
        {"_items": [{
            "group": {
                "#CONTEXT_USER_ID#": {
                    "events": 1,
                    "planning": 1,
                    "coverages": 3,
                    "assignments": 2
                }
            },
            "subgroup": {
                "events": 1,
                "planning": 1,
                "coverages": 3,
                "assignments": 2
            }
        }]}
        """
        When we get "/planning_usage_report?params={"min": 0, "repos": {"events": 1}}"
        Then we get list with 1 items
        """
        {"_items": [{
            "group": {
                "#CONTEXT_USER_ID#": {
                    "events": 1,
                    "planning": 0,
                    "coverages": 1,
                    "assignments": 0
                }
            },
            "subgroup": {
                "events": 1,
                "planning": 0,
                "coverages": 1,
                "assignments": 0
            }
        }]}
        """
        When we get "/planning_usage_report?params={"min": 0, "repos": {"events": 1, "assignments": 1}}"
        Then we get list with 1 items
        """
        {"_items": [{
            "group": {
                "#CONTEXT_USER_ID#": {
                    "events": 1,
                    "planning": 0,
                    "coverages": 1,
                    "assignments": 2
                }
            },
            "subgroup": {
                "events": 1,
                "planning": 0,
                "coverages": 1,
                "assignments": 2
            }
        }]}
        """
        When we get "/planning_usage_report?params={"min": 0, "repos": {"planning": 1}}"
        Then we get list with 1 items
        """
        {"_items": [{
            "group": {
                "#CONTEXT_USER_ID#": {
                    "events": 0,
                    "planning": 1,
                    "coverages": 2,
                    "assignments": 0
                }
            },
            "subgroup": {
                "events": 0,
                "planning": 1,
                "coverages": 2,
                "assignments": 0
            }
        }]}
        """
