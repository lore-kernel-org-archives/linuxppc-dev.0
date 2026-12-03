Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40094606A322
	for <linuxppc-dev@archiver.kernel.org>; Thu,  3 Dec 2026 19:14:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mMFQyhvJ
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jgPST6xcZz2xlY;
	Fri, 04 Dec 2026 06:14:17 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.234.252.31
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796325257;
	cv=none; b=HLqqrmo/ZIPsg/vDHfB6cOseQa0tIML0Q54boCHsseuZurAeKvo59nsooqMGHzW7sspf57T6FZxhUX5Nv7ARfG6kf2zIUHh9jWUvYsMzRM+eW+b06vkIpECJblpw1o5QG5oriUXIDXKDovwcdUo/hhYN9HLfmOvRV0sRemwnUq9SXTs145baurUZhmH7zn6nyJcA7qDwC3BO5rKSvc7WO2zNAhzzy6YWYXBInPFeY+uv198Zgm5IJAVib5VVjqgDlX6BKAmChQm0m/gI4eKwbHgpLif5DFs2sq1PKQkQp7b5qepPGESF0+JRSvlJJsZp/tKS+E55jFWQhyehyYBtug==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796325257; c=relaxed/relaxed;
	bh=EzSKZ9IC7OVHidoHxX1hRNfNzNT0301u7mQdEmySCUE=;
	h=Message-ID:Date:MIME-Version:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type; b=PmJ4JRHIli5vQUPpSPyt3RN+r2V2OZT1N/VoW9FUgvFG5jc3Mk2q0hSIbQIHXV0Bz6s7FXZw4PkvFcT0y4jcpjUUj5lbIKzbCodZ3K7+kikOD1DVO1AvqXRcmhvjr77K/6Wg/XCXu5FtsM4pS6rR60yGkrEYyD6Ed9X8PLvafZDGw5Az2IIsJ6L986oq5h04gH3rPetGK/Ph6zqvQlMv7ja4ephY0k3zoc3ZqSl9U0ho6WhE7ws1Asxk+b35Fs9KDwsbQeNdQRCW4icGrB/0Y5UTKURqfCcLdFeNQtA7Cm+Trw4SdK+hg8/TU9ngauZoG6YG6R0GGyST3LEuP4VBYg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mMFQyhvJ; dkim-atps=neutral; spf=pass (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=chleroy@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mMFQyhvJ;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=chleroy@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jgPSS6lnVz2xf8
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 04 Dec 2026 06:14:16 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id A70334345E;
	Thu,  3 Dec 2026 19:14:14 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1C1901F000C2;
	Thu,  3 Dec 2026 19:14:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796325254;
	bh=EzSKZ9IC7OVHidoHxX1hRNfNzNT0301u7mQdEmySCUE=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=mMFQyhvJrD1rqUiNPYOr5o6pcozHjgl216hHWsdCWVrYdD0+y7LXc9WiHbbah1Tm3
	 ieSKPhx4dGCHHZLS0unWxpTGK8NmrTnTKIN/gOKx/7z1XELXmXZCJ2R1GpJ+0R+gU7
	 qyIhIg8IV0gEjQhC1dzWyLk3cq3YXyoBR86R3C0s7SF98AQiOILWaYkZfBF5DHo9jb
	 oVvkDVWslkjape9rO6ybDgvb7HYyPIcPFuJPLi0NaO+MqI9I1MZ+RXLVHvP45zAjdc
	 aV2oM3uc12ClQoDLR0jzesdRYGmw7UcYNpScnc3U443Tp/xMhrXWu5y5Q5tACL9y0D
	 SjPU9VYt3FJoA==
Message-ID: <1e16caf1-c4ee-4af5-bcf6-5faacd987703@kernel.org>
Date: Thu, 3 Dec 2026 20:14:07 +0100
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
Subject: Re: [PATCH] soc: fsl: qbman: flush the private memory before enabling
 QMan and BMan
To: Vladimir Oltean <vladimir.oltean@nxp.com>,
 Anthony Pighin <anthony.pighin@nokia.com>
Cc: Madalin Bucur <madalin.bucur@nxp.com>,
 Claudiu Manoil <claudiu.manoil@nxp.com>,
 Camelia Alexandra Groza <camelia.groza@nxp.com>,
 "linuxppc-dev@lists.ozlabs.org" <linuxppc-dev@lists.ozlabs.org>,
 "linux-arm-kernel@lists.infradead.org"
 <linux-arm-kernel@lists.infradead.org>,
 "stable@vger.kernel.org" <stable@vger.kernel.org>,
 lkml <linux-kernel@vger.kernel.org>
References: <20261203160158.766599-1-anthony.pighin@nokia.com>
 <AM0PR04MB119140B526AAAD4A5DC387C19EC4B2@AM0PR04MB11914.eurprd04.prod.outlook.com>
 <axGb8nky2QhSX8xx@lxl00025.wbi.nxp.com>
Content-Language: fr-FR
From: "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>
In-Reply-To: <axGb8nky2QhSX8xx@lxl00025.wbi.nxp.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



Le 03/12/2026 à 18:01, Vladimir Oltean a écrit :
> Hi Anthony,
> 
> On Thu, Dec 03, 2026 at 06:41:07PM +0200, Madalin Bucur wrote:
>>> -----Original Message-----
>>> From: Anthony Pighin <anthony.pighin@nokia.com>
>> <snip>
>>> Subject: [PATCH] soc: fsl: qbman: flush the private memory before enabling
>>> QMan and BMan
>>>
>>> QMan and BMan do not snoop the CPU caches when accessing their private
>>> memory (FQD, PFDR and FBPR). The LS1043A DPAA reference manual
>>> describes
>>> these as non-coherent regions owned by QMan and BMan, and says that
>>> BMan
>>> starts writing its free list as soon as FBPR_AR[SIZE] is set.
>>>
>>> On arm64 the driver never cleans the FBPR area from the CPU caches, so
>>> stale dirty lines remain there. A line written back after BMan has
>>> stored an FBPR at that address overwrites it. A zeroed FBPR yields eight
>>> zero-address buffers and loses the link to the next one, truncating the
>>> pool. A frame received into such a buffer crashes the DPAA Ethernet
>>> driver (x4 is phys_to_virt(0)):
>>>
>>>    Unable to handle kernel paging request at virtual address ffff4bcd800000f8
>>>    Internal error: Oops: 96000005 [#1] PREEMPT SMP
>>>    pc : rx_default_dqrr+0x30c/0x530 [fsl_dpa]
>>>    lr : rx_default_dqrr+0x2fc/0x530 [fsl_dpa]
>>>    x5 : 0000000000000000 x4 : ffff4bcd80000000 x3 : ffffdec2e49fe008
>>>    Call trace:
>>>     rx_default_dqrr+0x30c/0x530 [fsl_dpa]
>>>     __poll_portal_fast+0x190/0x1b0
>>>     qman_p_poll_dqrr+0x1c/0x30
>>>     dpaa_eth_poll+0x30/0xc0 [fsl_dpa]
>>>    PHYS_OFFSET: 0xffffb43280000000
>>>
>>> Commit 97777078d695 ("soc/fsl/qbman: Rework QBMan private memory
>>> setup")
>>> started zeroing FQD and PFDR through a cacheable mapping and flushed it
>>> because QMan's accesses are non-coherent, but only on PPC. On arm64,
>>> memunmap() leaves the dirty lines in place, so QMan is also exposed.
>>>
>>> This was reproduced on an LS1043A by dirtying a line over a record that
>>> BMan had just written, letting it be written back and acquiring the
>>> buffers again. Groups of eight zero-address buffers came back and the
>>> pool chain was cut short.
>>>
>>> Clean and invalidate the private memory to the point of coherency before
>>> handing it to QMan or BMan, on arm64 as well as PPC.
>>>
>>> Fixes: e868adf21c0a ("soc/fsl/qbman: Enable FSL_LAYERSCAPE config on
>>> ARM")
>>> Fixes: 97777078d695 ("soc/fsl/qbman: Rework QBMan private memory
>>> setup")


>>> +/*
>>> + * QMan and BMan access their private memory without snooping the CPU
>>> + * caches, so no line of it may be held in a cache once the hardware is
>>> + * given the region.
>>> + */
>>> +static inline void dpaa_flush_private_mem(void *ptr, size_t size)
>>> +{
>>> +#if defined(CONFIG_PPC)
>>> +     flush_dcache_range((unsigned long)ptr, (unsigned long)ptr + size);
>>> +#elif defined(CONFIG_ARM64)
>>> +     dcache_clean_inval_poc((unsigned long)ptr, (unsigned long)ptr +
> 
> Technically here, dcache_clean_poc() is sufficient, correct? Cache flush
> is what we need, not necessarily invalidate (there are no subsequent reads).
> 
> Note that we already have this distinction in the existing dpaa_flush()
> and dpaa_invalidate() macros. These are only implemented for PPC, however.
> I am not requesting you to reuse these macros on arm64, because that
> would create a larger change than the minimal fix for the issue.
> But once cache maintenance operations are also implemented on arm64,
> dpaa_flush_private_mem() should be replaced by dpaa_flush(), not by
> dpaa_invalidate(). And while on PPC they map to the same primitives
> (hence the latter being mapped to the former), on arm64 they don't.

On powerpc, shouldn't dpaa_invalidate() call invalidate_dcache_range() 
instead ?

Christophe


