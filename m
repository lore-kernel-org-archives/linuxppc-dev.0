Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62907606A321
	for <linuxppc-dev@archiver.kernel.org>; Mon,  7 Dec 2026 12:50:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TxhINCM4
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jjhlf4Sqnz2xNC;
	Mon, 07 Dec 2026 23:50:22 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.234.252.31
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796647822;
	cv=none; b=RJaEO+tKw5ygYgiFhb7aTWjizWFcVvQejzc9gMhB+jzpUtsWVswxYUTTD6IsWafbC+/qV3qO3t/CBo/MfVklDCPoBusrMSAlzDPSSkrhEswByjGrtQYtF3s4oV/M/5E4heMSIgDvfsdp3GqMC82QubMJ9wVTlATKvWGImyhy/YoJMph6P3Ug9wqbS8khaoTiU/ntbwSg5shZWwx7UCitSYAblzLWThMysvpk8cENt4m2/wzbWSiJD81vVig7cs5x/8klxmal25Jcbp823WTEiUvdGchX2+EDDLcXdspV3IxHP/DkxR66k5DgN/cFIQm6bIFS/rIwu07UxwXNsYyl/g==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796647822; c=relaxed/relaxed;
	bh=HyiGca2yc9/wW0/jZsz9VBO2DSd0Q+REmDbWG6oB57s=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=dGi8akrFmu6qgljIhTm7pWkL4k5xqVFtJJFbVF5snmB6u7t6RhHmeOKly9qOWUy/g8CU2BEUh75tm0HDCgy2kro28Gj/iUR2fJkrNQjnKTtsoxuT3qIs6uMJzpB+9Jg2cZPJJ9SylFlpbtTue3QKwpHYNmgBWxvp1tf26eOulHO/gryy07zA2m0cxmyDYDAeiaimcH+u37lNpPu2jJOCimmUChto2N4NQt7YBnBQ3Oh3WY/ArhyvEll/rTE1mwNlQciKruKwqh1cEph2D6UlJ8cfXCfBo1j3nAfEuvFCJ8Fm5yJcbjmF1v3extadd/xZtAwR4ipjMNH3OvpvLAd/Zw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TxhINCM4; dkim-atps=neutral; spf=pass (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=rppt@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TxhINCM4;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=rppt@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jjhld56Rzz2xLh
	for <linuxppc-dev@lists.ozlabs.org>; Mon, 07 Dec 2026 23:50:21 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 181E9412A9;
	Mon,  7 Dec 2026 12:50:19 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E68E81F00A21;
	Mon,  7 Dec 2026 12:50:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796647819;
	bh=HyiGca2yc9/wW0/jZsz9VBO2DSd0Q+REmDbWG6oB57s=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=TxhINCM4Lp5R9fjhvwBscrH2Ipx6cpsyRqfwTsWhP/VYEISGKKGZ5WwSWOpL+0trQ
	 AmicyryTZCu/SEx3YlJeRcKmTTsm4TOET7MKcUb0USos5O9oR1ABAfJSn9EkCd+Pf0
	 wM9P9z6qzQb5FPT/q7VjhWH0llnogNKkmY+M8QcFkk5STfSBL+vc8Hh/O7W42E07NH
	 dK94AVkW4hPIthXHo5dG4oVVAV/kaChmSpsb5tx4dIcYVBu/amh0kK6/BdF6SwrT5I
	 NhIWzTA3foIbonWTfrrlpxrE8k2eUdUdKH4X988Vx4BSpfaujpYhM10d8z5kFKFHko
	 uYPh8TcGNY0kw==
Date: Mon, 7 Dec 2026 14:50:03 +0200
From: Mike Rapoport <rppt@kernel.org>
To: Huacai Chen <chenhuacai@kernel.org>
Cc: linux-mm@kvack.org, Adrian =?utf-8?Q?Barna=C5=9B?= <abarnas@google.com>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Andy Lutomirski <luto@kernel.org>, Arnd Bergmann <arnd@arndb.de>,
	Borislav Petkov <bp@alien8.de>,
	Brendan Jackman <brendan.jackman@linux.dev>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	David Hildenbrand <david@kernel.org>,
	Gerald Schaefer <gerald.schaefer@linux.ibm.com>,
	Heiko Carstens <hca@linux.ibm.com>, Ingo Molnar <mingo@kernel.org>,
	Kevin Brodsky <kevin.brodsky@arm.com>,
	"Liam R. Howlett" <liam@infradead.org>,
	Lorenzo Stoakes <ljs@kernel.org>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michal Hocko <mhocko@suse.com>, Palmer Dabbelt <palmer@dabbelt.com>,
	Paul Walmsley <pjw@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Russell King <linux@armlinux.org.uk>,
	Suren Baghdasaryan <surenb@google.com>,
	Thomas Gleixner <tglx@kernel.org>,
	Vasily Gorbik <gor@linux.ibm.com>,
	Vlastimil Babka <vbabka@kernel.org>, Will Deacon <will@kernel.org>,
	linux-arch@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org, linux-riscv@lists.infradead.org,
	linux-s390@vger.kernel.org, linuxppc-dev@lists.ozlabs.org,
	loongarch@lists.linux.dev, x86@kernel.org
Subject: Re: [PATCH RFC v2 34/54] LoongArch: stop pretending LoongArch
 supports set_direct_map APIs
Message-ID: <axare3cN4vYu_p-a@kernel.org>
References: <20261126-generic-set-memory-v0-1-v2-0-723f1e33c3d8@kernel.org>
 <20261126-generic-set-memory-v0-1-v2-34-723f1e33c3d8@kernel.org>
 <CAAhV-H7jvB2MDa6OsmQBd0zoniYU44b2yvJgtj67Ys6-5957Dg@mail.gmail.com>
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
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAAhV-H7jvB2MDa6OsmQBd0zoniYU44b2yvJgtj67Ys6-5957Dg@mail.gmail.com>
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Huacai,

On Fri, Dec 04, 2026 at 02:44:16PM +0800, Huacai Chen wrote:
> Hi, Mike,
> 
> On Thu, Nov 26, 2026 at 7:19 PM Mike Rapoport (Microsoft)
> <rppt@kernel.org> wrote:
> >
> > LoongArch selects ARCH_HAS_SET_DIRECT_MAP and implements set_direct_map*()
> > APIs to allow coexistence of hibernation with KFENCE, see
> > commit f04de6d8f252 ("LoongArch: Add ARCH_HAS_SET_DIRECT_MAP support").
> >
> > However, LoongArch does not have page tables for its direct map to begin
> > with. It maps the physical memory with a hardware window, so there is no
> > way to change the permissions of an individual page there.
> >
> > Protection of KFENCE pages is handled outside the direct map: they are
> > mapped in the dedicated address space area and their virtual address is
> > explicitly set with set_page_address() to keep page_address() working for
> > those pages.
> >
> > Selecting ARCH_HAS_SET_DIRECT_MAP enables secretmem on LoongArch, although
> > without the actual ability to modify the direct map, secretmem becomes a
> > limited memfd and does not provide the security it promises.
> >
> > After the rework of the temporary mappings in the hibernation code [1],
> > there is no need for LoongArch to pretend it supports direct map
> > operations.
> >
> > Remove the set_direct_map*() implementation and stop enabling
> > ARCH_HAS_SET_DIRECT_MAP.
> I want to keep it.
> 
> Yes, for now LoongArch does not have page tables for its direct map.
> The major reason is PALEN and VALEN are both 48, which means the
> virtual address space cannot cover all physical memory in its direct
> map and have a vmalloc space at the same time (unless enable HIGHMEM
> for 64bit, but that is a disaster).

Nobody is going to enable HIGHMEM for 64 bit. Even 32-bit support is
gradually being phased out.
 
> Things will change, new generations of our processor will support VA52
> or VA56, then we can move the direct map to the page table mapped
> area.
> 
> Current set_direct_map_* API needn't change, in future the direct map
> will be above vm_map_base.

Yeah, with the direct map above vm_map_base  it makes sense :)

I'm going to drop this patch from the next version of conversion of
loongarch to the generic core.

> Huacai

-- 
Sincerely yours,
Mike.

