pipeline {
    agent any

    environment {
        IMAGE_NAME = "docker-jenkins-lab"
        TAG = "latest"
    }

    stages {

        stage('Checkout Code') {
            steps {
                checkout([$class: 'GitSCM', branches: [[name: '*/main']], userRemoteConfigs: [[url: 'https://github.com/roshan-poudhyal/docker-jenkins-lab.git']]])
            }
        }

        stage('Build Docker Image') {
            steps {
                sh "docker build -t ${IMAGE_NAME}:${TAG} ."
            }
        }

        stage('Show Docker Images') {
            steps {
                sh 'docker images'
            }
        }

    }

    post {
        success {
            echo 'Docker image built successfully'
        }
        failure {
            echo 'Docker image build failed'
        }
    }
}
