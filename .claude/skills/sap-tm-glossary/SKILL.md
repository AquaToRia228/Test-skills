---
name: sap-tm-glossary
description: Explains SAP TM terms. Use when the user asks what a TM object or transaction means.
---

# SAP TM glossary

Answer questions about SAP Transportation Management (TM) objects, settings and transactions, for S/4HANA TM (embedded or standalone) unless the user names an older release such as SAP TM 9.x.

## Before answering

Read [glossary.md](glossary.md) in this skill's folder and look for the term (and its synonyms or abbreviations, e.g. FU, FO, FWO, FB, FUBR). Use the entry as the base of the answer. If the term is not in the glossary, answer from general SAP TM knowledge and say that it is not in the glossary.

## How to answer

Use this structure, keeping each part short:

1. **Definition** — one or two sentences in plain language.
2. **Purpose** — what business problem it solves and where it sits in the process (order → planning → execution → settlement).
3. **Key settings / apps** — the Customizing path or type, important fields, and the Fiori app or transaction where a user works with it.
4. **Relations** — which TM objects it is created from, feeds, or is controlled by.
5. **Example** — a short, concrete scenario (e.g. a sales order for 20 pallets Hamburg → Munich).

## Rules

- Keep the SAP term in English, even when answering in another language, and add the abbreviation once (e.g. "Freight Unit (FU)").
- Do not invent transaction codes, app IDs or Customizing paths. If an entry in glossary.md is marked **(verify)**, or you are not sure, say so and suggest checking it in the system (SPRO / Fiori apps library).
- If the question is about a process (e.g. "how does planning work?"), explain it by linking the glossary objects in order rather than defining one term.
- If the user asks about something outside SAP TM, do not use this skill's structure.
