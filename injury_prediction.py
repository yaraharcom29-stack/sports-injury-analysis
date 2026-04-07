import pyodbc
import pandas as pd
from sklearn.ensemble import RandomForestClassifier
from sklearn.model_selection import train_test_split
from sklearn.preprocessing import LabelEncoder
from sklearn.metrics import classification_report, confusion_matrix, accuracy_score, roc_curve, auc
import matplotlib.pyplot as plt
import seaborn as sns

# ========================
# 1. الاتصال بـ SQL Server
# ========================
conn = pyodbc.connect(
    'DRIVER={ODBC Driver 18 for SQL Server};'
    'SERVER=YARYORAA;'
    'DATABASE=SportsDW;'
    'Trusted_Connection=yes;'
    'TrustServerCertificate=yes;'
    'Encrypt=yes;'
)

# ========================
# 2. جيب الداتا من Gold Layer
# ========================
df = pd.read_sql("""
    SELECT 
        age, gender, height_cm, weight_kg, bmi,
        training_frequency, training_duration, training_intensity,
        warmup_time, sleep_hours, recovery_time,
        flexibility_score, muscle_asymmetry, stress_level,
        injury_history, injury_risk
    FROM gold.fact_injury_analysis
""", conn)

print("Shape:", df.shape)

# ========================
# 3. تنظيف الداتا
# ========================
df.columns = df.columns.str.strip().str.lower()

le = LabelEncoder()
df['gender'] = le.fit_transform(df['gender'])
df['injury_risk'] = df['injury_risk'].map({'No': 0, 'Yes': 1})

# ========================
# 4. X و y
# ========================
X = df.drop(columns=['injury_risk'])
y = df['injury_risk']

# ========================
# 5. تقسيم 80/20
# ========================
X_train, X_test, y_train, y_test = train_test_split(
    X, y, test_size=0.2, random_state=42
)

# ========================
# 6. الموديل
# ========================
model = RandomForestClassifier(n_estimators=100, max_depth=10, random_state=42)
model.fit(X_train, y_train)

# ========================
# 7. التقييم
# ========================
y_pred = model.predict(X_test)
y_prob = model.predict_proba(X_test)[:, 1]

print(f"\nAccuracy: {accuracy_score(y_test, y_pred) * 100:.2f}%")
print("\nClassification Report:")
print(classification_report(y_test, y_pred))

# ========================
# 8. Confusion Matrix
# ========================
plt.figure(figsize=(6, 5))
sns.heatmap(confusion_matrix(y_test, y_pred),
            annot=True, fmt='d', cmap='Blues',
            xticklabels=['No Injury', 'Injury'],
            yticklabels=['No Injury', 'Injury'])
plt.title('Confusion Matrix')
plt.xlabel('Predicted')
plt.ylabel('Actual')
plt.tight_layout()
plt.show()

# ========================
# 9. Feature Importance
# ========================
feat_imp = pd.Series(model.feature_importances_, index=X.columns)
feat_imp.sort_values().plot(kind='barh', figsize=(8, 6), color='steelblue')
plt.title('Feature Importance')
plt.tight_layout()
plt.show()

# ========================
# 10. ROC Curve
# ========================
fpr, tpr, _ = roc_curve(y_test, y_prob)
roc_auc = auc(fpr, tpr)

plt.figure(figsize=(6, 5))
plt.plot(fpr, tpr, color='darkorange', lw=2,
         label=f'ROC Curve (AUC = {roc_auc:.2f})')
plt.plot([0, 1], [0, 1], color='navy', lw=1, linestyle='--')
plt.xlim([0.0, 1.0])
plt.ylim([0.0, 1.05])
plt.xlabel('False Positive Rate')
plt.ylabel('True Positive Rate')
plt.title('ROC Curve')
plt.legend(loc='lower right')
plt.tight_layout()
plt.show()

print(f"\nROC-AUC Score: {roc_auc:.4f}")