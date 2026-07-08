pipeline {
    agent any
    stages {
        stage('Checkout Code From Git') {
            steps {
                git branch: 'main', url: 'https://github.com/your-repo/automation-tests.git'
            }
        }
        stage('Run Test Automate') {
            steps {
                sh 'pytest tests/ --junitxml=reports/result.xml'
            }
        }
        stage('Send Result To Jenkins') {
            steps {
                junit 'reports/result.xml'
            }
        }
    }
}