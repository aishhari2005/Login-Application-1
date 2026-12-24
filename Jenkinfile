pipeline {
    agent any
    stages {
        stage('Checkout') {
            steps {
                checkout scm
            }
        }
        stage('Build') {
            steps {
                sh 'docker build -t login-app:$BUILD_NUMBER .'
            }
        }
        stage('Deploy') {
            steps {
                sh '''
                    docker rm -f login-jenkins || true
                    docker run -d --name login-jenkins \
                      -p 8081:80 login-app:$BUILD_NUMBER
                '''
            }
        }
        stage('Verify') {
            steps {
                sh 'curl -fsS --retry 5 --retry-delay 1 http://localhost:8081/ > /dev/null'
            }
        }
    }
}