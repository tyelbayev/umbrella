pipeline {
  agent any
  options { timestamps() }
  environment {
    NAMESPACE = 'dev'
  }
  stages {
    stage('Helm deps') {
      steps {
        sh '''
          helm repo add prometheus-community https://prometheus-community.github.io/helm-charts
          helm repo add grafana https://grafana.github.io/helm-charts
          helm repo add elastic https://helm.elastic.co
          helm repo update
          helm dependency build .
        '''
      }
    }
    stage('Deploy umbrella') {
      steps {
        sh '''
          helm upgrade --install bank-obs . -n ${NAMESPACE} --create-namespace \
            -f values.yaml
        '''
      }
    }
    stage('Tag v4.0') {
      when { branch 'main' }
      steps {
        sh '''
          git config user.email "ci@example.com"
          git config user.name "CI"
          git tag -f v4.0
          git push origin v4.0 --force
        '''
      }
    }
  }
}
