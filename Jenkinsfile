// MIT License
//
// Copyright (C) 2026 The Little Hackers.  All rights reserved.
//
// Permission is hereby granted, free of charge, to any person obtaining
// a copy of this software and associated documentation files (the
// "Software"), to deal in the Software without restriction, including
// without limitation the rights to use, copy, modify, merge, publish,
// distribute, sublicense, and/or sell copies of the Software, and to
// permit persons to whom the Software is furnished to do so, subject to
// the following conditions:
//
// The above copyright notice and this permission notice shall be
// included in all copies or substantial portions of the Software.
//
// THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND,
// EXPRESS OR IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF
// MERCHANTABILITY, FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT.
// IN NO EVENT SHALL THE AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY
// CLAIM, DAMAGES OR OTHER LIABILITY, WHETHER IN AN ACTION OF CONTRACT,
// TORT OR OTHERWISE, ARISING FROM, OUT OF OR IN CONNECTION WITH THE
// SOFTWARE OR THE USE OR OTHER DEALINGS IN THE SOFTWARE.

// @require:
//   [Docker Commons](https://plugins.jenkins.io/docker-commons/): API
//   plugin, which provides the common shared functionality for various
//   Docker-related plugins.
//
// @require:
//   [Docker Pipeline](https://plugins.jenkins.io/docker-workflow/):
//   Jenkins plugin which allows building, testing, and using Docker
//   images from Jenkins Pipeline projects.

pipeline {
    agent {
        label 'docker'
    }

    options {
        // Disallow concurrent executions of the pipeline.  This
        // prevents simultaneous building and pushing of the image.
        disableConcurrentBuilds()
    }

    environment {
        // The hostname of the registry that our Docker images are pushed
        // to, i.e., GitHub Container Registry.
        DOCKER_REGISTRY_HOSTNAME = 'ghcr.io'

        // The identifier of the registry account that our Docker images
        // are pushed to, i.e., the GitHub organization.  It MUST be
        // lowercase.
        DOCKER_REGISTRY_ID = 'the-little-hackers'

        // The name of the repository in which the different versions of
        // our Docker image are stored.
        DOCKER_REPOSITORY_NAME = 'memcached'

        // The Jenkins credentials to push our Docker image to our Docker
        // registry.  They are of kind "Username with password": a GitHub
        // username, and a personal access token (classic) of this user
        // with the scope `write:packages`.
        JENKINS_DOCKER_REGISTRY_CREDENTIALS_ID = 'tlh_ghcr_devops_credentials'
    }

    parameters {
        string(
            description: '''
                Enter the version of Memcached to derive from (e.g., 1.6.45).
            ''',
            defaultValue: '1.6.45',
            name: 'MEMCACHED_VERSION'
        )
    }

    stages {
        stage('Build Docker Image') {
            steps {
                script {
                    // Define the name and tag of the Docker image to
                    // build in the `name:tag` format:
                    //
                    //     <registry-hostname>/<registry-id>/<repository-name>:<tag-name>
                    env.DOCKER_IMAGE_NAME = "${env.DOCKER_REGISTRY_HOSTNAME}/${env.DOCKER_REGISTRY_ID}/${env.DOCKER_REPOSITORY_NAME}"
                    env.DOCKER_IMAGE_TAG = "${params.MEMCACHED_VERSION}"
                }

                echo("Building the Docker image \"${env.DOCKER_IMAGE_NAME}:${env.DOCKER_IMAGE_TAG}\"...")

                // Build the Docker image.
                sh(
                    returnStdout: false,
                    script: """
                        docker image build \
                            --build-arg MEMCACHED_VERSION=${env.DOCKER_IMAGE_TAG} \
                            --file ${env.WORKSPACE}/Dockerfile \
                            --no-cache \
                            --platform=linux/amd64 \
                            --tag ${env.DOCKER_IMAGE_NAME}:${env.DOCKER_IMAGE_TAG} \
                            --tag ${env.DOCKER_IMAGE_NAME}:latest \
                            .
                    """
                )
            }
        }

        stage('Push Docker Image') {
            steps {
                script {
                    // Push the Docker image to its repository.
                    docker.withRegistry("https://${env.DOCKER_REGISTRY_HOSTNAME}", "${env.JENKINS_DOCKER_REGISTRY_CREDENTIALS_ID}") {
                        sh("docker push ${env.DOCKER_IMAGE_NAME}:${env.DOCKER_IMAGE_TAG}")
                        sh("docker push ${env.DOCKER_IMAGE_NAME}:latest")
                    }
                }
            }
        }
    }

    post {
        // Clean up the Jenkins workspace after the build process
        // completes or fails.
        always {
            sh("docker logout ${env.DOCKER_REGISTRY_HOSTNAME}")

            echo("Cleaning up Jenkins workspace...")
            deleteDir()

            // Delete the `@tmp` and `@script` directories which get
            // generated at run-time.  Over time, this leads to Jenkins
            // pipelines taking up disk space across Jenkins agents.
            //
            // @note: The function `deleteDir` only deletes the current
            //   directory, not these generated directories (cf.
            //   https://issues.jenkins.io/browse/JENKINS-41805).
            dir("${env.WORKSPACE}@tmp") {
                deleteDir()
            }

            dir("${env.WORKSPACE}@script") {
                deleteDir()
            }

            // Delete the Docker images created on the Jenkins agent.
            // The `|| true` keeps the clean-up from failing when the
            // pipeline stopped before the images were built.
            sh("docker image rmi --force ${env.DOCKER_IMAGE_NAME}:${env.DOCKER_IMAGE_TAG} || true")
            sh("docker image rmi --force ${env.DOCKER_IMAGE_NAME}:latest || true")
        }
    }
}
