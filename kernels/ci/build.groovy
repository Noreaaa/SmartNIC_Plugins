// SPDX-License-Identifier: Apache-2.0
// X-SPDX-Copyright-Text: (c) Copyright 2021 Xilinx, Inc.

@Library('ci-cd-tools') _

vivado_env = '/proj/xbuilds/2021.1_daily_latest/installs/lin64/Vivado/2021.1/settings64.csh'
// Only used by rfc781demo plugin
vitis_env = '/proj/xbuilds/2021.1_daily_latest/installs/lin64/Vitis/2021.1/settings64.csh'

// Add plugins here that are broken and should not be built
broken_plugins = [
]

platforms = [XPFM_FILE_2LV, XPFM_FILE_2L]

def csh(command) {
    script="""#!/bin/csh -x
             |sed 's/\\\$_\\>/source ${vitis_env.replace('/', '\\/')}/g' ${vitis_env} | source /dev/stdin
             |sed 's/\\\$_\\>/source ${vivado_env.replace('/', '\\/')}/g' ${vivado_env} | source /dev/stdin
             |${command}""".stripMargin()
    sh script
}


def upload_to_artifactory(local_path, repo_dir, name, extn, props) {
    if(env.CICD_PUSH_TO_ARTIFACTORY == '1') {
        repo_path = "smartnic/plugins/${repo_dir}/${name}/${BUILD_NUMBER}/${name}-${BUILD_NUMBER}.${extn}"
        props_arg = props.collectMany { key, value -> ["${key}=${value}"] }.join(';')
        sh "jfrog-cli rt u ${local_path} ${repo_path} --props=\"${props_arg}\""
    }
}


def platform_short_name(String platform) {
    def platform_name = platform.split('/').last().split('[.]').first()
    def match = (platform_name =~ ~/(2lv|2l)_.*_(\d*)/)
    return match ? "${match[0][2]}-${match[0][1]}" : platform_name
}


def build_xclbin(String plugin, props, String platform) {
    def plugin_dir = "example_plugins/${plugin}"
    def make_cmd = "make PLUGIN=${plugin_dir} XPFM_FILE=${platform} xclbin"
    csh "scl enable llvm-toolset-7.0 '${make_cmd}'"
    def platform_name = platform.split('/').last().split('[.]').first()
    def local_path = "${plugin_dir}/build/${plugin}.xclbin"
    upload_to_artifactory(local_path, "nic_bins/${platform_name}", plugin, "xclbin", props)
}


def build_host_app(String plugin, props) {
    def plugin_dir = "example_plugins/${plugin}"
    sh "make PLUGIN=${plugin_dir} ONLOAD_TREE=${env.WORKSPACE}/build/onload host"
    def tarball = "${env.WORKSPACE}/build/${plugin}-host.tgz"
    dir("${plugin_dir}/build") {
        sh "rm -rf obj"
        sh "tar -czvf ${tarball} *"
    }
    upload_to_artifactory(tarball, "host_bins/rhel8", plugin, "tgz", props)
}

artifact_properties = [onload_vcs_commit: "UNKNOWN", pdk_vcs_commit: "UNKNOWN"]

with_claim {
    timeout(time: 24, unit: 'HOURS') {
        node('master') {
            stage('Checkout') {
                scm_vars = checkout scm
                artifact_properties["pdk_vcs_commit"] = scm_vars.GIT_COMMIT
                dir('build/onload') {
                    scm_vars = checkout([
                        $class: 'GitSCM',
                        poll: false,
                        changelog: false,
                        userRemoteConfigs: [[url: 'git@github.com:Xilinx-CNS/onload.git']],
                    ])
                    artifact_properties["onload_vcs_commit"] = scm_vars.GIT_COMMIT
                }
                stash name: 'workspace'
            }
            stage('Identify plugins') {
                plugins = sh(script: "ls ${env.WORKSPACE}/example_plugins", returnStdout: true).split()
                plugins -= broken_plugins
                host_plugins = []
                plugins.each { plugin ->
                    rc = sh(script: "ls example_plugins/${plugin}/host", returnStatus: true)
                    if( rc == 0 )
                        host_plugins.add(plugin)
                }
            }
        }

        node('virtblk_build') {
            deleteDir()
            unstash 'workspace'
            stage('Onload build') {
                dir('build/onload/scripts') {
                    sh "./onload_build --user"
                }
            }
            stage('Host apps') {
                jobs = [:]
                host_plugins.each { plugin ->
                    jobs[plugin] = {
                        build_host_app(plugin, artifact_properties)
                    }
                }
                parallel jobs
            }
        }

        stage('XCLBINs') {
            jobs = [:]
            plugins.each { plugin ->
                platforms.each { platform ->
                    job_name = plugin + ':' + platform_short_name(platform)
                    jobs[job_name] = {
                        node('plugin-build') {
                            deleteDir()
                            unstash 'workspace'
                            try {
                                build_xclbin(plugin, artifact_properties, platform)
                            }
                            finally {
                                archiveArtifacts(artifacts: '**/*.log', allowEmptyArchive: true)
                            }
                        }
                    }
                }
            }
            parallel jobs
        }
    }
}
