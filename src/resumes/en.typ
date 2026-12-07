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

Senior Platform \& Infrastructure Engineer building developer platforms and bare-metal infrastructure for internal customers.

Trilingual in English, Japanese (JLPT N1), and Indonesian, and equally effective in Japanese-majority and fully international teams, across languages, time zones, and working cultures. Adapts to how each organization decides, moving fast or building consensus first, and lands changes across teams and companies by earning buy-in rather than relying on title.

At Woven by Toyota, drives developer platform work for AD/ADAS monorepos used by 4,000+ developers, from Python toolchains and reproducible offline builds to security remediation and incident response. At Rakuten, automated and standardized operations on a 60,000+ server bare-metal IaaS platform and was promoted to Senior in under 3 years.

Recognized for owning problems end to end, from scoping ambiguous requests to design, cross-team adoption, and long-term maintenance. Builds systems stable enough that others rarely need to touch them. Often takes on the bottleneck problems nobody else owns. Ramps up quickly, whether exploring areas new to the team or catching up on deep specialist topics. Uses AI where sensible, while staying accountable for every decision and reviewing its output before it ships.

*Work authorization:* Japan (Engineer visa), Indonesia (citizen) \
*Latest version of this resume:* #link("https://resume.selubi.tech/en")[https://resume.selubi.tech/en] (English), #link("https://resume.selubi.tech/ja")[https://resume.selubi.tech/ja] (Japanese)

== Work Experience

#institution(
  institution: "Woven by Toyota",
  location: "Tokyo, Japan",
)\
#role(
  role: "Platform Engineer (Contract)",
  dates: [2026/01 -- Present],
)
- Architected a Python interpreter resolution policy for AD/ADAS monorepos (Bazel, Poetry, ad-hoc scripts) used by 4,000+ developers across Toyota group companies. Within 4 months of joining, resolved a long-standing OS-migration blocker by decoupling Python from the OS lifecycle. Implemented the policy and shipped it to production with sign-off from code owners across companies. Baked pinned interpreters into CI and development images and exposed them to Bazel through a custom Python toolchain, so developers needed no workflow changes.
- Designed and built an offline build workflow that lets release builds be archived and reproduced with no network access, as compliance requires. Works on multi-million-line, long-lived Bazel monorepos where built-in Bazel vendoring wasn't an option. Published as the official procedure.
- Remediated the industry-wide eMudhra CA compromise across container images for automotive SoC-based platforms, as the Python ecosystem subject-matter expert. Tracked down every CA bundle that Python tooling ships separately from the OS trust store, which OS-level fixes miss, and removed the compromised CA from them. Added an image-build security check that blocks regressions, and reviewed fixes for Docker and other tooling.
- Designed a lightweight incident response process for the \~20-person team, implementing the existing organization-wide Arene standard. Minimal-input reporting and a combined live-report and postmortem template make incident work visible. Approved and adopted as the basis of the team's current process.

#institution(
  institution: "Rakuten Group, Inc.",
  location: "Tokyo, Japan",
)\
#role(
  role: "Senior Infrastructure Engineer",
  dates: [2026/01],
)
- Promoted to Senior in the 2025 year-end review cycle, during the notice period, in recognition of leading the hardware lab and server decommissioning projects. Handed off all owned areas to 5 engineers before leaving.


#role(
  role: "Infrastructure Engineer",
  dates: [2025/01 -- 2025/12],
)
- Built a hardware lab for pre-purchase benchmarking from scratch, with its own network, provisioning, and tooling independent of production. Took over as lead designer and owner from the project's Principal Engineer, responsible for its architecture, procurement strategy, and automated testing.
- Designed and implemented the end-to-end server decommissioning workflow, which became the organization's standard process. Secured cross-team agreement on serial numbers as the key linking physical (Device42) and logical (in-house) inventories, and automated candidate ranking through ordered safety gates.
- Retired 3,000+ legacy servers personally, then trained a successor who retired 2,000+ more (5,000+ total), saving millions of yen per month and removing the single point of failure.
- Refactored the pipeline that syncs Chef cookbooks from source control to Chef servers across all availability zones (AZs), eliminating race conditions. Syncs became deterministic and data-consistent within each environment boundary, and daily sync time dropped 12x (6h → 30m).

#role(
  role: "Associate Infrastructure Engineer",
  dates: [2023/04 -- 2024/12],
)
- Rebuilt the recycle process, which vets customer-returned servers before reuse, as an extensible pipeline, prompted by a known SSD firmware defect affecting the fleet. Added automated firmware upgrades and hardware/network health checks, helping cut the org-wide provisioning error rate from 30% to 10%.
- Co-owned the 200k+ line Python automation codebase that runs on Jenkins and orchestrates the in-house provisioning system, Chef Infra, and other components across 60,000+ servers on a global bare-metal platform, from AZ build-outs to server decommissioning.


== Education

#institution(
  institution: "Kwansei Gakuin University",
  location: "Hyogo, Japan",
)\
#role(
  role: "Bachelor of Engineering in Human System Interaction (Computer Science-based)",
  dates: [2019/04 -- 2023/03],
)
- Highest GPA in major (3.88/4.0). Completed the full curriculum in Japanese.
- Received multiple merit-based, non-repayable scholarships covering tuition and a monthly stipend (see Honors & Awards).
- Researched NLP in the Okadome Lab, publishing a first-author paper as an undergraduate (see Publications).
- Extracurricular Activities: Culture Festival Preparation Committee, Projection Mapping Club.

== Skills

- *Languages:* English (Near-Native), Japanese (Near-Native / JLPT N1), Indonesian (Native).

- *Systems & Infrastructure:* Linux (Debian and RHEL families), Networking, Bare-Metal-as-a-Service (BMaaS), Server Hardware (Rack & Stack, Firmware, Health Checks, Benchmarking), Server Lifecycle Management (Physical & Logical), DCIM (Device42), On-premises Private Cloud, Air-Gapped Environments.

- *Platform & DevOps:* Bazel, Python Toolchains & Packaging, Reproducible Builds, Nix, Docker, CI/CD, GitHub Actions, Jenkins, Cloudflare (Workers, DNS), Chef Infra, Ansible, Infrastructure as Code (IaC), Incident Response, Developer Tooling.

- *Programming Languages:* Python and Bash (primary), Ruby and C++ (working knowledge).

== Certifications
#certification(
  name: "Dante Certification Level 3",
  date: [2025/01],
  issuer: "Audinate",
)

#certification(
  name: "AWS Certified Solutions Architect – Associate",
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
  name: "Scholarship for Highest GPA in Academic Year",
  date: [2020 -- 2022],
  issuer: "Kwansei Gakuin University",
)

#certification(
  name: "Alumni Award for Highest GPA in Major",
  date: [2023],
  issuer: "Kwansei Gakuin University",
)

== Other Experience
- Competitive Programming (Green rank at AtCoder, in C++).
- Audio hobbyist: equipment and AVoIP networks.
- Team event and social activity organizer at Rakuten and Woven by Toyota.
- AI Program Teaching Assistant: helped students set up development environments and understand API architecture.
- Mathematics Instructor for a class of 30 international students preparing for university entrance exams.
