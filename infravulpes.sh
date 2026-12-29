#!/bin/bash

toplevel=`git rev-parse --show-toplevel`
content="$toplevel/content"

# Have module been initialized.
if ! [ -f "$toplevel/go.mod" ]; then
  echo "Initializing Hugo..."
  module=`git config --get remote.origin.url | sed -E 's/https\:\/\///g;s/.git//g'`
  hugo mod init $module
  hugo mod tidy
else
  echo "Checking for updates..."
  hugo mod get -u
fi

# Build
if ! [ -f $toplevel/.hugo_build.lock ]; then
  echo "Creating site..."
  hugo new site . --force
fi

# Check for default config files.
configurations=("hugo.toml" "languages.en.toml" "markup.toml" "menus.en.toml" "params.toml")
for configuration in ${configurations[@]}; do
  if ! [ -f $toplevel/config/_default/$configuration ]; then
    wget https://github.com/nunocoracao/blowfish/releases/latest/download/config-default.zip -O /tmp/config-default.zip
    break
  fi
done

# Create missing default config files.
if [ -f /tmp/config-default.zip ]; then
  echo "Initializing theme configuration files..."
  unzip -n -d $toplevel /tmp/config-default.zip
  rm /tmp/config-default.zip
fi

# Configuration files are organized in the config directory.
if [ -f $toplevel/hugo.toml ]; then
  rm $toplevel/hugo.toml
fi

# Create landing page.
if ! [ -f $content/_index.md ]; then
  hugo new content _index.md
  
  # Change draft
  sed -e "s/draft = true/draft = false/g" -i $content/_index.md

  # Hero
  sed -i "/draft =/a heroCaption = 'InfraVulpes'" $content/_index.md
  sed -i "/draft =/a heroImage = 'images/infravulpes.jpg'" $content/_index.md
  sed -i "/draft =/a heroLead = 'May the Network be with you.'" $content/_index.md

  # Change title
  sed -e "s/title = ''/title = 'Built for humans.'/g" -i $content/_index.md

  # heroButtons
  sed -i "/title =/a [[heroButtons]]" $content/_index.md
  sed -i "/[[heroButtons]]/a url = '/docs/'" $content/_index.md
  sed -i "/[[heroButtons]]/a label = 'Explore the docs'" $content/_index.md
fi

# Create core pages.
cores=("authors" "categories" "docs" "tags")
for core in "${cores[@]}"; do
  if ! [ -f $content/$core/_index.md ]; then
    hugo new $core/_index.md

    # Change draft
    sed -e "s/draft = true/draft = false/g" -i $content/$core/_index.md

    # Fix Documentation title.
    if [ $core == "docs" ]; then
      sed -e "s/Docs/Documentation/g" -i $content/docs/_index.md
    fi
  fi
done

# Create authors.
authors=("john-fox-maule")
for author in "${authors[@]}"; do
  if ! [ -f $content/authors/$author/_index.md ]; then
    hugo new content $content/authors/$author/_index.md

    # Change draft.
    sed -e "s/draft = true/draft = false/g" -i $content/authors/$author/_index.md
  fi
done

# Create infrastructure pillars.
declare -A leads=(
  ["automation-and-devops"]="Engineering Infrastructure Through Code"
  ["cloud-and-platforms"]="Building the Foundation for Modern IT"
  ["compute-and-virtualization"]="Powering Modern Workloads"
  ["governance-and-architecture"]="Establishing Standards for Sustainable Infrastructure"
  ["networking-and-connectivity"]="Connecting the Digital World"
  ["operations-and-monitoring"]="Maintaining Reliability Through Operational Excellence"
  ["security-and-identity"]="Building Trust into Every Layer"
  ["storage-and-data"]="Protecting and Delivering Critical Information"
)
declare -A pillars=(
  ["automation-and-devops"]='["Bicep", "CI/CD", "Dev Containers", "Docker", "GitHub", "PowerShell"]'
  ["cloud-and-platforms"]='["Cloud", "Azure", "Containers", "Hypervisors", "Platforms", "Virtualization"]'
  ["compute-and-virtualization"]='["Servers"]'
  ["governance-and-architecture"]='["Asset Management", "Change Management", "Compliance", "ITIL"]'
  ["networking-and-connectivity"]='["DNS", "DHCP", "Firewall", "Routing", "Switching", "VPN"]'
  ["operations-and-monitoring"]='["Alerting", "Logging", "Monitoring", "Operations"]'
  ["security-and-identity"]='["Active Directory", "Microsoft Entra ID"]'
  ["storage-and-data"]='["Backup", "NAS", "SAN"]'
)

declare -A weights=(
  ["automation-and-devops"]="10"
  ["cloud-and-platforms"]="20"
  ["compute-and-virtualization"]="30"
  ["governance-and-architecture"]="40"
  ["networking-and-connectivity"]="50"
  ["operations-and-monitoring"]="60"
  ["security-and-identity"]="70"
  ["storage-and-data"]="80"
)

for pillar in ${!pillars[@]}; do
  if ! [ -f $content/docs/$pillar/_index.md ]; then
    hugo new content docs/$pillar/_index.md

    # Change draft.
    sed -e "s/draft = true/draft = false/g" -i $content/docs/$pillar/_index.md

    # Configure tags.
    sed -i "/draft =/a tags = ${pillars[$pillar]}" $content/docs/$pillar/_index.md

    # Configure weight.
    sed -i "/title =/a weight = ${weights[$pillar]}" $content/docs/$pillar/_index.md

    # Add leads.
    sed -i '$a\{{< lead >}}' $content/docs/$pillar/_index.md
    sed -i "\$a\  ${leads[$pillar]}" $content/docs/$pillar/_index.md
    sed -i '$a\{{< /lead >}}' $content/docs/$pillar/_index.md

    # Fix DevOps spelling.
    if [ $pillar == "automation-and-devops" ]; then
      sed -e "s/Devops/DevOps/g" -i $content/docs/automation-and-devops/_index.md
    fi
  fi
done
