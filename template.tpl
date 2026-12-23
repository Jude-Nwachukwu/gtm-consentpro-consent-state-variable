___TERMS_OF_SERVICE___

By creating or modifying this file you agree to Google Tag Manager's Community
Template Gallery Developer Terms of Service available at
https://developers.google.com/tag-manager/gallery-tos (or such other URL as
Google may provide), as modified from time to time.


___INFO___

{
  "type": "MACRO",
  "id": "cvt_temp_public_id",
  "version": 1,
  "securityGroups": [],
  "displayName": "ConsentPro Consent State (Unofficial)",
  "categories": [
    "TAG_MANAGEMENT"
  ],
  "description": "Use with the ConsentPro CMP to identify the individual website user\u0027s consent state and configure when tags should execute.",
  "containerContexts": [
    "WEB"
  ]
}


___TEMPLATE_PARAMETERS___

[
  {
    "type": "SELECT",
    "name": "consentProConsentStateCheckType",
    "displayName": "Select Consent State Check Type",
    "macrosInSelect": false,
    "selectItems": [
      {
        "value": "consentProAllConsentState",
        "displayValue": "All Consent State Check"
      },
      {
        "value": "consentProSpecificConsentState",
        "displayValue": "Specific Consent State"
      }
    ],
    "simpleValueType": true,
    "help": "Select the type of consent state check you want to perform—either a specific consent category or all consent categories, based on CookieFirst."
  },
  {
    "type": "RADIO",
    "name": "consentProConsentCategoryCheck",
    "displayName": "Select Consent Category",
    "radioItems": [
      {
        "value": "consentProEssential",
        "displayValue": "Essential"
      },
      {
        "value": "consentProAnalytics",
        "displayValue": "Analytics"
      },
      {
        "value": "consentProAdvertising",
        "displayValue": "Marketing"
      },
      {
        "value": "consentProPersonalization",
        "displayValue": "Personalization"
      }
    ],
    "simpleValueType": true,
    "enablingConditions": [
      {
        "paramName": "consentProConsentStateCheckType",
        "paramValue": "consentProSpecificConsentState",
        "type": "EQUALS"
      }
    ]
  },
  {
    "type": "CHECKBOX",
    "name": "consentProEnableOptionalConfig",
    "checkboxText": "Enable Optional Output Transformation",
    "simpleValueType": true
  },
  {
    "type": "GROUP",
    "name": "consentProOptionalConfig",
    "displayName": "CookiePro Consent State Value Transformation",
    "groupStyle": "ZIPPY_CLOSED",
    "subParams": [
      {
        "type": "SELECT",
        "name": "consentProTrue",
        "displayName": "Transform \"True\"",
        "macrosInSelect": false,
        "selectItems": [
          {
            "value": "consentProTrueGranted",
            "displayValue": "granted"
          },
          {
            "value": "consentProTrueAccept",
            "displayValue": "accept"
          }
        ],
        "simpleValueType": true
      },
      {
        "type": "SELECT",
        "name": "consentProFalse",
        "displayName": "Transform \"False\"",
        "macrosInSelect": false,
        "selectItems": [
          {
            "value": "consentProFalseDenied",
            "displayValue": "denied"
          },
          {
            "value": "consentProFalseDeny",
            "displayValue": "deny"
          }
        ],
        "simpleValueType": true
      },
      {
        "type": "CHECKBOX",
        "name": "consentProUndefined",
        "checkboxText": "Also transform \"undefined\" to \"denied\"",
        "simpleValueType": true
      }
    ],
    "enablingConditions": [
      {
        "paramName": "consentProEnableOptionalConfig",
        "paramValue": true,
        "type": "EQUALS"
      }
    ]
  }
]


___SANDBOXED_JS_FOR_WEB_TEMPLATE___

const copyFromWindow = require('copyFromWindow');
const getType = require('getType');

const checkType = data.consentProConsentStateCheckType;
const categoryKey = data.consentProConsentCategoryCheck;

const enableTransform = data.consentProEnableOptionalConfig;
const transformTrue = data.consentProTrue;
const transformFalse = data.consentProFalse;
const transformUndefined = data.consentProUndefined;

// Get ConsentPro consent object
function getConsentData() {
  return copyFromWindow('FinsweetConsentPro.consents');
}

// Apply optional transformations
function transformValue(value) {
  if (!enableTransform) {
    return value;
  }

  if (value === true) {
    return transformTrue === 'consentProTrueGranted'
      ? 'granted'
      : 'accept';
  }

  if (value === false) {
    return transformFalse === 'consentProFalseDenied'
      ? 'denied'
      : 'deny';
  }

  if (getType(value) === 'undefined' && transformUndefined) {
    return 'denied';
  }

  return value;
}

// Map radio button values to ConsentPro properties
function getCategoryProperty(category) {
  if (category === 'consentProEssential') {
    return 'essential';
  }

  if (category === 'consentProAnalytics') {
    return 'analytics';
  }

  if (category === 'consentProAdvertising') {
    return 'marketing';
  }

  if (category === 'consentProPersonalization') {
    return 'personalization';
  }

  return undefined;
}

const consentData = getConsentData();

if (getType(consentData) !== 'object') {

  if (
    checkType === 'consentProAllConsentState'
  ) {
    return {
      essential: transformValue(undefined),
      analytics: transformValue(undefined),
      marketing: transformValue(undefined),
      personalization: transformValue(undefined)
    };
  }

  return transformValue(undefined);
}

// All Consent State Check
if (checkType === 'consentProAllConsentState') {
  return {
    essential: transformValue(consentData.essential),
    analytics: transformValue(consentData.analytics),
    marketing: transformValue(consentData.marketing),
    personalization: transformValue(consentData.personalization)
  };
}

// Specific Consent State Check
if (checkType === 'consentProSpecificConsentState') {
  const property = getCategoryProperty(categoryKey);

  if (getType(property) === 'undefined') {
    return transformValue(undefined);
  }

  return transformValue(consentData[property]);
}

return undefined;


___WEB_PERMISSIONS___

[
  {
    "instance": {
      "key": {
        "publicId": "access_globals",
        "versionId": "1"
      },
      "param": [
        {
          "key": "keys",
          "value": {
            "type": 2,
            "listItem": [
              {
                "type": 3,
                "mapKey": [
                  {
                    "type": 1,
                    "string": "key"
                  },
                  {
                    "type": 1,
                    "string": "read"
                  },
                  {
                    "type": 1,
                    "string": "write"
                  },
                  {
                    "type": 1,
                    "string": "execute"
                  }
                ],
                "mapValue": [
                  {
                    "type": 1,
                    "string": "FinsweetConsentPro.consents"
                  },
                  {
                    "type": 8,
                    "boolean": true
                  },
                  {
                    "type": 8,
                    "boolean": false
                  },
                  {
                    "type": 8,
                    "boolean": false
                  }
                ]
              }
            ]
          }
        }
      ]
    },
    "clientAnnotations": {
      "isEditedByUser": true
    },
    "isRequired": true
  }
]


___TESTS___

scenarios: []


___NOTES___

Created on 5/20/2025, 9:30:49 AM


