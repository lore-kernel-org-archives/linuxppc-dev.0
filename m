Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF147606A322
	for <linuxppc-dev@archiver.kernel.org>; Thu,  3 Dec 2026 19:01:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=GK90ZJtn
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jgP9J42nkz2xlY;
	Fri, 04 Dec 2026 06:01:08 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=198.175.65.15
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796324468;
	cv=none; b=iuoob+pN++FOlM9zU8HrsrS28btu+eh0L3trW0lhhGkE4hAWP68TPY0F6sw4E44vR2FO1vIOz8Zu2vseDMFMWhwd/MIrQPDvukl7MIZMBUn99Ld+EJr5PJdBYTSaseipGa2PqF8gf7UDBLlkiOePjFtMmU6i6fUQcMvP+IjVpnrkJeI89Efr8hN1PxECe6w43eJLPQlmaObNrMUXd5JB0udzrN76iSrDF4zeLQta/+7WSypGOXaoNiGHclnssyFRIvJorVGET/7E5VXqcErBqthcWZrdILugMdyaQRcjEq6C2lP/3Rw4NxgdJEblUG1kbi7O2Wp18RCov6SgSFZz8g==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796324468; c=relaxed/relaxed;
	bh=tn1RjEY6SnisUAUH9qRUtNZ1U8aD0u1WLvPyEgJ/i3s=;
	h=Message-ID:Date:MIME-Version:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type; b=PnYaqdMgUJKuyrpTI+HypnYGx7Vz3yO3fQiFgvo+uc8PA1s8VTVbbRW/8z2Kpb5NR+fPp8U18aj35fURuWDPAmaweGnkIlmzKvefv5+uQC6lmn90oxF+eiKNvNkxRZxtKoxeXL9TG8B4gF2Vyl02P2Z/5dCutHLIirb73Pcf2c9QGwGnLrkn6x8xQY0ajm+J/ZVa/isQbFZpfnMAO19TJUiS0hw24C1hv61P5g4AFS/Dbzx2f4Gl+Gga/uGxbhPZIz7/OpLse3uoBdgHUdVYtw1uanPGuJKQl7aO2QHyhlzjehfMt+e0VmhCELsdMpWtAtI1YLPniKV1SCgDQv74jQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com; dkim=pass (2048-bit key; unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=GK90ZJtn; dkim-atps=neutral; spf=pass (client-ip=198.175.65.15; helo=mgamail.intel.com; envelope-from=sathyanarayanan.kuppuswamy@linux.intel.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.intel.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=GK90ZJtn;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.intel.com (client-ip=198.175.65.15; helo=mgamail.intel.com; envelope-from=sathyanarayanan.kuppuswamy@linux.intel.com; receiver=lists.ozlabs.org)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jgP9F4f5Fz2xf8
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 04 Dec 2026 06:01:04 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796324466; x=1827860466;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=tn1RjEY6SnisUAUH9qRUtNZ1U8aD0u1WLvPyEgJ/i3s=;
  b=GK90ZJtnyhOmOJVT7h00hL3t2DD5+9dhmjAJsVoCqz5bpvkY8D+u6dmc
   V/V6ww1pwzgXDvNkXh4rntLrDusl6AmPTOshVFkmdivP/bqOtW5ipO+sV
   wU1E+5rVEKrtMn+2L0SI0NliMbbZFjyZapAlIiXTP41VYjQyviOfQ5viQ
   ButNyhYsQes3JIZfYOv4riJJZOTjLjwupBrN1Q1bjbAldDizUQUENlFJv
   sNmq4l1Mqx/BV16aHQfFLDqI99WoditNsvDaLRLNv//YgJhK6luJJ96BZ
   gPG7xqxdnf5ym/mpaN7qW3pCR+1zihtQhaRsavnXtHBAKYe3WYYHIjmn6
   Q==;
X-CSE-ConnectionGUID: o78pPhgtScWSEK7NLrZV2Q==
X-CSE-MsgGUID: q88UPczAQwi6yuti+IwJGQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5294118"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5294118"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 11:01:01 -0800
X-CSE-ConnectionGUID: D0W0STg0TcynIHQIcV8JHg==
X-CSE-MsgGUID: 9JJfSK1lRQS2QR/SrDAK7Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="13925176"
Received: from skuppusw-desk1.jf.intel.com (HELO [10.24.80.125]) ([10.24.80.125])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 11:01:01 -0800
Message-ID: <baa5733f-ceaf-4478-ae28-41b78ff93f34@linux.intel.com>
Date: Thu, 3 Dec 2026 11:01:00 -0800
X-Mailing-List: linuxppc-dev@lists.ozlabs.org
List-Id: <linuxppc-dev.lists.ozlabs.org>
List-Help: <mailto:linuxppc-dev+help@lists.ozlabs.org>
List-Owner: <mailto:linuxppc-dev+owner@lists.ozlabs.org>
List-Post: <mailto:linuxppc-dev@lists.ozlabs.org>
List-Archive: <https://lore.kernel.org/linuxppc-dev/>,
  <https://lists.ozlabs.org/pipermail/linuxppc-dev/>
List-Subscribe: <mailto:linuxppc-dev+subscribe@lists.ozlabs.org>,
  <mailto:linuxppc-dev+subscribe-digest@lists.ozlabs.org>,
  <mailto:linuxppc-dev+subscribe-nomail@lists.ozlabs.org>
Precedence: list
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] PCI/DPC: Use DPC if platform grants DPC control but not
 AER control
To: Mario Limonciello <mario.limonciello@amd.com>,
 Sourabh Jain <sourabhjain@linux.ibm.com>,
 Oliver O'Halloran <oohall@gmail.com>, Bjorn Helgaas <bhelgaas@google.com>
Cc: linuxppc-dev@lists.ozlabs.org, linux-pci@vger.kernel.org
References: <20261203-superm1-pci-dpc-v1-1-6e5dcd5b5fe9@amd.com>
Content-Language: en-US
From: Kuppuswamy Sathyanarayanan <sathyanarayanan.kuppuswamy@linux.intel.com>
In-Reply-To: <20261203-superm1-pci-dpc-v1-1-6e5dcd5b5fe9@amd.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-15.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

On 12/3/26 10:49, Mario Limonciello wrote:
> PCIe r7.0, sec 6.2.11, "Implementation Note: Determination of DPC Control",
> recommends that operating systems link control of DPC to control of AER.
> Accordingly, since commit eed85ff4c0da ("PCI/DPC: Enable DPC only if AER
> is available"), the DPC driver only binds to a Port if the OS controls AER
> or the user specified "pcie_ports=dpc-native".
> 
> At the time, Linux did not negotiate DPC control with the platform at all.
> Commit ac1c8e35a326 ("PCI/DPC: Add Error Disconnect Recover (EDR)
> support") added a request for DPC control via _OSC, independent of AER
> control, and recorded the result in host->native_dpc.  But it didn't
> update portdrv or the DPC driver to use host->native_dpc, so if the
> platform grants DPC control while retaining AER control, we own DPC but
> never use it.  Nobody enables DPC, and errors below the Port are not
> contained.
> 
> Some platforms grant DPC control without AER control and have no HEST or
> other firmware-first error handling, e.g.:
> 
>   acpi PNP0A08:00: _OSC: platform does not support [SHPCHotplug AER]
>   acpi PNP0A08:00: _OSC: OS now controls [PCIeHotplug PME PCIeCapability LTR DPC]
>   acpi PNP0A08:00: OS native features: SHPCHotplug- PCIeHotplug+ PME+ AER- DPC+ LTR+
> 
> Treat a platform grant of DPC control like "pcie_ports=dpc-native" and use
> DPC if host->native_dpc is set, even if the OS doesn't control AER.


pci/next already does this with two commits from this series:

  https://lore.kernel.org/r/20261118181718.3907441-1-sathyanarayanan.kuppuswamy@linux.intel.com/

  db6bf75c52c3 ("PCI/DPC: Reinstate support for AER-incapable ports")
  removes the pcie_aer_is_native() check from dpc_probe().

  b7e91bf93854 ("PCI/portdrv: Bind DPC service based on
  host_bridge->native_dpc") binds the DPC service based only on
  host->native_dpc. "pcie_ports=native" and "pcie_ports=dpc-native"
  are already folded into the _OSC mask, so they are reflected in
  native_dpc.

So on pci/next, a platform that reports "AER- DPC+" should already get
the DPC service.

Can you test your use case it with pci/next kernel?

> 
> When handling a DPC event, the DPC driver reads and clears AER status in the
> DPC Port.  That's the same thing we already do in the EDR path, where
> firmware has retained control of both AER and DPC, so it's not a new
> intrusion on firmware-owned AER registers.
> 
> This has no effect on non-ACPI systems, where native_aer and native_dpc are
> both initialized from the same default.
> 
> Fixes: ac1c8e35a326 ("PCI/DPC: Add Error Disconnect Recover (EDR) support")
> Signed-off-by: Mario Limonciello <mario.limonciello@amd.com>
> ---
>  drivers/pci/pcie/dpc.c     | 4 +++-
>  drivers/pci/pcie/portdrv.c | 6 +++---
>  2 files changed, 6 insertions(+), 4 deletions(-)
> 
> diff --git a/drivers/pci/pcie/dpc.c b/drivers/pci/pcie/dpc.c
> index 2b779bd1d861b..8218e57ca861d 100644
> --- a/drivers/pci/pcie/dpc.c
> +++ b/drivers/pci/pcie/dpc.c
> @@ -473,11 +473,13 @@ static void dpc_disable(struct pcie_device *dev)
>  static int dpc_probe(struct pcie_device *dev)
>  {
>  	struct pci_dev *pdev = dev->port;
> +	struct pci_host_bridge *host = pci_find_host_bridge(pdev->bus);
>  	struct device *device = &dev->device;
>  	int status;
>  	u16 cap;
>  
> -	if (!pcie_aer_is_native(pdev) && !pcie_ports_dpc_native)
> +	if (!pcie_aer_is_native(pdev) && !host->native_dpc &&
> +	    !pcie_ports_dpc_native)
>  		return -ENOTSUPP;
>  
>  	status = devm_request_threaded_irq(device, dev->irq, dpc_irq,
> diff --git a/drivers/pci/pcie/portdrv.c b/drivers/pci/pcie/portdrv.c
> index 32fc623dd4108..ffd695f8aff9a 100644
> --- a/drivers/pci/pcie/portdrv.c
> +++ b/drivers/pci/pcie/portdrv.c
> @@ -259,12 +259,12 @@ static int get_port_device_capability(struct pci_dev *dev)
>  	}
>  
>  	/*
> -	 * With dpc-native, allow Linux to use DPC even if it doesn't have
> -	 * permission to use AER.
> +	 * Use DPC if we control AER, if the platform granted us control of
> +	 * DPC, or if the user specified "pcie_ports=dpc-native".
>  	 */
>  	if (pci_find_ext_capability(dev, PCI_EXT_CAP_ID_DPC) &&
>  	    pci_aer_available() &&
> -	    (pcie_ports_dpc_native || host->native_aer))
> +	    (pcie_ports_dpc_native || host->native_aer || host->native_dpc))
>  		services |= PCIE_PORT_SERVICE_DPC;
>  
>  	/* Enable bandwidth control if more than one speed is supported. */
> 
> ---
> base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
> change-id: 20261203-superm1-pci-dpc-515ab9d3f25c
> 
> Best regards,
> --  
> Mario Limonciello <mario.limonciello@amd.com>

-- 
Sathyanarayanan Kuppuswamy
Linux Kernel Developer


