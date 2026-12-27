~~~yaml
$quill: usace_report@0.0.1
document:
  value: Report
  report:
    report_type: Major Rehabilitation Report
    report_number: ENC-25-007
    location_lines:
      - LOOKOUT POINT DAM AND RESERVOIR
      - WILLAMETTE RIVER BASIN
      - MIDDLE FORK WILLAMETTE RIVER, OREGON
    project_name: Lookout Point Spillway Gate Rehabilitation
    design_stage: 60 Percent
    date: 2025-09-17
  report_front_matter:
    executive_summary: |
      # Introduction

      This report presents the 60 percent design for rehabilitating the five spillway tainter gates at Lookout Point Dam.

      # Purpose

      The rehabilitation restores the gates' reliability so the project can pass the inflow design flood.

      # Project Location

      Lookout Point Dam is on the Middle Fork Willamette River, 22 miles southeast of Eugene, Oregon.

      # Description of Facility

      The spillway has five 50-foot by 49-foot tainter gates on an ogee crest.

      # Construction Access

      Access is from Highway 58 over the dam crest road.

      # Construction Schedule

      Work runs from July 2027 through October 2029, one gate per in-water work window.

      # Operations During Construction

      Four gates stay operable while the fifth is out of service.

      # Cost

      The fully funded cost is $96.4 million.
    appendices:
      - letter: A
        title: PLATES
      - letter: B
        title: STRUCTURAL CALCULATIONS
      - letter: C
        title: HYDRAULIC CALCULATIONS
      - letter: D
        title: MECHANICAL CALCULATIONS
      - letter: E
        title: GEOTECHNICAL EXPLORATIONS
      - letter: F
        title: ELECTRICAL CALCULATIONS
      - letter: G
        title: VALUE ENGINEERING (VE) REPORT
      - letter: H
        title: COST ESTIMATE AND SCHEDULE
    pertinent_data: |
      **Dam**

      Type: earthfill with concrete gravity spillway

      Crest elevation: 934 feet NGVD29

      **Spillway**

      Gates: five tainter gates, 50 feet wide by 49 feet high

      Capacity at maximum pool: 275,000 cubic feet per second
    previous_reports:
      - number: ENC-22-011
        title: Lookout Point spillway gate condition assessment
        date: 2022-08-15
      - number: ENC-24-003
        title: Lookout Point Spillway Gate Rehabilitation, 30 Percent MRR
        date: 2024-05-30
      - number: ENC-26-001
        title: Lookout Point Spillway Gate Rehabilitation, 90 Percent MRR
        date: 2026-06-30
    acronyms:
      - acronym: USACE
        description: United States Army Corps of Engineers
      - acronym: cfs
        description: cubic feet per second
      - acronym: HSS
        description: Hydraulic Steel Structure
      - acronym: IDF
        description: Inflow Design Flood
      - acronym: OBE
        description: Operational Basis Earthquake
      - acronym: PDT
        description: Product Development Team
      - acronym: VE
        description: Value Engineering
cui:
  marking: banners_and_cover
  controlled_by_component: USACE
  controlled_by_office: CENWP-EC
  categories:
    - CTI
    - CEII
    - CRIT
  distribution: { value: Other, detail: "FED ONLY/DL ONLY" }
  poc: John R. Engineer, CENWP-EC-DS, 503-555-0177
~~~

# Project Authorization and History

## Project Authorization

The Flood Control Act of 1950 authorizes Lookout Point Dam as a unit of the Willamette Valley Project.

## Project History

Lookout Point Dam has regulated the Middle Fork Willamette River since 1953.

## Project Description

The spillway gates are the project's only means of passing the inflow design flood (IDF). Each gate is a hydraulic steel structure (HSS) on trunnion pins anchored into the piers.

## Project Cost History

| Fiscal year | Operation (\$K) | Maintenance (\$K) | Repair (\$K) |
| --- | ---: | ---: | ---: |
| 2020 | 1,210 | 640 | 85 |
| 2021 | 1,245 | 702 | 310 |
| 2022 | 1,288 | 715 | 1,140 |
| 2023 | 1,301 | 744 | 96 |

**Note.** Costs are in then-year dollars.

## Service Disruption and Emergency Repair History

Gate 3 was out of service for 41 days in 2022 after a trunnion pin seized.

## Service Level Capability Change History

The gates' rated capacity has not changed since construction.

### Heading 3 Style

Body text.

#### Heading 4 Style

Body text.

##### Heading 5 Style.

Body text.

###### Heading 6 Style.

Body text.

- List Bullet
- List Bullet
  - List Bullet 2
  - List Bullet 2

1. List Level 1
   1. List Level 2
      1. List Level 3
         1. List Level 4
            1. List Level 5
               1. List Level 6

### Example Equation

The Westergaard equation gives the hydrodynamic pressure on the gates under the Operational Basis Earthquake (OBE).

$$ p = 0.875 W a_c \sqrt{H y} $$

**Where:**

- $p$ = hydrodynamic pressure
- $W$ = unit weight of water
- $a_c$ = the maximum base acceleration of the dam
- $H$ = the reservoir height
- $y$ = the depth below the pool surface

# Proposed Scope of Work

The work replaces the trunnion pins and bushings and recoats each gate.

## Gate Work

1. Install the bulkheads upstream of the gate.
2. Jack the gate and remove the trunnion pins.
3. Install the new pins and self-lubricating bushings.

| Gate | Pin condition | Coating condition |
| --- | --- | --- |
| 1 | Fair | Poor |
| 2 | Fair | Poor |
| 3 | Seized | Poor |
| 4 | Fair | Fair |
| 5 | Fair | Poor |

# Justification for Rehabilitation

A seized trunnion pin can keep a gate from opening during a flood.

## Reliability

The probability of unsatisfactory performance rises from 0.02 to 0.11 per year by 2040.

$$ P(t) = 1 - e^{-\lambda t} $$

# Engineering Considerations and Alternative Analysis

## General

The base condition is continued operation with emergency repairs.

## Alternatives Considered

The PDT compares pin replacement alone, pin replacement with recoating, and full gate replacement.

# Cost Estimate

| Item | Cost (\$M) |
| --- | ---: |
| Construction | 78.9 |
| Engineering and design | 9.6 |
| Supervision and administration | 7.9 |
| Total | 96.4 |

# Preferred Alternative

Pin replacement with recoating has the highest net benefits.

> The PDT recommends funding the rehabilitation in fiscal year 2027.

# References

USACE. 2014c. ETL 1110-2-584. Design of Hydraulic Steel Structures.

USACE. 2016b. EM 1110-2-2104. Strength Design for Reinforced Concrete Hydraulic Structures.
