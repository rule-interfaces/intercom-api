# Notice

`openapi.yaml` in this folder is Intercom's description of its REST API, version 2.19, copied from
https://github.com/intercom/Intercom-OpenAPI at commit `5b910908fe227659f32c6c986b3944c04043e3a8` (committed
23 December 2026), where it is `descriptions/2.19/api.intercom.io.yaml`. It was copied on 28 December 2026; 2.19 was
then the newest numbered version there. It is licensed under the MIT License, the text of which is in `LICENSE`,
unchanged from `LICENSE.md` of that commit.

The file was not changed: it is byte-identical to the one at that commit.

## Corrections

The generator reads the description with the corrections of `profile.json`. Intercom's server is not open, so each
follows the description's own words and examples.

| Correction | Why |
|---|---|
| a path parameter has one name wherever it is the same thing (`id` and `conversation_id` of a conversation, and so on) | two names give two steps in the chain of calls |
| `external_id` of `DELETE /custom_object_instances/{custom_object_type_identifier}` is a string | the description states a string that has properties |
| `GET /download/content/data/{job_identifier}` answers with bytes | its description says it returns a ZIP archive; no content is stated |
| members of a choice have required fields, among them `id` of a company and `field` of a single search filter | without one, every reply is read as the first member of the choice |
| the order of the members of a choice: a single search filter before a group, untagging before tagging companies, an instance that was not found before an instance | the member tried first must not be one that drops fields of another |

The profile also leaves out the header `Intercom-Version`, which the HTTP client sets itself, and names the calls.
