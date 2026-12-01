Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C84B1606A31A
	for <linuxppc-dev@archiver.kernel.org>; Tue,  1 Dec 2026 21:48:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=biqcjAKf
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jfDzn3hWjz3fMB;
	Wed, 02 Dec 2026 08:48:53 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796161733;
	cv=none; b=R51FFyz7V7Xf0JmfpQXBdpKn55nfqxYDcmAX7IzUMpNqM34PjA19Y88huM5kvztUQvk3OFIwKpogqnVzOgU6/7MGPVgvx2Ln8Jl7xIU7GvQ9lGbqoVYl1kwDHDiGXEhI0xTCUB+AIFt4YApah7r9zFoNdyn/3BRlyrlKkuyBUxZFXwUZlsD3KojWMaLqe3Y36axSWwcryRLcPMNF9L7ZlmplkXVkIsr+wjfhXLJjZ02JJM+Dby6ebE7NU1rOy4PGzXNcA3BdroZ0pKW1n25Bd3l2xk4YYYeWoIhk+vPGrI/AlLrPHdwcVK4Z5wNYK4zlUdvw8ncjSH8YaFK8UhXaJg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796161733; c=relaxed/relaxed;
	bh=Lwaol2NdH9Ds2Rnw6djcib2i7nqlrFF8UY7flFsGfzw=;
	h=Content-Type:MIME-Version:Message-Id:In-Reply-To:References:
	 Subject:From:To:Cc:Date; b=cEOaZgxoY0mOR0Q84BqnKLge5Yghbf3T55hh7cIrhPt2D/dC81788Xp474IZStmJmodm0DDZquB719b2nsCs9zw3c8sn44UpCl2ic0K5MpxzFwztjpHAVEUkMK/7OCwc6ufeDyLphknjOaVB0EcZsa2Gm7HUHMHGNgx5Tf6DPWPKVvktrbb5YTThzUbXde7rdSUZLTDVelWQU7k/fKQB/642zDwgEx/VfeEMG8ovTrMCQAHrlnuP1diRyrdkpS/ZgGQkoNLJ62J9lxfi8miM90hIqTIj5F6xiJLwIdfBSfnpF+4CTr88F076ir14dRJZ/FIF0PAPp/KeaKEzrKrxPQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=biqcjAKf; dkim-atps=neutral; spf=pass (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=bot+bpf-ci@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=biqcjAKf;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=bot+bpf-ci@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jfDzm1csRz3fJq
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 02 Dec 2026 08:48:52 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 0EFFA42B80;
	Tue,  1 Dec 2026 21:48:50 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 941601F000C1;
	Tue,  1 Dec 2026 21:48:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796161729;
	bh=Lwaol2NdH9Ds2Rnw6djcib2i7nqlrFF8UY7flFsGfzw=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=biqcjAKfUyIlT+oJSVVviMOSXqZaCIDJRV1ndtnceqlUc/D4EVOa9upiaFyVf5Ggn
	 Az31kqkx/c8YRJSWz6axw01vVhPl6BIlxdcx8zyDxXPlceTU+Mtsosu/yJH4E1tm7s
	 g3jFe5yc8ppIdUqlVYHShl5D+zHs2joELN5mMsM36hhvZJk+KRbdUAWZxPf7JWwu2+
	 VLRkCNF1b0V6FWxxdy8UJhGmm0370HO8D4Rx+gqNtK1d42VHX8ehPZYwVyBNbzzwjE
	 cokDnLgdmgcpo79DrhCz1+l4LekNYCiQBUSkI+XbEhO7rHcvQeCIY/LdzJRv+tQrRT
	 dPsOTZJpIWeHQ==
Content-Type: multipart/mixed; boundary="===============4620686910326288090=="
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
Message-Id: <0aab52f0c49692ab735e03b06e95cd138a85fc4ad37e76751d99d4cbbd517a46@mail.kernel.org>
In-Reply-To: <20261201042201.3199928-2-song@kernel.org>
References: <20261201042201.3199928-2-song@kernel.org>
Subject: Re: [PATCH v3 01/22] x86/paravirt: Mark native pv_ops helpers notrace
From: bot+bpf-ci@kernel.org
To: song@kernel.org,linux-kernel@vger.kernel.org,linux-trace-kernel@vger.kernel.org,live-patching@vger.kernel.org,linux-arch@vger.kernel.org,linux-arm-kernel@lists.infradead.org,linuxppc-dev@lists.ozlabs.org,linux-riscv@lists.infradead.org,bpf@vger.kernel.org
Cc: rostedt@goodmis.org,mhiramat@kernel.org,mark.rutland@arm.com,peterz@infradead.org,tglx@kernel.org,frederic@kernel.org,paulmck@kernel.org,catalin.marinas@arm.com,will@kernel.org,maddy@linux.ibm.com,mpe@ellerman.id.au,npiggin@gmail.com,chleroy@kernel.org,pjw@kernel.org,palmer@dabbelt.com,aou@eecs.berkeley.edu,alex@ghiti.fr,ast@kernel.org,daniel@iogearbox.net,andrii@kernel.org,ojeda@kernel.org,kernel-team@meta.com,song@kernel.org,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Tue,  1 Dec 2026 21:48:46 +0000 (UTC)
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============4620686910326288090==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> x86/paravirt: Mark native pv_ops helpers notrace

TL;DR: Design question: Peter Zijlstra's v3 objection to sprinkling notrace on
native pv_ops helpers as unmaintainable looks unresolved; is there an
alternative, or was it settled elsewhere?

> diff --git a/arch/x86/include/asm/desc.h b/arch/x86/include/asm/desc.h
> --- a/arch/x86/include/asm/desc.h
> +++ b/arch/x86/include/asm/desc.h

[ ... ]

> -static inline void native_write_idt_entry(gate_desc *idt, int entry, const gate_desc *gate)
> +static inline void notrace native_write_idt_entry(gate_desc *idt, int entry, const gate_desc *gate)
>  {
>  	memcpy(&idt[entry], gate, sizeof(*gate));
>  }

In the v3 discussion, Peter Zijlstra objected to this approach:

  I must say.. I hate this with a passion. This is unmaintainable garbage.

Steven Rostedt asked for elaboration and defended the annotations as being
analogous to noinstr, but no further reply from Peter or the author is in
the thread.

Is there an alternative to sprinkling explicit notrace on each of these
native helpers that addresses that maintainability concern, or has the
objection been settled elsewhere?


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/46748297297
--===============4620686910326288090==--

