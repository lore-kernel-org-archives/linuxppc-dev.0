Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10E4A606A333
	for <linuxppc-dev@archiver.kernel.org>; Tue,  8 Dec 2026 16:38:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D7Rs1/+f
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jkPmn25JRz2ySJ;
	Wed, 09 Dec 2026 03:38:49 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.234.252.31
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796747929;
	cv=none; b=NsL198lwCGQRNT5sES7HiLjGpJzwjxfVbdREJI298kqhGvIAre9ANfTZqXCRRqU7Vr+e6S3toHzXTc+CXNWqunhMUe4CJvleBAi1H/LLliJPCQEY1KnAkCTw4G4OD7anClfmj77TsvLnE8Eo18zlasMF09DdoYRsKcB7cW0uyUIHrgQpslDtmygWCYzZEhPRLrgatdzO6QoYD1LC8804s7ojzu5O5ClAjlZYI4Hw8M4RbZuME6u+oIIE0I4ctVItVv0JRiVw/meV47YJqxrKL4V6r4wu9K9JXkddFyQNxdIdHqCbeYtjPmDjwJcD1523mwsfYQq5xri9kYZiDNhTwg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796747929; c=relaxed/relaxed;
	bh=aJyQtWNYRGHGZUjUHNS2O4aMtqFCVPYHVp4HXBeDnw4=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=EcKIEY6KGG2KZJmKXHLGemxKX+DelryNjgCtFGZh++Ga8JGsHspTiOhi4pLMDbPPiqHtXpSvvIJgenVS4G9G21iyo5+OV94WZRrD4tjjwzfN6JkF1WR1T5R/9bCzhOfoFNcg5XzDnNfTE6g0q3F7g+NVGtGkM32C23USSTNN3cjMgxfK5NzW6dKqpi5Bik/VqRvST60SW5G83yvEzZpOoba81Zw+8/gRqiPNJTY1EpnfS7jX8ntx08etV1yqRuYAvS4b7AuO6jQLJpBwLbIPMvdjV84tIfIHmYH2/K0d+MH86S03U99uwgJ7Scfpx50eKo123p04UVM4dLDXOuwx5w==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D7Rs1/+f; dkim-atps=neutral; spf=pass (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=rppt@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D7Rs1/+f;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=rppt@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jkPmm2L3cz2ySH
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 09 Dec 2026 03:38:48 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id B978340C40;
	Tue,  8 Dec 2026 16:38:45 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 327301F00A10;
	Tue,  8 Dec 2026 16:38:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796747925;
	bh=aJyQtWNYRGHGZUjUHNS2O4aMtqFCVPYHVp4HXBeDnw4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=D7Rs1/+f670T5v1mDUJ1DibkJXj8lk3AdYOjeMd00TrHF/q1c89W4CiLv559srAPi
	 RjbQXZE1bqbpa5F1DJx+orCIEpDVgBiJN07JL+R8AfS33wzdkimb9bbXc1YvPmI7cp
	 KaqlbsVkK1A5pP+JZuh0Urqq748qlNuGS9ajJFx1dCvT86r+1Jj5OSqlQGu0CShsyv
	 Ihyt04a81A7BA+wvQ+F5fhw41jtLNdTkRQ/J/cfHKKlm7NM4QVxiCVOzXg3LjRXZMF
	 AY8J6xvf7jQyoz/uG2eDzJO/7VCwOInZnakJPEbkx8SWZ96/WVsaFkuHpF6ejVV5uW
	 3t2LmEf1jMgIg==
Date: Tue, 8 Dec 2026 18:38:33 +0200
From: Mike Rapoport <rppt@kernel.org>
To: Rik van Riel <riel@surriel.com>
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
	Heiko Carstens <hca@linux.ibm.com>,
	Huacai Chen <chenhuacai@kernel.org>, Ingo Molnar <mingo@kernel.org>,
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
Subject: Re: [PATCH RFC v2 09/54] x86/mm/pat: separate CPA request flags from
 internal state
Message-ID: <axgyiR2L3NJMBd_K@kernel.org>
References: <20261126-generic-set-memory-v0-1-v2-0-723f1e33c3d8@kernel.org>
 <20261126-generic-set-memory-v0-1-v2-9-723f1e33c3d8@kernel.org>
 <39fe0404c231f984a87af2608183bb2be53afdcc.camel@surriel.com>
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
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <39fe0404c231f984a87af2608183bb2be53afdcc.camel@surriel.com>
X-Spam-Status: No, score=-11.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 03, 2026 at 02:21:53PM -0500, Rik van Riel wrote:
> On Thu, 2026-11-26 at 13:14 +0200, Mike Rapoport (Microsoft) wrote:
> > struct cpa_data has a mixture of flags stored in the flags field and
> > in
> > several bitfields, such as .force_split and .force_flush_all.
> > 
> > The use of plain flags and bitfields for caller-requested behaviour
> > and
> > internal state management is inconsistent: .force_split is a caller
> > request, while the other bitfields are managed internally by CPA
> > functions.
> > 
> > The same is true for CPA_ flags: CPA_FLUSHTLB is set internally when
> > a TLB
> > flush is required, while the other flags express the desired
> > behaviour.
> > 
> > Keep caller requests in cpa_data.flags and move internal bookkeeping
> > to
> > cpa_data.state. Replace the bitfields with CPA_ flags.
> > 
> They could probably be a smaller data type and get

I keep the two unsigned ints :)

> packed into the same unsigned long, but for cpa_data

I kept two members so that request and state bits would be separate without
the need for accessors.

> it really doesn't matter, so ...
> 
> > No functional change intended.
> > 
> > Signed-off-by: Mike Rapoport (Microsoft) <rppt@kernel.org>
> > 
> Reviewed-by: Rik van Riel <riel@surriel.com>

Thanks!

-- 
Sincerely yours,
Mike.

