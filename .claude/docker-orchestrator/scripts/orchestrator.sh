#!/bin/bash

# Docker Orchestrator Shell Script for Claude Code Subagent
# Usage: ./orchestrator.sh [command] [options]

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
CONFIG_DIR="$SCRIPT_DIR/../config"
LOG_DIR="$SCRIPT_DIR/../logs"
DATA_DIR="$SCRIPT_DIR/../data"

# Ensure directories exist
mkdir -p "$CONFIG_DIR" "$LOG_DIR" "$DATA_DIR"

# Logging function
log() {
    echo "$(date '+%Y-%m-%d %H:%M:%S') [ORCHESTRATOR] $1" | tee -a "$LOG_DIR/orchestrator.log"
}

# Load agent configurations
load_config() {
    if [[ ! -f "$CONFIG_DIR/agents.csv" ]]; then
        log "ERROR: Configuration file not found: $CONFIG_DIR/agents.csv"
        return 1
    fi

    log "Loading agent configurations from $CONFIG_DIR/agents.csv"
    return 0
}

# Create Docker network if not exists
create_network() {
    local network_name="$1"

    if docker network ls --format "{{.Name}}" | grep -q "^${network_name}$"; then
        log "Network $network_name already exists"
    else
        log "Creating network: $network_name"
        docker network create "$network_name"
    fi
}

# Deploy agent pool
deploy_agent_pool() {
    local agent_id="$1"
    local config_file="$CONFIG_DIR/agents.csv"

    log "Deploying agent pool: $agent_id"

    # Parse configuration for agent
    local config_line=$(grep "^${agent_id}," "$config_file" | head -1)
    if [[ -z "$config_line" ]]; then
        log "ERROR: Agent configuration not found: $agent_id"
        return 1
    fi

    # Extract configuration values (simplified CSV parsing)
    IFS=',' read -r agent_id image_name container_prefix min_instances max_instances cpu_threshold memory_threshold scale_up_cooldown scale_down_cooldown target_response_time resource_limits environment_vars network_name port_mappings health_check_endpoint health_check_interval <<< "$config_line"

    # Create network
    create_network "$network_name"

    # Parse JSON fields (simplified)
    local memory_limit=$(echo "$resource_limits" | sed 's/.*"memory":"\([^"]*\)".*/\1/')
    local cpu_quota=$(echo "$resource_limits" | sed 's/.*"cpu_quota":\([0-9]*\).*/\1/')

    # Deploy minimum instances
    for ((i=0; i<min_instances; i++)); do
        local container_name="${container_prefix}-${i}-$(date +%s)"
        local port_mapping=""

        # Parse port mappings
        if [[ "$port_mappings" != "{}" && "$port_mappings" != "" ]]; then
            local container_port=$(echo "$port_mappings" | sed 's/.*"\([0-9]*\)":"\([0-9]*\)".*/\1/')
            local host_port=$(echo "$port_mapping" | sed 's/.*"\([0-9]*\)":"\([0-9]*\)".*/\2/')
            host_port=$((host_port + i))
            port_mapping="-p ${host_port}:${container_port}"
        fi

        log "Deploying container: $container_name"

        docker run -d \
            --name "$container_name" \
            --network "$network_name" \
            $port_mapping \
            --memory "$memory_limit" \
            --cpus="$((cpu_quota / 100000))" \
            -e AGENT_ID="$agent_id" \
            -e INSTANCE_ID="$i" \
            -e ORCHESTRATOR_MANAGED="true" \
            --restart unless-stopped \
            "$image_name"

        if [[ $? -eq 0 ]]; then
            log "✅ Container deployed successfully: $container_name"
        else
            log "❌ Failed to deploy container: $container_name"
        fi
    done

    log "Agent pool $agent_id deployed with $min_instances instances"
}

# Scale up agent pool
scale_up() {
    local agent_id="$1"
    local config_file="$CONFIG_DIR/agents.csv"

    log "Scaling up agent pool: $agent_id"

    # Get current containers for this agent
    local current_containers=$(docker ps --filter "label=AGENT_ID=$agent_id" --format "{{.Names}}" | wc -l)
    local max_instances=$(grep "^${agent_id}," "$config_file" | cut -d',' -f5)

    if [[ $current_containers -ge $max_instances ]]; then
        log "Cannot scale up $agent_id: already at max instances ($max_instances)"
        return 1
    fi

    # Deploy one additional container
    local config_line=$(grep "^${agent_id}," "$config_file" | head -1)
    IFS=',' read -r agent_id image_name container_prefix min_instances max_instances cpu_threshold memory_threshold scale_up_cooldown scale_down_cooldown target_response_time resource_limits environment_vars network_name port_mappings health_check_endpoint health_check_interval <<< "$config_line"

    local container_name="${container_prefix}-${current_containers}-$(date +%s)"
    local port_mapping=""

    if [[ "$port_mappings" != "{}" && "$port_mappings" != "" ]]; then
        local container_port=$(echo "$port_mappings" | sed 's/.*"\([0-9]*\)":"\([0-9]*\)".*/\1/')
        local host_port=$(echo "$port_mappings" | sed 's/.*"\([0-9]*\)":"\([0-9]*\)".*/\2/')
        host_port=$((host_port + current_containers))
        port_mapping="-p ${host_port}:${container_port}"
    fi

    docker run -d \
        --name "$container_name" \
        --network "$network_name" \
        $port_mapping \
        -e AGENT_ID="$agent_id" \
        -e INSTANCE_ID="$current_containers" \
        -e ORCHESTRATOR_MANAGED="true" \
        --restart unless-stopped \
        "$image_name"

    if [[ $? -eq 0 ]]; then
        log "✅ Scaled up $agent_id: $current_containers -> $((current_containers + 1)) instances"
    else
        log "❌ Failed to scale up $agent_id"
        return 1
    fi
}

# Scale down agent pool
scale_down() {
    local agent_id="$1"
    local config_file="$CONFIG_DIR/agents.csv"

    log "Scaling down agent pool: $agent_id"

    # Get current containers for this agent
    local containers=$(docker ps --filter "label=AGENT_ID=$agent_id" --format "{{.Names}}")
    local current_count=$(echo "$containers" | wc -l)
    local min_instances=$(grep "^${agent_id}," "$config_file" | cut -d',' -f4)

    if [[ $current_count -le $min_instances ]]; then
        log "Cannot scale down $agent_id: already at min instances ($min_instances)"
        return 1
    fi

    # Remove one container (last one)
    local container_to_remove=$(echo "$containers" | tail -1)

    log "Removing container: $container_to_remove"
    docker stop "$container_to_remove"
    docker rm "$container_to_remove"

    if [[ $? -eq 0 ]]; then
        log "✅ Scaled down $agent_id: $current_count -> $((current_count - 1)) instances"
    else
        log "❌ Failed to scale down $agent_id"
        return 1
    fi
}

# Get orchestration status
get_status() {
    log "Generating orchestration status..."

    echo "{"
    echo "  \"timestamp\": \"$(date -Iseconds)\","
    echo "  \"docker_daemon\": {"
    echo "    \"version\": \"$(docker --version | cut -d' ' -f3 | cut -d',' -f1)\","
    echo "    \"containers\": $(docker ps -q | wc -l),"
    echo "    \"running\": $(docker ps --filter "status=running" -q | wc -l)"
    echo "  },"
    echo "  \"agent_pools\": {"

    local first_agent=true
    while IFS=',' read -r agent_id image_name container_prefix min_instances max_instances cpu_threshold memory_threshold scale_up_cooldown scale_down_cooldown target_response_time resource_limits environment_vars network_name port_mappings health_check_endpoint health_check_interval; do
        if [[ "$first_agent" = "true" ]]; then
            first_agent=false
        else
            echo ","
        fi

        local containers=$(docker ps --filter "label=AGENT_ID=$agent_id" --format "{{.Names}}")
        local container_count=$(echo "$containers" | wc -l)

        echo "    \"$agent_id\": {"
        echo "      \"config\": {"
        echo "        \"image\": \"$image_name\","
        echo "        \"min_instances\": $min_instances,"
        echo "        \"max_instances\": $max_instances,"
        echo "        \"cpu_threshold\": $cpu_threshold,"
        echo "        \"memory_threshold\": $memory_threshold,"
        echo "        \"network\": \"$network_name\""
        echo "      },"
        echo "      \"current_instances\": $container_count,"
        echo "      \"containers\": ["

        local first_container=true
        while IFS= read -r container_name; do
            if [[ "$first_container" = "true" ]]; then
                first_container=false
            else
                echo ","
            fi

            local stats=$(docker stats --no-stream --format "{{.CPUPerc}}\t{{.MemUsage}}" "$container_name")
            local cpu_usage=$(echo "$stats" | cut -f1 | sed 's/%//')
            local memory_usage=$(echo "$stats" | cut -f2)

            echo "        {"
            echo "          \"name\": \"$container_name\","
            echo "          \"cpu_usage\": \"$cpu_usage\","
            echo "          \"memory_usage\": \"$memory_usage\""
            echo "        }"
        done <<< "$containers"

        echo "      ]"
        echo "    }"
    done < "$CONFIG_DIR/agents.csv"

    echo "  }"
    echo "}"
}

# Cleanup all orchestration containers
cleanup() {
    log "Cleaning up orchestration containers..."

    local containers=$(docker ps --filter "label=ORCHESTRATOR_MANAGED=true" --format "{{.Names}}")

    if [[ -z "$containers" ]]; then
        log "No orchestration containers to clean up"
        return 0
    fi

    while IFS= read -r container_name; do
        log "Stopping and removing: $container_name"
        docker stop "$container_name" >/dev/null 2>&1
        docker rm "$container_name" >/dev/null 2>&1
    done <<< "$containers"

    log "✅ Cleanup completed"
}

# Main command handler
case "${1:-help}" in
    "deploy")
        if [[ -z "$2" ]]; then
            echo "Usage: $0 deploy <agent_id>"
            exit 1
        fi
        load_config
        deploy_agent_pool "$2"
        ;;
    "scale-up")
        if [[ -z "$2" ]]; then
            echo "Usage: $0 scale-up <agent_id>"
            exit 1
        fi
        load_config
        scale_up "$2"
        ;;
    "scale-down")
        if [[ -z "$2" ]]; then
            echo "Usage: $0 scale-down <agent_id>"
            exit 1
        fi
        load_config
        scale_down "$2"
        ;;
    "status")
        load_config
        get_status
        ;;
    "monitor")
        log "Starting monitoring mode (Ctrl+C to stop)..."
        while true; do
            sleep 10
            load_config
            get_status >> "$LOG_DIR/status-monitor.log"
        done
        ;;
    "cleanup")
        cleanup
        ;;
    "help"|*)
        echo "Docker Orchestrator - Container Management for Claude Code"
        echo ""
        echo "Usage: $0 <command> [options]"
        echo ""
        echo "Commands:"
        echo "  deploy <agent_id>     Deploy agent pool with minimum instances"
        echo "  scale-up <agent_id>    Scale up agent pool by one instance"
        echo "  scale-down <agent_id>  Scale down agent pool by one instance"
        echo "  status                Show orchestration status"
        echo "  monitor               Start continuous monitoring"
        echo "  cleanup               Stop and remove all orchestration containers"
        echo "  help                  Show this help message"
        echo ""
        echo "Available Agents:"
        if [[ -f "$CONFIG_DIR/agents.csv" ]]; then
            cut -d',' -f1 "$CONFIG_DIR/agents.csv" | tail -n +2
        fi
        ;;
esac