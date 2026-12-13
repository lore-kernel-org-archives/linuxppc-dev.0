Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8A91606A32F
	for <linuxppc-dev@archiver.kernel.org>; Sun, 13 Dec 2026 11:01:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gDbN0saY
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jnL3c2H38z30CZ;
	Sun, 13 Dec 2026 22:01:48 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.105.4.254
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797159708;
	cv=none; b=QsKr9X2MR6ENchb9sh1z+/ohT5biHbPcBn7QWCVRJK3NW5zzL4myourEGepdxo9gU1WUMQc+apqoTtxrf/Qnzpfds9P0SpjQ1DbeqRTTtT0E7rvWTFR3ucJWyFxdmuiGuNhEbWKtZbwwhBoO7Dr4QobvAke7shkiihGdi7toCYXoclSsOxz7oSaUehc93VFhzJs89O15FpQiJcnXfj9sguBsbaxuQOnTXjXl6HFY4MB3dhuZeE0nNOZfiKYhKLuqI0p5m+gBy2NPZQlC4wVnjReIJS4Nn5ovh/wDzpDJf97SmkvVraWau39NeJxIlO8wl5iVfohLWamN31NgXxu5SQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797159708; c=relaxed/relaxed;
	bh=jI1YE7mZ+S5a+i30frh3aBYLP4gmODccPkw6IFH+g9o=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type; b=HwbGfC45jg6LVThQUbKok+nXS256PN1mwTYvvSP/0MFdUnQegUQZmd8PaX3FTzus20OvHYhlhtE/Uc/dO151NhmSipt407dv1nD3x9VCLbjVg7FXcwh6jIFLRr5oa6CjJoHsyjor/YUBsSQX8B64tmTeas2cMYNy16dy0W6eoqR+SaO3eFyzpXxJxNmmQL3w18MR8XJwQ9lk7TXBqScHVVeTh5ky13VphsZhpVzYXo9pbz+eHzDFNI23Qb+1wGz8chIrqGMC2wGXoGk15cPuTBYGya7tBxd1uRLriThAt9FEldoz/HetW8Io1mZvwoR1DWRqVuPL8C6X2vrn8i/1Jw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gDbN0saY; dkim-atps=neutral; spf=pass (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=mhiramat@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gDbN0saY;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=mhiramat@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jnL3b39mQz2ySS
	for <linuxppc-dev@lists.ozlabs.org>; Sun, 13 Dec 2026 22:01:47 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 99B7F60CF0;
	Sun, 13 Dec 2026 11:01:44 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3DF6A1F01562;
	Sun, 13 Dec 2026 11:01:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797159704;
	bh=jI1YE7mZ+S5a+i30frh3aBYLP4gmODccPkw6IFH+g9o=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=gDbN0saYggObrVpklR9maRnSwNNCZdOMaYexp/JYuL99WYFrH6ns7p+5miuAHgdVp
	 VtI3meEn3a46h6PRSIrDJ9ZDaRAK7sEEZc/H+fvZV3603lQBwmFrSkIglmCLDcggAP
	 CJdA6hQveAMa4Pt8lcrlUFToEDsxbsAg/OsBuq6hhqplVgbfu1W/m9MZ0P4jFyaLaM
	 FxU2+V41K/Oo9Y1MPs+6+bi868E0smPcTNRhsWHp/q8ntc7pTacMEEYBCg9SfCKtJj
	 CTiAsIIDFIVhbMTDxT33yNl2zoXthhxJUkvMh9NussBUw2d7rR2jrFx2o6I0Ua+XCP
	 GlNvDrZD8FDWA==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: Yifan Feng <evanfengff@gmail.com>
Cc: Steven Rostedt <rostedt@goodmis.org>, Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, x86@kernel.org, Madhavan Srinivasan <maddy@linux.ibm.com>, Michael Ellerman <mpe@ellerman.id.au>, Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, Heiko Carstens <hca@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>, Alexander Gordeev <agordeev@linux.ibm.com>, Huacai Chen <chenhuacai@kernel.org>, linux-trace-kernel@vger.kernel.org, linuxppc-dev@lists.ozlabs.org, linux-riscv@lists.infradead.org, linux-s390@vger.kernel.org, loongarch@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 0/2] rethook: link the node before replacing the return address
Date: Sun, 13 Dec 2026 20:01:38 +0900
Message-ID: <undine-1797159698278533907-42e146e25637b123@undined.local>
X-Mailer: UndineD 0.1
In-Reply-To: <20261211015502.55084-1-evanfengff@gmail.com>
References: <20261211015502.55084-1-evanfengff@gmail.com>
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
Content-Transfer-Encoding: 8bit
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 10 Dec 2026 17:55:00 -0800, Yifan Feng <evanfengff@gmail.com> wrote:
> rethook_hook() replaces the return address of the probed function with
> arch_rethook_trampoline before the node that holds the real address is
> on current->rethooks.  A stack unwinder that runs in between, from an
> interrupt or an NMI, finds the trampoline address but no node for it,
> and the stack trace ends at the probed function.
> 
> The fix follows the order that Masami Hiramatsu asked for [1]: save the
> real return address in the node, link the node with ordered stores, and
> only then replace the return address.
> 
>   Patch 1 adds __llist_add_local() to llist.h.
>   Patch 2 is the fix.  It moves the store of the trampoline address out
>           of arch_rethook_prepare() into a new arch_rethook_set_return(),
>           on the five architectures that have rethook, and links the
>           node between the two calls.
> 
> Testing, on v7.4-rc5 without and with the series:
> 
> x86-64 (KVM guest): return probes on 44 functions, call chains sampled
> by a cycles perf event for 60 seconds.  Chains cut short in
> rethook_hook(): 415 of 120527 without the series, 0 of 121677 with it.
> The kprobes KUnit test and the kprobe, dynevent and ftrace selftests
> give the same results without and with the series.  A KASAN and lockdep
> kernel with the series reports nothing under the same load.
> 
> riscv64, s390x, ppc64le: cross-built with gcc 12 and booted in QEMU
> (TCG).  The kprobes KUnit test passes without and with the series.
> riscv64 and ppc64le were booted with v2; kernel/trace/rethook.o,
> kprobes.o and the arch rethook.o compile to the same code with v3
> there.
> 
> loongarch64: build-tested only (gcc 14.2).  I could not boot it in the
> QEMU that I have.
> 
> Changes in v3:
> - Patch 1: the helper is renamed to __llist_add_local(), has a
>   kernel-doc comment that states its rules, and returns bool like
>   __llist_add() (Steven Rostedt, Masami Hiramatsu, Sashiko).
> - Patches 2 and 3 of v2 are one patch (Masami Hiramatsu).
> - __rethook_find_ret_addr() reads the list pointers with READ_ONCE(),
>   which the comment of the helper asks of a reader.

Looks good to me. Let me pick those to fixes branch.

Thank you!

-- 
Masami Hiramatsu (Google) <mhiramat@kernel.org>

