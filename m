Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38AAE606A320
	for <linuxppc-dev@archiver.kernel.org>; Tue,  1 Dec 2026 21:49:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LotOOnFA
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jfF002KTLz3fRF;
	Wed, 02 Dec 2026 08:49:04 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796161744;
	cv=none; b=hX6xW+6GaSrP+sbJzPTShPbAKo/wFLmDCAvFZMrdRha6tFCxEcC9YVEyHkLWvfWefjhieUMOpVXMJhGZ3CFjaX+mDJpcyViJtQl5hBVWhNyXarl2EfTe1l266WXr/MrKj01i5As3hojZuBjf/H48ae3bwKrXoA+Yb5EJ9fYR/zp8GipK8BSFJ5DIgDCmEviqYagvSFCyMj6cIEtkZ5E1S8lso5nFTUHDF2SYBDMzJXyLEGo4fvqno4kO7lEGtb+6CQ3m80OvzACWukdeLifIL+shYu09BcutslU38gvmRl/dj3sw+pwNWdQmexZPXSsnCUpoTXRuUZ3tQNKD+29hzg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796161744; c=relaxed/relaxed;
	bh=Kx1Vot91SR9+0SvM9ESsju92PXyi67PrY13T2mj08Ms=;
	h=Content-Type:MIME-Version:Message-Id:In-Reply-To:References:
	 Subject:From:To:Cc:Date; b=QwUC5vbWMyPRK+Uc0tnKq8qjMF4wHpvpIqeZ0Is0A7eDzbb5XfP1YPUFAdUA7bvbonCJFt6xEYfMQ/dqR1TUG9ED/9oAvmth0Db1Oe2S3VymbTi8tnDzeFTIntuGdRS6VnU+B472DiMyMAsE84WrES/TSbw51ZqTGhYa8W4G5b+GSac1mXx7Dm5KkaMwIx6+T84a9Uyr4a2tbMD9vR0JITGzpokzfFxsB+UQWE/I4I7tYFxtWE/IRHKOSs+ZXQ4rlwV52brEK8oW6up/eFus2nidu2gLswdk/3e4dge0fmRQ0a3ysslzGvTlcd8A92TZTH4WfgQs0ekICxiVHuJQZw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LotOOnFA; dkim-atps=neutral; spf=pass (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=bot+bpf-ci@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LotOOnFA;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=bot+bpf-ci@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [IPv6:2600:3c04:e001:324:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jfDzz3hbpz3fMB
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 02 Dec 2026 08:49:03 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 710406060D;
	Tue,  1 Dec 2026 21:49:01 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 51B2A1F00897;
	Tue,  1 Dec 2026 21:48:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796161740;
	bh=Kx1Vot91SR9+0SvM9ESsju92PXyi67PrY13T2mj08Ms=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=LotOOnFAFhGWkIran9NdzX9ivxemwMv9dE9/ZHgxdIKkjGA6IzjtPI6k6+/kt9JSD
	 ynv57Yu5gSuSWWa0YhRDJ06KcpCgEXhcK2U1LY2u9gXUNEaIAUqC5ZuYmCSPkGMAQz
	 kVR3NYr6gXns/havmeXq40d6gfQvu8Nhok5UhutI9Iltn1cponPx0vkOdlfHZ8nyo6
	 aT4dJHaZhO+K4I3/iUMrFMG1g+lk30pukPvFvcjvc/LrmbUeIseJ8boUx9pXXBDF94
	 tU4nTMZWp9+z6rxF3RQYPEYP6gjMFlGcGUWsFq8NlA9uC//WjmPbZS1gVsxX559hb2
	 ZtLn7mrY/Wm1Q==
Content-Type: multipart/mixed; boundary="===============2008535801873605411=="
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
Message-Id: <c62f3fc27856984f9986e1088779275588d1415994f458b14d3590fa186d459f@mail.kernel.org>
In-Reply-To: <20261201042201.3199928-21-song@kernel.org>
References: <20261201042201.3199928-21-song@kernel.org>
Subject: Re: [PATCH v3 20/22] powerpc: Mark helpers called from noinstr code notrace
From: bot+bpf-ci@kernel.org
To: song@kernel.org,linux-kernel@vger.kernel.org,linux-trace-kernel@vger.kernel.org,live-patching@vger.kernel.org,linux-arch@vger.kernel.org,linux-arm-kernel@lists.infradead.org,linuxppc-dev@lists.ozlabs.org,linux-riscv@lists.infradead.org,bpf@vger.kernel.org
Cc: rostedt@goodmis.org,mhiramat@kernel.org,mark.rutland@arm.com,peterz@infradead.org,tglx@kernel.org,frederic@kernel.org,paulmck@kernel.org,catalin.marinas@arm.com,will@kernel.org,maddy@linux.ibm.com,mpe@ellerman.id.au,npiggin@gmail.com,chleroy@kernel.org,pjw@kernel.org,palmer@dabbelt.com,aou@eecs.berkeley.edu,alex@ghiti.fr,ast@kernel.org,daniel@iogearbox.net,andrii@kernel.org,ojeda@kernel.org,kernel-team@meta.com,song@kernel.org,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Tue,  1 Dec 2026 21:48:57 +0000 (UTC)
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============2008535801873605411==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> powerpc: Mark helpers called from noinstr code notrace

TL;DR:
- Nit: modified declarations still use __inline__ instead of inline, as
  requested on v3
- Question: is notrace on unused poll_pending() needed, since it still hits
  hcall tracepoints?

> diff --git a/arch/powerpc/include/asm/atomic.h b/arch/powerpc/include/asm/atomic.h
> index d1ea554c33ed..60af4f955d99 100644
> --- a/arch/powerpc/include/asm/atomic.h
> +++ b/arch/powerpc/include/asm/atomic.h
> @@ -24,7 +24,7 @@
>  #define __atomic_release_fence()					\
>  	__asm__ __volatile__(PPC_RELEASE_BARRIER "" : : : "memory")
>  
> -static __inline__ int arch_atomic_read(const atomic_t *v)
> +static __inline__ notrace int arch_atomic_read(const atomic_t *v)
>  {
>  	int t;
>  

Christophe Leroy pointed out on v3 that include/linux/compiler_types.h says
"New kernel code should only use the inline spelling", and asked for
__inline__ to be changed to inline on all the lines this patch modifies.

Could the modified declarations here, such as arch_atomic_read() and
arch_atomic_set(), switch from __inline__ to inline?

[ ... ]

> diff --git a/arch/powerpc/include/asm/plpar_wrappers.h b/arch/powerpc/include/asm/plpar_wrappers.h
> index f2b6cc4341bb..dd45f632272d 100644
> --- a/arch/powerpc/include/asm/plpar_wrappers.h
> +++ b/arch/powerpc/include/asm/plpar_wrappers.h
> @@ -13,12 +13,12 @@
>  #include <asm/lppaca.h>
>  #include <asm/page.h>
>  
> -static inline long poll_pending(void)
> +static inline notrace long poll_pending(void)
>  {
>  	return plpar_hcall_norets(H_POLL_PENDING);
>  }

This isn't a bug, but is the notrace on poll_pending() needed?  It has no
callers in the tree, and the plpar_hcall_norets() it calls still goes
through the hcall tracepoints.

By contrast, cede_processor() just below uses plpar_hcall_norets_notrace()
because tracepoints cannot run inside RCU idle regions, so notrace on
poll_pending() may suggest it is safe to call from such regions.

[ ... ]


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/46748297297
--===============2008535801873605411==--

