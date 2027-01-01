"""Sustainable Transport Planner: compare ways to make a trip by CO2, cost and time."""
import math

import pandas as pd
import plotly.express as px
import streamlit as st

# Illustrative estimates, not measured data.
# capacity=None means cost and CO2 apply per person; otherwise per vehicle.
MODES = [
    # name,          km/h, INR/km, g CO2/km, capacity
    ("Walking",         5,    0.0,       0, None),
    ("Cycling",        15,    1.0,       0, None),
    ("Bus",            25,    0.8,      30, None),
    ("Train / Metro",  40,    1.2,      20, None),
    ("Shared auto",    25,    8.0,      70, 3),
    ("Two-wheeler",    40,    3.0,      80, 2),
    ("Private car",    35,   12.0,     170, 5),
]

# Weights for (CO2, cost, time).
PRIORITIES = {
    "Lowest emissions": (0.70, 0.10, 0.20),
    "Lowest cost": (0.20, 0.60, 0.20),
    "Fastest": (0.20, 0.10, 0.70),
    "Balanced": (0.34, 0.33, 0.33),
}


def compare(distance, travellers, budget, max_time, priority):
    """Return every mode for this trip, ranked: options within limits come first."""
    # Validate the model boundary as well as the Streamlit controls.
    limits = ((distance, 1, 100), (travellers, 1, 10),
              (budget, 10, 5000), (max_time, 5, 300))
    for value, minimum, maximum in limits:
        if (isinstance(value, bool) or not isinstance(value, (int, float))
                or not math.isfinite(value) or not minimum <= value <= maximum):
            raise ValueError("Trip values must be finite numbers within the supported limits.")
    if not isinstance(travellers, int):
        raise ValueError("Travellers must be a whole number.")
    if not isinstance(priority, str) or priority not in PRIORITIES:
        raise ValueError("Unknown ranking priority.")
    rows = []
    for name, speed, rate, co2, capacity in MODES:
        units = travellers if capacity is None else math.ceil(travellers / capacity)
        rows.append({
            "Mode": name,
            "Time (min)": distance / speed * 60,
            "Cost (₹)": distance * rate * units,
            "CO₂ (g)": distance * co2 * units,
        })
    df = pd.DataFrame(rows)

    w_co2, w_cost, w_time = PRIORITIES[priority]
    co2_score = 1 - df["CO₂ (g)"] / df["CO₂ (g)"].max()
    cost_score = (1 - df["Cost (₹)"] / budget).clip(lower=0)
    time_score = (1 - df["Time (min)"] / max_time).clip(lower=0)
    df["Score"] = 100 * (w_co2 * co2_score + w_cost * cost_score + w_time * time_score)
    df["Within limits"] = (df["Cost (₹)"] <= budget) & (df["Time (min)"] <= max_time)
    return df.sort_values(["Within limits", "Score"], ascending=False).reset_index(drop=True)


def main():
    st.set_page_config(page_title="Sustainable Transport Planner", page_icon="🌱", layout="wide")

    with st.sidebar:
        st.header("Your trip")
        distance = st.number_input("Distance (km)", 1.0, 100.0, 12.0, 1.0)
        travellers = st.number_input("Travellers", 1, 10, 1)
        budget = st.number_input("Total budget (₹)", 10, 5000, 150, 10)
        max_time = st.number_input("Time limit (minutes)", 5, 300, 60, 5)
        priority = st.radio("What matters most?", list(PRIORITIES))

    st.title("Sustainable Transport Planner")
    st.caption("Compare seven ways to make your trip by carbon emissions, cost and time.")

    df = compare(distance, travellers, budget, max_time, priority)
    best = df.iloc[0]

    if best["Within limits"]:
        with st.container(border=True):
            st.subheader(f"Take the {best['Mode'].lower()}" if best["Mode"] in ("Bus", "Train / Metro")
                         else f"Best option: {best['Mode']}")
            a, b, c = st.columns(3)
            a.metric("Travel time", f"{best['Time (min)']:.0f} min")
            b.metric("Total cost", f"₹{best['Cost (₹)']:.0f}")
            c.metric("CO₂", f"{best['CO₂ (g)'] / 1000:.2f} kg")
            car = df.loc[df["Mode"] == "Private car", "CO₂ (g)"].iloc[0]
            saved = (car - best["CO₂ (g)"]) / 1000
            if saved > 0:
                st.success(f"Saves {saved:.2f} kg of CO₂ compared with going by car.")
    else:
        st.warning("No option fits both your budget and time limit. Raise one of them to get a recommendation.")

    st.subheader("All options")
    st.dataframe(
        df,
        hide_index=True,
        width="stretch",
        column_config={
            "Time (min)": st.column_config.NumberColumn(format="%.0f"),
            "Cost (₹)": st.column_config.NumberColumn(format="₹%.0f"),
            "CO₂ (g)": st.column_config.NumberColumn(format="%.0f"),
            "Score": st.column_config.ProgressColumn(min_value=0, max_value=100, format="%.0f"),
        },
    )

    for tab, column in zip(st.tabs(["Emissions", "Cost", "Time"]), ["CO₂ (g)", "Cost (₹)", "Time (min)"]):
        data = df.sort_values(column, ascending=False)
        fig = px.bar(data, x=column, y="Mode", orientation="h",
                     color_discrete_sequence=["#0B6E69"])
        fig.update_layout(height=320, margin=dict(l=0, r=0, t=10, b=0), yaxis_title=None)
        tab.plotly_chart(fig, width="stretch")

    with st.expander("How the ranking works"):
        st.markdown(
            "Each mode gets a weighted score for CO₂, cost and time, with weights set by your priority. "
            "Options over your budget or time limit are ranked last. Speeds, fares and emission factors "
            "are illustrative estimates and ignore traffic, waiting time and availability."
        )
    st.caption("Built during the AI for Sustainability Virtual Internship (1M1B × IBM SkillsBuild × AICTE).")


if __name__ == "__main__":
    main()
