Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99A1D606A31A
	for <linuxppc-dev@archiver.kernel.org>; Tue,  1 Dec 2026 04:55:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k1AcdiCg
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jdpVn51RDz3bpd;
	Tue, 01 Dec 2026 15:55:45 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796100945;
	cv=none; b=F63BQmc1EZHL1I4/J1poci1c6giojZMkWF9/osg+Gs/fSq1wK+ZY+s1DkQiLKZVdLAeyYmkRQzdbiVOiIrKtLTQ/fpMkI1omRejuZCaQe8OdFR0/EUCoyYesYLQ8n80YqQyqrvOAPhk9UoYZ36L9orEG0d1gdIxgeJCwTzPuLBW/bRSo46ADViWl/4jwsxNCX9YvdXhRxIlAY70yh09oDg/96MEbrHoOh8FWmIZWXxiPBOGdKOzDyfdT5+7oIbfgNOoQv8z7fiSrttVntZ6h+6dOTudInqWqm7zIm/WgWAuzN91bJZ39O8wSUnP0/ToxsmngMY/AcaTHDKSAW9wYsw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796100945; c=relaxed/relaxed;
	bh=TEWBLNcda2ayhDx9vRg7cYwkBzpabkVYGurnYgxVhKg=;
	h=Content-Type:MIME-Version:Message-Id:In-Reply-To:References:
	 Subject:From:To:Cc:Date; b=ErVfrOMqPLmfcDlIm8yI0hV7TCNGfMBOaLUtGNIxBFO8b63T1arKP4i+I5lFVlLHWtXorQs+TRixgE4Feo4hd66QDw6Rpm2LOfuffOcZwXmE5SEti2iSf1kNHlmA+k1Q2OXkm+cEDqrZP8NNfFUDeGR30xaYLfameOiqZfpR53PBG2W43HenoN+N09pVLhF+0bOIGUsZL3/sRoLBNS6G+5tlUWIXi1HHLr4QFSXzPhloAK3rkbA3YjKWAKWgEP4Vj7SnBudbYmtHrXVvsUDOxHqntn/eiNGROLcjZcxDpbKjFvYh6ijjLbMWPW8RiMVinYsWSnkDD581o7dFTZEbcQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k1AcdiCg; dkim-atps=neutral; spf=pass (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=bot+bpf-ci@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k1AcdiCg;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=bot+bpf-ci@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jdpVm6qhcz3bl5
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 01 Dec 2026 15:55:44 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 47BA74504D;
	Tue,  1 Dec 2026 04:55:43 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D798B1F00893;
	Tue,  1 Dec 2026 04:55:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796100943;
	bh=TEWBLNcda2ayhDx9vRg7cYwkBzpabkVYGurnYgxVhKg=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=k1AcdiCgSnUTKA+DzmoygZZFJ3dbGuUyeypmlADD2rKRIdKprIYNtybjRE/iGAjYl
	 HnnZzCdjZJhnRvpqiahlSX3FIQY3PZNU00UUuD9UIeYwYjAnGchAv/oSS2ZaU2Frlr
	 zmXzFZLs+FZom+18cGEk2yBktmqrf6JRCX7XKe4Twd93HW/D05bgLGmSWQfsrih9TO
	 xdso2ma4ecppBMKigGEZd9L0n66VJD/totZ5aQAjytNxB32YdFrHHc/bYnVKww8zcs
	 j2uTS1gLIF+m29UCtjByCVcJRFR+QFGkNljk4LP8ZulpXmXteeJlCaut2GwDbzx3sK
	 H0tKeK5fY5eCQ==
Content-Type: multipart/mixed; boundary="===============8360390418620704777=="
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
Message-Id: <e329490ffb6be11c7bb9714de7b478abb0671b1d368e921644e2ab2133f9b76d@mail.kernel.org>
In-Reply-To: <20261201042201.3199928-4-song@kernel.org>
References: <20261201042201.3199928-4-song@kernel.org>
Subject: Re: [PATCH v3 03/22] bpf: Mark bpf_spin_lock helpers notrace
From: bot+bpf-ci@kernel.org
To: song@kernel.org,linux-kernel@vger.kernel.org,linux-trace-kernel@vger.kernel.org,live-patching@vger.kernel.org,linux-arch@vger.kernel.org,linux-arm-kernel@lists.infradead.org,linuxppc-dev@lists.ozlabs.org,linux-riscv@lists.infradead.org,bpf@vger.kernel.org
Cc: rostedt@goodmis.org,mhiramat@kernel.org,mark.rutland@arm.com,peterz@infradead.org,tglx@kernel.org,frederic@kernel.org,paulmck@kernel.org,catalin.marinas@arm.com,will@kernel.org,maddy@linux.ibm.com,mpe@ellerman.id.au,npiggin@gmail.com,chleroy@kernel.org,pjw@kernel.org,palmer@dabbelt.com,aou@eecs.berkeley.edu,alex@ghiti.fr,ast@kernel.org,daniel@iogearbox.net,andrii@kernel.org,ojeda@kernel.org,kernel-team@meta.com,song@kernel.org,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Tue,  1 Dec 2026 04:55:39 +0000 (UTC)
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============8360390418620704777==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> bpf: Mark bpf_spin_lock helpers notrace

TL;DR: Commit message only: the claim that nothing called by
bpf_spin_lock()/unlock() is traceable looks inaccurate, since out-of-line
callees like queued_spin_release_traced() and the qspinlock slowpath remain
traceable; narrow it or cover them.

>     bpf: Mark bpf_spin_lock helpers notrace
>
>     [ ... ]
>     __bpf_spin_unlock_irqrestore(), __bpf_spin_unlock()
>     and queued_spin_unlock() run with the lock held, so an fentry program
>     attached to an out-of-line copy of one of them can hit the same
>     deadlock. These copies are untraced today only because inline implies
>     notrace.
>     Mark all of these helpers notrace explicitly, so that nothing called by
>     bpf_spin_lock() and bpf_spin_unlock() is traceable. No functional
>     change.
>     [ ... ]
>     Signed-off-by: Song Liu <song@kernel.org>

Is the claim that "nothing called by bpf_spin_lock() and bpf_spin_unlock()
is traceable" accurate?

The patch only covers the inline helpers, and btf_id_deny in
kernel/bpf/verifier.c has no lock entries.  Some out-of-line callees
remain traceable.

With CONFIG_QUEUED_SPINLOCKS_TRACE_CONTENDED_RELEASE and no x86
PARAVIRT_SPINLOCKS, the generic queued_spin_unlock() calls the extern
queued_spin_release_traced():

  kernel/locking/qspinlock.c:queued_spin_release_traced()

It runs with the lock still held, which is the same deadlock the message
describes, and it is not marked notrace (qspinlock.o is not built without
-pg).

queued_spin_lock_slowpath() / native_queued_spin_lock_slowpath() in
qspinlock.c is also a traceable out-of-line function called from the
bpf_spin_lock() path.

The x86 "static inline queued_spin_lock_slowpath" wrapper and
native_queued_spin_unlock() in paravirt-spinlock.h are plain inline and
are not marked.  The end of this series (a833438864c3) removes notrace from
inline, so an out-of-line copy of that wrapper in helpers.c would then
become traceable.

Could the sentence be narrowed, or should these callees be covered as well?


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/46577721107
--===============8360390418620704777==--

