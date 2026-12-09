Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9257C606A32D
	for <linuxppc-dev@archiver.kernel.org>; Wed,  9 Dec 2026 17:25:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=QPyKekK6
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jl2mf0sJTz2ySb;
	Thu, 10 Dec 2026 04:25:54 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2607:f8b0:4864:20::1233" arc.chain=google.com
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796837154;
	cv=pass; b=bRQJ5Aqzr90N8UYGSqEqqn5Ju6en0Ue489gughHShQq8bTgzHoLQuF5iBF7/kQuteJbyi6MBo69QpyEE3y0nPqPFVveJlCtlaHbc/EOFc+QIjx+IpGHlmqciuDrnTk4raC5tuXQZeNYnYEiHShs/tPvJ/puBQkn/BLWMOJyBmm2OTN/9t+ymwocSi5J6LdNOvKu8hMM1spJfPsD7POcprtm44MkN1P2bNq9Y6mx8Y6jAZ2gocQZ/MJpVIW1niBUJ04qyDzPP3juBC/OsHfXyeylcNC62IPZ6fKBHxjBAT04qz9XMvlMc/2sjx1GZ7vSDHgi6JUKL56u7zxGRg4wuOQ==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796837154; c=relaxed/relaxed;
	bh=AR0bqWkGDZdWuz9dqah062E/5pkx9k+ZbGYeqb+ioqE=;
	h=MIME-Version:References:In-Reply-To:From:Date:Message-ID:Subject:
	 To:Cc:Content-Type; b=gWiuVY2hzWAvD9+AzTEs3ru7LzK606q8i9qrTUMNBM/VRpeZqu6lNmdbqFXA4bASgd/lLBnyU2BrLQ4fY41pfYTXa8oYgNUgOr7fAqGRGog3T4sCIjJFK8TpJxCZWlTEvW2thT6Hg9rBnhEMrHJlzMr2iqrcpCDCMsw58tw64sIhHEl78gNaxN4SKakA4QcVD7pyAoxAgqPKDbIoWqEkp4oHeBB5F/FUwKj6VuAwGYfeKx0LmnuBw/B6ucPir9/BQ83acn97sBXV5qE4yqNK41g/TllkuMi2H6JNGWcrST7eA6++jJs6piHsthEVIyUY14LRfUyFDEUAQLsxuiy3Jw==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=google.com; dkim=pass (2048-bit key; unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=QPyKekK6; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::1233; helo=mail-dl1-x1233.google.com; envelope-from=glider@google.com; receiver=lists.ozlabs.org) smtp.mailfrom=google.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=QPyKekK6;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=google.com (client-ip=2607:f8b0:4864:20::1233; helo=mail-dl1-x1233.google.com; envelope-from=glider@google.com; receiver=lists.ozlabs.org)
Received: from mail-dl1-x1233.google.com (mail-dl1-x1233.google.com [IPv6:2607:f8b0:4864:20::1233])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jl2md0Gl4z2xsW
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 10 Dec 2026 04:25:52 +1100 (AEDT)
Received: by mail-dl1-x1233.google.com with SMTP id a92af1059eb24-1b5ffcf1681so1043468c88.1
        for <linuxppc-dev@lists.ozlabs.org>; Wed, 09 Dec 2026 09:25:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796837150; cv=none;
        d=google.com; s=arc-20260327;
        b=Y9BrnrGI7LGQlsLRaXhjZY6hPPX1NXbazxbmQpDOzbeSwTRKM5yzaA6cex9y54Otv0
         dZ0SwJ34xKcH4cHv11r8jdx4qbxvDVq2jlZhtjKKly2hmWpByfF5QkSNlVEtp5c8jkG6
         guaVu5FXSpj/KPiHEDHHhbqsTNtctdF8XoQI8hiRMTTGSmVxf5Vd30JiPSuT8qS66YMf
         FnGis/dPSfPWg+TTmtJ6yY1juiTyubH04EaxNLsWMOCuqJLIGUJY3EUBwqBRlstYnSTU
         RYKnscqDi/wYpmUHQDGq3gz2tFx7jBUEK++qtbD1xe6LrfqgAHMvSx1iqT+8DDpfUuQl
         l6CQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=AR0bqWkGDZdWuz9dqah062E/5pkx9k+ZbGYeqb+ioqE=;
        fh=WqGMHKBU1uezBy5kPbM1QwQDYzYXExKisJWCY14qvTQ=;
        b=k+9E0Tb1Il+hIg00tQclZBSgwlAd02ZjfsUY5hGmriXCUZyvRkspjKS1JEjsFmuWt+
         YQzlV33zg58Y9pSBlqKqwYTE4dKwwfXl2k4XVIlAP8uvL0dDVZ9YVFaz8IAV/Ri42UaT
         IcYBMngeqBOjSDjZ0ZgLyvtY+f64A2y3dfBuocTWvgHNNBLyhTxdkcM2DKEEIN2PIO3I
         I0StV4vYe0u6DGmeNmYAT8QlemUmlOrwjDrnT99cldociVvYs4bm/kd9L6rnQ8W+lIIX
         Ghxt9hDCIsBl5z4hGA5wR+NQfse04SGW1kRyUjpmls79Rxp36L2yDxAi2EXIzIUMl6te
         TQog==;
        darn=lists.ozlabs.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796837150; x=1797441950; darn=lists.ozlabs.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=AR0bqWkGDZdWuz9dqah062E/5pkx9k+ZbGYeqb+ioqE=;
        b=QPyKekK6NExUk007smW/pT51mcIukDEst6imAN6qPCqvtwYdZBBPWG7Huv9gq+dyBM
         qZKKz2+Y7M9STUSercofLnC/n0B8wZ9AD8wD1yB//S+mlSUGAPYPSJlCazA76lpdo8O9
         eCeTfGgZJtlVG1Q65SKzCjCJcXgyGjSmdUEaM40Wex35i0QViz4ZSUbgC0JkS90DnWrr
         599lfZRcE7J2ppXCjf25tFShN5dyN8AYnc0GSgGD4Xh5NABRWtDpzXXrmyRSV5LEMFys
         5jo3xvBk5axKpc/KTmDxS6VmJidK/+3yd9ex+oNYONuJXy0rTLNyDt9hUqxdZqrTBFU/
         7WgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796837150; x=1797441950;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AR0bqWkGDZdWuz9dqah062E/5pkx9k+ZbGYeqb+ioqE=;
        b=qgnifvYxH/90aPoVmHu63VwVsd7TCvZQlRxGxItVA+8VC8ztvwiWB8sQhGIvLic9RK
         mTpkhHMttlU5MPHUCxioTAU8OEld/capW+94gXQZ0+diuyS+0YSvU+gBHw5YD+X6q5OK
         TJbPtOMHE6drIHuKzZoCCNWftRfOjfZl/8FwwBT1g2Prr380rPmTl7COW1u04+kP2/Q8
         64RnDqY2msxXpSz+h6vdpJUBb2xi+W22stiyuTd8xeiIAO2zdN0iYBk3N5SaCTSJ99Si
         yXkA6AI9jxesN4h2Ku1jNd1RXBLkJ29t84xxidZODrayEhsOT6Km5bHA1U2qN60/7cxa
         F0bA==
X-Forwarded-Encrypted: i=1; AL+hErEAXwZKoM8iY0pxzQGknBOrPOWy8OMcV9JL0LpVBoZOecjV1NLXML83MS+Cu3c9hP4d/CY534GwMTJho+E=@lists.ozlabs.org
X-Gm-Message-State: APuU4Z+Oh62TOiH9SUZkcAlJcZdpjzhUbzkyGhnoTocn5jkVSyCpE3L+
	8BNhvqfHx3TvuOdJHJDBZLGlJpeVlNangMoT8ANP8CVmGmARPZaV4swXRf+IfVXkENrNntQz/Uq
	33WCiUwUX/DxIcxCK+JuV+Z0k0pTdsAUHc/wgVOwq
X-Gm-Gg: AZFdTZfHAsetFA3d5BoYu7GZYcS8S9LFKKeUeG7vKn74GAo1rXbOPyd8HAkwoA3nZhI
	kwMjbpIR6uH22zGXd6nkB51/5VvVU+C1kcn6gyNnhmjo/ZaXIXHT0JKF0mgePfLTtioL0wVPuyW
	Q5ETKLEVlVEWOC8ULv0Ku1vyXBv5fXvQnJTcCCdkovG0ZvcFVK/kJMRFSgkPeAeQZhXJoZ1Z2JQ
	RhKUej5h/DH4Poqnw/b018rUHd37su040YAtSUPqs8QqIHF/64CA/AIX6ZR09nJlyKzg6nLAM2a
	36edWMBbAi2ew9fTVWhD/2HUt5/x7c4RDu9zAPXP84y99CNG8LpCxwbJYwVa+ZIOPkrLF4XwphM
	B3Cz2Y/R297McdTNiVdtfmKR3JezbnqO3edD5+HSLVjwd+k0FliQG3wP/M4MW1kPBEpnb0gNCtN
	lZ3/o0wZ0pyHVDfhZS
X-Received: by 2002:a05:701b:4188:20b0:185:fd0c:4585 with SMTP id
 a92af1059eb24-1b5fe883318mr2670861c88.33.1796837149372; Wed, 09 Dec 2026
 09:25:49 -0800 (PST)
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
References: <20261203092728.157806-1-hao.ge@linux.dev> <20261203092728.157806-9-hao.ge@linux.dev>
In-Reply-To: <20261203092728.157806-9-hao.ge@linux.dev>
From: Alexander Potapenko <glider@google.com>
Date: Wed, 9 Dec 2026 18:25:12 +0100
X-Gm-Features: Aa3M54rx_f3nLcEj7wz2vGq4Sue7t6CpqIy0F6eJDPCFsEm4aXPX-_mwtlj5TIk
Message-ID: <CAG_fn=WO1dwYeK64y3Y+w+4h_PaVBpnaJXARvmiyi7_u_ZunUA@mail.gmail.com>
Subject: Re: [PATCH v6 08/10] mm/vmalloc: undo what a failed
 __vmap_pages_range_noflush() installed
To: Hao Ge <hao.ge@linux.dev>
Cc: Suren Baghdasaryan <surenb@google.com>, Uladzislau Rezki <urezki@gmail.com>, Dev Jain <dev.jain@arm.com>, 
	Andrew Morton <akpm@linux-foundation.org>, "David Hildenbrand (Arm)" <david@kernel.org>, 
	Madhavan Srinivasan <maddy@linux.ibm.com>, Michael Ellerman <mpe@ellerman.id.au>, 
	Nicholas Piggin <npiggin@gmail.com>, "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, 
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>, Shrikanth Hegde <sshegde@linux.ibm.com>, 
	Marco Elver <elver@google.com>, Dmitry Vyukov <dvyukov@google.com>, Dennis Zhou <dennis@kernel.org>, 
	Tejun Heo <tj@kernel.org>, Christoph Lameter <cl@gentwo.org>, linuxppc-dev@lists.ozlabs.org, 
	kasan-dev@googlegroups.com, linux-mm@kvack.org, 
	Sashiko <sashiko-bot@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Spam-Status: No, score=-13.7 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_IN_DEF_DKIM_WL
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 3, 2026 at 10:28=E2=80=AFAM Hao Ge <hao.ge@linux.dev> wrote:
>
> A page array is mapped into a contiguous virtual range by
> __vmap_pages_range_noflush(), which serves vmap_pages_range() and
> the vmalloc paths, and by vmap_pages_range_batched(), which serves
> vmap(). The walk may fail halfway, and the PTEs installed so far
> stay behind.
>
> The callers do not agree on who cleans it up. pcpu_map_pages() and
> kmsan_ioremap_page_range() roll back what they mapped, while
> vm_module_tags_populate() and the __GFP_NOFAIL retry loop in
> __vmalloc_area_node() expect a clean range from the mapping function.
> For them the leftovers stay mapped, and the next attempt to map the
> same range trips the WARN_ON(!pte_none()) in vmap_pages_pte_range().
>
> Both __vmap_pages_range_noflush() and vmap_pages_range_batched()
> now undo what they installed, up to the point where the walk
> failed. vmap_pages_range_noflush_walk() reports how many pages it
> mapped through its index into the pages array, and the batched path
> uses the end of the last installed batch.
>
> Going further would clear PTEs that are not ours.
> vmap_pages_pte_range() fails with -EBUSY instead of installing over
> a PTE that is already set, so a PTE below the failure point can
> only be ours, and a PTE above it belongs to somebody else, for
> example when the caller's range overlaps an existing mapping.
>
> The flush_cache_vmap() now only runs when the mapping succeeded,
> as flushing a half-installed mapping is pointless. The undo flushes
> the cache and the TLB itself with vunmap_range_nokmsan(), which
> leaves the KMSAN metadata alone.
>
> The KMSAN metadata is set up for the whole range before the mapping
> starts, so the undo tears it down as a whole and flushes its TLB
> right away, since the undo paths do not go through the lazy purge
> and vmap() may retry the range right after. The undo may run with
> a non-blocking gfp mask, so it passes gfpflags_allow_blocking() as
> can_resched.
>
> The undo calls a new kmsan_vunmap_range(), which tears the
> metadata down and flushes its TLB in one go.

Can we call kmsan_vunmap_range_noflush() directly in
vmap_pages_range_noflush() and vmap_pages_range_batched()?
Nobody will touch the shadow/origin metadata after a failed mapping
until the VA is vmapped again, and the next call to
kmsan_vmap_pages_range_noflush() flushes both metadata TLBs normally
(despite the _noflush suffix).
Using kmsan_vunmap_range_noflush() also matches normal
vunmap_range_noflush() and avoids issuing two TLB flush IPIs from the
non-blocking error path.

