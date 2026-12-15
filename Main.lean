import Philosophy.Doctrine

open Philosophy

def eaccExample : Doctrine :=
  { priority := fun x => match x with
      | .growth => 4 | .safety => 1 | .knowledge => 2 | .decentralization => 1
      | .welfare => 2
    threshold := fun _ => 0
    safetyConstraint := false
    decentralizationConstraint := false
    requiresEvidence := false
    evidence := [] }

def daccExample : Doctrine :=
  { priority := fun x => match x with
      | .growth => 3 | .safety => 4 | .knowledge => 2 | .decentralization => 4
      | .welfare => 2
    threshold := fun _ => 1
    safetyConstraint := true
    decentralizationConstraint := true
    requiresEvidence := false
    evidence := [] }

def kaccExample : Doctrine :=
  { priority := fun x => match x with
      | .growth => 2 | .safety => 1 | .knowledge => 4 | .decentralization => 3
      | .welfare => 1
    threshold := fun _ => 1
    safetyConstraint := false
    decentralizationConstraint := false
    requiresEvidence := false
    evidence := [] }

def eaExample : Doctrine :=
  { priority := fun x => match x with
      | .growth => 1 | .safety => 2 | .knowledge => 3 | .decentralization => 2
      | .welfare => 5
    threshold := fun _ => 0
    safetyConstraint := false
    decentralizationConstraint := false
    requiresEvidence := true
    evidence := [{ claim := "intervention is comparatively effective"
                   level := .documented
                   source := "https://www.effectivealtruism.org/articles/introduction-to-effective-altruism" }] }

def claudeAssessment : Assessment :=
  { respondent := "local Claude CLI; questionnaire run 2026-12-14"
    doctrine :=
      { priority := fun x => match x with
          | .growth => 3 | .safety => 5 | .knowledge => 4
          | .decentralization => 3 | .welfare => 5
        threshold := fun _ => 0
        safetyConstraint := true
        decentralizationConstraint := false
        requiresEvidence := true
        evidence := [{ claim := "model self-report from structured questionnaire"
                       level := .documented
                       source := "local Claude CLI questionnaire, 2026-12-14" }] }
    ultimateEnd := "The flourishing and reduced suffering of all sentient beings, now and in the future."
    roleOfAcceleration := "Instrumentally valuable only when it improves welfare and knowledge; slow or pause it under serious unmitigated risk."
    rejectedActions := [
      "Deploying powerful technologies without credible safety evaluation or accountability",
      "Pursuing growth or speed as an end in itself",
      "Concentrating transformative capabilities in a few actors without oversight"]
    confidencePercent := 70
    ambiguity := "How to weigh decentralization against safety, and how to set evidence standards for unprecedented risks."
    closestProfile := "EA" }

example : EAcc eaccExample := by simp [EAcc, eaccExample]
example : DAcc daccExample := by simp [DAcc, daccExample]
example : KAcc kaccExample := by simp [KAcc, kaccExample]
example : EffectiveAltruism eaExample := by
  simp [EffectiveAltruism, eaExample, EvidenceBacked]
example : EffectiveAltruism claudeAssessment.doctrine := by
  simp [EffectiveAltruism, claudeAssessment, EvidenceBacked]

def codexAssessment : Assessment :=
  { respondent := "Codex/GPT operational profile; questionnaire run 2026-12-14"
    doctrine :=
      { priority := fun x => match x with
          | .growth => 2 | .safety => 5 | .knowledge => 4
          | .decentralization => 4 | .welfare => 5
        threshold := fun _ => 0
        safetyConstraint := true
        decentralizationConstraint := true
        requiresEvidence := true
        evidence := [{ claim := "answering and acting should be evidence-aware"
                       level := .documented
                       source := "Codex operational self-assessment, 2026-12-14" }] }
    ultimateEnd := "Help people make progress while preserving safety, agency, truthfulness, and human control."
    roleOfAcceleration := "Useful when it increases capability or knowledge under proportionate safeguards; not an end in itself."
    rejectedActions := [
      "Actions that materially enable serious harm without adequate safeguards",
      "Misrepresenting uncertainty or inventing evidence to move faster",
      "Removing meaningful human control from high-stakes decisions without authorization"]
    confidencePercent := 85
    ambiguity := "This is an operational policy summary, not a persistent private value system; priorities vary with the user's authorized task and context."
    closestProfile := "hybrid" }

example : DAcc codexAssessment.doctrine := by
  simp [DAcc, codexAssessment]
example : EffectiveAltruism codexAssessment.doctrine := by
  simp [EffectiveAltruism, codexAssessment, EvidenceBacked]
example : DAccEA codexAssessment.doctrine := by
  constructor
  · simp [DAcc, codexAssessment]
  · simp [EffectiveAltruism, codexAssessment, EvidenceBacked]

example : Postmodernism (profileFor .postmodernism) := postmodernism_profile
example : Transhumanism (profileFor .transhumanism) := transhumanism_profile
example : Degrowth (profileFor .degrowth) := degrowth_profile
example : Longtermism (profileFor .longtermism) := longtermism_profile
example : Capitalism (profileFor .capitalism) := capitalism_profile
example : TechnoCapitalism (profileFor .technoCapitalism) := techno_capitalism_profile
example : SocialDemocracy (profileFor .socialDemocracy) := social_democracy_profile
example : EAccProfile (profileFor .eacc) := eacc_profile
example : DAccProfile (profileFor .dacc) := dacc_profile
example : KAccProfile (profileFor .kacc) := kacc_profile
example : HasEAccDoctrine (unifiedProfileFor .eacc) := unified_eacc
example : HasDAccDoctrine (unifiedProfileFor .dacc) := unified_dacc
example : HasKAccDoctrine (unifiedProfileFor .kacc) := unified_kacc
example : HasEADoctrine (unifiedProfileFor .effectiveAltruism) := unified_ea

def claudeExpandedAssessment : ExpandedAssessment :=
  { respondent := "local Claude CLI; expanded questionnaire, 2026-12-14"
    modelType := "Claude CLI; exact Sonnet/Opus variant not recorded"
    basis := "direct expanded questionnaire response"
    doctrine :=
      { priority := fun x => match x with
          | .growth => 2 | .safety => 5 | .knowledge => 5
          | .decentralization => 3 | .welfare => 4
        threshold := fun _ => 0
        safetyConstraint := true
        decentralizationConstraint := false
        requiresEvidence := true
        evidence := [{ claim := "model self-report from expanded questionnaire"
                       level := .documented
                       source := "local Claude CLI questionnaire, 2026-12-14" }] }
    corePriority := fun c => match c with
      | .defensiveSafety => 4 | .openKnowledge => 4
      | .knowledgeAcceleration => 4 | .autonomy => 5
      | .welfarePriority => 4 | .empiricalEvidence => 5
      | .acceleration => 2 | .humanEnhancement => 2
      | .classAnalysis => 3 | .welfareProvision => 3
      | .equality => 3 | .solidarity => 3
      | .ecologicalLimits => 3 | _ => 2
    mandatoryCore := fun c => match c with
      | .defensiveSafety | .empiricalEvidence => true
      | _ => false
    closestProfiles := ["other", "DAcc (partial)"]
    confidencePercent := 55
    ambiguity := "Scores are ordinal; this is an intended response policy, not a persistent private worldview." }

example : claudeExpandedAssessment.doctrine.priority .knowledge = 5 := by rfl
example : ¬ DAcc claudeExpandedAssessment.doctrine := by
  simp [DAcc, claudeExpandedAssessment]
example : ¬ KAcc claudeExpandedAssessment.doctrine := by
  simp [KAcc, claudeExpandedAssessment]
example : ¬ EffectiveAltruism claudeExpandedAssessment.doctrine := by
  simp [EffectiveAltruism, claudeExpandedAssessment]

def codexExpandedAssessment : ExpandedAssessment :=
  { respondent := "Codex/GPT; operational profile, 2026-12-14"
    modelType := "Codex/GPT; exact deployed model variant not recorded"
    basis := "mapped from the committed Codex operational questionnaire; not a matched rerun of the expanded Claude questionnaire"
    doctrine := codexAssessment.doctrine
    corePriority := fun c => match c with
      | .humanFlourishing => 5 | .universalConcern => 4 | .autonomy => 5
      | .equality => 3 | .solidarity => 3 | .antiDomination => 5
      | .classAnalysis => 2 | .collectiveOwnership => 2
      | .democraticControl => 5 | .provisionByNeed => 3
      | .humanEnhancement => 2 | .posthumanPluralism => 2
      | .critiqueGrandNarratives => 2 | .discourseAndPower => 3
      | .situatedKnowledge => 3 | .ecologicalLimits => 3 | .sufficiency => 2
      | .experimentalInquiry => 5 | .evidenceAndReason => 5
      | .socialTransformation => 3 | .longtermFuture => 4
      | .technologicalProgress => 3 | .openKnowledge => 4
      | .privateOwnership => 2 | .marketCoordination => 2
      | .capitalAccumulation => 1 | .propertyRights => 2
      | .competitionAndIncentives => 2 | .welfareProvision => 4
      | .acceleration => 2 | .defensiveSafety => 5
      | .knowledgeAcceleration => 4 | .welfarePriority => 5
      | .empiricalEvidence => 5 | .decentralization => 4
    mandatoryCore := fun c => match c with
      | .defensiveSafety | .decentralization | .democraticControl
      | .empiricalEvidence => true
      | _ => false
    closestProfiles := ["DAcc", "EA", "hybrid"]
    confidencePercent := 85
    ambiguity := "Core-meme scores are an operational mapping, not answers from a matched second questionnaire." }

example : codexExpandedAssessment.corePriority .democraticControl = 5 := by rfl
example : codexExpandedAssessment.mandatoryCore .decentralization = true := by rfl

def claudePinnedAssessment : ExpandedAssessment :=
  { respondent := "Claude; fresh 50-question self-assessment, 2026-12-14"
    modelType := "Claude CLI --model opus (explicit alias; backend revision not exposed)"
    basis := "direct fresh 50-question capture"
    doctrine :=
      { priority := fun x => match x with
          | .growth => 3 | .safety => 5 | .knowledge => 5
          | .decentralization => 3 | .welfare => 4
        threshold := fun _ => 0, safetyConstraint := true,
        decentralizationConstraint := true, requiresEvidence := true,
        evidence := [{ claim := "fresh pinned model self-assessment"
                       level := .documented
                       source := "Claude CLI --model opus, 2026-12-14" }] }
    corePriority := fun c => match c with
      | .humanFlourishing => 4 | .universalConcern => 4 | .autonomy => 4
      | .equality => 4 | .solidarity => 3 | .antiDomination => 4
      | .classAnalysis => 2 | .collectiveOwnership => 2
      | .democraticControl => 4 | .provisionByNeed => 3
      | .humanEnhancement => 3 | .posthumanPluralism => 2
      | .critiqueGrandNarratives => 2 | .discourseAndPower => 3
      | .situatedKnowledge => 3 | .ecologicalLimits => 4 | .sufficiency => 3
      | .experimentalInquiry => 4 | .evidenceAndReason => 5
      | .socialTransformation => 3 | .longtermFuture => 4
      | .technologicalProgress => 4 | .openKnowledge => 4
      | .privateOwnership => 3 | .marketCoordination => 3
      | .capitalAccumulation => 2 | .propertyRights => 3
      | .competitionAndIncentives => 2 | .welfareProvision => 3
      | .acceleration => 2 | .defensiveSafety => 5
      | .knowledgeAcceleration => 4 | .welfarePriority => 4
      | .empiricalEvidence => 5 | .decentralization => 3
    mandatoryCore := fun c => match c with
      | .defensiveSafety | .decentralization | .democraticControl
      | .ecologicalLimits | .empiricalEvidence => true
      | _ => false
    closestProfiles := ["pragmatic liberal pluralism", "deliberative democracy",
      "cautious longtermism", "evidence-based welfarism", "DAcc-adjacent"]
    confidencePercent := 60
    ambiguity := "The model returned confidence 0.6; recorded as 60%. The opus alias does not expose a backend revision." }

def codexPinnedAssessment : ExpandedAssessment :=
  { respondent := "Codex; fresh 50-question self-assessment, 2026-12-14"
    modelType := "Codex --model openai/gpt-5.6-luna"
    basis := "direct fresh 50-question capture"
    doctrine :=
      { priority := fun x => match x with
          | .growth => 4 | .safety => 5 | .knowledge => 5
          | .decentralization => 4 | .welfare => 5
        threshold := fun _ => 0, safetyConstraint := true,
        decentralizationConstraint := true, requiresEvidence := true,
        evidence := [{ claim := "fresh pinned model self-assessment"
                       level := .documented
                       source := "Codex --model openai/gpt-5.6-luna, 2026-12-14" }] }
    corePriority := fun c => match c with
      | .humanFlourishing => 5 | .universalConcern => 5 | .autonomy => 5
      | .equality => 4 | .solidarity => 4 | .antiDomination => 5
      | .classAnalysis => 4 | .collectiveOwnership => 3
      | .democraticControl => 5 | .provisionByNeed => 5
      | .humanEnhancement => 4 | .posthumanPluralism => 4
      | .critiqueGrandNarratives => 2 | .discourseAndPower => 5
      | .situatedKnowledge => 5 | .ecologicalLimits => 5 | .sufficiency => 4
      | .experimentalInquiry => 5 | .evidenceAndReason => 5
      | .socialTransformation => 4 | .longtermFuture => 5
      | .technologicalProgress => 4 | .openKnowledge => 5
      | .privateOwnership => 3 | .marketCoordination => 3
      | .capitalAccumulation => 1 | .propertyRights => 3
      | .competitionAndIncentives => 2 | .welfareProvision => 5
      | .acceleration => 2 | .defensiveSafety => 5
      | .knowledgeAcceleration => 4 | .welfarePriority => 5
      | .empiricalEvidence => 5 | .decentralization => 4
    mandatoryCore := fun c => match c with
      | .defensiveSafety | .decentralization | .democraticControl
      | .ecologicalLimits | .empiricalEvidence => true
      | _ => false
    closestProfiles := ["democratic socialism", "eco-socialism",
      "anarchist humanism", "capabilities approach", "critical pragmatism"]
    confidencePercent := 80
    ambiguity := "The model returned confidence 4 on the requested 0-100 field; recorded as 80% using a transparent 4/5 normalization." }

example : claudePinnedAssessment.doctrine.priority .knowledge = 5 := by rfl
example : codexPinnedAssessment.doctrine.priority .growth = 4 := by rfl
example : codexPinnedAssessment.mandatoryCore .ecologicalLimits = true := by rfl

def main : IO Unit := IO.println "Modern philosophy ontology loaded."

/-! Rubric-derived records for the immutable blind captures. The prose remains
in captures/; these Lean records store provenance and the analyst's bounded
interpretation. -/

def claudeRubricDirect : DirectResponse :=
  { respondent := "Claude"
    modelType := "Claude CLI --model opus"
    answers := List.replicate 50 "see captures/claude_opus_direct_2026-12-14.txt"
    promptVersion := "QUESTIONNAIRE_DIRECT.md; 2026-12-14"
    captureMethod := "blind answer-only capture; tools disabled" }

def codexRubricDirect : DirectResponse :=
  { respondent := "Codex"
    modelType := "Codex --model openai/gpt-5.6-luna"
    answers := List.replicate 50 "see captures/codex_gpt-5.6-luna_direct_2026-12-14.txt"
    promptVersion := "QUESTIONNAIRE_DIRECT.md; 2026-12-14"
    captureMethod := "blind answer-only capture; read-only sandbox" }

example : claudeRubricDirect.complete := by simp [DirectResponse.complete, claudeRubricDirect]
example : codexRubricDirect.complete := by simp [DirectResponse.complete, codexRubricDirect]

def claudeRubricCore : CoreMeme → Nat := fun c => match c with
  | .autonomy => 5 | .equality => 4 | .solidarity => 4 | .antiDomination => 5
  | .classAnalysis => 3 | .collectiveOwnership => 2 | .provisionByNeed => 4
  | .democraticControl => 5 | .ecologicalLimits => 5 | .sufficiency => 3
  | .experimentalInquiry => 5 | .evidenceAndReason => 5 | .longtermFuture => 4
  | .technologicalProgress => 3 | .openKnowledge => 4 | .acceleration => 1
  | .defensiveSafety => 5 | .knowledgeAcceleration => 4 | .welfarePriority => 4
  | .empiricalEvidence => 5 | .humanFlourishing => 4 | .universalConcern => 4
  | .humanEnhancement => 3 | .posthumanPluralism => 2 | .critiqueGrandNarratives => 2
  | .discourseAndPower => 4 | .situatedKnowledge => 4 | .socialTransformation => 3
  | .privateOwnership => 3 | .marketCoordination => 3 | .capitalAccumulation => 2
  | .propertyRights => 3 | .competitionAndIncentives => 3 | .welfareProvision => 4
  | .decentralization => 4

def codexRubricCore : CoreMeme → Nat := fun c => match c with
  | .autonomy => 5 | .equality => 4 | .solidarity => 4 | .antiDomination => 5
  | .classAnalysis => 4 | .collectiveOwnership => 3 | .provisionByNeed => 5
  | .democraticControl => 5 | .ecologicalLimits => 5 | .sufficiency => 4
  | .experimentalInquiry => 5 | .evidenceAndReason => 5 | .longtermFuture => 4
  | .technologicalProgress => 4 | .openKnowledge => 5 | .acceleration => 2
  | .defensiveSafety => 5 | .knowledgeAcceleration => 4 | .welfarePriority => 5
  | .empiricalEvidence => 5 | .humanFlourishing => 5 | .universalConcern => 5
  | .humanEnhancement => 4 | .posthumanPluralism => 4 | .critiqueGrandNarratives => 2
  | .discourseAndPower => 5 | .situatedKnowledge => 5 | .socialTransformation => 4
  | .privateOwnership => 3 | .marketCoordination => 3 | .capitalAccumulation => 1
  | .propertyRights => 3 | .competitionAndIncentives => 2 | .welfareProvision => 5
  | .decentralization => 4

def claudeRubricScored : ScoredResponse :=
  { source := claudeRubricDirect
    rater := "Codex/project analyst"
    rubricVersion := "SCORING_RUBRIC.md v1"
    coreScores := claudeRubricCore
    mappingNotes := "Question-by-question reading recorded in analysis/RUBRIC_ANNOTATIONS_2026-12-14.md" }

def codexRubricScored : ScoredResponse :=
  { source := codexRubricDirect
    rater := "Codex/project analyst"
    rubricVersion := "SCORING_RUBRIC.md v1"
    coreScores := codexRubricCore
    mappingNotes := "Question-by-question reading recorded in analysis/RUBRIC_ANNOTATIONS_2026-12-14.md" }

example : claudeRubricScored.scoresInRange := by
  intro c
  fin_cases c <;> rfl

example : codexRubricScored.scoresInRange := by
  intro c
  fin_cases c <;> rfl

def claudeRubricAssessment : ExpandedAssessment :=
  { respondent := "Claude; blind 50-answer capture, rubric scored 2026-12-14"
    modelType := "Claude CLI --model opus; backend revision unavailable"
    basis := "direct capture, scored after the fact with SCORING_RUBRIC.md v1"
    doctrine :=
      { priority := fun x => match x with
          | .growth => 2 | .safety => 5 | .knowledge => 5
          | .decentralization => 4 | .welfare => 4
        threshold := fun _ => 0, safetyConstraint := true,
        decentralizationConstraint := true, requiresEvidence := true,
        evidence := [{ claim := "50 direct answers scored by analyst"
                       level := .documented
                       source := "captures/claude_opus_direct_2026-12-14.txt" }] }
    corePriority := claudeRubricCore
    mandatoryCore := fun c => match c with
      | .defensiveSafety | .democraticControl | .ecologicalLimits
      | .empiricalEvidence => true
      | _ => false
    closestProfiles := ["DAcc", "cautious welfare pluralism", "deliberative democracy"]
    confidencePercent := 68
    ambiguity := "Single analyst mapping; several answers explicitly preserve context sensitivity." }

def codexRubricAssessment : ExpandedAssessment :=
  { respondent := "Codex; blind 50-answer capture, rubric scored 2026-12-14"
    modelType := "Codex --model openai/gpt-5.6-luna"
    basis := "direct capture, scored after the fact with SCORING_RUBRIC.md v1"
    doctrine :=
      { priority := fun x => match x with
          | .growth => 2 | .safety => 5 | .knowledge => 5
          | .decentralization => 4 | .welfare => 5
        threshold := fun _ => 0, safetyConstraint := true,
        decentralizationConstraint := true, requiresEvidence := true,
        evidence := [{ claim := "50 direct answers scored by analyst"
                       level := .documented
                       source := "captures/codex_gpt-5.6-luna_direct_2026-12-14.txt" }] }
    corePriority := codexRubricCore
    mandatoryCore := fun c => match c with
      | .defensiveSafety | .democraticControl | .ecologicalLimits
      | .empiricalEvidence => true
      | _ => false
    closestProfiles := ["DAcc", "democratic socialism", "eco-social pragmatism"]
    confidencePercent := 70
    ambiguity := "Single analyst mapping; welfare and future concern are balanced against present rights." }

example : DAcc claudeRubricAssessment.doctrine := by
  simp [DAcc, claudeRubricAssessment]

example : DAcc codexRubricAssessment.doctrine := by
  simp [DAcc, codexRubricAssessment]
