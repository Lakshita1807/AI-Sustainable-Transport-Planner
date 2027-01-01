# 🌱 Sustainable Transport Planner

**Make more informed, lower-carbon travel choices.**

![Python](https://img.shields.io/badge/Python-3776AB?logo=python&logoColor=white) ![Streamlit](https://img.shields.io/badge/Streamlit-FF4B4B?logo=streamlit&logoColor=white) ![Pandas](https://img.shields.io/badge/Pandas-150458?logo=pandas&logoColor=white) ![Plotly](https://img.shields.io/badge/Plotly-3F4F75?logo=plotly&logoColor=white)

An interactive sustainability prototype that ranks seven transport modes by estimated carbon emissions, travel cost and time, and recommends an option that fits your trip constraints. Built during the AI for Sustainability Virtual Internship (1M1B × IBM SkillsBuild × AICTE), with relevance to UN SDG 11: Sustainable Cities and Communities.

> **Prototype:** all travel estimates use illustrative assumptions. The app is not a live route planner or an authoritative emissions calculator.

> **Demo status:** run the Streamlit application locally using the instructions below; no public demo URL is currently verified.

## ✨ What you can do

| Feature | Description |
| --- | --- |
| Plan your trip | Adjust distance, group size, total budget and maximum travel time. |
| Choose your priority | Minimize emissions, reduce cost, save time, or balance the three. |
| Compare seven modes | Walking, cycling, bus, train/metro, shared auto, two-wheeler and private car. |
| Understand the recommendation | View the ranked comparison, constraint checks, and estimated CO₂ saved relative to a private car. |
| Explore the data | Interactive Plotly charts for emissions, cost and travel time. |

## 🧠 How the model works

```mermaid
flowchart LR
    A[Trip preferences] --> B[Estimate per-mode cost, time, CO₂]
    B --> C[Weighted score]
    C --> D[Apply budget and time constraints]
    D --> E[Ranked options and charts]
```

The rule-based scoring model in `app.py` computes estimates from predefined speed, cost and emission factors, adjusts travel cost and emissions for group size and vehicle capacity, and combines normalized scores using priority-specific weights. Options that fit both the budget and time limits are ranked before options that do not.

This is an interpretable scoring model, **not a trained machine-learning model**.

## 🚀 Run locally

Install Python 3.10+ and Git, then:

```bash
git clone https://github.com/Lakshita1807/AI-Sustainable-Transport-Planner.git
cd AI-Sustainable-Transport-Planner
python -m venv .venv
```

Activate the virtual environment:

- Windows (PowerShell): `.\.venv\Scripts\Activate.ps1`
- macOS/Linux: `source .venv/bin/activate`

```bash
python -m pip install -r requirements.txt
streamlit run app.py
```

Open the local URL printed by Streamlit.

## 🧪 Run the tests

`python -m unittest discover -v`

## 🛠️ Tech stack

| Technology | Role |
| --- | --- |
| Python | Scoring and application logic |
| Streamlit | Interactive web UI |
| Pandas | Tabular calculations and rankings |
| Plotly | Comparison visualizations |

## 🔐 Security and responsible use

- The app runs on predefined assumptions and does not require external API keys or collect account credentials.
- Keep virtual environments and secrets out of Git; install project dependencies in an isolated Python environment.
- Review dependency updates regularly before deployment. Keep Streamlit's default XSRF and CORS protection enabled.
- Do not substitute personal or precise location data for the illustrative trip inputs.

## Limitations and roadmap

The current model does not account for live traffic, service availability, waiting time or verified local tariffs. Future work includes citing emissions assumptions, integrating appropriate live routing sources, and evaluating recommendation quality.

For reporting concerns, see the [security policy](SECURITY.md).

## Author

**Lakshita Jain** · [GitHub profile](https://github.com/Lakshita1807)
