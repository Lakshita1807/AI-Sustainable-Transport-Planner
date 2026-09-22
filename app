import streamlit as st
import pandas as pd
import plotly.express as px

# ---------------------------------------------------------
# PAGE CONFIG
# ---------------------------------------------------------

st.set_page_config(
    page_title="AI Sustainable Transport Planner",
    page_icon="🌱",
    layout="wide",
    initial_sidebar_state="expanded"
)

# ---------------------------------------------------------
# CUSTOM CSS
# ---------------------------------------------------------

st.markdown("""
<style>

@import url('https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700;800&display=swap');

* {
    font-family: 'Inter', sans-serif;
}

.stApp {
    background: #f5faf7;
}

/* Sidebar */
section[data-testid="stSidebar"] {
    background: linear-gradient(180deg, #e9f6ef 0%, #f5faf7 100%);
    border-right: 1px solid #d9eee1;
}

section[data-testid="stSidebar"] > div {
    padding-top: 20px;
}

/* Main heading */
.main-title {
    font-size: 42px;
    font-weight: 800;
    color: #075c3a;
    margin-bottom: 0px;
}

.subtitle {
    font-size: 18px;
    color: #52665d;
    margin-top: 4px;
    margin-bottom: 25px;
}

/* Cards */
.info-card {
    background: white;
    border-radius: 15px;
    padding: 18px;
    border: 1px solid #e2eee7;
    box-shadow: 0 3px 12px rgba(0,0,0,0.04);
}

.metric-card {
    background: white;
    border-radius: 15px;
    padding: 18px;
    border: 1px solid #e0ece5;
    min-height: 115px;
}

.metric-label {
    color: #52665d;
    font-size: 14px;
    font-weight: 600;
}

.metric-value {
    color: #132b22;
    font-size: 25px;
    font-weight: 800;
    margin-top: 8px;
}

/* Recommendation */
.recommendation {
    background: linear-gradient(90deg, #e2f7e9, #f0fbf3);
    border: 1px solid #b9e5c6;
    border-left: 6px solid #209052;
    border-radius: 14px;
    padding: 22px;
    margin: 18px 0;
}

.recommendation-title {
    font-size: 23px;
    font-weight: 800;
    color: #075c3a;
}

.recommendation-text {
    color: #42554c;
    font-size: 14px;
}

/* Section headings */
.section-title {
    font-size: 22px;
    font-weight: 800;
    color: #18382c;
    margin-top: 25px;
    margin-bottom: 12px;
}

/* Sidebar logo */
.logo-title {
    font-size: 22px;
    font-weight: 800;
    color: #073f2b;
    line-height: 1.1;
}

/* Sidebar cards */
.sidebar-box {
    background: rgba(255,255,255,0.65);
    border: 1px solid #d8ebe0;
    border-radius: 14px;
    padding: 15px;
    margin-top: 15px;
}

/* Footer */
.footer-box {
    background: #e4f5e9;
    border: 1px solid #c8e7d2;
    border-radius: 15px;
    padding: 20px;
    margin-top: 20px;
    text-align: center;
}

.footer-title {
    font-size: 19px;
    font-weight: 700;
    color: #17633e;
}

.footer-text {
    color: #527064;
}

/* Buttons */
.stButton > button {
    width: 100%;
    background: #238b50;
    color: white;
    border: none;
    border-radius: 10px;
    font-weight: 700;
    padding: 11px;
}

.stButton > button:hover {
    background: #176d3e;
    color: white;
}

/* Hide default Streamlit menu */
#MainMenu {
    visibility: hidden;
}

footer {
    visibility: hidden;
}

</style>
""", unsafe_allow_html=True)


# ---------------------------------------------------------
# TRANSPORT DATA
# ---------------------------------------------------------

transport_data = pd.DataFrame({

    "Mode": [
        "Walking",
        "Cycling",
        "Bus",
        "Train / Metro",
        "Shared Auto",
        "Two-Wheeler",
        "Private Car"
    ],

    "Speed": [
        5,
        15,
        25,
        40,
        25,
        40,
        35
    ],

    "Cost_per_km": [
        0,
        1,
        0.8,
        1.2,
        8,
        3,
        12
    ],

    "Emission": [
        0,
        0,
        30,
        20,
        70,
        80,
        170
    ],

    "Sustainability": [
        99,
        96,
        90,
        94,
        68,
        50,
        30
    ]
})


# ---------------------------------------------------------
# SIDEBAR
# ---------------------------------------------------------

with st.sidebar:

    st.markdown(
        """
        <div style="text-align:center; padding:5px;">
            <div style="font-size:42px;">🌱</div>
            <div class="logo-title">
                Sustainable<br>Transport Planner
            </div>
        </div>
        """,
        unsafe_allow_html=True
    )

    st.markdown("---")

    st.markdown("### 🏠 Plan a Trip")
    st.markdown("### 📅 My Trips")
    st.markdown("### 🌿 Sustainability Insights")
    st.markdown("### ℹ️ About Project")

    st.markdown(
        """
        <div class="sidebar-box">
        🌱 <b>Every sustainable choice makes a difference.</b>
        </div>
        """,
        unsafe_allow_html=True
    )

    st.markdown("### 📍 Trip Details")

    distance = st.number_input(
        "Travel Distance (km)",
        min_value=1.0,
        max_value=100.0,
        value=12.0,
        step=1.0
    )

    passengers = st.number_input(
        "Number of Travelers",
        min_value=1,
        max_value=10,
        value=1
    )

    budget = st.number_input(
        "Maximum Budget (₹)",
        min_value=10,
        max_value=5000,
        value=150
    )

    max_time = st.number_input(
        "Maximum Travel Time (minutes)",
        min_value=5,
        max_value=300,
        value=60
    )

    priority = st.selectbox(
        "Your Main Priority",
        [
            "Sustainability",
            "Low Cost",
            "Fast Travel",
            "Balanced"
        ]
    )

    calculate = st.button(
        "🔍 Find Sustainable Options"
    )

    st.markdown(
        """
        <div style="
        position:relative;
        margin-top:100px;
        text-align:center;
        color:#638073;
        font-style:italic;
        ">
        🌿<br>
        "Greener journeys,<br>
        brighter tomorrows"
        </div>
        """,
        unsafe_allow_html=True
    )


# ---------------------------------------------------------
# MAIN HEADER
# ---------------------------------------------------------

st.markdown(
    '<div class="main-title">🌱 AI-Powered Sustainable Transport Planner</div>',
    unsafe_allow_html=True
)

st.markdown(
    '<div class="subtitle">Smarter trips for a cleaner, greener tomorrow</div>',
    unsafe_allow_html=True
)


# ---------------------------------------------------------
# FEATURE CARDS
# ---------------------------------------------------------

c1, c2, c3, c4 = st.columns(4)

with c1:
    st.markdown(
        """
        <div class="info-card">
        🌿 <b>Compare Options</b><br>
        <small>Cost • Time • Emissions</small>
        </div>
        """,
        unsafe_allow_html=True
    )

with c2:
    st.markdown(
        """
        <div class="info-card">
        📊 <b>AI Recommendations</b><br>
        <small>Personalized & Smart</small>
        </div>
        """,
        unsafe_allow_html=True
    )

with c3:
    st.markdown(
        """
        <div class="info-card">
        🌍 <b>Reduce Carbon Footprint</b><br>
        <small>For a cleaner planet</small>
        </div>
        """,
        unsafe_allow_html=True
    )

with c4:
    st.markdown(
        """
        <div class="info-card">
        👥 <b>Better Communities</b><br>
        <small>Sustainable together</small>
        </div>
        """,
        unsafe_allow_html=True
    )


# ---------------------------------------------------------
# CALCULATE RESULTS
# ---------------------------------------------------------

results = []

for _, row in transport_data.iterrows():

    mode = row["Mode"]

    time = (distance / row["Speed"]) * 60

    cost = distance * row["Cost_per_km"]

    emission = (
        distance *
        row["Emission"]
    ) / passengers

    sustainability = row["Sustainability"]

    # Cost score
    cost_score = max(
        0,
        100 - (cost / budget) * 100
    )

    # Time score
    time_score = max(
        0,
        100 - (time / max_time) * 100
    )

    emission_score = max(
        0,
        100 - (emission / (distance * 170)) * 100
    )

    if priority == "Sustainability":

        final_score = (
            sustainability * 0.60 +
            emission_score * 0.30 +
            cost_score * 0.10
        )

    elif priority == "Low Cost":

        final_score = (
            cost_score * 0.50 +
            sustainability * 0.30 +
            emission_score * 0.20
        )

    elif priority == "Fast Travel":

        final_score = (
            time_score * 0.50 +
            sustainability * 0.30 +
            emission_score * 0.20
        )

    else:

        final_score = (
            sustainability * 0.35 +
            cost_score * 0.25 +
            time_score * 0.20 +
            emission_score * 0.20
        )

    results.append({

        "Mode": mode,
        "Travel Time (min)": round(time, 1),
        "Cost (₹)": round(cost, 2),
        "CO₂ Emission (g)": round(emission, 1),
        "AI Sustainability Score": round(
            sustainability,
            1
        ),
        "Final Score": round(
            final_score,
            1
        )
    })


results_df = pd.DataFrame(results)

results_df = results_df.sort_values(
    "Final Score",
    ascending=False
).reset_index(drop=True)


best = results_df.iloc[0]


# ---------------------------------------------------------
# RECOMMENDATION
# ---------------------------------------------------------

st.markdown(
    f"""
    <div class="recommendation">

    <div class="recommendation-title">
    🏆 Recommended Option: {best['Mode']}
    </div>

    <div class="recommendation-text">
    Based on your selected priority of
    <b>{priority}</b>, the AI decision-support
    system identifies <b>{best['Mode']}</b>
    as the highest-scoring option among the
    available transportation modes.
    </div>

    </div>
    """,
    unsafe_allow_html=True
)


# ---------------------------------------------------------
# METRICS
# ---------------------------------------------------------

m1, m2, m3, m4 = st.columns(4)

with m1:

    st.markdown(
        f"""
        <div class="metric-card">
        <div class="metric-label">⏱ Travel Time</div>
        <div class="metric-value">
        {best['Travel Time (min)']} minutes
        </div>
        </div>
        """,
        unsafe_allow_html=True
    )

with m2:

    st.markdown(
        f"""
        <div class="metric-card">
        <div class="metric-label">₹ Estimated Cost</div>
        <div class="metric-value">
        ₹{best['Cost (₹)']}
        </div>
        </div>
        """,
        unsafe_allow_html=True
    )

with m3:

    st.markdown(
        f"""
        <div class="metric-card">
        <div class="metric-label">🌿 CO₂ Emission</div>
        <div class="metric-value">
        {best['CO₂ Emission (g)']} g
        </div>
        </div>
        """,
        unsafe_allow_html=True
    )

with m4:

    st.markdown(
        f"""
        <div class="metric-card">
        <div class="metric-label">⭐ AI Sustainability Score</div>
        <div class="metric-value">
        {best['AI Sustainability Score']} / 100
        </div>
        </div>
        """,
        unsafe_allow_html=True
    )


# ---------------------------------------------------------
# TABLE
# ---------------------------------------------------------

st.markdown(
    '<div class="section-title">📊 Transportation Comparison</div>',
    unsafe_allow_html=True
)

display_df = results_df.copy()

st.dataframe(
    display_df,
    use_container_width=True,
    hide_index=True
)


# ---------------------------------------------------------
# CHARTS
# ---------------------------------------------------------

chart1, chart2 = st.columns(2)

with chart1:

    st.markdown("### 💰 Estimated Transportation Cost")

    fig_cost = px.bar(
        results_df,
        x="Mode",
        y="Cost (₹)",
        text="Cost (₹)",
        color="Cost (₹)",
        color_continuous_scale="Greens"
    )

    fig_cost.update_layout(
        showlegend=False,
        height=350,
        xaxis_title="",
        yaxis_title="Cost (₹)"
    )

    st.plotly_chart(
        fig_cost,
        use_container_width=True
    )


with chart2:

    st.markdown("### 🌿 Estimated CO₂ Emissions")

    fig_emission = px.bar(
        results_df,
        x="Mode",
        y="CO₂ Emission (g)",
        text="CO₂ Emission (g)",
        color="CO₂ Emission (g)",
        color_continuous_scale="Teal"
    )

    fig_emission.update_layout(
        showlegend=False,
        height=350,
        xaxis_title="",
        yaxis_title="CO₂ (g)"
    )

    st.plotly_chart(
        fig_emission,
        use_container_width=True
    )


chart3, chart4 = st.columns(2)

with chart3:

    st.markdown("### ⭐ AI Sustainability Score")

    fig_score = px.bar(
        results_df,
        x="Mode",
        y="AI Sustainability Score",
        text="AI Sustainability Score",
        color="AI Sustainability Score",
        color_continuous_scale="Greens"
    )

    fig_score.update_layout(
        showlegend=False,
        height=350,
        yaxis_range=[0, 100],
        xaxis_title="",
        yaxis_title="Score / 100"
    )

    st.plotly_chart(
        fig_score,
        use_container_width=True
    )


with chart4:

    st.markdown("### ⏱ Travel Time Comparison")

    fig_time = px.bar(
        results_df,
        x="Mode",
        y="Travel Time (min)",
        text="Travel Time (min)",
        color="Travel Time (min)",
        color_continuous_scale="Blues"
    )

    fig_time.update_layout(
        showlegend=False,
        height=350,
        xaxis_title="",
        yaxis_title="Minutes"
    )

    st.plotly_chart(
        fig_time,
        use_container_width=True
    )


# ---------------------------------------------------------
# SUSTAINABILITY INSIGHTS
# ---------------------------------------------------------

st.markdown(
    '<div class="section-title">💡 Sustainability Insights</div>',
    unsafe_allow_html=True
)

lowest_emission = results_df.loc[
    results_df["CO₂ Emission (g)"].idxmin()
]

lowest_cost = results_df.loc[
    results_df["Cost (₹)"].idxmin()
]

fastest = results_df.loc[
    results_df["Travel Time (min)"].idxmin()
]


i1, i2, i3 = st.columns(3)

with i1:

    st.markdown(
        f"""
        <div class="info-card">
        🌿 <b>Lowest Emissions</b><br><br>
        {lowest_emission['Mode']}<br>
        <b>{lowest_emission['CO₂ Emission (g)']} g CO₂</b>
        </div>
        """,
        unsafe_allow_html=True
    )

with i2:

    st.markdown(
        f"""
        <div class="info-card">
        ₹ <b>Lowest Cost</b><br><br>
        {lowest_cost['Mode']}<br>
        <b>₹{lowest_cost['Cost (₹)']}</b>
        </div>
        """,
        unsafe_allow_html=True
    )

with i3:

    st.markdown(
        f"""
        <div class="info-card">
        ⚡ <b>Fastest Option</b><br><br>
        {fastest['Mode']}<br>
        <b>{fastest['Travel Time (min)']} minutes</b>
        </div>
        """,
        unsafe_allow_html=True
    )


st.info(
    "The final decision should consider actual transportation "
    "availability, accessibility, safety, traffic conditions, "
    "and real-world travel conditions."
)


# ---------------------------------------------------------
# FOOTER
# ---------------------------------------------------------

st.markdown(
    """
    <div class="footer-box">

    <div class="footer-title">
    🌱 Small changes in the way we move can lead to a big impact.
    </div>

    <div class="footer-text">
    Choose smarter. Choose sustainable.
    </div>

    </div>
    """,
    unsafe_allow_html=True
)

st.markdown(
    """
    <div style="text-align:center; margin-top:20px; color:#71847a;">
    AI-Powered Sustainable Transport Planner |
    AI for Sustainability Virtual Internship |
    1M1B × IBM SkillsBuild × AICTE
    </div>
    """,
    unsafe_allow_html=True
)