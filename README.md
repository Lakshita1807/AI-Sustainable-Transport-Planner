# Sustainable Transport Planner

A Streamlit app that compares seven ways to make a trip by CO₂ emissions, cost and travel time, and recommends one that fits your budget and time limit.

## Features
- Ranking by priority: lowest emissions, lowest cost, fastest or balanced
- Budget and time limits respected
- CO₂ saved compared with a private car
- Comparison table and charts

## Run locally
```bash
pip install -r requirements.txt
streamlit run app.py
```

## How it works
A rule-based weighted scoring model ranks the options. Speeds, fares and emission factors are illustrative estimates defined at the top of `app.py`.

## Roadmap
- Cite sources for emission factors and fares
- Get real distances and travel times from a maps API
- Learn user preferences from past choices

## Credits
Built during the AI for Sustainability Virtual Internship (1M1B × IBM SkillsBuild × AICTE).
