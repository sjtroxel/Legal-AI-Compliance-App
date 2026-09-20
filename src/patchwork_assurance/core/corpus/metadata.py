from datetime import date
from typing import Literal

from pydantic import BaseModel

ScopeDomain = Literal[
    "education",
    "employment",
    "housing",
    "financial_lending",
    "insurance",
    "health_care",
    "government_services",
    "online_safety_minors",
    "ai_companion",
    "generative_ai_provenance",
    "frontier_models",
]
Status = Literal["enacted", "effective", "enjoined", "repealed"]
RegulatedRole = Literal["developer", "deployer"]


class EffectiveDate(BaseModel):
    date: date
    applies_to: str


class Obligation(BaseModel):
    section: str
    label: str


class RelatedLaw(BaseModel):
    """An adjacent law that a covered fact pattern predictably triggers but that is deliberately NOT in
    the corpus (tracker §7.10). Human-authored and human-gated, like every other metadata field: the
    memo surfaces it as a fixed pointer, never as model prose, because the prompts forbid the model from
    naming laws outside the retrieved excerpts. It says such a law exists and may bear on the situation;
    it never states what that law requires or applies it to the user's facts."""

    name: str
    citation: str
    why: str  # one hedged line: why this held law's fact pattern touches it
    retrieved_on: date


class LawMetadata(BaseModel):
    """Law-level metadata — the human-authored source of truth (SPEC §4).
    The loader flattens this into Chroma-safe chunk metadata (SPEC §6)."""

    law_id: str
    jurisdiction: str
    short_name: str
    law_name: str
    citation: str
    also_known_as: list[str] = []
    status: Status
    signed_date: date
    effective_dates: list[EffectiveDate]
    operative_standard: str
    regulated_tech_term: str
    regulated_roles: list[RegulatedRole]
    scope_domains: list[ScopeDomain]
    enforcement_authority: str
    enforcement_mechanism: str
    cure_period: str | None
    private_right_of_action: bool
    key_obligations: list[Obligation] = []
    # Adjacent, deliberately-out-of-corpus laws this one's fact pattern touches (tracker §7.10).
    # Optional and defaulted: every pre-existing record validates unchanged.
    related_laws: list[RelatedLaw] = []
    source_url: str
    source_page: str | None = None
    retrieved_on: date
