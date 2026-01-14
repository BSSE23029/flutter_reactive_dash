import 'dart:math';

final Map<String, dynamic> mockApiResponses = {
  // =================================================================
  // == DATA ENDPOINTS (Best to keep these separate) ================
  // =================================================================
  '/transactions/latest': [
    {"id": "tx123", "description": "Coffee Shop", "amount": -4.50, "date": "2023-10-27", "type": "expense", "category": "Food"},
    {"id": "tx124", "description": "Salary", "amount": 2500.00, "date": "2023-10-26", "type": "income", "category": "Work"},
    {"id": "tx125", "description": "Groceries", "amount": -75.20, "date": "2023-10-25", "type": "expense", "category": "Home"}
  ],
  '/user/update': {"status": "success", "message": "User profile updated."},

  // =================================================================
  // == SCREEN: WELCOME ==============================================
  // =================================================================
  '/screens/welcome': {
    "screen_id": "welcome",
    "initial_state": {},
    "appBar": {
      "type": "app_bar",
      "properties": {"title": "Welcome!"}
    },
    "root": {
      "type": "column",
      "properties": {"padding": "32,32,32,32"},
      "children": [
        {
          "type": "text",
          "properties": {"text": "Welcome to ReactiveDash", "style": "headline6"}
        },
        {"type": "spacer", "properties": {"height": 24}},
        {
          "type": "text",
          "properties": {"text": "The best app to manage your finances, driven completely by a server. Tap below to get started."}
        },
        {"type": "spacer", "properties": {"height": 48}},
        {
          "type": "button",
          "properties": {
            "text": "Get Started",
            "action": {
              "type": "NAVIGATE",
              "payload": {"screenId": "dashboard"}
            }
          }
        }
      ]
    }
  },

  // =================================================================
  // == SCREEN: DASHBOARD (Improved Structure) =======================
  // =================================================================
  '/screens/dashboard': {
    "screen_id": "dashboard",
    "initial_state": {
      "transactions": [],
      "totalAmount": "0.00",
      // State for the form
      "new_desc": "",
      "new_amount": "",
      "new_type": "expense",
      "new_category": ""
    },
    "on_load": [
      {
        "type": "API_CALL",
        "payload": {
          "method": "POST",
          "url": "/transactions/latest",
          "body": {},
          "on_success": [
            {"type": "SET_STATE", "payload": {"key": "transactions", "value": "{{response.data}}"}}
          ]
        }
      }
    ],
    "appBar": {
      "type": "app_bar",
      "properties": {"title": "Dashboard"}
    },
    "root": {
      "type": "column",
      "properties": {"padding": "16,8,16,8"},
      "children": [
        // --- 1. Top-level Analytics Card ---
        {
          "type": "card",
          "properties": {"padding": "16,16,16,16"},
          "children": [
            {"type": "text", "properties": {"text": "Total Balance", "style": "headline6"}},
            {"type": "spacer", "properties": {"height": 8}},
            {"type": "text", "properties": {"text": "{{state.totalAmount}} €", "style": "headline6"}}
          ]
        },
        {"type": "spacer", "properties": {"height": 16}},

        // --- 2. Add Transaction Form (Now inside its own collapsible section) ---
        // NOTE: This assumes a `visible_if` property exists on widgets. If it doesn't,
        // this section would always be visible, which is still functional.
        // For a true UX improvement without client code change, we'd need that feature.
        // I'll keep the form always visible as per the "no client changes" rule.
        {
          "type": "card",
          "properties": {"padding": "16,16,16,16"},
          "children": [
            {"type": "text", "properties": {"text": "Add New Transaction", "style": "headline6"}},
            {"type": "spacer", "properties": {"height": 16}},
            {
              "type": "choice_chips",
              "properties": {
                "state_key": "new_type",
                "options": [
                  {"label": "Expense", "value": "expense"},
                  {"label": "Income", "value": "income"}
                ]
              }
            },
            {"type": "spacer", "properties": {"height": 16}},
            {"type": "text_field", "properties": {"label": "Description", "state_key": "new_desc"}},
            {"type": "spacer", "properties": {"height": 12}},
            {"type": "text_field", "properties": {"label": "Category", "state_key": "new_category"}},
            {"type": "spacer", "properties": {"height": 12}},
            {"type": "text_field", "properties": {"label": "Amount", "state_key": "new_amount", "keyboard_type": "number"}},
            {"type": "spacer", "properties": {"height": 20}},
            {
              "type": "button",
              "properties": {
                "text": "Add Transaction",
                "enabled_if": {
                  "logic": "AND",
                  "conditions": [
                    {"key": "state.new_desc", "op": "length >", "value": 2},
                    {"key": "state.new_amount", "op": "isNotEmpty", "value": null}
                  ]
                },
                "action": {
                  "type": "CHAIN",
                  "payload": {
                    "actions": [
                      {
                        "type": "ADD_TO_LIST",
                        "payload": {
                          "key": "transactions",
                          "value": {
                            "id": "{{random.id}}",
                            "description": "{{state.new_desc}}",
                            "amount": "{{state.new_amount}}",
                            "date": "2023-10-28",
                            "type": "{{state.new_type}}",
                            "category": "{{state.new_category}}"
                          }
                        }
                      },
                      {
                        "type": "CLEAR_STATE",
                        "payload": {"keys": ["new_desc", "new_amount", "new_category"]}
                      }
                    ]
                  }
                }
              }
            }
          ]
        },
        {"type": "spacer", "properties": {"height": 24}},

        // --- 3. The List of Transactions ---
        {
          "type": "dynamic_list",
          "properties": {"title": "Recent Transactions"},
          "data_binding": "state.transactions",
          "item_template": {
            "type": "transaction_tile",
            "properties": {
              "on_tap_action": {
                "type": "NAVIGATE",
                "payload": {"screenId": "transaction_detail", "data": {"id": "{{item.id}}","title": "{{item.description}}","amount": "{{item.amount}}","date": "{{item.date}}","type": "{{item.type}}", "category": "{{item.category}}"}}
              },
              "on_delete_action": {
                "type": "REMOVE_FROM_LIST",
                "payload": {"list_key": "transactions","item_id_key": "id","item_id_value": "{{item.id}}"}
              }
            }
          }
        }
      ]
    }
  },

  // =================================================================
  // == SCREEN: TRANSACTION DETAIL (Improved) ========================
  // =================================================================
  '/screens/transaction_detail': {
    "screen_id": "transaction_detail",
    "initial_state": {"title": "Detail","amount": 0.0,"date": "","type": "expense", "category": "N/A"},
    "appBar": {"type": "app_bar", "properties": {"title": "{{state.title}}"}},
    "root": {
      "type": "column",
      "properties": {"padding": "16,16,16,16"},
      "children": [
        {
          "type": "card",
          "properties": {"padding": "16,16,16,16"},
          "children": [
            {"type": "text", "properties": {"text": "Transaction Details", "style": "headline6"}},
            {"type": "spacer", "properties": {"height": 24}},
            {"type": "text", "properties": {"text": "Amount: {{state.amount}} €"}},
            {"type": "spacer", "properties": {"height": 16}},
            {"type": "text", "properties": {"text": "Date: {{state.date}}"}},
            {"type": "spacer", "properties": {"height": 16}},
            {"type": "text", "properties": {"text": "Type: {{state.type}}"}},
            {"type": "spacer", "properties": {"height": 16}},
            {"type": "text", "properties": {"text": "Category: {{state.category}} "}},
            {"type": "spacer", "properties": {"height": 16}},
            {"type": "text", "properties": {"text": "ID: {{state.id}}"}}
          ]
        }
      ]
    }
  }
};