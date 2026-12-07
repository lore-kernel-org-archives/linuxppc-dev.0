Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A090606A31D
	for <linuxppc-dev@archiver.kernel.org>; Mon,  7 Dec 2026 12:53:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T/UXCChL
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jjhqj326hz2yQl;
	Mon, 07 Dec 2026 23:53:53 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.234.252.31
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796648033;
	cv=none; b=UayNLuRXnC/l7tiOWel0DnXgx3HIxK6SgRWsjNNXORhjWUuHJnH3ptEnneatOBkF0bLNzdu/FME84GI8kDWZHjEho7VYhoFakFmdDyJg3U6o753UwUztH2bsAlSTjjaMFyJm48lXFLu7i8UH/Mml0pd0ZWaB/9MxvIVyR/G/mNzk2lRKCmS5MoIC/he0ZKq/NOd1n+Buldb038y0qDbOK0qLv7UToZ7Gb4HCZstxC3AP/Jzxl8lpha7l6mR9dQLz7BFZtBvfDLOyFxUIKTzBXTr8SHqEF+/ahcVgGHPV/pqv6ahUwdR/L+Mj9DTg5+EzSDZKcHCLSJ2ys9OaLujrzA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796648033; c=relaxed/relaxed;
	bh=N1yvt2XwzLooWXpasoPIiBYS32Rw4BOTmln4ifftet0=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=GafcMI22T0FKHSXiZFLyaWCDmVuBTObKxQ9IlIbMtMEcNjPTvj3gHzFzt9MFscHOflWz6gBjjv3IkVrGxDYz64JFtpJ6ziDha2unszVovRxyqT3OhJdrlGow3jAOsueCycWt+FdIHWQw/9h8sv0iu0VJ2riM/ySKtoSoZw6dWJnaYN/82nz6Ew6T7l4U1M4YGcr3c4tyrS4hTtWmPKPT1WGZX4ybqq+QVIP80vsh1R09scUn7JZVBvDdkrlK8qSQ4zKd6yRAcec9IW8qMq9luHzGZHiH+Euzx7yUOryhE3IIecKMdJ3uqA+xnEVKGkJynLLwPggMEluyvBrX2hwJzg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T/UXCChL; dkim-atps=neutral; spf=pass (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=rppt@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T/UXCChL;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=rppt@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jjhqh4P0Zz2xNC
	for <linuxppc-dev@lists.ozlabs.org>; Mon, 07 Dec 2026 23:53:52 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 60EEB437E6;
	Mon,  7 Dec 2026 12:53:50 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CB75D1F00936;
	Mon,  7 Dec 2026 12:53:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796648030;
	bh=N1yvt2XwzLooWXpasoPIiBYS32Rw4BOTmln4ifftet0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=T/UXCChL4jeahfNgAjnBZ9NMXLGAQ5rhJbD6+Dm7ysVFqnyMEGTw1do5S/8twWCgi
	 Nsb+g9Ese7ilsgcHO5vAU8JBYvtZtjtdxjkOk6QiXHW3SEmLq+YMf69iM29013uPBy
	 nKa7MoXqozFliJji2Tgtx+wpDVwAtNB/w9cs0QtDfFM/xO/l7flOrPFbwlE5Y4gTp+
	 DQlgxVPR+DTPqRBT9L/sWwkwHIet98a3dKQOndDlYkXJ+1B+UeyH1Y7QgypWuufcQk
	 AfzFB55Cq1109MjP+lKxi10sDLf0XZfs6sle3xR51Vtu+487Q9Nc9TBZz9VroqTvhN
	 nI6fKYo4ZbpFg==
Date: Mon, 7 Dec 2026 14:53:36 +0200
From: Mike Rapoport <rppt@kernel.org>
To: "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>
Cc: Heiko Carstens <hca@linux.ibm.com>, linux-mm@kvack.org,
	Adrian =?utf-8?Q?Barna=C5=9B?= <abarnas@google.com>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Andy Lutomirski <luto@kernel.org>, Arnd Bergmann <arnd@arndb.de>,
	Borislav Petkov <bp@alien8.de>,
	Brendan Jackman <brendan.jackman@linux.dev>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	David Hildenbrand <david@kernel.org>,
	Gerald Schaefer <gerald.schaefer@linux.ibm.com>,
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
Subject: Re: [PATCH RFC v2 46/54] s390: remove set_memory_rwnx()
Message-ID: <axasUJOknSdOWZfc@kernel.org>
References: <20261126-generic-set-memory-v0-1-v2-0-723f1e33c3d8@kernel.org>
 <20261126-generic-set-memory-v0-1-v2-46-723f1e33c3d8@kernel.org>
 <20261203104925.77590A0b-hca@linux.ibm.com>
 <axF9BESVLl_aMnLm@kernel.org>
 <3c6ff1c3-817b-4417-acce-90a1b3231a89@kernel.org>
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
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <3c6ff1c3-817b-4417-acce-90a1b3231a89@kernel.org>
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 04, 2026 at 10:40:58AM +0100, Christophe Leroy (CS GROUP) wrote:
> 
> 
> Le 03/12/2026 à 15:30, Mike Rapoport a écrit :
> > On Thu, Dec 03, 2026 at 11:49:25AM +0100, Heiko Carstens wrote:
> > > On Thu, Nov 26, 2026 at 01:14:59PM +0200, Mike Rapoport (Microsoft) wrote:
> > > > set_memory_rwnx() has no users since commit 33bd8d153c33 ("s390: Keep
> > > > inittext section writable").
> > > > 
> > > > Remove it.
> > > > 
> > > > Signed-off-by: Mike Rapoport (Microsoft) <rppt@kernel.org>
> > > > ---
> > > >   arch/s390/include/asm/set_memory.h | 1 -
> > > >   1 file changed, 1 deletion(-)
> > > 
> > > I'd rather keep it, since it would be useful for execmem_force_rw(), which
> > > is doing set_memory_nx() + set_memory_rw(), which could be replaced with
> > > set_memory_rwnx().
> > > 
> > > set_memory*() calls are quite expensive on s390 (I guess that's true for all
> > > architectures). Collapsing calls doesn't seem to be the worst idea.
> > 
> > I agree that it makes sense. riscv also has set_memory_rwnx() and it can be
> > added on x86 and maybe others as well.
> > 
> > Since the rework is going to be slow, I can take it from here and post
> > a more general patch that updates other architectures too.
> 
> RISCV names it set_memory_rw_nx() not set_memory_rwnx().

True, but the essence is the same :)
And I like RISCV name better.
 
> > > Something like the below maybe?
> 
> Yes would be nice to just do like for set_memory_rox(), with a fallback in
> include/linux/set_memory.h

I'm rather thinking that all architectures that support set_memory should
have one-step set_memory_rox() and set_memory_rw_nx() and the stub in
include/linux/set_memory.h will be empty.
 
> Christophe

-- 
Sincerely yours,
Mike.

