(define-map outcome-measurements
  { outcome-id: uint }
  {
    program-id: uint,
    outcome-name: (string-ascii 100),
    measurement-type: (string-ascii 30),
    baseline-value: int,
    target-value: int,
    actual-value: int,
    assessment-date: uint
  }
)

(define-map stakeholder-surveys
  { survey-id: uint }
  {
    program-id: uint,
    stakeholder-type: (string-ascii 50),
    survey-date: uint,
    respondent-count: uint,
    satisfaction-score: uint,
    response-rate: uint
  }
)

(define-map data-analysis-records
  { analysis-id: uint }
  {
    program-id: uint,
    analysis-type: (string-ascii 50),
    data-source: (string-ascii 100),
    analysis-date: uint,
    key-findings: (string-ascii 200),
    statistical-significance: (string-ascii 20)
  }
)

(define-map impact-reports
  { report-id: uint }
  {
    program-id: uint,
    report-type: (string-ascii 50),
    report-date: uint,
    executive-summary: (string-ascii 200),
    overall-impact-score: uint,
    recommendation-status: (string-ascii 20)
  }
)

(define-map program-assessments
  { program-id: uint }
  {
    institution-principal: principal,
    program-name: (string-ascii 100),
    program-year: uint,
    assessment-status: (string-ascii 20),
    outcomes-count: uint,
    completion-percentage: uint
  }
)

(define-map evaluation-metrics
  { metric-id: uint }
  {
    program-id: uint,
    metric-name: (string-ascii 80),
    metric-category: (string-ascii 40),
    measurement-frequency: (string-ascii 30),
    responsible-party: principal
  }
)

(define-constant ASSESSMENT-STATUS-PLANNING "planning")
(define-constant ASSESSMENT-STATUS-IN-PROGRESS "in-progress")
(define-constant ASSESSMENT-STATUS-COMPLETE "complete")
(define-constant MEASUREMENT-TYPE-QUANTITATIVE "quantitative")
(define-constant MEASUREMENT-TYPE-QUALITATIVE "qualitative")

(define-public (record-outcome
  (outcome-id uint)
  (program-id uint)
  (outcome-name (string-ascii 100))
  (measurement-type (string-ascii 30))
  (baseline int)
  (target int)
)
  (begin
    (map-set outcome-measurements
      { outcome-id: outcome-id }
      {
        program-id: program-id,
        outcome-name: outcome-name,
        measurement-type: measurement-type,
        baseline-value: baseline,
        target-value: target,
        actual-value: u0,
        assessment-date: u0
      }
    )
    (ok true)
  )
)

(define-public (update-outcome-result
  (outcome-id uint)
  (actual-value int)
)
  (let ((current-outcome (map-get? outcome-measurements { outcome-id: outcome-id })))
    (match current-outcome
      outcome (begin
        (map-set outcome-measurements
          { outcome-id: outcome-id }
          (merge outcome {
            actual-value: actual-value,
            assessment-date: u0
          })
        )
        (ok true)
      )
      (err u404)
    )
  )
)

(define-public (record-survey
  (survey-id uint)
  (program-id uint)
  (stakeholder-type (string-ascii 50))
  (respondent-count uint)
  (satisfaction-score uint)
  (response-rate uint)
)
  (begin
    (map-set stakeholder-surveys
      { survey-id: survey-id }
      {
        program-id: program-id,
        stakeholder-type: stakeholder-type,
        survey-date: u0,
        respondent-count: respondent-count,
        satisfaction-score: satisfaction-score,
        response-rate: response-rate
      }
    )
    (ok true)
  )
)

(define-public (record-analysis
  (analysis-id uint)
  (program-id uint)
  (analysis-type (string-ascii 50))
  (data-source (string-ascii 100))
  (key-findings (string-ascii 200))
  (significance (string-ascii 20))
)
  (begin
    (map-set data-analysis-records
      { analysis-id: analysis-id }
      {
        program-id: program-id,
        analysis-type: analysis-type,
        data-source: data-source,
        analysis-date: u0,
        key-findings: key-findings,
        statistical-significance: significance
      }
    )
    (ok true)
  )
)

(define-public (generate-report
  (report-id uint)
  (program-id uint)
  (report-type (string-ascii 50))
  (executive-summary (string-ascii 200))
  (impact-score uint)
)
  (begin
    (map-set impact-reports
      { report-id: report-id }
      {
        program-id: program-id,
        report-type: report-type,
        report-date: u0,
        executive-summary: executive-summary,
        overall-impact-score: impact-score,
        recommendation-status: "pending-review"
      }
    )
    (ok true)
  )
)

(define-public (create-program-assessment
  (program-id uint)
  (institution-principal principal)
  (program-name (string-ascii 100))
  (program-year uint)
  (outcomes-count uint)
)
  (begin
    (map-set program-assessments
      { program-id: program-id }
      {
        institution-principal: institution-principal,
        program-name: program-name,
        program-year: program-year,
        assessment-status: ASSESSMENT-STATUS-PLANNING,
        outcomes-count: outcomes-count,
        completion-percentage: u0
      }
    )
    (ok true)
  )
)

(define-public (define-evaluation-metric
  (metric-id uint)
  (program-id uint)
  (metric-name (string-ascii 80))
  (metric-category (string-ascii 40))
  (frequency (string-ascii 30))
  (responsible-party principal)
)
  (begin
    (map-set evaluation-metrics
      { metric-id: metric-id }
      {
        program-id: program-id,
        metric-name: metric-name,
        metric-category: metric-category,
        measurement-frequency: frequency,
        responsible-party: responsible-party
      }
    )
    (ok true)
  )
)

(define-read-only (get-outcome (outcome-id uint))
  (map-get? outcome-measurements { outcome-id: outcome-id })
)

(define-read-only (get-survey (survey-id uint))
  (map-get? stakeholder-surveys { survey-id: survey-id })
)

(define-read-only (get-analysis (analysis-id uint))
  (map-get? data-analysis-records { analysis-id: analysis-id })
)

(define-read-only (get-report (report-id uint))
  (map-get? impact-reports { report-id: report-id })
)

(define-read-only (get-program (program-id uint))
  (map-get? program-assessments { program-id: program-id })
)

(define-read-only (get-metric (metric-id uint))
  (map-get? evaluation-metrics { metric-id: metric-id })
)

