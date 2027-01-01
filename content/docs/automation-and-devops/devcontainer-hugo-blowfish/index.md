+++
authors = ["john-fox-maule"]
categories = ["Automation and DevOps"]
date = '2027-01-01T11:02:26Z'
draft = false
heroStyle = "background"
layoutBackgroundHeaderSpace = false
showHero = true
tags = ["Dev Containers", "Hugo", "Blowfish"]
title = 'Development container with Hugo and Blowfish'
+++

I wanted to build a documentation site in an automated way, so i built an development container and after some research i decided to use [Hugo](https://gohugo.io/) as my static site generator with the [Blowfish](https://blowfish.page/) theme which looked awesome with a lot of [shortcodes](https://blowfish.page/docs/shortcodes/) available.

The development container end goal is the following software and extensions automatically installed and the theme configured and then deployed to GitHub Pages.

{{< tabs >}}
{{< tab label="Software" >}}
{{< accordion mode="open" sepearated=false >}}
{{< accordionItem title="Hugo" >}}
Hugo is a popular open-source static site generator
{{< /accordionItem >}}
{{< accordionItem title="The Go Programming Language" >}}
The founddation for Hugo.
{{< /accordionItem >}}
{{< accordionItem title="Node.js" >}}
Can be required by some helper tools for Hugo
{{< /accordionItem >}}
{{< accordionItem title="GitHub CLI" >}}
Takes GitHub to the command line and makes it possible to work with issues and Pull Requests.
{{< /accordionItem >}}
{{< /accordion >}}
{{< /tab >}}

{{< tab label="Extensions for Visual Studio Code" >}}
{{< accordion mode="open" sepearated=false >}}
{{< accordionItem title="GitHub Actions" >}}
I can easily Trigger and open workflow, View job or step logs  using the buttons to the right. 
![GitHub Actions](github-actions.png)
{{< /accordionItem >}}
{{< accordionItem title="GitHub Codespaces" >}}
Using the Remote explorer and choosing **GitHub Codespaces** i can use the power icon to connect.
![GitHub Codespaces](github-codespaces.png "Connect to Codespace...")
{{< /accordionItem >}}
{{< accordionItem title="GitHub Pull Requests" >}}
I can easily work with **Pull Requests** and **Issues** paired together with the GitHUB CLI i can do stuff from commandline for a faster workflow.
![GitHub Pull Requests](github-pull-requests.png)
{{< /accordionItem >}}
{{< /accordion >}}
{{< /tab >}}

{{< /tabs >}}

## Specification
I visited [containers.dev](https://containers.dev/), and looking in the **Available Templates** i decided on the universal one. Heading on to **Available Features** i found that Hugo, The Go Programming Language, Node.js and GitHub CLI was already there. One thing i noticed is that there are several options for Node.js so i choose the one maintained by Dev Container Spec Maintainers.

## Extensions
To obtain the **Unique Identifier** for each extension i went to [Visual Studio Marketplace](https://marketplace.visualstudio.com/VSCode) and looked in the More Info.


## Development Container

The resulting devcontainer and the bootstrap script i wrote in bash to configure the Blowfish theme. The container is ready and i can just launch hugo server.

{{< tabs >}}

    {{< tab label="Development container" >}}

    ```json
    {
      "name": "infravulpes",
      "image": "mcr.microsoft.com/devcontainers/base:ubuntu",
      "hostRequirements": {
        "cpus": 2,
        "memory": "8gb",
        "storage": "32gb"
      },
      "customizations": {
        "vscode": {
          "extensions": [
            "GitHub.vscode-github-actions",
            "GitHub.codespaces",
            "GitHub.vscode-pull-request-github",
            "ms-vscode.remote-explorer"
          ]
        }
      },
      "features": {
        "ghcr.io/devcontainers/features/common-utils:2": {},
        "ghcr.io/prplecake/devcontainer-features/dart-sass:1": {},
        "ghcr.io/devcontainers/features/git:1": {},
        "ghcr.io/devcontainers/features/github-cli:1": {},"ghcr.io/devcontainers/features/go:1": {},
        "ghcr.io/devcontainers/features/hugo:1": {},
        "ghcr.io/devcontainers/features/node:2": {}
      },
      "forwardPorts": [
        1313
      ],
      "portsAttributes": {
        "1313": {
          "label": "Hugo Development Server",
          "onAutoForward": "openBrowserOnce",
          "protocol": "http",
          "requireLocalPort": true
        }
      },
      "postAttachCommand": "bash ./infravulpes.sh",
      "postStartCommand": "git config --global --add safe.directory ${containerWorkspaceFolder}",
      "remoteEnv": {
        "GH_TOKEN": "${localEnv:GH_TOKEN}"
      }
    }
    ```

    {{< /tab >}}

    {{< tab label="Bootstrap" >}}
    Steps described in [Blowfish installation using Hugo](https://blowfish.page/docs/installation/#install-using-hugo)

    ```bash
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
    ```` 
    {{< /tab >}}

{{< /tabs >}}

## Deployment

In order to deploy i just followed the easy instructions here so basic they have written the workflow for me already [Deploy to GitHub Pages](https://gohugo.io/host-and-deploy/deploy-to-github-pages/). They do support to deploy to many different solutions.

## Thanks
I think that Hugo and Blowfish are excellent, combining them with a devcontainer makes it very easy. 

![Hugo](hugo-logo-wide.svg)
{{< keywordList >}}
{{< keyword >}} Easy peasy lemon squeezy. {{< /keyword >}}
{{< /keywordList >}}
