Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C511606A31C
	for <linuxppc-dev@archiver.kernel.org>; Mon, 30 Nov 2026 15:05:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=FlennNgp
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jdS4L4qT9z2xnv;
	Tue, 01 Dec 2026 02:05:06 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=198.175.65.11
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796051106;
	cv=none; b=aILiDYk7+Wsn2qfF3JscNE3puBCxyZi9oydt4vqW8HcMbcIUVBaDKNmlJ+NJBrg9owF/DER3jWplVl3glIrYzBBWE7JH/2hc58SHmj0abYq5VFj+aUcKbmd2Oit+INFmfjw3myZGPFVzDdYrlg89A4Cug/xjyWKjxGnoRNpCryfNZj2L8BPBFPu0FdQFt3K+5Dj1oAGmNNJIumOL85GYAQEENq5Pufs+8R+rfDA9jDIJndKpcwcjvVgs7+J8/W63TG9oSUh9bbLYOlgdMPySPxc9frCJNOeDrQaWLD8N9xwVL4P0AEJhDf8HrNdcMDntbWwar8JixzfFWxEE7vjZtA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796051106; c=relaxed/relaxed;
	bh=5btIWBTr9ExMBYvSV0W3GLXf4eZwTHZHXuI/GoeyD0Q=;
	h=Message-ID:Date:MIME-Version:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type; b=BWlMUCgHzwCuiCUGeQmnQkZ2Zo+95SsHm6qUJvZFWOLNj3cmwc00+0urYa0entBCfo1GkdXXcZFX7M0u20Nzqju2bDlisNfUlm70vYeTulFGqFjriumhtUEq8ILF5rVZ8APD7G3YIuejeLImODhPjStr+gjGC1x7BbkOl0mOSYjyf/JLi1s7AdAT+Orw6YDfvUOk+1o3WbcSPur9n+RQT0tFC/J7qe2G7JhNnUEn1D2yyfp/IT66xlvAZ+eY6gl2v0gnWx183Prz+dIg/kI+f9k6A9BKfJfU+SwXXdJFg4h+6NiBBVn1/mu38jSbYlqLnMHLOCi+w7UA/QPpa4IHxQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com; dkim=pass (2048-bit key; unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=FlennNgp; dkim-atps=neutral; spf=pass (client-ip=198.175.65.11; helo=mgamail.intel.com; envelope-from=sathyanarayanan.kuppuswamy@linux.intel.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.intel.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=FlennNgp;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.intel.com (client-ip=198.175.65.11; helo=mgamail.intel.com; envelope-from=sathyanarayanan.kuppuswamy@linux.intel.com; receiver=lists.ozlabs.org)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jdS4H6WhVz2xL5
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 01 Dec 2026 02:05:02 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796051104; x=1827587104;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=5btIWBTr9ExMBYvSV0W3GLXf4eZwTHZHXuI/GoeyD0Q=;
  b=FlennNgpFD2uK/LNBPwwHLQ1XH4Dzg+M4RsG+wVCgA7LkGh2IxY+8/iz
   rvNwyNg1UQmbwBZdQ6FOAGmq34kfFVuluI8qzF+2qkjHKE6693yoaeBWb
   HjXeAlGonvQstUKTudcDFmIH6+0DvzXufFfuA2wkvDE6ar+EWfZPKs3i/
   aHmHgUMpnLaLtUaS/1EuSYtTj1luMkfcbh7GQWOOwpjoHUy7rGPQqPDTO
   R8vNhsXlnTsldTP02mcAoUXlzAnKuEx16hMoPfeSY6sZ6D6U5cQ/Lm5v2
   xEBz71e76aR49ldDvIIH4hnG0bKHe9qWZO2hh11mgnpkbWrGrLA64+6/y
   w==;
X-CSE-ConnectionGUID: r7KRwfT/TRyCwu92lHMTUA==
X-CSE-MsgGUID: mAvEOn2xTwWRButOCOY9Bg==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4773494"
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="4773494"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 07:04:57 -0800
X-CSE-ConnectionGUID: 40cRnZX0RHGfD+Wg0avt6A==
X-CSE-MsgGUID: DVHioyK7QV+BKdn9fAfYSw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="12949050"
Received: from skuppusw-desk1.jf.intel.com (HELO [10.24.80.125]) ([10.24.80.125])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 07:04:58 -0800
Message-ID: <fa68dad4-3b03-4601-b410-00e1f1e8eab7@linux.intel.com>
Date: Mon, 30 Nov 2026 07:04:57 -0800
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
Subject: Re: [PATCH] PCI/AER: Check error status registers if Error Source ID
 is zero
To: Lukas Wunner <lukas@wunner.de>, Bjorn Helgaas <helgaas@kernel.org>,
 linux-pci@vger.kernel.org
Cc: Sourabh Jain <sourabhjain@linux.ibm.com>,
 Oliver OHalloran <oohall@gmail.com>, linuxppc-dev@lists.ozlabs.org,
 Keith Busch <kbusch@kernel.org>,
 Maciej Grochowski <Maciej.Grochowski@sony.com>,
 Yazen Ghannam <yazen.ghannam@amd.com>
References: <1ddc35c51b5317988bbf235c467a9534218c6ea4.1795717157.git.lukas@wunner.de>
Content-Language: en-US
From: Kuppuswamy Sathyanarayanan <sathyanarayanan.kuppuswamy@linux.intel.com>
In-Reply-To: <1ddc35c51b5317988bbf235c467a9534218c6ea4.1795717157.git.lukas@wunner.de>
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

On 11/26/26 10:35, Lukas Wunner wrote:
> Since commit 6d69eeae8966 ("PCI/AER: Check validity of Error Source ID
> register"), the AER driver checks whether the Error Source ID register
> contains either the ID of the Root Port (or RCEC) itself, or of a device
> subordinate to the Root Port (or associated with the RCEC).
> 
> If this check succeeds, the Error Source ID register is assumed to contain
> a valid value and is not double-checked by reading error status registers.
> 
> However per PCIe r7.1 sec 2.2.9.1, devices may send Completions with a
> zero Completer ID "prior to the initial device Configuration Write
> Request".  Similarly, CXL r4.0 sec 8.1.5.1 states that a Component may
> generate a CREDIT_RTN IP2PM message with a zero bus number after reset,
> which can fail ACS Source Validation and trigger an ACS Violation Error.
> 
> On ARM platforms, there is often a Root Port at address 0000:00:00.0,
> which makes it impossible to discern whether a zero Error Source ID refers
> to the Root Port or to an uninitialized device downstream.
> 
> For this reason, always double-check error status registers if the Error
> Source ID is zero.
> 
> Fixes: 6d69eeae8966 ("PCI/AER: Check validity of Error Source ID register")
> Signed-off-by: Lukas Wunner <lukas@wunner.de>
> ---

Reviewed-by: Kuppuswamy Sathyanarayanan <sathyanarayanan.kuppuswamy@linux.intel.com>

> base-commit: 6d69eeae8966bc3bea0facbd550f45ef9de41cc4
>  
> This fixes a commit queued on pci/aer.  It can either be folded into
> that commit or applied on top of pci/aer, whichever is preferred.
>  
>  drivers/pci/pcie/aer.c | 6 +++++-
>  1 file changed, 5 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/pci/pcie/aer.c b/drivers/pci/pcie/aer.c
> index 1973b6e..24b014b 100644
> --- a/drivers/pci/pcie/aer.c
> +++ b/drivers/pci/pcie/aer.c
> @@ -1158,6 +1158,10 @@ static int add_error_device(struct aer_err_info *e_info, struct pci_dev *dev)
>  
>  static bool source_id_valid(struct pci_dev *root, u16 id)
>  {
> +	/* ID is zero prior to initial device config (PCIe r7.1 sec 2.2.9.1) */
> +	if (id == 0)
> +		return true;
> +
>  	/* The Root Port or RCEC can itself be a valid Error Source */
>  	if (pci_dev_id(root) == id)
>  		return true;
> @@ -1186,7 +1190,7 @@ static bool is_error_source(struct pci_dev *dev, struct aer_err_info *e_info)
>  	u16 reg16;
>  
>  	/* Some Root Ports report an invalid Error Source ID */
> -	if (e_info->id_valid &&
> +	if (e_info->id && e_info->id_valid &&
>  	    !(dev->bus->bus_flags & PCI_BUS_FLAGS_NO_AERSID)) {
>  		/* Device ID match? */
>  		if (e_info->id == pci_dev_id(dev))

-- 
Sathyanarayanan Kuppuswamy
Linux Kernel Developer


