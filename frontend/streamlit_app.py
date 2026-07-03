import requests
import streamlit as st

st.set_page_config(
    page_title="AI Business Analytics",
    page_icon="📊",
    layout="wide",
)

st.title("📊 AI Business Analytics Platform")

st.write("Module 1 - Project Foundation")

try:
    response = requests.get("http://127.0.0.1:8000/health", timeout=5)

    if response.status_code == 200:
        st.success("✅ Backend Connected Successfully")
        st.json(response.json())
    else:
        st.error("Backend returned an unexpected response.")

except Exception:
    st.error("❌ Backend is not running.")