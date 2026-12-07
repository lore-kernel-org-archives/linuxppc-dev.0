Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78A77606A322
	for <linuxppc-dev@archiver.kernel.org>; Mon,  7 Dec 2026 13:06:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xr06h3p+
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jjj5r1PCzz2yDm;
	Tue, 08 Dec 2026 00:06:08 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.234.252.31
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796648768;
	cv=none; b=g0Kk0Dq+nIscTF8Ad+5w2iAqzS2XNyJgcYWtAr16m1sL7FROq3RqjssEuUwYyHoUQZs+hPeY9qh5Db5WRmTyURjF7Rp8ypYBxYlWdfRGrayuwghxXOERfAcM4/gVVp8KKXHQ01KjduG93OzKusShEwsdftbPoqM2GQlgVNN1uFiAXPS/1IXDp8EnWVaxRf07gvPlQeXIySjTdFcpac02mQcxS9ustPXCagq7chteskDp9sP/ONb621PzH/3VCYx0NLCHo1nen6e+FqCmn9TsU5B+qnpyyMw5Xl5wAJqql2D+8Xkmz4N7VqNZuxnapJFb21x9J/Wf/i14lK+GQz4psA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796648768; c=relaxed/relaxed;
	bh=jQ6tbfPTViDtqnb/fSQfktQMepggWJPxKfncFroc+3M=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=iLmoDSojw9DiJ04jfdRrh/xSKsqW5F3dLQL6VTy1+SQuc4rNYh8h0j05li4QtcejN5RHQjV24seGwjbaq1X6OMXv0SBfc9REgeqt2B2HyXNPWddhToRlvCnzwTkHxJibf0K0VUyKP//Opew4hCwpQAzmex+ZSFrj3OJySx6jaFLebTCOnp8GErAmMjEC2eOUJbgu7ZuGqXrUuE7iJzeSCopBFicdtZPFdajv6IwNUc0bfKcLS+yTFPnFymIEXUXu2NVRtJeYRNVvEfsBVih8t0HjjDNy1xi1zRPpYDWqNIR2VRZ4bjIaJvbHS4BUCH36XBKLngigDMOi1oJaW6BsMQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xr06h3p+; dkim-atps=neutral; spf=pass (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=rppt@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xr06h3p+;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=rppt@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jjj5q2Zhgz2yCR
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 08 Dec 2026 00:06:07 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 75D2E42A3B;
	Mon,  7 Dec 2026 13:06:05 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2200C1F00936;
	Mon,  7 Dec 2026 13:05:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796648765;
	bh=jQ6tbfPTViDtqnb/fSQfktQMepggWJPxKfncFroc+3M=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Xr06h3p+IUaqeEgKfHvgZOzLg5N0g0552IRIzBL1UrOjt3o7btqSLsO10nVdrG+MW
	 rzut/fnwHmFYUoOiGr9/4eqrbGNxCRuRsOmoPrTjY9lTyqf2ZB/Xk2+vpAM2QOdmHS
	 ZfurNVe0hm5dIK9vpBiC2ll44CaLLjhDuPFAXKkr4GlOWRPUYVUZl76AO9ERZUhPdV
	 matZnpReHVtmWypua3U31bzYqpbRazBoqP5+h3USErS5YlPdeO33b+nMgk2X6F9cQ/
	 7RtGsgAVIR7NahzrPuLs87tI1IN8CGllQHul7UQxNLrmwJooQbswHjSVY0ovJh2J2U
	 H0IKWuLljKWrw==
Date: Mon, 7 Dec 2026 15:05:51 +0200
From: Mike Rapoport <rppt@kernel.org>
To: Dave Hansen <dave.hansen@intel.com>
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
Subject: Re: [PATCH RFC v2 00/54] arch, mm: create a generic
 set_memory/change_page_attr core
Message-ID: <axavL84eu2wEA5t1@kernel.org>
References: <20261126-generic-set-memory-v0-1-v2-0-723f1e33c3d8@kernel.org>
 <4304e697-55f4-4676-aeb4-4c3cd742972b@intel.com>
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
In-Reply-To: <4304e697-55f4-4676-aeb4-4c3cd742972b@intel.com>
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 01, 2026 at 04:09:55PM -0800, Dave Hansen wrote:
> On 11/26/26 03:14, Mike Rapoport (Microsoft) wrote:
> > x86's implementation is the most versatile and most battle tested and as
> > such it is the best base for the generic implementation: it preserves large
> > mappings when it can, it splits when it must, it handles the direct map
> > alias, it serializes against itself and it sanity checks the result. The
> > others are catching up one bug at a time 😉
> 
> This is so sad. It's such a mess. :)
> 
> To be honest, I wonder if we should just start fresh. Use the x86
> implementation to build a nice set of comprehensive tests and then try
> to build a new, generic set_memory from scratch.

Regardless of how we do the generic core, the cleanups set I sent earlier

https://lore.kernel.org/lkml/20261112-fixes-x86-v1-0-791adb8d6670@kernel.org/

and patches 6-14 in this set have value on their own. 

-- 
Sincerely yours,
Mike.

