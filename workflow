{
  "name": "stock management system",
  "nodes": [
    {
      "parameters": {
        "updates": [
          "message"
        ],
        "additionalFields": {}
      },
      "type": "n8n-nodes-base.telegramTrigger",
      "typeVersion": 1.5,
      "position": [
        -400,
        -384
      ],
      "id": "82178c94-cbaa-4755-8f24-04cc741d9feb",
      "name": "OnMessage",
      "webhookId": "6b7f08bf-e278-4ef1-9043-7442c6e2f2b0",
      "credentials": {
        "telegramApi": {
          "id": "FkH0xaf8xE450jhS",
          "name": "Stock_bot"
        }
      }
    },
    {
      "parameters": {
        "conditions": {
          "options": {
            "caseSensitive": true,
            "leftValue": "",
            "typeValidation": "strict",
            "version": 4
          },
          "conditions": [
            {
              "id": "aa1c9031-a6de-449f-9b50-0eae53fcda1f",
              "leftValue": "={{ $json.message.text.split(\" \").length }}",
              "rightValue": 2,
              "operator": {
                "type": "number",
                "operation": "equals"
              }
            }
          ],
          "combinator": "and"
        },
        "options": {}
      },
      "type": "n8n-nodes-base.if",
      "typeVersion": 2.4,
      "position": [
        48,
        -192
      ],
      "id": "9210579d-0276-4225-a0b6-f51877f36354",
      "name": "ValidateValue"
    },
    {
      "parameters": {
        "chatId": "={{ $('OnMessage').item.json.message.chat.id }}",
        "text": "صيغة خاطئة برجاء إدخال اسم الصنف(بدون مسافات) متبوعاً بمسافة ثم الكمية\nمثال : ايربودز 50\nولو اسم المنتج اكتر من كلمة ضيف بدل المسافة \nمثال : سكرينة زجاج 99",
        "additionalFields": {
          "appendAttribution": false
        }
      },
      "type": "n8n-nodes-base.telegram",
      "typeVersion": 1.2,
      "position": [
        272,
        0
      ],
      "id": "f0fddd69-d82b-48e8-b155-b7762c78a892",
      "name": "Error_Message",
      "webhookId": "97aee281-8592-40fe-bab7-3aeeeb1f88c1",
      "credentials": {
        "telegramApi": {
          "id": "FkH0xaf8xE450jhS",
          "name": "Stock_bot"
        }
      }
    },
    {
      "parameters": {
        "language": "pythonNative",
        "pythonCode": "for item in _items:\n  text = item[\"json\"][\"message\"][\"text\"]\n  split_text = text.split()\n  name = split_text[0]\n  quantity = int(split_text[1])\n  item[\"json\"][\"item_name\"] = name \n  item[\"json\"][\"quantity\"] = quantity\nreturn _items\n"
      },
      "type": "n8n-nodes-base.code",
      "typeVersion": 2,
      "position": [
        272,
        -192
      ],
      "id": "045633d7-09cc-4887-a1d5-3fefdc1a0ad3",
      "name": "TransformData",
      "alwaysOutputData": false,
      "retryOnFail": false
    },
    {
      "parameters": {
        "chatId": "={{ $('OnMessage').item.json.message.chat.id }}",
        "text": "=تم تسجيل المخزون بنجاح ✅ :\n {{ $json.item }}: اسم الصنف \nالمخزون الان :{{ $json.quantity }}   ",
        "additionalFields": {
          "appendAttribution": false
        }
      },
      "type": "n8n-nodes-base.telegram",
      "typeVersion": 1.2,
      "position": [
        944,
        -192
      ],
      "id": "84e33041-31ef-4605-ae4c-f4b07a710798",
      "name": "ConfirmValue",
      "webhookId": "da8430e3-ba0a-473f-829a-00a403f27628",
      "credentials": {
        "telegramApi": {
          "id": "FkH0xaf8xE450jhS",
          "name": "Stock_bot"
        }
      }
    },
    {
      "parameters": {
        "authentication": "serviceAccount",
        "documentId": {
          "__rl": true,
          "value": "1w-VeUYjvyPQ-a91a8pseez9mbBHlEkSuf4sZLOmO2qk",
          "mode": "list",
          "cachedResultName": "Mobile-Accessories-Stock",
          "cachedResultUrl": "https://docs.google.com/spreadsheets/d/1w-VeUYjvyPQ-a91a8pseez9mbBHlEkSuf4sZLOmO2qk/edit?usp=drivesdk"
        },
        "sheetName": {
          "__rl": true,
          "value": "gid=0",
          "mode": "list",
          "cachedResultName": "Sheet1",
          "cachedResultUrl": "https://docs.google.com/spreadsheets/d/1w-VeUYjvyPQ-a91a8pseez9mbBHlEkSuf4sZLOmO2qk/edit#gid=0"
        },
        "filtersUI": {
          "values": [
            {
              "lookupColumn": "item",
              "lookupValue": "={{ $json.item_name }}"
            }
          ]
        },
        "options": {}
      },
      "type": "n8n-nodes-base.googleSheets",
      "typeVersion": 4.7,
      "position": [
        496,
        -192
      ],
      "id": "b4ef6bba-1f3a-406f-a400-82927046bbe0",
      "name": "GetStock",
      "alwaysOutputData": true,
      "credentials": {
        "googleApi": {
          "id": "BE5cfGUfnAXzi3uz",
          "name": "Google Service Account account"
        }
      }
    },
    {
      "parameters": {
        "chatId": "={{ $json.message.chat.id }}",
        "text": "جاري تسجيل المخزون .....",
        "additionalFields": {
          "appendAttribution": false
        }
      },
      "type": "n8n-nodes-base.telegram",
      "typeVersion": 1.2,
      "position": [
        272,
        -384
      ],
      "id": "46d77d94-e937-4e6c-87e6-73736e146150",
      "name": "FeedBackMessage",
      "webhookId": "ec2975fc-6365-4237-8276-551165d4e6c9",
      "credentials": {
        "telegramApi": {
          "id": "FkH0xaf8xE450jhS",
          "name": "Stock_bot"
        }
      }
    },
    {
      "parameters": {
        "authentication": "serviceAccount",
        "documentId": {
          "__rl": true,
          "value": "1w-VeUYjvyPQ-a91a8pseez9mbBHlEkSuf4sZLOmO2qk",
          "mode": "list",
          "cachedResultName": "Mobile-Accessories-Stock",
          "cachedResultUrl": "https://docs.google.com/spreadsheets/d/1w-VeUYjvyPQ-a91a8pseez9mbBHlEkSuf4sZLOmO2qk/edit?usp=drivesdk"
        },
        "sheetName": {
          "__rl": true,
          "value": "gid=0",
          "mode": "list",
          "cachedResultName": "Sheet1",
          "cachedResultUrl": "https://docs.google.com/spreadsheets/d/1w-VeUYjvyPQ-a91a8pseez9mbBHlEkSuf4sZLOmO2qk/edit#gid=0"
        },
        "options": {}
      },
      "type": "n8n-nodes-base.googleSheets",
      "typeVersion": 4.7,
      "position": [
        48,
        -576
      ],
      "id": "7a38e91a-b6e3-47b7-b87e-88faf0ef1d5e",
      "name": "Get row(s) in sheet",
      "credentials": {
        "googleApi": {
          "id": "BE5cfGUfnAXzi3uz",
          "name": "Google Service Account account"
        }
      }
    },
    {
      "parameters": {
        "conditions": {
          "options": {
            "caseSensitive": true,
            "leftValue": "",
            "typeValidation": "strict",
            "version": 4
          },
          "conditions": [
            {
              "id": "2becb175-d0ff-428e-b7fe-1c889fd94bd1",
              "leftValue": "={{ $json.message.text }}",
              "rightValue": "stock",
              "operator": {
                "type": "string",
                "operation": "equals",
                "name": "filter.operator.equals"
              }
            }
          ],
          "combinator": "and"
        },
        "options": {}
      },
      "type": "n8n-nodes-base.if",
      "typeVersion": 2.4,
      "position": [
        -176,
        -384
      ],
      "id": "e2fead3c-311d-4000-993f-79a2ebb7ed18",
      "name": "Show/AddStock"
    },
    {
      "parameters": {
        "operation": "sendDocument",
        "chatId": "={{ $('OnMessage').item.json.message.chat.id }}",
        "binaryData": true,
        "additionalFields": {
          "caption": "الاستوك متحدث لأخر وقت "
        }
      },
      "type": "n8n-nodes-base.telegram",
      "typeVersion": 1.2,
      "position": [
        496,
        -576
      ],
      "id": "f402cd57-7450-485f-bcf6-c55fd17ff42b",
      "name": "SendStock",
      "webhookId": "ffcdd073-7501-4f4c-8311-4c9a056d56bd",
      "executeOnce": false,
      "credentials": {
        "telegramApi": {
          "id": "FkH0xaf8xE450jhS",
          "name": "Stock_bot"
        }
      }
    },
    {
      "parameters": {
        "operation": "xlsx",
        "options": {
          "fileName": "=Stock_{{$now.format('yyyy-MM-dd')}}.xlsx"
        }
      },
      "type": "n8n-nodes-base.convertToFile",
      "typeVersion": 1.2,
      "position": [
        272,
        -576
      ],
      "id": "1a7198ce-3239-4e4a-95b2-71245165ceb3",
      "name": "Convert to File1"
    },
    {
      "parameters": {
        "authentication": "serviceAccount",
        "operation": "appendOrUpdate",
        "documentId": {
          "__rl": true,
          "value": "1w-VeUYjvyPQ-a91a8pseez9mbBHlEkSuf4sZLOmO2qk",
          "mode": "list",
          "cachedResultName": "Mobile-Accessories-Stock",
          "cachedResultUrl": "https://docs.google.com/spreadsheets/d/1w-VeUYjvyPQ-a91a8pseez9mbBHlEkSuf4sZLOmO2qk/edit?usp=drivesdk"
        },
        "sheetName": {
          "__rl": true,
          "value": "gid=0",
          "mode": "list",
          "cachedResultName": "Sheet1",
          "cachedResultUrl": "https://docs.google.com/spreadsheets/d/1w-VeUYjvyPQ-a91a8pseez9mbBHlEkSuf4sZLOmO2qk/edit#gid=0"
        },
        "columns": {
          "mappingMode": "defineBelow",
          "value": {
            "item": "={{ $('TransformData').item.json.item_name }}",
            "quantity": "={{ $('TransformData').item.json.quantity + Number($json.quantity || 0)}}",
            "Code": "=x000{{Math.ceil(Math.random() * 143) }}"
          },
          "matchingColumns": [
            "item"
          ],
          "schema": [
            {
              "id": "Code",
              "displayName": "Code",
              "required": false,
              "defaultMatch": false,
              "display": true,
              "type": "string",
              "canBeUsedToMatch": true
            },
            {
              "id": "item",
              "displayName": "item",
              "required": false,
              "defaultMatch": false,
              "display": true,
              "type": "string",
              "canBeUsedToMatch": true,
              "removed": false
            },
            {
              "id": "quantity",
              "displayName": "quantity",
              "required": false,
              "defaultMatch": false,
              "display": true,
              "type": "string",
              "canBeUsedToMatch": true
            }
          ],
          "attemptToConvertTypes": false,
          "convertFieldsToString": false
        },
        "options": {}
      },
      "type": "n8n-nodes-base.googleSheets",
      "typeVersion": 4.7,
      "position": [
        720,
        -192
      ],
      "id": "8d801086-3f49-4524-910e-f9ef684868db",
      "name": "AddToStock",
      "credentials": {
        "googleApi": {
          "id": "BE5cfGUfnAXzi3uz",
          "name": "Google Service Account account"
        }
      }
    },
    {
      "parameters": {
        "defineForm": "json",
        "jsonOutput": "={{ JSON.stringify([\n  {\n    \"fieldLabel\": \"الاسم :\",\n    \"fieldType\": \"text\",\n    \"requiredField\": true,\n  \n  },\n  {\n    \"fieldLabel\": \"المنتج :\",\n    \"fieldType\": \"dropdown\",\n    \"requiredField\": true,\n    \"fieldOptions\": {\n      \"values\": $('GetProducts').all().map(i => ({ option: i.json.item }))\n    }\n  },\n {\n    \"fieldLabel\": \"الكمية :\",\n    \"fieldType\": \"number\",\n    \"requiredField\": true,\n  \n  },\n {\n    \"fieldLabel\": \"رقم التواصل :\",\n    \"fieldType\": \"number\",\n    \"requiredField\": true,\n  \n  },\n\n]) }}",
        "options": {}
      },
      "type": "n8n-nodes-base.form",
      "typeVersion": 2.6,
      "position": [
        48,
        416
      ],
      "id": "7026f04c-a852-48d7-b628-312ee6302c02",
      "name": "Form",
      "webhookId": "1f5a57bc-9850-49ef-a95d-27a6e161ab4d"
    },
    {
      "parameters": {
        "authentication": "serviceAccount",
        "documentId": {
          "__rl": true,
          "value": "1w-VeUYjvyPQ-a91a8pseez9mbBHlEkSuf4sZLOmO2qk",
          "mode": "list",
          "cachedResultName": "Mobile-Accessories-Stock",
          "cachedResultUrl": "https://docs.google.com/spreadsheets/d/1w-VeUYjvyPQ-a91a8pseez9mbBHlEkSuf4sZLOmO2qk/edit?usp=drivesdk"
        },
        "sheetName": {
          "__rl": true,
          "value": "gid=0",
          "mode": "list",
          "cachedResultName": "Sheet1",
          "cachedResultUrl": "https://docs.google.com/spreadsheets/d/1w-VeUYjvyPQ-a91a8pseez9mbBHlEkSuf4sZLOmO2qk/edit#gid=0"
        },
        "filtersUI": {
          "values": []
        },
        "options": {}
      },
      "type": "n8n-nodes-base.googleSheets",
      "typeVersion": 4.7,
      "position": [
        -176,
        416
      ],
      "id": "1ff65cf3-772f-45f9-a5e1-b0cedd6b3e5a",
      "name": "GetProducts",
      "credentials": {
        "googleApi": {
          "id": "BE5cfGUfnAXzi3uz",
          "name": "Google Service Account account"
        }
      }
    },
    {
      "parameters": {
        "formTitle": "أوردرات إكسسوارات موبايل ",
        "formFields": {
          "values": [
            {
              "fieldLabel": "نوع الطلب : ",
              "fieldType": "dropdown",
              "fieldOptions": {
                "values": [
                  {
                    "option": "جملة"
                  },
                  {
                    "option": "قطاعي"
                  }
                ]
              },
              "requiredField": true
            }
          ]
        },
        "options": {
          "appendAttribution": false,
          "buttonLabel": "سجل الأوردر ",
          "useWorkflowTimezone": true
        }
      },
      "type": "n8n-nodes-base.formTrigger",
      "typeVersion": 2.7,
      "position": [
        -400,
        416
      ],
      "id": "7020bde2-67ee-4fbe-ab2f-c468c49546ff",
      "name": "OnOrder",
      "webhookId": "c0f1bb2d-9130-4953-ba1a-cb8545b5342d"
    },
    {
      "parameters": {
        "operation": "completion",
        "completionTitle": "تم استلام الطلب ✅",
        "completionMessage": "=تم تسجيل طلب حضرتك بنجاح و جاري العمل عليه فوراً \nتفاصيل اوردر حضرتك \nالصنف :   {{ $json['المنتج :'] }}\nالكمية : {{ $json['الكمية :'] }}",
        "options": {
          "appendAttribution": false
        }
      },
      "type": "n8n-nodes-base.form",
      "typeVersion": 2.6,
      "position": [
        272,
        416
      ],
      "id": "e987cc03-4776-4680-ac9f-765de7db989d",
      "name": "OnFinish",
      "webhookId": "5f8f8f43-f492-49ae-8bb0-2e0cb547ea5a"
    },
    {
      "parameters": {
        "operation": "sendAndWait",
        "chatId": "6434214876",
        "message": "=أوردر جديد \nتفاصيل الأوردر : \n{{ $json['المنتج :'] }} : اسم المنتج \n{{ $json['الكمية :'] }} : الكمية \nبرجاء تأكيد الأوردر مع العميل من خلال الرقم : \n{{ $('Form').item.json['رقم التواصل :'] }}",
        "approvalOptions": {
          "values": {
            "approvalType": "double",
            "approveLabel": "✅ تم التأكيد",
            "disapproveLabel": "❌ تم الإلغاء"
          }
        },
        "chatApproval": true,
        "approverIds": "6434214876",
        "options": {
          "appendAttribution": false
        }
      },
      "type": "n8n-nodes-base.telegram",
      "typeVersion": 1.2,
      "position": [
        496,
        416
      ],
      "id": "453d43d5-cb16-4a79-b98d-b15d23ccd716",
      "name": "OrderConfirmation",
      "webhookId": "5d524f2f-0492-4718-9843-f1c6a7494aba",
      "credentials": {
        "telegramApi": {
          "id": "IxN2rzSXtEy8DLRb",
          "name": "orders_bot"
        }
      }
    },
    {
      "parameters": {
        "conditions": {
          "options": {
            "caseSensitive": true,
            "leftValue": "",
            "typeValidation": "strict",
            "version": 4
          },
          "conditions": [
            {
              "id": "67838858-5699-409a-8e4f-1a57d837dca0",
              "leftValue": "={{ $('GetProducts').item.json.quantity - $('OnFinish').item.json['الكمية :']}}",
              "rightValue": 1,
              "operator": {
                "type": "number",
                "operation": "gte"
              }
            }
          ],
          "combinator": "and"
        },
        "options": {}
      },
      "type": "n8n-nodes-base.if",
      "typeVersion": 2.4,
      "position": [
        720,
        416
      ],
      "id": "afcc7fa6-6d70-4dfe-929c-aacc2e684c05",
      "name": "ValidateStock"
    },
    {
      "parameters": {
        "chatId": "=6434214876",
        "text": "المخزون الحالي لا يسمح برجاء التواصل مع إدارة المخازن\nبإسم الصنف و العجز ",
        "additionalFields": {
          "appendAttribution": false
        }
      },
      "type": "n8n-nodes-base.telegram",
      "typeVersion": 1.2,
      "position": [
        944,
        512
      ],
      "id": "5f59349c-a097-489f-9988-594b46a6a7c0",
      "name": "StockIsnotEnough",
      "webhookId": "bf8292ff-bd34-46ef-83b3-4e93d63b1b33",
      "credentials": {
        "telegramApi": {
          "id": "IxN2rzSXtEy8DLRb",
          "name": "orders_bot"
        }
      }
    },
    {
      "parameters": {
        "authentication": "serviceAccount",
        "documentId": {
          "__rl": true,
          "value": "1w-VeUYjvyPQ-a91a8pseez9mbBHlEkSuf4sZLOmO2qk",
          "mode": "list",
          "cachedResultName": "Mobile-Accessories-Stock",
          "cachedResultUrl": "https://docs.google.com/spreadsheets/d/1w-VeUYjvyPQ-a91a8pseez9mbBHlEkSuf4sZLOmO2qk/edit?usp=drivesdk"
        },
        "sheetName": {
          "__rl": true,
          "value": "gid=0",
          "mode": "list",
          "cachedResultName": "Sheet1",
          "cachedResultUrl": "https://docs.google.com/spreadsheets/d/1w-VeUYjvyPQ-a91a8pseez9mbBHlEkSuf4sZLOmO2qk/edit#gid=0"
        },
        "filtersUI": {
          "values": [
            {
              "lookupColumn": "item",
              "lookupValue": "={{ $('OnFinish').first().json['المنتج :'] }}"
            }
          ]
        },
        "options": {}
      },
      "type": "n8n-nodes-base.googleSheets",
      "typeVersion": 4.7,
      "position": [
        1168,
        224
      ],
      "id": "d2a02b18-f55d-450a-b191-d7727daae4c2",
      "name": "GetLatestStock",
      "credentials": {
        "googleApi": {
          "id": "BE5cfGUfnAXzi3uz",
          "name": "Google Service Account account"
        }
      }
    },
    {
      "parameters": {
        "authentication": "serviceAccount",
        "operation": "update",
        "documentId": {
          "__rl": true,
          "value": "1w-VeUYjvyPQ-a91a8pseez9mbBHlEkSuf4sZLOmO2qk",
          "mode": "list",
          "cachedResultName": "Mobile-Accessories-Stock",
          "cachedResultUrl": "https://docs.google.com/spreadsheets/d/1w-VeUYjvyPQ-a91a8pseez9mbBHlEkSuf4sZLOmO2qk/edit?usp=drivesdk"
        },
        "sheetName": {
          "__rl": true,
          "value": "gid=0",
          "mode": "list",
          "cachedResultName": "Sheet1",
          "cachedResultUrl": "https://docs.google.com/spreadsheets/d/1w-VeUYjvyPQ-a91a8pseez9mbBHlEkSuf4sZLOmO2qk/edit#gid=0"
        },
        "columns": {
          "mappingMode": "defineBelow",
          "value": {
            "item": "={{ $('OnFinish').item.json['المنتج :'] }}",
            "quantity": "={{ $json.quantity  - $('OnFinish').item.json['الكمية :']}}"
          },
          "matchingColumns": [
            "item"
          ],
          "schema": [
            {
              "id": "Code",
              "displayName": "Code",
              "required": false,
              "defaultMatch": false,
              "display": true,
              "type": "string",
              "canBeUsedToMatch": true,
              "removed": true
            },
            {
              "id": "item",
              "displayName": "item",
              "required": false,
              "defaultMatch": false,
              "display": true,
              "type": "string",
              "canBeUsedToMatch": true,
              "removed": false
            },
            {
              "id": "quantity",
              "displayName": "quantity",
              "required": false,
              "defaultMatch": false,
              "display": true,
              "type": "string",
              "canBeUsedToMatch": true
            },
            {
              "id": "row_number",
              "displayName": "row_number",
              "required": false,
              "defaultMatch": false,
              "display": true,
              "type": "number",
              "canBeUsedToMatch": true,
              "readOnly": true,
              "removed": true
            }
          ],
          "attemptToConvertTypes": false,
          "convertFieldsToString": false
        },
        "options": {}
      },
      "type": "n8n-nodes-base.googleSheets",
      "typeVersion": 4.7,
      "position": [
        1392,
        224
      ],
      "id": "4f81ec1d-ae22-4adb-a0d7-c2dd4d0faa91",
      "name": "UpdateStock",
      "credentials": {
        "googleApi": {
          "id": "BE5cfGUfnAXzi3uz",
          "name": "Google Service Account account"
        }
      }
    },
    {
      "parameters": {
        "chatId": "6434214876",
        "text": "=تم تحديث المخزون بسبب أوردر \nاسم المنتج :  {{ $json.item }}\nالكمية الأن : {{ $json.quantity }}",
        "additionalFields": {
          "appendAttribution": false
        }
      },
      "type": "n8n-nodes-base.telegram",
      "typeVersion": 1.2,
      "position": [
        1616,
        224
      ],
      "id": "582ee717-18f9-4a97-af2e-7d81b8ae8e7f",
      "name": "ConfirmNewStock",
      "webhookId": "d4673840-6ee6-40ce-b6eb-60e7606130f0",
      "credentials": {
        "telegramApi": {
          "id": "FkH0xaf8xE450jhS",
          "name": "Stock_bot"
        }
      }
    },
    {
      "parameters": {
        "authentication": "serviceAccount",
        "operation": "append",
        "documentId": {
          "__rl": true,
          "value": "1w-VeUYjvyPQ-a91a8pseez9mbBHlEkSuf4sZLOmO2qk",
          "mode": "list",
          "cachedResultName": "Mobile-Accessories-Stock",
          "cachedResultUrl": "https://docs.google.com/spreadsheets/d/1w-VeUYjvyPQ-a91a8pseez9mbBHlEkSuf4sZLOmO2qk/edit?usp=drivesdk"
        },
        "sheetName": {
          "__rl": true,
          "value": 1182725122,
          "mode": "list",
          "cachedResultName": "Orders",
          "cachedResultUrl": "https://docs.google.com/spreadsheets/d/1w-VeUYjvyPQ-a91a8pseez9mbBHlEkSuf4sZLOmO2qk/edit#gid=1182725122"
        },
        "columns": {
          "mappingMode": "defineBelow",
          "value": {
            "اسم المنتج": "={{ $('Form').item.json['المنتج :'] }}",
            "الكمية": "={{ $('Form').item.json['الكمية :'] }}",
            "التاريخ": "={{ DateTime.fromISO($('Form').item.json.submittedAt).setZone('Africa/Cairo').toFormat('yyyy-MM-dd HH:mm') }}",
            "الحالة": "cancelled",
            "رقم الموبايل": "={{ $('Form').item.json['رقم التواصل :'] }}",
            "رقم الاوردر ": "={{ $json.orders + 1}}"
          },
          "matchingColumns": [],
          "schema": [
            {
              "id": "رقم الاوردر ",
              "displayName": "رقم الاوردر ",
              "required": false,
              "defaultMatch": false,
              "display": true,
              "type": "string",
              "canBeUsedToMatch": true,
              "removed": false
            },
            {
              "id": "اسم المنتج",
              "displayName": "اسم المنتج",
              "required": false,
              "defaultMatch": false,
              "display": true,
              "type": "string",
              "canBeUsedToMatch": true,
              "removed": false
            },
            {
              "id": "الكمية",
              "displayName": "الكمية",
              "required": false,
              "defaultMatch": false,
              "display": true,
              "type": "string",
              "canBeUsedToMatch": true,
              "removed": false
            },
            {
              "id": "التاريخ",
              "displayName": "التاريخ",
              "required": false,
              "defaultMatch": false,
              "display": true,
              "type": "string",
              "canBeUsedToMatch": true,
              "removed": false
            },
            {
              "id": "رقم الموبايل",
              "displayName": "رقم الموبايل",
              "required": false,
              "defaultMatch": false,
              "display": true,
              "type": "string",
              "canBeUsedToMatch": true,
              "removed": false
            },
            {
              "id": "الحالة",
              "displayName": "الحالة",
              "required": false,
              "defaultMatch": false,
              "display": true,
              "type": "string",
              "canBeUsedToMatch": true,
              "removed": false
            }
          ],
          "attemptToConvertTypes": false,
          "convertFieldsToString": false
        },
        "options": {}
      },
      "type": "n8n-nodes-base.googleSheets",
      "typeVersion": 4.7,
      "position": [
        1616,
        416
      ],
      "id": "967fa832-f5f0-434c-94d7-d098197ba743",
      "name": "SetCancelledOrders",
      "credentials": {
        "googleApi": {
          "id": "BE5cfGUfnAXzi3uz",
          "name": "Google Service Account account"
        }
      }
    },
    {
      "parameters": {
        "conditions": {
          "options": {
            "caseSensitive": true,
            "leftValue": "",
            "typeValidation": "strict",
            "version": 4
          },
          "conditions": [
            {
              "id": "db2c681f-20ee-4775-bb38-e6fc6dee3bc7",
              "leftValue": "={{ $json.data.approved }}",
              "rightValue": true,
              "operator": {
                "type": "boolean",
                "operation": "equals"
              }
            }
          ],
          "combinator": "and"
        },
        "options": {}
      },
      "type": "n8n-nodes-base.if",
      "typeVersion": 2.4,
      "position": [
        944,
        320
      ],
      "id": "410f6c3b-587d-4b41-bebf-28acd084d916",
      "name": "StockApproved"
    },
    {
      "parameters": {
        "authentication": "serviceAccount",
        "operation": "append",
        "documentId": {
          "__rl": true,
          "value": "1w-VeUYjvyPQ-a91a8pseez9mbBHlEkSuf4sZLOmO2qk",
          "mode": "list",
          "cachedResultName": "Mobile-Accessories-Stock",
          "cachedResultUrl": "https://docs.google.com/spreadsheets/d/1w-VeUYjvyPQ-a91a8pseez9mbBHlEkSuf4sZLOmO2qk/edit?usp=drivesdk"
        },
        "sheetName": {
          "__rl": true,
          "value": 1182725122,
          "mode": "list",
          "cachedResultName": "Orders",
          "cachedResultUrl": "https://docs.google.com/spreadsheets/d/1w-VeUYjvyPQ-a91a8pseez9mbBHlEkSuf4sZLOmO2qk/edit#gid=1182725122"
        },
        "columns": {
          "mappingMode": "defineBelow",
          "value": {
            "اسم المنتج": "={{ $('Form').item.json['المنتج :'] }}",
            "الكمية": "={{ $('Form').item.json['الكمية :'] }}",
            "التاريخ": "={{ DateTime.fromISO($('Form').item.json.submittedAt).setZone('Africa/Cairo').toFormat('yyyy-MM-dd HH:mm') }}",
            "رقم الموبايل": "={{ $('Form').item.json['رقم التواصل :'] }}",
            "الحالة": "Completed",
            "رقم الاوردر ": "={{ $json.orders +1}}"
          },
          "matchingColumns": [],
          "schema": [
            {
              "id": "رقم الاوردر ",
              "displayName": "رقم الاوردر ",
              "required": false,
              "defaultMatch": false,
              "display": true,
              "type": "string",
              "canBeUsedToMatch": true
            },
            {
              "id": "اسم المنتج",
              "displayName": "اسم المنتج",
              "required": false,
              "defaultMatch": false,
              "display": true,
              "type": "string",
              "canBeUsedToMatch": true
            },
            {
              "id": "الكمية",
              "displayName": "الكمية",
              "required": false,
              "defaultMatch": false,
              "display": true,
              "type": "string",
              "canBeUsedToMatch": true
            },
            {
              "id": "التاريخ",
              "displayName": "التاريخ",
              "required": false,
              "defaultMatch": false,
              "display": true,
              "type": "string",
              "canBeUsedToMatch": true
            },
            {
              "id": "رقم الموبايل",
              "displayName": "رقم الموبايل",
              "required": false,
              "defaultMatch": false,
              "display": true,
              "type": "string",
              "canBeUsedToMatch": true
            },
            {
              "id": "الحالة",
              "displayName": "الحالة",
              "required": false,
              "defaultMatch": false,
              "display": true,
              "type": "string",
              "canBeUsedToMatch": true
            }
          ],
          "attemptToConvertTypes": false,
          "convertFieldsToString": false
        },
        "options": {}
      },
      "type": "n8n-nodes-base.googleSheets",
      "typeVersion": 4.7,
      "position": [
        2288,
        224
      ],
      "id": "234dc03a-d08d-4b1a-90c0-127a18a397be",
      "name": "Append row in sheet",
      "credentials": {
        "googleApi": {
          "id": "BE5cfGUfnAXzi3uz",
          "name": "Google Service Account account"
        }
      }
    },
    {
      "parameters": {
        "authentication": "serviceAccount",
        "documentId": {
          "__rl": true,
          "value": "1w-VeUYjvyPQ-a91a8pseez9mbBHlEkSuf4sZLOmO2qk",
          "mode": "list",
          "cachedResultName": "Mobile-Accessories-Stock",
          "cachedResultUrl": "https://docs.google.com/spreadsheets/d/1w-VeUYjvyPQ-a91a8pseez9mbBHlEkSuf4sZLOmO2qk/edit?usp=drivesdk"
        },
        "sheetName": {
          "__rl": true,
          "value": 1182725122,
          "mode": "list",
          "cachedResultName": "Orders",
          "cachedResultUrl": "https://docs.google.com/spreadsheets/d/1w-VeUYjvyPQ-a91a8pseez9mbBHlEkSuf4sZLOmO2qk/edit#gid=1182725122"
        },
        "options": {}
      },
      "type": "n8n-nodes-base.googleSheets",
      "typeVersion": 4.7,
      "position": [
        1840,
        224
      ],
      "id": "909822c7-3b58-4881-8ec4-3768ebedb494",
      "name": "GetOrders",
      "credentials": {
        "googleApi": {
          "id": "BE5cfGUfnAXzi3uz",
          "name": "Google Service Account account"
        }
      }
    },
    {
      "parameters": {
        "jsCode": "let orders = $input.all().length\n\nreturn {\n  orders\n}"
      },
      "type": "n8n-nodes-base.code",
      "typeVersion": 2,
      "position": [
        2064,
        224
      ],
      "id": "cebc8694-907a-462d-a9c8-3559e409989e",
      "name": "ExtractOrdersLength"
    },
    {
      "parameters": {
        "jsCode": "let orders = $input.all().length\n\nreturn {\n  orders\n}"
      },
      "type": "n8n-nodes-base.code",
      "typeVersion": 2,
      "position": [
        1392,
        416
      ],
      "id": "e9ed6ae2-55bf-4401-b3e2-d53f82d367a8",
      "name": "ExtractOrdersLength1"
    },
    {
      "parameters": {
        "authentication": "serviceAccount",
        "documentId": {
          "__rl": true,
          "value": "1w-VeUYjvyPQ-a91a8pseez9mbBHlEkSuf4sZLOmO2qk",
          "mode": "list",
          "cachedResultName": "Mobile-Accessories-Stock",
          "cachedResultUrl": "https://docs.google.com/spreadsheets/d/1w-VeUYjvyPQ-a91a8pseez9mbBHlEkSuf4sZLOmO2qk/edit?usp=drivesdk"
        },
        "sheetName": {
          "__rl": true,
          "value": 1182725122,
          "mode": "list",
          "cachedResultName": "Orders",
          "cachedResultUrl": "https://docs.google.com/spreadsheets/d/1w-VeUYjvyPQ-a91a8pseez9mbBHlEkSuf4sZLOmO2qk/edit#gid=1182725122"
        },
        "options": {}
      },
      "type": "n8n-nodes-base.googleSheets",
      "typeVersion": 4.7,
      "position": [
        1168,
        416
      ],
      "id": "74914b12-a36d-4ed0-88bb-2359897d5b20",
      "name": "GetOrders1",
      "credentials": {
        "googleApi": {
          "id": "BE5cfGUfnAXzi3uz",
          "name": "Google Service Account account"
        }
      }
    },
    {
      "parameters": {
        "content": "### Stock Management System & order system \n## Stock Management  Features : \n*  register stock via telegram bot \n* get confirmation when stock is registered successfully\n* Send the Stock sheet (updated to latest version) \n* in chat feedback messages about the current process \n## Orders Features : \n* Orders processed via form \n* Dynamically load the available products \n* Ensure the Current Stock is sufficient \n* Alert Message : the stock is not enough !\n* Save All Orders And showing their status whether its completed or cancelled \n* Ability to download the orders sheet based on Certain Command\n",
        "height": 608,
        "width": 528,
        "color": 5
      },
      "type": "n8n-nodes-base.stickyNote",
      "typeVersion": 1,
      "position": [
        -1216,
        -528
      ],
      "id": "e4bad11c-fbe0-479d-a6a2-8d7c93f0f5a2",
      "name": "Sticky Note"
    },
    {
      "parameters": {
        "updates": [
          "message"
        ],
        "additionalFields": {}
      },
      "type": "n8n-nodes-base.telegramTrigger",
      "typeVersion": 1.5,
      "position": [
        -400,
        832
      ],
      "id": "3551194c-9cac-46ce-937b-8624511c2e50",
      "name": "Telegram Trigger",
      "webhookId": "0cf1921f-7643-45f3-aa50-8d90dcf6ebc4",
      "credentials": {
        "telegramApi": {
          "id": "IxN2rzSXtEy8DLRb",
          "name": "orders_bot"
        }
      }
    },
    {
      "parameters": {
        "conditions": {
          "options": {
            "caseSensitive": true,
            "leftValue": "",
            "typeValidation": "strict",
            "version": 4
          },
          "conditions": [
            {
              "id": "cd65e5b6-0227-4223-a261-315094a9b04f",
              "leftValue": "={{ $json.message.text }}",
              "rightValue": "show orders",
              "operator": {
                "type": "string",
                "operation": "equals"
              }
            }
          ],
          "combinator": "and"
        },
        "options": {}
      },
      "type": "n8n-nodes-base.if",
      "typeVersion": 2.4,
      "position": [
        -176,
        832
      ],
      "id": "5f119044-50cd-438e-bcc5-2f5de73f17bf",
      "name": "If"
    },
    {
      "parameters": {
        "operation": "xlsx",
        "options": {
          "fileName": "=Orders_{{ $now.format('yyyy-MM-dd') }}.xlsx"
        }
      },
      "type": "n8n-nodes-base.convertToFile",
      "typeVersion": 1.2,
      "position": [
        272,
        736
      ],
      "id": "eafddc78-76a0-418f-a7bf-02b9008adf43",
      "name": "Convert to File"
    },
    {
      "parameters": {
        "authentication": "serviceAccount",
        "documentId": {
          "__rl": true,
          "value": "1w-VeUYjvyPQ-a91a8pseez9mbBHlEkSuf4sZLOmO2qk",
          "mode": "list",
          "cachedResultName": "Mobile-Accessories-Stock",
          "cachedResultUrl": "https://docs.google.com/spreadsheets/d/1w-VeUYjvyPQ-a91a8pseez9mbBHlEkSuf4sZLOmO2qk/edit?usp=drivesdk"
        },
        "sheetName": {
          "__rl": true,
          "value": 1182725122,
          "mode": "list",
          "cachedResultName": "Orders",
          "cachedResultUrl": "https://docs.google.com/spreadsheets/d/1w-VeUYjvyPQ-a91a8pseez9mbBHlEkSuf4sZLOmO2qk/edit#gid=1182725122"
        },
        "options": {}
      },
      "type": "n8n-nodes-base.googleSheets",
      "typeVersion": 4.7,
      "position": [
        48,
        736
      ],
      "id": "e9a1e20e-35fb-48ae-9fa9-f2e4f9ed1162",
      "name": "Get All Orders",
      "credentials": {
        "googleApi": {
          "id": "BE5cfGUfnAXzi3uz",
          "name": "Google Service Account account"
        }
      }
    },
    {
      "parameters": {
        "operation": "sendDocument",
        "chatId": "={{ $('Telegram Trigger').item.json.message.from.id }}",
        "binaryData": true,
        "additionalFields": {
          "caption": "أتفضل شيت الاوردرات متحدث لأخر وقت"
        }
      },
      "type": "n8n-nodes-base.telegram",
      "typeVersion": 1.2,
      "position": [
        496,
        736
      ],
      "id": "2e13041f-5760-4a55-a851-3666c106754a",
      "name": "SendFile",
      "webhookId": "2455fa3c-0b68-494c-b45a-9d003060d9ce",
      "credentials": {
        "telegramApi": {
          "id": "IxN2rzSXtEy8DLRb",
          "name": "orders_bot"
        }
      }
    },
    {
      "parameters": {
        "chatId": "={{ $json.message.from.id }}",
        "text": "أمر خاطئ أعد المحاولة",
        "additionalFields": {}
      },
      "type": "n8n-nodes-base.telegram",
      "typeVersion": 1.2,
      "position": [
        48,
        928
      ],
      "id": "d14caf27-c51d-4db9-98cb-118a4cf79d14",
      "name": "WrongCommand",
      "webhookId": "50f8119a-cdd8-45e2-9f64-067d441e23b6",
      "credentials": {
        "telegramApi": {
          "id": "IxN2rzSXtEy8DLRb",
          "name": "orders_bot"
        }
      }
    }
  ],
  "pinData": {},
  "connections": {
    "OnMessage": {
      "main": [
        [
          {
            "node": "Show/AddStock",
            "type": "main",
            "index": 0
          }
        ]
      ]
    },
    "ValidateValue": {
      "main": [
        [
          {
            "node": "TransformData",
            "type": "main",
            "index": 0
          },
          {
            "node": "FeedBackMessage",
            "type": "main",
            "index": 0
          }
        ],
        [
          {
            "node": "Error_Message",
            "type": "main",
            "index": 0
          }
        ]
      ]
    },
    "TransformData": {
      "main": [
        [
          {
            "node": "GetStock",
            "type": "main",
            "index": 0
          }
        ]
      ]
    },
    "GetStock": {
      "main": [
        [
          {
            "node": "AddToStock",
            "type": "main",
            "index": 0
          }
        ]
      ]
    },
    "FeedBackMessage": {
      "main": [
        []
      ]
    },
    "Show/AddStock": {
      "main": [
        [
          {
            "node": "Get row(s) in sheet",
            "type": "main",
            "index": 0
          }
        ],
        [
          {
            "node": "ValidateValue",
            "type": "main",
            "index": 0
          }
        ]
      ]
    },
    "Get row(s) in sheet": {
      "main": [
        [
          {
            "node": "Convert to File1",
            "type": "main",
            "index": 0
          }
        ]
      ]
    },
    "Convert to File1": {
      "main": [
        [
          {
            "node": "SendStock",
            "type": "main",
            "index": 0
          }
        ]
      ]
    },
    "AddToStock": {
      "main": [
        [
          {
            "node": "ConfirmValue",
            "type": "main",
            "index": 0
          }
        ]
      ]
    },
    "Form": {
      "main": [
        [
          {
            "node": "OnFinish",
            "type": "main",
            "index": 0
          }
        ]
      ]
    },
    "GetProducts": {
      "main": [
        [
          {
            "node": "Form",
            "type": "main",
            "index": 0
          }
        ]
      ]
    },
    "OnOrder": {
      "main": [
        [
          {
            "node": "GetProducts",
            "type": "main",
            "index": 0
          }
        ]
      ]
    },
    "OnFinish": {
      "main": [
        [
          {
            "node": "OrderConfirmation",
            "type": "main",
            "index": 0
          }
        ]
      ]
    },
    "OrderConfirmation": {
      "main": [
        [
          {
            "node": "ValidateStock",
            "type": "main",
            "index": 0
          }
        ]
      ]
    },
    "ValidateStock": {
      "main": [
        [
          {
            "node": "StockApproved",
            "type": "main",
            "index": 0
          }
        ],
        [
          {
            "node": "StockIsnotEnough",
            "type": "main",
            "index": 0
          }
        ]
      ]
    },
    "GetLatestStock": {
      "main": [
        [
          {
            "node": "UpdateStock",
            "type": "main",
            "index": 0
          }
        ]
      ]
    },
    "UpdateStock": {
      "main": [
        [
          {
            "node": "ConfirmNewStock",
            "type": "main",
            "index": 0
          }
        ]
      ]
    },
    "ConfirmNewStock": {
      "main": [
        [
          {
            "node": "GetOrders",
            "type": "main",
            "index": 0
          }
        ]
      ]
    },
    "StockApproved": {
      "main": [
        [
          {
            "node": "GetLatestStock",
            "type": "main",
            "index": 0
          }
        ],
        [
          {
            "node": "GetOrders1",
            "type": "main",
            "index": 0
          }
        ]
      ]
    },
    "GetOrders": {
      "main": [
        [
          {
            "node": "ExtractOrdersLength",
            "type": "main",
            "index": 0
          }
        ]
      ]
    },
    "ExtractOrdersLength": {
      "main": [
        [
          {
            "node": "Append row in sheet",
            "type": "main",
            "index": 0
          }
        ]
      ]
    },
    "ExtractOrdersLength1": {
      "main": [
        [
          {
            "node": "SetCancelledOrders",
            "type": "main",
            "index": 0
          }
        ]
      ]
    },
    "GetOrders1": {
      "main": [
        [
          {
            "node": "ExtractOrdersLength1",
            "type": "main",
            "index": 0
          }
        ]
      ]
    },
    "Telegram Trigger": {
      "main": [
        [
          {
            "node": "If",
            "type": "main",
            "index": 0
          }
        ]
      ]
    },
    "If": {
      "main": [
        [
          {
            "node": "Get All Orders",
            "type": "main",
            "index": 0
          }
        ],
        [
          {
            "node": "WrongCommand",
            "type": "main",
            "index": 0
          }
        ]
      ]
    },
    "Convert to File": {
      "main": [
        [
          {
            "node": "SendFile",
            "type": "main",
            "index": 0
          }
        ]
      ]
    },
    "Get All Orders": {
      "main": [
        [
          {
            "node": "Convert to File",
            "type": "main",
            "index": 0
          }
        ]
      ]
    }
  },
  "active": false,
  "settings": {
    "executionOrder": "v1",
    "binaryMode": "separate"
  },
  "versionId": "fac7078a-c099-4aaf-bf34-0a36f3c309b0",
  "meta": {
    "templateCredsSetupCompleted": true,
    "instanceId": "28b75216652aebaf9445809315cf2564a07e388bd449cb1e5843e40fbaca4948"
  },
  "nodeGroups": [],
  "id": "daVHPiqz79AovYeD",
  "tags": []
}
