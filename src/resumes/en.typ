// src/resumes/en.typ
// Content © Gregorius Bryan. All rights reserved. Not covered by the repository's MIT license.

#import "/src/lib/selu-cv.typ": *

#show: resume.with(
  // Your name: the big heading at the top, and the PDF's Author field
  author: "Gregorius Bryan",
  // Title metadata for the PDF, and on the footer (defaults to "<author>'s Resume")
  title: "Gregorius Bryan's Resume",
  location: "Tokyo, Japan",
  email: "gregorius.bryan@selubi.tech",
  github: "github.com/selubi",
  linkedin: "linkedin.com/in/selubi",
  lang: "en",
  accent-color: rgb("#14213D"),
  // Set by the build: typst compile --input source=...
  source: sys.inputs.at("source", default: ""),
)

== Summary

Trilingual (JLPT N1/990 TOEIC) Senior Platform \& Infrastructure Engineer with a track record of accelerated promotion, specializing in the architecture of developer platforms and infrastructure at massive scale.

Proven track record of resolving organizational deadlocks by decoupling software runtimes from infrastructure, unblocking global OS migrations for 4,000+ developers and managing 60,000+ server fleets.

Highly proficient in Python ecosystem management at scale and infrastructure automation.
Combines hands-on engineering expertise with the ability to manage complex stakeholders in cross-cultural global teams.

== Work Experience

#institution(
  institution: "Woven by Toyota",
  location: "Tokyo, Japan",
)\
#role(
  role: "Platform Engineer (Contract)",
  dates: [2026/01 -- Present],
)
- Architected a Python interpreter resolution policy for AD/ADAS monorepos (Bazel, Poetry, ad-hoc scripts) used by 4,000+ developers across Toyota group companies. Decoupled Python from the OS lifecycle, resolving a 6+ month Python blocker on an OS migration, within 4 months of joining. Implemented the policy and shipped it to production with sign-off from code owners across companies, baking pinned pyenv interpreters into CI and development images, exposed to Bazel through a custom Python toolchain, so developers needed no workflow changes.
- Designed and built an offline build workflow to meet compliance requirements, so release builds can be archived and reproduced with no network access on multi-million-line legacy Bazel monorepos where native vendoring was unavailable. Published as the official procedure.
- Remediated the industry-wide eMudhra CA compromise across container images for 2 automotive SoC-based platforms, as the Python ecosystem subject-matter expert. Purged the affected trust anchors from every pip installation and bundled CA certificate file, added an image-build security check that blocks regressions, and reviewed fixes for Docker and other tooling.
- Established the team's incident response process as a lightweight implementation of the existing organization-wide Arene standard, with one-step reporting and a combined live-report and postmortem template that makes incident work visible. Approved for the 18-person team and became the basis of its current process.

#institution(
  institution: "Rakuten Group, Inc.",
  location: "Tokyo, Japan",
)\
#role(
  role: "Senior Infrastructure Engineer",
  dates: [2026/01],
)
- Promoted to Senior in the 2025 year-end review cycle, during the notice period, in recognition of leading the hardware lab and server decommissioning projects.


#role(
  role: "Infrastructure Engineer",
  dates: [2025/01 -- 2025/12],
)
- Built an isolated hardware lab for pre-purchase benchmarking from scratch. Took over as lead designer and owner from the project's Principal Engineer, responsible for its architecture, procurement strategy and automated testing.
- Designed and implemented the end-to-end server decommissioning workflow, which became the organization's standard process. Retired 5,000+ legacy servers, saving millions of yen per month, and mentored a successor to keep it running after handover.
- Co-owned a 200k+ line internal Python automation framework, leading its maintenance and feature development. Resolved systemic bottlenecks through root-cause analysis of complex failures, improving operational processes for multiple global departments.

#role(
  role: "Associate Infrastructure Engineer",
  dates: [2023/04 -- 2024/12],
)
- Built and improved automation pipelines (Python, Bash, Jenkins) for the provisioning and configuration management (Chef Infra) of 60,000+ servers on a global Bare-Metal-as-a-Service (BMaaS) platform.
- Refactored the Python-based Chef cookbook delivery system to eliminate race conditions, making delivery deterministic and data-consistent within each environment boundary, which also cut daily synchronization time 12x (6h → 30m).
- Helped cut the server provisioning error rate from 30% to 10% by building automated firmware upgrades and hardware/network health-check workflows.


== Education

#institution(
  institution: "Kwansei Gakuin University",
  location: "Hyogo, Japan",
)\
#role(
  role: "Bachelor of Engineering in Computer Science and Engineering",
  dates: [2019/04 -- 2023/03],
)
- Highest GPA in major (3.88/4.0), full curriculum completed in Japanese.
- Recipient of multiple merit-based, non-repayable scholarships covering tuition and monthly living stipend (see Honors & Awards).
- First-author research publication as an undergraduate (see Publications).
- Extracurricular Activities: Culture Festival Preparation Committee, Projection Mapping Club.

== Skills

- *Languages:* English (Near-Native / TOEFL iBT 108), Japanese (Near-Native / JLPT N1), Indonesian (Native).

- *Systems & Infrastructure:* Linux, Bare-Metal-as-a-Service (BMaaS), End-to-End Server Management (Physical & Logical), On-premises Private Cloud.

- *Platform & DevOps:* Bazel, Nix, Chef Infra, Ansible, Jenkins, GitHub Actions, Docker, Developer Tooling.

- *Programming Languages:* Python, Bash, Go, Ruby, C++.

== Certifications
#certification(
  name: "Dante Certification Level 3",
  date: [2025/01],
  issuer: "Audinate",
)

#certification(
  name: "AWS Certified Solutions Architect - Associate",
  date: [2024/03],
  issuer: "Amazon Web Services (AWS)",
)

#certification(
  name: "Applied Information Technology Engineer Examination",
  date: [2022/12],
  issuer: "IPA",
)

#certification(
  name: "TOEIC L&R 990 Points (Perfect Score)",
  date: [2021/11],
  issuer: "ETS",
)

#certification(
  name: "Fundamental Information Technology Engineer Examination",
  date: [2021/03],
  issuer: "IPA",
)

#certification(
  name: "Japanese-Language Proficiency Test N1",
  date: [2019/01],
  issuer: "JEES",
)

#certification(
  name: "TOEFL iBT 108 Points",
  date: [2019/01],
  issuer: "ETS",
)

== Publications
#institution(
  institution: "The 20th Annual Workshop of the Australasian Language Technology Association",
  location: "Adelaide, Australia",
)\
#role(
  role: "Generating Code-Switched Text from Monolingual Text with Dependency Tree",
  dates: [2022/12],
)

== Honors & Awards
#certification(
  name: "Scholarship for Self-Supporting Students",
  date: [2019 -- 2023],
  issuer: "Sato Yo International Scholarship Foundation (SISF)",
)

#certification(
  name: "Scholarship for highest GPA in academic year",
  date: [2020 -- 2022],
  issuer: "Kwansei Gakuin University",
)

#certification(
  name: "Alumni award for highest GPA in major",
  date: [2023],
  issuer: "Kwansei Gakuin University",
)

== Other Experience
- Competitive Programming (Green rank at AtCoder, in C++).
- Dante Certified Level 3, hobbyist for audio equipment and AVoIP routing.
- AI Program Teaching Assistant: Facilitated student on preparing development environments and understanding API architecture.
- Mathematics Instructor for a class of international students preparing for university entrance exams (30 people).
