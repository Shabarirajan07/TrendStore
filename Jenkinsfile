pipeline {
    agent any

    environment {
        DOCKER_IMAGE = 'shabarirajan/trendstore'
        AWS_REGION   = 'ap-south-1'
        EKS_CLUSTER  = 'trendstore-eks'
    }

    stages {
        stage('Checkout') {
            steps {
                checkout scm
            }
        }

        stage('Build Docker Image') {
            steps {
                sh '''
                    docker build -t ${DOCKER_IMAGE}:${BUILD_NUMBER} .
                    docker tag ${DOCKER_IMAGE}:${BUILD_NUMBER} ${DOCKER_IMAGE}:latest
                '''
            }
        }

        stage('Push to Docker Hub') {
            steps {
                withCredentials([usernamePassword(
                    credentialsId: 'dockerhub-credentials',
                    usernameVariable: 'DOCKER_USER',
                    passwordVariable: 'DOCKER_PASS'
                )]) {
                    sh '''
                        echo "$DOCKER_PASS" | docker login \
                            -u "$DOCKER_USER" --password-stdin
                        docker push ${DOCKER_IMAGE}:${BUILD_NUMBER}
                        docker push ${DOCKER_IMAGE}:latest
                        docker logout
                    '''
                }
            }
        }

        stage('Deploy to EKS') {
            steps {
                sh '''
                    aws eks update-kubeconfig \
                        --region ${AWS_REGION} \
                        --name ${EKS_CLUSTER}

                    kubectl apply -f k8s/deployment.yaml
                    kubectl apply -f k8s/service.yaml

                    kubectl set image deployment/trendstore \
                        trendstore=${DOCKER_IMAGE}:${BUILD_NUMBER}

                    kubectl rollout status deployment/trendstore \
                        --timeout=180s
                '''
            }
        }
    }

    post {
        success {
            echo 'TrendStore deployment completed successfully!'
        }
        failure {
            echo 'TrendStore pipeline failed. Check the logs.'
        }
    }
}
