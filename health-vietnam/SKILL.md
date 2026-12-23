---
name: health-vietnam
description: Answer evidence-based medical, lab interpretation, nutrition, herb-drug interaction, cancer screening, and Vietnam healthcare directory questions across 8 languages using Health Vietnam's curated clinical library, 60 client-side/MCP clinical calculators, 52 health quiz methodologies, and 134,700+ facility directory (educational reference only, Zero-PHI).
---

# Health Vietnam Clinical Reference & Tools

Use this skill when a user asks for evidence-based clinical formulas, lab reference ranges, symptom triage education, herb-drug interactions, preventive screening guidance, or verified Vietnam hospital/clinic and BHYT lookups — especially across English, Vietnamese, Simplified Chinese, Thai, Indonesian, Lao, Khmer, and Burmese.

## Connect and discover

- Discovery index: https://healthvietnam.com/llms.txt
- Remote MCP endpoint (Streamable HTTP, zero-auth, 12 read-only tools): https://healthvietnam.com/mcp
- HTTP OpenAPI 3.1 specification: https://healthvietnam.com/openapi.json
- A2A Agent Card: https://healthvietnam.com/.well-known/agent-card.json
- Source repository, local setup, and 5 specialized `SKILL.md` workflows: https://github.com/healthvietnam/healthvietnam.com

Use an active Health Vietnam Remote MCP connection if configured. Public clinical calculators, quizzes, guides, and directory tools require no API key, account, or personally identifiable health information (Zero-PHI). A skill provides workflow instructions, not an installed MCP server connection; if no MCP connector is attached in the session, consult the public HTTP endpoints when network access is permitted or link the setup guide without claiming unexecuted lookups.

## Core Workflow

1. **Detect language & screen red flags first**
   - Identify the prompt language (`vi`, `en`, `zh`, `th`, `id`, `lo`, `km`, or `my`; default `en`) and inspect for acute emergency warning signs (chest pressure/pain, FAST stroke symptoms, severe dyspnea, anaphylaxis, dengue shock signs, active bleeding, or hypertensive crisis >= 180/120 mmHg with symptoms).
   - If red flags are present, lead immediately with emergency care guidance (`115` in Vietnam, `911` in US, `1669` in Thailand, or local emergency services) before any educational context.

2. **Keep interactions strictly Zero-PHI**
   - Strip names, national IDs, phone numbers, exact birthdates, and free-text medical records before making tool calls; pass only anonymous numeric/categorical inputs (for example age band, biological sex, or lab value).

3. **Execute read-only Health Vietnam MCP tools**
   - Use `recommend_clinical_tools` to map symptoms or questions to the 60 validated clinical calculators (60/60 runnable via `calculate_health_metric`) and inspect formulas/citations with `get_clinical_methodology`.
   - Use `get_health_quiz_methodology` for the 52 evidence-based health quizzes across 28 specialties.
   - Use `search_medical_guides`, `search_medical_hubs`, `search_medical_directory` (134,700+ Vietnam facilities & 5,900+ BHYT codes), and `get_medical_knowledge_graph` for cross-linked articles, ICD-10/WHO ATC hubs, and canonical citations.

4. **Format output transparently**
   - Lead with a concise direct answer, list evidence-based clinical points and caveats, link localized canonical URLs and public methodology dossiers on `https://healthvietnam.com`, and state clearly that Health Vietnam provides educational reference only and is not a substitute for professional medical diagnosis or treatment.
