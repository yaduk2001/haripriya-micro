import pandas as pd
import numpy as np
from sklearn.model_selection import train_test_split
from sklearn.preprocessing import StandardScaler, LabelEncoder
from sklearn.ensemble import RandomForestClassifier
import tensorflow as tf
import json

# Create sample training data
def create_training_data():
    np.random.seed(42)
    n_samples = 1000
    
    data = {
        'course': np.random.choice([
            'Computer Science', 'Mechanical Engineering', 'Electrical Engineering',
            'Civil Engineering', 'Information Technology', 'Electronics',
            'Chemical Engineering', 'Biotechnology'
        ], n_samples),
        'location': np.random.choice([
            'North India', 'South India', 'East India', 'West India', 'Central India'
        ], n_samples),
        'percentage': np.random.uniform(60, 100, n_samples),
        'interests': [
            np.random.choice([
                'Programming', 'Research', 'Design', 'Analytics',
                'Management', 'Innovation', 'Entrepreneurship', 'Artificial Intelligence'
            ], np.random.randint(1, 4)).tolist()
            for _ in range(n_samples)
        ],
        'placement_rate': np.random.uniform(60, 100, n_samples),
        'research_score': np.random.uniform(50, 100, n_samples),
        'fees': np.random.uniform(50000, 500000, n_samples)
    }
    
    return pd.DataFrame(data)

# Prepare features
def prepare_features(df):
    # Encode categorical variables
    le_course = LabelEncoder()
    le_location = LabelEncoder()
    
    # Transform features
    X = pd.DataFrame({
        'course': le_course.fit_transform(df['course']),
        'location': le_location.fit_transform(df['location']),
        'percentage': df['percentage'],
        'placement_rate': df['placement_rate'],
        'research_score': df['research_score'],
        'fees': df['fees']
    })
    
    # Add interest features
    all_interests = set()
    for interests in df['interests']:
        all_interests.update(interests)
    
    for interest in all_interests:
        X[f'interest_{interest}'] = df['interests'].apply(lambda x: 1 if interest in x else 0)
    
    return X, le_course, le_location, list(all_interests)

# Create and train the model
def train_model():
    # Generate training data
    df = create_training_data()
    
    # Prepare features
    X, le_course, le_location, interests = prepare_features(df)
    
    # Create target variable (simplified for demo)
    y = (df['placement_rate'] > 80) & (df['research_score'] > 70)
    
    # Split data
    X_train, X_test, y_train, y_test = train_test_split(X, y, test_size=0.2, random_state=42)
    
    # Scale features
    scaler = StandardScaler()
    X_train_scaled = scaler.fit_transform(X_train)
    X_test_scaled = scaler.transform(X_test)
    
    # Train model
    model = tf.keras.Sequential([
        tf.keras.layers.Dense(64, activation='relu', input_shape=(X_train.shape[1],)),
        tf.keras.layers.Dropout(0.2),
        tf.keras.layers.Dense(32, activation='relu'),
        tf.keras.layers.Dense(16, activation='relu'),
        tf.keras.layers.Dense(1, activation='sigmoid')
    ])
    
    model.compile(optimizer='adam', loss='binary_crossentropy', metrics=['accuracy'])
    model.fit(X_train_scaled, y_train, epochs=10, batch_size=32, validation_split=0.2)
    
    # Save model and metadata
    model.save('assets/college_predictor_model')
    
    # Save encoders and scaler
    metadata = {
        'courses': le_course.classes_.tolist(),
        'locations': le_location.classes_.tolist(),
        'interests': interests,
        'feature_names': X.columns.tolist()
    }
    
    with open('assets/model_metadata.json', 'w') as f:
        json.dump(metadata, f)
    
    return model, scaler, metadata

if __name__ == '__main__':
    model, scaler, metadata = train_model()
    print("Model and metadata saved successfully!") 