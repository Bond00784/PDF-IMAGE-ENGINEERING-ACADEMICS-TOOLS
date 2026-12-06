# PrAnay Tools — Phase 1 Foundation

A local-first, browser-based productivity tools platform. This is the Phase 1 application foundation, not the finished 500+ tool catalogue.

## Requirements
- Windows 10/11
- Node.js 22 LTS recommended (Node.js 20.19+ also suitable for current Vite releases)
- Internet connection for the initial dependency installation

## Install
1. Extract the ZIP to a normal folder (not inside a protected Windows system directory).
2. Install Node.js if it is not already installed: https://nodejs.org/
3. Double-click `install.bat`.
4. When installation completes, double-click `run.bat`.
5. Open http://localhost:5173

## Build check
Run `npm run typecheck` and `npm run build` from this folder.

## Phase 1 contents
- React + TypeScript + Vite foundation
- Client-side routing
- Responsive application shell
- PrAnay Tools brand tokens and base styles
- Initial category and tool registry types
- Local Windows install/run scripts

## Next phases
Phase 2 will implement the complete visual system: responsive sidebar, global search, category browsing, homepage sections, tool cards, empty states and theme controls. Tool processing will be added in subsequent phases.

## Privacy
The Phase 1 shell does not upload files or collect personal data. Future tools will be designed for local browser processing wherever practical, with clear disclosure where a feature needs a remote service.


## Phase 2 additions
- Refined responsive UI and collapsible desktop sidebar
- Global search overlay with Ctrl/Cmd+K and Escape
- Light/dark theme preference
- Favorites and recently used tools stored locally
- Settings page and local activity reset
- Tool detail routes with honest planned-status messaging
- Category and workspace navigation


## Phase 3 — 515-tool catalogue
- Added `src/data/catalogue.json` with 515 unique tool records.
- Added searchable/filterable `/catalogue` page.
- Added category pages listing their complete tool sets.
- Added a unique `/tools/<slug>` route for each catalogue entry.
- Added per-tool SEO title/description, input/output guidance, priority and implementation/test tracking.
- Added CSV export of the filtered master catalogue.
- Master CSV: `docs/pranay-tools-master-catalogue.csv`
- Catalogue summary: `docs/PHASE3_CATALOGUE.md`

All 515 tools are currently marked `planned` and `not-tested`. Tool detail pages clearly communicate this until real processing implementations are delivered and verified.


## Phase 4 — Universal File Engine
- Drag-and-drop and multi-file selection (up to 20 files per selection).
- Local file classification using file signatures, MIME type and extension fallback.
- File size and metadata inspection.
- File recommendations based on detected kind.
- In-memory handoff of selected File objects to tool routes.
- Local preview for images, PDFs, audio, video and text-like files.
- File workspace with batch list, selected-file metadata and original download.
- No file upload endpoint or remote file transfer is used by this feature.

Notes:
- File signature checks cover common formats and are not a malware scanner or a full forensic validator.
- Office formats and ZIP containers share ZIP signatures; the extension is used to distinguish common Office Open XML formats.
- Preview support depends on browser codecs and built-in PDF support.
- The recommended tool pages are still planned until their processing logic is implemented.


## Phase 5 — First 15 functional tools
Implemented browser-side tools:
- Images: compressor, resizer, converter, cropper and rotator (Canvas API).
- PDF: merger, page extractor, structural optimizer, rotator and page-to-JPG converter (`pdf-lib`, `pdfjs-dist`).
- Data: CSV to JSON (quoted CSV parser; object or array output).
- Developer: JSON formatter and validator.
- Text: word and character statistics.
- Utility: QR code generator.

Install dependencies with `install.bat` after extracting the ZIP. All file processing runs in the browser; there is no application upload endpoint. PDF optimization rewrites PDF structure but does not promise image recompression or smaller output. Browser support and available memory affect large-file operations. The 15 entries are marked implemented in the catalogue but must be verified on the target Windows environment before production release.


### Phase 5 validation notes
- The project ZIP includes package declarations for `pdf-lib`, `pdfjs-dist`, `qrcode`, and QR type definitions; run `install.bat` to install them.
- The build could not be run in the authoring environment because npm dependency installation timed out, so the package is not represented as build-verified.
- The first 15 tools have client-side processing code. Please verify with representative small files on Windows before production deployment.
- Image crop uses explicit pixel coordinates; image resizing uses exact dimensions without automatic aspect-ratio locking.


## Phase 6 — 30 additional browser-based tools
This release adds:
- Image: flip, image-to-Base64, Base64-to-image, grayscale, brightness, contrast, saturation, hue, border, rounded corners and text watermark.
- PDF: page deletion, page duplication, page reorder and JPG/PNG image-to-PDF.
- Data: JSON-to-CSV, CSV viewer, cleaner, duplicate-row remover, transposer and delimiter converter.
- Text: character counter, uppercase text converter, text reverser, duplicate-line remover and whitespace cleaner.
- Developer: Base64 encoder/decoder and URL encoder/decoder.

The additional image operations use the Canvas API. PDF page operations and image-to-PDF use the existing `pdf-lib` dependency. CSV and text processing are performed locally in the browser. The Base64 image decoder accepts a data URI or raw Base64 and downloads the decoded bytes.

### Phase 6 validation status
The source and catalogue mapping have been checked for the 30 new routes and the catalogue remains at 515 unique tools. A full TypeScript/Vite build could not be verified in this authoring environment: project dependencies were not present in `node_modules`, and `npm install` did not complete within the available execution window. Run `install.bat` on the target Windows PC, then test representative files before production use. The 30 tools are marked implemented, with test status still `not-tested`.


## Phase 7 — Data and Developer Workbench (30 tools)
New tools added:
- CSV: editor/normalizer, column selector, column renamer, row filter, sorter and row-based splitter.
- JSON/XML: minifier, JSON-to-XML, XML-to-JSON, structural JSON diff and JSON path tester.
- Developer utilities: SQL formatter/minifier, HTML encoder/decoder, UUID generator, SHA-256 generator, XML formatter, CSS formatter and Markdown table generator.
- Web utilities: Unix timestamp converter, URL parser, query-string parser, MIME lookup, HTTP status lookup, regex tester and cron expression inspector.
- Data analytics: column data-type detector and dataset statistics profiler.
- Calculator: percentage change calculator.

All operations are implemented in the browser. No file is sent to a server. CSV tools accept pasted CSV text; the splitter creates multiple downloadable CSV parts. JSON diff compares parsed structures, not whitespace formatting. The regex tester accepts a pattern and flags in the options field using `pattern|||flags`. The cron utility validates the five-field shape and explains the fields; it is not a scheduler or full cron dialect validator.

### Phase 7 validation status
Static source/catalogue mapping checks passed for all 30 added routes. The master catalogue remains 515 unique entries and now marks 75 tools as implemented. Test status remains `not-tested`. A full TypeScript/Vite build and browser runtime tests have not been completed because npm dependencies are not installed in this environment and installation did not complete in the available execution window. Run `install.bat` on Windows and test representative inputs before production use.


## Phase 8 — Business Documents & Finance (30 tools)

Implemented 12 print-ready business document generators and 18 business/finance calculators. Generated documents are downloadable HTML files that can be printed or saved as PDF from the browser. Calculations run locally; financial outputs are estimates and should be reviewed before use. Catalogue test status remains `not-tested` until full browser QA.

Tools: invoice-generator, quotation-generator, receipt-generator, purchase-order-generator, delivery-challan-generator, estimate-maker, proforma-invoice-generator, credit-note-generator, debit-note-generator, payment-reminder-generator, business-letter-generator, meeting-minutes-template, project-cost-calculator, profit-margin-calculator, markup-calculator, break-even-calculator, cash-flow-calculator, revenue-calculator, sales-tax-calculator, gst-invoice-calculator, hourly-rate-calculator, salary-calculator, overtime-calculator, commission-calculator, freelance-rate-calculator, invoice-number-generator, expense-tracker-csv, emi-calculator, simple-interest-calculator, compound-interest-calculator


## Phase 9 — Data & File Workbench (30 tools)

Added 10 data utilities: CSV merger, JSON↔YAML (flat YAML parsing only), basic JSON Schema validation, SQL INSERT↔CSV helpers, SQL query builder, data profiler, data quality checker, and deterministic row sampling. Added 20 file utilities for file signatures/metadata, extension reference, size reports, SHA-256 checksums, safe filename planning, file lists, text/log merge/split/view/analysis, Base64/data-URI conversion, encoding detection, UTF-8 text conversion, and line-ending conversion.

All processing runs in the browser. The JSON Schema tool intentionally supports a subset of `type`, `required`, `properties`, and `items`; YAML-to-JSON supports flat key/value YAML only; SQL conversion supports simple INSERT statements; file signature detection is a lightweight signature check, not malware scanning or comprehensive forensic identification. File rename utilities produce a plan only and never rename originals. Phase 9 tools remain marked `not-tested` until browser/runtime testing is completed.


## Phase 10 — PDF, Spreadsheet and Academic/Text Workbench (36 tools)

Implemented 6 spreadsheet utilities, 10 PDF utilities (page extraction/numbering, watermark, metadata inspection, crop box, headers/footers, comparison, parser integrity check, text extraction and extractable-word count) and 20 text/research utilities (sentence/paragraph/line counts, reading time, word frequency, sorting, find/replace, text diff/compare, slug, keyword density, binary/hex/ASCII conversions, Markdown/HTML conversion and text cleanup). Operations run locally in the browser. PDF text extraction uses pdfjs-dist; scanned-image OCR is not included. PDF comparison reports structural metadata and byte-size differences, not visual pixel differences.

### Phase 10 spreadsheet additions

Added CSV-to-Excel workbook creation and Excel workbook viewing, conversion to per-sheet CSV, worksheet splitting, worksheet merging and formula inspection using SheetJS (`xlsx`). Install the added dependency through `install.bat` / `npm install`. Macro execution is not supported; workbook formulas are inspected as text and are not evaluated by this tool.

## Phase 11 — Image Processing & Batch Graphics (30 tools)

Added 30 catalogue-connected image utilities: image metadata reporting, browser-canvas EXIF stripping/re-encoding, blur and sharpen filters, PNG/JPG optimization, WebP conversion, raster format conversion, palette/dominant-colour extraction, pixel-level image comparison, pixelation/mosaic effects, downscaling, splitting, merging, contact sheets, frames, favicon/app-icon export, colour inversion/negative, sepia, circular cropping, batch conversion/resizing, and image-to-ASCII output.

All image operations run in the browser using Canvas APIs. Browser Canvas re-encoding does not preserve all source metadata; EXIF removal is a re-encode rather than a forensic metadata scrub. Animated GIFs, AVIF decoding, vector conversion, AI background removal, and watermark reconstruction are not claimed by this phase. Image difference comparison uses a same-size raster comparison (the second image is scaled to the first image dimensions).

The 30 Phase 11 catalogue entries are marked implemented with test status `not-tested` until the full app is built and exercised in a browser.

**Phase 11 catalogue total:** 201 of 515 tools are marked implemented (Phase 11 adds 30 image-processing utilities). Runtime/browser validation remains pending; the catalogue correctly retains `not-tested` for the new tools.

## Phase 12 — Audio, Video & Subtitle Workbench

Added 23 browser-local media tools: audio trimming/conversion/metadata/waveform/normalization/fades/joining/splitting/speed/reverse/Base64; video trimming/metadata/frame extraction/aspect ratio/size estimation; SRT/VTT viewing, conversion, time shifting and line-break formatting; and media duration reporting.

Media processing uses the Web Audio API, HTML media elements, Canvas and MediaRecorder. Audio exports are PCM WAV; video trimming records a WebM stream where supported. Codec/container support depends on the browser. GIF encode/decode catalogue entries remain planned because the project does not yet bundle a dedicated GIF/video transcoding engine. Large audio files can consume substantial memory. All Phase 12 catalogue entries remain `not-tested` until a full browser test is run.

## Phase 13 — Electrical Engineering & Scientific Calculators

Added 30 browser-local engineering calculators covering Ohm's law, single/three-phase power, transformer current and efficiency, voltage drop, preliminary cable sizing, power-factor correction, short-circuit current, motor current, battery and solar PV sizing, inverter sizing, energy/billing, reactance, wavelength, conductor/earth resistance, UPS runtime, generator sizing, demand/load/diversity factors, heat energy, pressure conversion and engineering notation. Results are downloadable text reports. Calculations are educational estimates, not a substitute for standards-compliant engineering design or site verification.

Phase 13 adds 30 Engineering tools. The catalogue now contains 545 unique tool entries, with 254 tool modes connected to functional processors. All 30 Phase 13 processor modes passed Node.js smoke tests and modified TS/TSX files passed syntax transpilation. Full application build remains unverified because dependencies were not installed in this runtime.


## Phase 14 — Advanced Electrical Engineering & Power Systems (30 tools)

Added specialist local calculators for transformer turns ratio, regulation, percent impedance, copper/core losses, winding resistance temperature correction, polarity reference, CT ratio/burden, relay PSM and IEC inverse-time curves, breaker breaking/making duty, cable adiabatic short-circuit withstand, earth-fault current, neutral grounding resistor, capacitor bank current, harmonic THD, voltage unbalance, insulation PI and temperature correction, battery charger sizing, PV array/string current and configuration, PV voltage temperature correction/performance ratio, transformer oil volume/loading, and induction motor slip. Inputs are generic numeric fields; each report describes the applicable equation and key limitations. All Phase 14 tools are marked implemented with tests not-tested pending full browser QA.


## Phase 15 — Solar Design & Project Engineering (30 tools)

Added site assessment, PV array/module sizing, inverter matching, string voltage/current checks, DC/AC cable estimates, protection guidance, tilt/shading, daily/monthly/annual generation, degradation, battery sizing, charge controller sizing, payback, simplified LCOE, cost, carbon savings, project summary and commissioning checklist. Outputs are local downloadable TXT reports. All 30 entries remain `not-tested` until browser QA. Calculations are preliminary; final design must be checked against manufacturer datasheets, site conditions and applicable IS/IEC standards.

Phase 15 validation: 30/30 processor smoke tests passed; tool-mode and catalogue mappings verified; TypeScript transpilation checks passed for the modified source files. Full Vite production build and browser QA remain pending because project dependencies are absent in this environment. Catalogue test flags remain `not-tested`.


## Phase 16 — Industrial Electrical Engineering Suite (30 tools)

Added 30 industrial electrical calculators, test-reference helpers and maintenance checklists: motor power factor, efficiency, starting current, torque, synchronous speed, full-load current, bearing L10 life, winding temperature rise, transformer load loss/impedance/maintenance/DGA reference/cooling assessment, switchgear contact resistance review, breaker timing and insulation test review, VCB vacuum integrity reference, SF₆ pressure-temperature reference, APFC sizing/current, VFD frequency/speed/ramp, earth conductor adiabatic sizing, touch/step voltage study checklist, electrical safety checklist, preventive maintenance scheduling, motor cable voltage-drop estimate, industrial load assessment and motor slip frequency.

Phase 16 reports are generated locally as TXT. Several entries are reference/checklist aids rather than complete test-set simulators: DGA interpretation, SF₆ density conversion, vacuum interrupter testing, breaker acceptance and touch/step voltage require OEM data, calibrated equipment, complete site inputs and qualified engineering review. No generic pass/fail claims are made. Phase 16 entries remain `not-tested` until browser QA.

## Phase 17 — Education, Assessment & Research Workbench

Added 30 browser-local academic and research utilities. The phase includes MCQ/question-paper builders, answer keys, quiz JSON, rubric generation, grade/GPA/attendance/weighted-grade calculators, marksheet generation, random question selection, flashcard CSV, lesson plans, course-outcome mapping, assignment briefs, lab-record templates, abstract analysis, APA/IEEE reference formatting, bibliography cleanup, text-overlap analysis, descriptive statistics, z-scores, correlation, regression, sample-size estimation, independent-samples t-statistic and chi-square statistic.

All generated artifacts are created locally in the browser. Question bank formats and numeric input formats are shown in each tool. The independent t-test reports Welch's t statistic but intentionally does not infer a p-value; the chi-square tool reports the statistic and degrees of freedom but does not infer a p-value. Similarity is a basic word-set overlap measure, not plagiarism detection. Citation formatting depends on user-supplied metadata and must be checked against the latest style manual.

Phase 17 catalogue total: 665 unique tools; implemented tools: 374. The 30 new tools are mapped to dedicated processors and marked `not-tested` pending browser QA.


## Phase 18 — Professional Documents & Career Toolkit

Added 30 professional document generators covering resumes, academic CVs, biodata, cover letters, professional profiles, business profiles, certificates, HR letters, ID/visiting cards, office communications, proposals, job descriptions, interview tools, skills matrices and checklists. Outputs are editable HTML and TXT generated locally; open HTML in a browser and use Print → Save as PDF. Review all formal and legal wording before issue.


## Phase 18.1 — Local startup and blank-page fix

Fixed a React runtime failure in the navigation sidebar: Engineering and Education & Research category icons are now mapped (`Zap` and `GraduationCap`), with a safe `Wrench` fallback for any future unmapped category icon. This prevents an undefined icon component from crashing the entire app during initial render.

The Windows launcher now checks for `node_modules\.bin\vite.cmd` rather than merely checking whether a `node_modules` folder exists. If dependencies are missing, `run.bat` invokes the installer. The installer verifies Node.js/npm, runs `npm install`, checks that Vite was installed, and keeps the terminal open with actionable error output. The development server is bound to `127.0.0.1:5173` and uses strict port handling so the displayed URL cannot silently differ from the actual port.

Recommended startup: extract the complete ZIP, run `install.bat` once with an internet connection, then run `run.bat`. Keep the launcher window open and visit `http://localhost:5173`. If installation fails, resolve the npm/network error printed in the installer before launching the app.
