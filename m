Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24EAA606A31A
	for <linuxppc-dev@archiver.kernel.org>; Wed,  2 Dec 2026 07:26:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OcwOiD/u
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jfTph3Q2qz2xlq;
	Wed, 02 Dec 2026 18:26:52 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.234.252.31
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796196412;
	cv=none; b=ojdh30ThKQy3lG8OMl5DiOj6blNCTSzVV4qfD6SHvapjzMyLCV47Ew1EKJ5/7XHWgbgju0fw4QxiSlwCI631+5E/ZEmDJNCuDSfJtaS57UA+4vjGAUeuuMNwoOH7UBuCkil08MjDXt0xXfnTofBBQUNuIVmULLEyEnUDWWCf+Kf/ZNgz4zRqbgPL2xIbQtmK8L6Ph/mAlEGB+6MAqWMpdEcvGBCKUjUGEOO8lPC0Rp1gh/6ow5iMHn5iDZykV6B6q7/R8h9xuQqjppwxqRzVh+rqHAGtE/Amrjb8FeHa1mPpE/JarnmzlLt70g6uFoIW0l2Qi6O2dS/8mjw1Ul6Isg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796196412; c=relaxed/relaxed;
	bh=giQ2/CIzZrWkAXSnq7RtoKJUh24ugGTMdfD/pmXnEBQ=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=bFTpQdxP1DEa438Roj1LRp+RzJpmtAYoYdHSqjrMtvSDjc/dxaRwhYBQcUtXOKsGoyesAVIOZR+sqmc6diFnnOgThcX+mIREIDRPRbvOioyBYAvr1kfvSmyDhLvYV7c4UnILaP8jfQ+n5+I/RqLJ8hzl1gwo0fhhihbJh8FiCTYibXx1jGumvp5cwHv8adkoEglXuj8M7UengGYd61Z5IoWDqZMACojT+ZVConizy10LyhJhtvylBF+9zm0SM5a3XIBuoIn1QTczW5ujUN5ukcbWs7+njUwPBW2ZZ8dmiVjcePp2SUirIBFD8PI7kyMDX0zfP3rva8UTDIwjeyVWpQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OcwOiD/u; dkim-atps=neutral; spf=pass (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=rppt@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OcwOiD/u;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=rppt@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jfTpg2sHgz2xLf
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 02 Dec 2026 18:26:51 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 237B940EAE;
	Wed,  2 Dec 2026 07:26:49 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4FF201F000C1;
	Wed,  2 Dec 2026 07:26:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796196409;
	bh=giQ2/CIzZrWkAXSnq7RtoKJUh24ugGTMdfD/pmXnEBQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=OcwOiD/ub5MzaTRSolKWSptoQ91kQ4MDFcIKo4RCFyYnj63QJS7NhvLaoTN94opEq
	 rW/PWP12iR8Ops7OHok5woUfq4ZaWQ1/c6wI/IEaLvrJ3Xkr1T359oAGem1yxu519o
	 eSAtTUk/DY3ObAIijV6g1dRRHFPGB5SES3veEMvSViiTPth16QBrN6Xa9VYHKTcKWL
	 UhRIYXzFCaAd58PDKkSRZDSuWp/9V1LTAzFaxIqheZjb+r9q64P+UeiYsy0xldgGSB
	 TBMuzB9TI1mf0PBR0Dtg+yG8Emb6iQB8zFc/WCbSdQ74Rv/aUE3iFAvyufq+/WuWgz
	 FFB7qNPUYRhsQ==
Date: Wed, 2 Dec 2026 09:26:34 +0200
From: Mike Rapoport <rppt@kernel.org>
To: Yang Shi <shy828301@gmail.com>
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
Subject: Re: [PATCH RFC v2 52/54] arm64: count the mappings of the linear map
Message-ID: <aw_IKkVwJwFIc5gv@kernel.org>
References: <20261126-generic-set-memory-v0-1-v2-0-723f1e33c3d8@kernel.org>
 <20261126-generic-set-memory-v0-1-v2-52-723f1e33c3d8@kernel.org>
 <CAHbLzkqTxentkVauiGVb=dJza9rQU9vVdzAJz12=9MZMyQrFog@mail.gmail.com>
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
In-Reply-To: <CAHbLzkqTxentkVauiGVb=dJza9rQU9vVdzAJz12=9MZMyQrFog@mail.gmail.com>
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Yang,

On Tue, Dec 01, 2026 at 12:43:44PM -0800, Yang Shi wrote:
> On Thu, Nov 26, 2026 at 3:23 AM Mike Rapoport (Microsoft)
> <rppt@kernel.org> wrote:
> >
> > The core keeps a counter of the direct map entries at every page table
> > level. A split moves an entry to the level below and counts a
> > direct_map_level2_splits or direct_map_level3_splits event in /proc/vmstat.
> > The counters start from what the architecture mapped.
> >
> > arm64 never counts its linear map, so the core finds no large pages to take
> > a split from, and the split events stay at zero.
> >
> > Count the linear map when it is created at boot and on memory hotplug, and
> > when memory is removed. map_mem() maps the kernel alias and the KFENCE pool
> > before it maps all of memory over them, so only the entries that were empty
> > count. The split of the linear map at boot, when not all CPUs support
> > BBML3, bypasses the core, so count its splits as well.
> >
> > Report the counters in /proc/meminfo.
> 
> Hi Mike,
> 
> I had been working on this a couple of months ago. Please refer to
> this patch: https://lore.kernel.org/linux-arm-kernel/20260609214205.1260279-1-yang@os.amperecomputing.com/
> 
> There are three tricky things for ARM64 if I remember correctly (my
> memory is a little vague):
> 1. ARM64 supports CONT_PTE/CONT_PMD, we do prefer show the counters
> for them too.

Yeah, makes sense.

> 2. Memory hotunplug. The current memory hotunplug code doesn't handle
> CONT_PTE/CONT_PMD because it is unnecessary if we don't need to count
> the direct mapping entries.

I'll take a look at memory hotplug for the next version. 

> 3. Locking. IIRC, x86 protects the counters update with pgd_lock.
> IIUC, ARM64 should need such a lock too.

It doesn't after patch 13 in this series :)
The counters are atomic, like in s390 today.
 
> Anyway I don't think I'm going to have time to work on this. So please
> feel free to take the patch.

Thanks!
 
> Thanks,
> Yang

-- 
Sincerely yours,
Mike.

