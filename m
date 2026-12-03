Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAA7C606A322
	for <linuxppc-dev@archiver.kernel.org>; Thu,  3 Dec 2026 21:08:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=eusYXAxg
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jgS0V0HWkz2xKQ;
	Fri, 04 Dec 2026 08:08:42 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=198.175.65.11
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796332121;
	cv=none; b=RuKeNtUzaAnmrJStGjo0TsgReiHeaYXdSGTchkgMIviQv5TgtLayaGTg0UCIjxotmYF2XEYlNjaN4TnQaf4uyf2+WR9rb/V1tl+nH5uFQfwPON7p21znfbaD6+K1Z4ulyq6TfN9eSwft8sHim8orSqZbPmLGDmLpYiZZ7JtcwdS3As02kUaaZPpdQxlpJNxxNHG/MlK3UhHA7g4xkTV8jmGVn8r4BmXRF41ibK9eb7f3QCEjNMwWLjB0KsujRI7k0V23aj+wpKtjFWVdaAIusKdMo+MozB5MtcZw07q9zsucuLrJnsEV1iJFJ6MR1u+YajuWnjNc41DeiK/uLCJc9w==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796332121; c=relaxed/relaxed;
	bh=wkifPWR86srbMx3qopeEfcJ5RZR6DAXlkrL/6b1M3g8=;
	h=Message-ID:Date:MIME-Version:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type; b=fOxLBHgdozlcMYbet/HsnE8Q0Vh4ymxMuK9MQ8hWiKhKN4ZAddyRDtH2a0eC8dsA1EFoYbtGKp3SkWp0BQpngPplvrt8t7/GxAlZwUUdIAariIF6HgAtugkqkfdyu8r0Mwcs70wstITf0fkpAJbjVN/GZz0h3yzcmQ7DmQzNFy3eOJwlYJ2RPQuiij0sEGmqbBEDzFRIrItWdRKwa3nP2TTgAvahxynbMlMQhD6n+46LeKYspLE0QAlUBAbhv3NjHD/S8YQ+67Q1Sqh4xFnHajVMoFuC8kQ5TjKrzWFI+Vxn9a2ICKqlfJfM0h4r6HZ/Kn5Gj4as5BhNDdXWVTsVMQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com; dkim=pass (2048-bit key; unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=eusYXAxg; dkim-atps=neutral; spf=pass (client-ip=198.175.65.11; helo=mgamail.intel.com; envelope-from=sathyanarayanan.kuppuswamy@linux.intel.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.intel.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=eusYXAxg;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.intel.com (client-ip=198.175.65.11; helo=mgamail.intel.com; envelope-from=sathyanarayanan.kuppuswamy@linux.intel.com; receiver=lists.ozlabs.org)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jgS0Q5vsTz2xJT
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 04 Dec 2026 08:08:36 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796332119; x=1827868119;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=wkifPWR86srbMx3qopeEfcJ5RZR6DAXlkrL/6b1M3g8=;
  b=eusYXAxg0hNjkBFDqxsoDbAf7IG6EXyO/aGeiUG7MC7a4mz0eBtjygIL
   Ew4CepGKSZqpACoVJxeHRbPuJY9OxS+Y4g/g+NiJ/2uiRrBk/T1g3wvb0
   DFzciLlLdLPCvAcQVj5AMNHyDIwBSujXupyOK6TUSy4sR/DrpqieW+4Al
   9ERRLv5udHt+mZ5L/TYGjn8iehL8GOzfSC+J7T+r7gMVIQQ/nKMWnmg2/
   pjQ4TYWo/QG3BKgxqLcPm1joHZsnNHqtaRqZJvMlxrdBz5/sU9Of2yR4N
   pHfzF0HuUvu6YOPuBusfDjZ2szYZ2Ly6omv+r7Rw51Q3HdCo6p7T3khFQ
   Q==;
X-CSE-ConnectionGUID: 5fnQVpyeSvi0YU3DEvIfew==
X-CSE-MsgGUID: 4zDYfW3cTp+HQO2VrS8Q6Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5205629"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5205629"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
  by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 13:08:33 -0800
X-CSE-ConnectionGUID: ghw4q4utR2mR7N70DuIFoQ==
X-CSE-MsgGUID: 10RC2BEwSx2fCCsPejetzw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="14288646"
Received: from skuppusw-desk1.jf.intel.com (HELO [10.24.80.125]) ([10.24.80.125])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 13:08:33 -0800
Message-ID: <b95d6b58-f705-4a3f-a010-05c96f390a7c@linux.intel.com>
Date: Thu, 3 Dec 2026 13:08:32 -0800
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
 <baa5733f-ceaf-4478-ae28-41b78ff93f34@linux.intel.com>
 <d8814e4b-6a85-4b7b-9b53-736103234e80@amd.com>
Content-Language: en-US
From: Kuppuswamy Sathyanarayanan <sathyanarayanan.kuppuswamy@linux.intel.com>
In-Reply-To: <d8814e4b-6a85-4b7b-9b53-736103234e80@amd.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Spam-Status: No, score=-5.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/3/26 12:22, Mario Limonciello wrote:
> 
> 
> On 12/3/26 13:01, Kuppuswamy Sathyanarayanan wrote:
>> Hi,
>>
>> On 12/3/26 10:49, Mario Limonciello wrote:
>>> PCIe r7.0, sec 6.2.11, "Implementation Note: Determination of DPC Control",
>>> recommends that operating systems link control of DPC to control of AER.
>>> Accordingly, since commit eed85ff4c0da ("PCI/DPC: Enable DPC only if AER
>>> is available"), the DPC driver only binds to a Port if the OS controls AER
>>> or the user specified "pcie_ports=dpc-native".
>>>
>>> At the time, Linux did not negotiate DPC control with the platform at all.
>>> Commit ac1c8e35a326 ("PCI/DPC: Add Error Disconnect Recover (EDR)
>>> support") added a request for DPC control via _OSC, independent of AER
>>> control, and recorded the result in host->native_dpc.  But it didn't
>>> update portdrv or the DPC driver to use host->native_dpc, so if the
>>> platform grants DPC control while retaining AER control, we own DPC but
>>> never use it.  Nobody enables DPC, and errors below the Port are not
>>> contained.
>>>
>>> Some platforms grant DPC control without AER control and have no HEST or
>>> other firmware-first error handling, e.g.:
>>>
>>>    acpi PNP0A08:00: _OSC: platform does not support [SHPCHotplug AER]
>>>    acpi PNP0A08:00: _OSC: OS now controls [PCIeHotplug PME PCIeCapability LTR DPC]
>>>    acpi PNP0A08:00: OS native features: SHPCHotplug- PCIeHotplug+ PME+ AER- DPC+ LTR+
>>>
>>> Treat a platform grant of DPC control like "pcie_ports=dpc-native" and use
>>> DPC if host->native_dpc is set, even if the OS doesn't control AER.
>>
>>
>> pci/next already does this with two commits from this series:
>>
>>    https://lore.kernel.org/r/20261118181718.3907441-1-sathyanarayanan.kuppuswamy@linux.intel.com/
>>
>>    db6bf75c52c3 ("PCI/DPC: Reinstate support for AER-incapable ports")
>>    removes the pcie_aer_is_native() check from dpc_probe().
>>
>>    b7e91bf93854 ("PCI/portdrv: Bind DPC service based on
>>    host_bridge->native_dpc") binds the DPC service based only on
>>    host->native_dpc. "pcie_ports=native" and "pcie_ports=dpc-native"
>>    are already folded into the _OSC mask, so they are reflected in
>>    native_dpc.
>>
>> So on pci/next, a platform that reports "AER- DPC+" should already get
>> the DPC service.
>>
>> Can you test your use case it with pci/next kernel?
>>
> It sure does work, thanks!
> 
> [    1.599468] acpi PNP0A08:00: _OSC: platform does not support [SHPCHotplug AER]
> [    1.600933] acpi PNP0A08:00: _OSC: OS now controls [PCIeHotplug PME PCIeCapability LTR DPC]
> [    1.605760] acpi PNP0A08:00: OS native features: SHPCHotplug- PCIeHotplug+ PME+ AER- DPC+ LTR+
> [    2.315295] pcieport 0000:00:01.1: DPC: enabled with IRQ 35
> [    2.315297] pcieport 0000:00:01.1: DPC: error containment capabilities: Int Msg #0, RPExt+ PoisonedTLP+ SwTrigger+ RP PIO Log 6, DL_ActiveErr+
> [    2.317497] pcieport 0000:00:01.2: DPC: enabled with IRQ 36
> [    2.317499] pcieport 0000:00:01.2: DPC: error containment capabilities: Int Msg #0, RPExt+ PoisonedTLP+ SwTrigger+ RP PIO Log 6, DL_ActiveErr+

Great! Thanks for checking.

-- 
Sathyanarayanan Kuppuswamy
Linux Kernel Developer


