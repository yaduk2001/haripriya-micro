import pandas as pd
from sklearn.preprocessing import StandardScaler, LabelEncoder
from sklearn.neighbors import NearestNeighbors
import numpy as np
from joblib import dump
import os

# Create sample college dataset
college_data = {
    'name': [
        'IIT Bombay', 'IIT Delhi', 'IIT Madras', 'IIT Kanpur', 'BITS Pilani',
        'NIT Trichy', 'VIT Vellore', 'IIIT Hyderabad', 'DTU Delhi', 'IIT Kharagpur',
        'NSIT Delhi', 'SRM Chennai', 'Manipal Institute', 'IIT Roorkee', 'NIT Surathkal',
        'BITS Hyderabad', 'IIT Guwahati', 'IIIT Bangalore', 'COEP Pune', 'MIT-WPU Pune'
    ],
    'location': [
        'West India', 'North India', 'South India', 'North India', 'North India',
        'South India', 'South India', 'South India', 'North India', 'East India',
        'North India', 'South India', 'South India', 'North India', 'South India',
        'South India', 'East India', 'South India', 'West India', 'West India'
    ],
    'course': [
        'Computer Science', 'Computer Science', 'Computer Science', 'Computer Science', 'Computer Science',
        'Mechanical Engineering', 'Computer Science', 'Computer Science', 'Computer Science', 'Electrical Engineering',
        'Computer Science', 'Computer Science', 'Computer Science', 'Mechanical Engineering', 'Computer Science',
        'Computer Science', 'Civil Engineering', 'Computer Science', 'Mechanical Engineering', 'Computer Science'
    ],
    'cutoff_percentage': [
        98.5, 97.8, 97.5, 97.0, 96.5,
        95.8, 95.0, 94.5, 94.0, 93.5,
        93.0, 92.5, 92.0, 91.5, 91.0,
        90.5, 90.0, 89.5, 89.0, 88.5
    ],
    'fees': [
        200000, 200000, 200000, 200000, 450000,
        125000, 400000, 350000, 150000, 200000,
        150000, 350000, 450000, 200000, 125000,
        450000, 200000, 350000, 150000, 350000
    ],
    'interests_tags': [
        'programming,research,innovation',
        'programming,artificial intelligence,research',
        'programming,research,analytics',
        'programming,innovation,design',
        'programming,entrepreneurship,innovation',
        'design,innovation,research',
        'programming,artificial intelligence,analytics',
        'programming,research,artificial intelligence',
        'programming,design,innovation',
        'programming,research,analytics',
        'programming,design,innovation',
        'programming,management,innovation',
        'programming,entrepreneurship,management',
        'design,innovation,research',
        'programming,artificial intelligence,analytics',
        'programming,research,innovation',
        'design,innovation,research',
        'programming,artificial intelligence,research',
        'design,innovation,research',
        'programming,management,entrepreneurship'
    ]
}

# Create DataFrame
colleges_df = pd.DataFrame(college_data)

# Initialize and fit encoders
course_encoder = LabelEncoder()
location_encoder = LabelEncoder()
course_encoder.fit(colleges_df['course'])
location_encoder.fit(colleges_df['location'])

# Prepare features for the model
def prepare_features():
    X = pd.DataFrame({
        'cutoff_percentage': colleges_df['cutoff_percentage'],
        'course_encoded': course_encoder.transform(colleges_df['course']),
        'location_encoded': location_encoder.transform(colleges_df['location']),
        'interests_score': [1.0] * len(colleges_df)
    })
    return X

# Initialize scaler and model
scaler = StandardScaler()
X = prepare_features()
X_scaled = scaler.fit_transform(X)
model = NearestNeighbors(n_neighbors=5, algorithm='ball_tree')
model.fit(X_scaled)

# Create models directory if it doesn't exist
model_dir = "college_recommendation/models/"
os.makedirs(model_dir, exist_ok=True)

# Save the trained model and related objects
dump(model, f'{model_dir}model.joblib')
dump(scaler, f'{model_dir}scaler.joblib')
dump(course_encoder, f'{model_dir}course_encoder.joblib')
dump(location_encoder, f'{model_dir}location_encoder.joblib')
dump(colleges_df, f'{model_dir}colleges_df.joblib')