#!/usr/bin/env bash
set -o errexit -o nounset -o pipefail
readonly repo="$(cd "$(dirname "$0")" && pwd)"
source "${repo}/scripts/lib/common-functions.sh"
readonly nvmrc_node_version=$(cat "$repo/.nvmrc")

function main {
  local -r env=$(parse_env_from_script_name)

  case "${env}" in
    "dev" | "qa" | "prod" | "util")
      deploy "${env}"
      ;;
    *)
      fatal "Unknown env $env"
      ;;
  esac
}

function deploy {
  local -r env="$1"
  require_docker
  init_nodejs
  pnpm_ci
  if [ "${env}" == "util" ]; then
    deploy_util
  else
    deploy_env "${env}"
  fi
}

function deploy_util {
  bootstrap_cdk
  export_aws_credentials "util"
  pnpm exec cdk --app "pnpm exec ts-node ${repo}/src/cdk-app-util.ts" deploy --require-approval never --all
}

function deploy_env {
  local -r env="$1"

  if ! is_running_on_codebuild; then
    export_aws_credentials "util"
    local -r accountId=$(get_aws_account_id_of_env "${env}")
    local -r region=$(get_aws_region_of_env "${env}")
    export CDK_DEPLOY_TARGET_ACCOUNT=${accountId}
    export CDK_DEPLOY_TARGET_REGION=${region}
  fi
  login_to_docker_if_possible
  ENV="${env}" pnpm exec cdk --app "pnpm exec ts-node ${repo}/src/cdk-app.ts" deploy --require-approval never --all
}

function bootstrap_cdk {
  export_aws_credentials "util"
  util_account_id=$(get_aws_account_id_of_env "util")
  region=$(get_aws_region_of_env "util")
  info "Bootstrapping CDK for util account ${util_account_id}/${region}"
  pnpm exec cdk bootstrap aws://${util_account_id}/${region}

  for e in dev qa prod; do
    export_aws_credentials "util"
    account_id=$(get_aws_account_id_of_env ${e})
    region=$(get_aws_region_of_env ${e})
    export_aws_credentials "${e}"
    info "Setting up CDK deployment target policy for env ${e}"
    setup_cdk_deployment_target_policies
    info "Bootstrapping CDK for env ${e} at ${account_id}/${region}"
    pnpm exec cdk bootstrap aws://${account_id}/${region} \
      --trust ${util_account_id} \
      --trust-for-lookup ${util_account_id} \
      --cloudformation-execution-policies "arn:aws:iam::${account_id}:policy/CDKDeploymentTargetPermissions"
  done
}

function setup_cdk_deployment_target_policies {
  pnpm exec ts-node "${repo}/src/setup-cdk-deployment-target-policy.ts"
}

function get_aws_region_of_env {
  local -r env=$1
  get_env_specific_param ${env} region
}

function get_aws_account_id_of_env {
  local -r env=$1
  get_env_specific_param ${env} account_id
}

function get_env_specific_param {
  local -r env=$1
  local -r param=$2
  if ! is_running_on_codebuild; then
    export_aws_credentials "util"
  fi
  aws ssm get-parameter --name "/envs/${env}/${param}" --query Parameter.Value --output text
}

function get_aws_account_id {
  aws sts get-caller-identity --query Account --output text
}

function pnpm_ci {
  require_command pnpm
  if [ ! -f "package.json" ]; then
    fatal "package.json is missing"
  fi
  pnpm ci
}

function init_nodejs {
  if node_is_installed; then
    local -r current_node_version=$(node -v)
    if major_and_minor_version_match "$nvmrc_node_version" "$current_node_version"; then
      info "Using installed node $current_node_version"
    else
      install_nodejs_via_nvm "$nvmrc_node_version"
    fi
  else
    install_nodejs_via_nvm "$nvmrc_node_version"
  fi
  corepack enable
}

function node_is_installed {
  command -v node &> /dev/null
}

function major_and_minor_version_match {
  local -r left=$(major_and_minor_version_from "$1")
  local -r right=$(major_and_minor_version_from "$2")
  [ "$left" == "$right" ]
}

function major_and_minor_version_from {
  local -r version="$1"
  echo -n "$version" | cut -f 1-2 -d '.'
}

function install_nodejs_via_nvm {
  info "Using node ${nvmrc_node_version} via nvm"
  export NVM_DIR="${NVM_DIR:-$HOME/.cache/nvm}"
  set +o errexit
  source "$repo/scripts/nvm.sh"
  nvm use "${nvmrc_node_version}" || nvm install "${nvmrc_node_version}"
  set -o errexit
}

main "$@"
