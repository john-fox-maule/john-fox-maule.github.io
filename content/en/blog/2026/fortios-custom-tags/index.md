+++
date = '2026-12-14T06:00:00+01:00'
draft = false
title = 'FortiOS Custom Tags'
author = "[John Fox Maule](https://github.com/john-fox-maule)"
categories = ["Networking"]
tags = ["Fortinet", "FortiOS 8.0"]
[[resources]]
  src = "**.{png,jpg}"
+++

## Purpose and use of custom tags

FortiOS 8.0 introduced custom tags which is a really cool, usefull and powerfull feature. It allows you to create [dynamic address groups](#create-address-groups) based on the [tags](#creating-tags) and to use them in policies as source and /or destination. You can also add tags to policies this make it easy to [filter](#filter-policies-based-on-tags).

The following objects can have custom tags assigned:
- Firewall address and address groups (IPv4 and IPv6)
- Proxy address and address groups
- Multicast addresses (IPv4 and IPv6)
- Firewall policy
- NGFW security policy
- Multicast policy
- DoS policy
- Local-in policy
- Central SNAT mapping
- Proxy policy

## Creating tags

1. Navigate to Policy & Objects > Tags
2. Create new or edit existing ones

![Tags](featured-tags.png)

## Create address group(s)

1. Navigate to Policy & Objects > Addresses > Address Group

![Address Group](address-group.png)

2. Create new.
3. Set the Type to **Dynamic Tag**
4. Add Member(s)

![New Address Group](new-address-group.png)

## Tag addresses

1. Navigate to Policy & Objects > Addresses

![Addresses](addresses.png)

2. Create new
3. Add the **Tags**

![New Address](new-address.png)

## Firewall Policy

1. Navigate to Policy & Objects > Firewall Policy

![Firewall Policy](firewall-policy.png)

2. Create a new policy
3. Use the [address group(s)](#create-address-groups) that you created earlier in the **source** or **destination**.

![New Firewall Policy](create-new-policy.png)

## Filter policies based on tags

1. Navigate to System > Feature Visbility
2. Enable **Policy Tagging**

![Policy Tagging](policy-tagging.png)
 
3. Create a firewall [policy](#firewall-policy)
4. Scroll down to Logging Options
5. Add the [Tags](#creating-tags) that you created earlier.

![Logging Options](logging-options.png)

6. Navigate to Policy & Objects > Firewall Policy
7. Use the filter button on the Tags column to filter for relevant tag(s).

![Firewall Policy Tags Filtering](firewall-policy-tags-filtering.png)



