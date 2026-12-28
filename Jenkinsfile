
pipeline {

    agent any

    environment {
        DOCKER_USER = 'shrutijauhari9822'
        IMAGE_NAME = 'petclinic'
        IMAGE_TAG = "${BUILD_NUMBER}"
    }

    stages {

        stage('Git Checkout') {
            steps {
                checkout scm
            }
        }

        stage('Maven Build') {
            steps {
                sh 'mvn clean package'
            }
        }
        stage('SonarQube Analysis') {
            steps {
                withSonarQubeEnv('SonarQube') {
                    sh '''
                    mvn sonar:sonar \
                    -Dsonar.projectKey=petclinic \
                    -Dsonar.projectName=PetClinic
                    '''
                }
            }
        }
        stage('Docker Build') {
            steps {
                sh '''
                docker build -t $DOCKER_USER/$IMAGE_NAME:$IMAGE_TAG .
                '''
            }
        }

        stage('Docker Login and Push') {
            steps {
                withCredentials([
                    usernamePassword(
                        credentialsId: 'dockerhub-credentials',
                        usernameVariable: 'DOCKER_USERNAME',
                        passwordVariable: 'DOCKER_PASSWORD'
                    )
                ]) {
                    sh '''
                    echo "$DOCKER_PASSWORD" | docker login \
                    -u "$DOCKER_USERNAME" --password-stdin

                    docker push $DOCKER_USER/$IMAGE_NAME:$IMAGE_TAG

                    docker logout
                    '''
                }
            }
        }

        stage('Kubernetes Deploy') {
            steps {
                sh '''
                kubectl set image deployment/petclinic-deployment \
                petclinic=$DOCKER_USER/$IMAGE_NAME:$IMAGE_TAG

                kubectl rollout status deployment/petclinic-deployment
                '''
            }
        }
    }

    post {
        success {
            echo 'Build and deployment successful!'
        }

        failure {
            echo 'Pipeline failed. Check console output.'
        }
    }
}
