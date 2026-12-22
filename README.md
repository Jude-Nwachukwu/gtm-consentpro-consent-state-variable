# ConsentPro Consent State (Unofficial)

A Google Tag Manager variable template that returns the visitor's consent choices from Finsweet Consent Pro, so you can use them in triggers, tag conditions, and other variables.

> **Unofficial template.** This project is not affiliated with, endorsed by, or supported by Finsweet.

---

## Overview

If you use Finsweet Consent Pro on your site, GTM needs a simple way to know what the visitor agreed to. This variable gives you that.

You can return the state of a single category, such as Analytics or Marketing, or the state of all categories at once. By default the variable returns true or false. If the tags or platforms you work with expect words like "granted" or "denied", you can switch on an optional transformation and pick the exact wording.

---

## When to Use This Template

Use it when you want to:

- Fire a tag only if the visitor accepted a specific consent category
- Block a tag when consent is missing
- Pass consent values into another tag, such as a consent mode setup, an ad platform, or an analytics tool
- Read all four categories in one variable and use them across your container

---

## Features

- Check one consent category or all of them
- Supports Essential, Analytics, Marketing, and Personalization
- Returns true or false by default
- Optional wording for the output: "granted" or "accept" for true, and "denied" or "deny" for false
- Optional handling of missing values, so an unanswered category can count as "denied"
- Safe fallback when the visitor's consent isn't available yet

---

## Setup Instructions

1. Download the `.tpl` file from this repository.
2. In Google Tag Manager, go to **Templates**.
3. Under **Variable Templates**, click **New**.
4. Open the menu in the top right corner and choose **Import**.
5. Select the downloaded `.tpl` file and click **Save**.
6. Go to **Variables** and click **New** under **User-Defined Variables**.
7. Choose **ConsentPro Consent State (Unofficial)** from the **Custom** section.
8. Configure the fields (explained below), name the variable, and save.

Finsweet Consent Pro must already be installed and running on your site. This template only reads the choices the visitor has made. It doesn't add a consent banner.

---

## Field Explanations

### Select Consent State Check Type

Choose how much consent information the variable should return.

- **All Consent State Check** returns all four categories in one go (Essential, Analytics, Marketing, Personalization). Use it when you want a single variable that feeds several tags or conditions.
- **Specific Consent State** returns the state of just one category. Use it when you're building a trigger or condition for a single type of consent.

If you leave this on its default, the variable returns all categories.

### Select Consent Category

This field only appears when the check type is **Specific Consent State**.

Pick the category you want to check:

- **Essential**
- **Analytics**
- **Marketing**
- **Personalization**

For example, if you're setting up a conversion tag for an ad platform, pick **Marketing**. For a web analytics tag, pick **Analytics**. The default is **Analytics**.

### Output Transformation

By default the variable returns true when the visitor accepted a category and false when they declined it. Tick this box if you'd rather get text values instead. This is handy when the platform you're sending data to expects "granted" and "denied" rather than true and false.

Leave it unticked if you only need true and false for trigger conditions.

Ticking the box reveals the group below.

### Transform "True"

Appears when **Output Transformation** is ticked. Choose the word returned when consent is given:

- **granted** (default)
- **accept**

Use "granted" for anything that follows Google's consent mode wording.

### Transform "False"

Appears when **Output Transformation** is ticked. Choose the word returned when consent is declined:

- **denied** (default)
- **deny**

### Undefined Values

Appears when **Output Transformation** is ticked. Tick **Also transform "undefined" to "denied"** if you want any category without a recorded choice to be treated as denied.

This is useful for being conservative: if the visitor hasn't answered yet, or Consent Pro hasn't loaded, you get "denied" and not an empty value. If you leave it unticked, a missing value stays empty.

---

## What the Variable Returns

| Setup | Visitor accepted | Visitor declined | No choice recorded |
|---|---|---|---|
| Specific category, no transformation | true | false | empty |
| Specific category, transformation on (granted / denied) | granted | denied | empty, or "denied" if Undefined Values is ticked |
| All categories | An object with Essential, Analytics, Marketing and Personalization, each following the rules above | | |

---

## Triggering Recommendations

A variable doesn't fire on its own, so the recommendations here are about where you use it.

- **For conditional tags:** Set the variable to **Specific Consent State**, with no transformation, and add a trigger condition such as "ConsentPro Analytics equals true".
- **For consent mode setups:** Turn on **Output Transformation** and use "granted" and "denied", then pass the value into the tag or template that needs it.
- **For timing:** Consent Pro needs to have loaded before the variable is read. If you fire tags on the very first page event, the visitor's choice may not be available yet. Where possible, use a trigger that runs after Consent Pro has initialized, or fire on a custom event when consent changes.

---

## Validation / Testing

1. Open your container in **Preview** mode and load your site.
2. Accept or decline cookies in your Consent Pro banner.
3. In the Tag Assistant panel, select an event and open the **Variables** tab.
4. Find your ConsentPro variable and check the value.

What you should see:

- With **Specific Consent State**, a single value: true or false, or the words you chose if transformation is on.
- With **All Consent State Check**, a set of four values, one per category.

Test both outcomes. Accept all, check the values, then clear your consent choices, decline, and check again.

---

## Common Use Cases

**Only fire an ad tag after marketing consent**
Create a variable set to **Specific Consent State** and **Marketing**. Add a trigger condition so the tag only fires when the variable equals true.

**Send consent values to another platform**
Create a variable set to **All Consent State Check** with **Output Transformation** ticked, "granted", and "denied". Use it wherever the platform asks for consent values.

**Treat unanswered categories as denied**
Tick **Output Transformation**, then tick **Also transform "undefined" to "denied"** under **Undefined Values**.

---

## Troubleshooting

**The variable returns an empty value**
- *Likely cause:* The visitor hasn't made a choice yet, or Consent Pro hadn't finished loading when the variable was read.
- *Fix:* Fire your tag later, such as after a consent update event. If you want an explicit answer in this situation, tick **Also transform "undefined" to "denied"**.

**The variable still doesn't match the options I selected**
- *Likely cause:* The variable was saved with an older version of the template.
- *Fix:* Open the variable, re-select your options, and save it again. Then reload Preview mode.

**Output Transformation isn't changing anything**
- *Likely cause:* The box isn't ticked, or the variable is being read before the visitor's choice exists.
- *Fix:* Make sure **Output Transformation** is ticked and your selections appear under it. Then check the value again in Preview mode after accepting or declining on the banner.

**A category always shows empty**
- *Likely cause:* Your Consent Pro setup may not be collecting that category.
- *Fix:* Check your Consent Pro configuration to confirm the category is enabled.

---

## Notes and Limitations

- This template reads consent from Finsweet Consent Pro only. It won't work with other consent tools.
- It reports the visitor's current choices. It doesn't collect consent or show a banner.
- Results depend on timing. If Consent Pro loads after GTM, early events may not have consent data yet.
- This is a community template. Test it in Preview mode before publishing to production.

---

## Support / Maintenance Notes

Found a bug or have an idea? Open an issue in this repository and include:

- What you selected in each field
- What you expected the variable to return
- What it returned in Preview mode

Pull requests are welcome.

---

## Disclaimer

This is an unofficial, community-built template. Finsweet and Consent Pro are the property of their respective owners. Use this template at your own discretion, and confirm your consent setup meets the privacy rules that apply to your site.
