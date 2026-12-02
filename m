Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15BAC606A329
	for <linuxppc-dev@archiver.kernel.org>; Wed,  2 Dec 2026 02:40:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=TwRYRpk8
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jfMRD1qJhz3ckc;
	Wed, 02 Dec 2026 13:39:36 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::645"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796179176;
	cv=none; b=V2duSbCt8StiQHjKpyKN15VimYQZ9k2gqrHT7ZhQ4gA76Uyd6NKdWese5kihUuKGhgwkbal0Gy5qV3ANrFB4bHcDc7lnpQ2zPAYW3rIiv0MQuMulIQxJYbhXRQz3hCLvHSGg0hvhta3YCYoevpdpJFYZopYE5zMzHbtoIlsjfje+BLIV0VJFlpDu3mgEzH1hIsmlP+Lm2DhkaaCKu665Dt41J7OlQ5ra5bg5+lLl8uez+j0aTEbTDGQdtIk2F2XxbrkILoEKv76AsD25oiP3vqMfYg1KpnLXowFMxkeWsnueJjgRUJ2Uq+M+xeuvGk3zxgtVUxyQ2lYAF8AgwlW+aA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796179176; c=relaxed/relaxed;
	bh=TMeReKoC4NvpZzCgrCHSVmIs0gx+dcl0dloObctf+IA=;
	h=Date:In-Reply-To:Mime-Version:References:Message-ID:Subject:From:
	 To:Cc:Content-Type; b=T7Y1piL0NohhwMGeq33NO4+Rxo53l/7KcihDu3oKTTjhTW147iaTTBMELYzim8AsKPHu97XJ8YRTP12YhtRcHsiNrhsIyPmT4GSZcTh6iFNRSQFg86d8qni3rymmF7c4aj094KtERJcKzRhlcL17yf0Y6D3YZ4jWepqMZMU3FlB2dVkOZi2s2NHAAsKkXTxdQiiSCXPvGLHWlux5UR/ZO9bpZ5QOLOgDLT3anv9UTyW7EwvTFWreM16VYRZruxayHII1Rcia8FycAifU3IUGmZeAuXLE1/BwqQi59JrHUUK30hoaWDEHx58aucWXzVUp6JlmYsBAoLZnAxmtJSF2lw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=google.com; dkim=pass (2048-bit key; unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=TwRYRpk8; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::645; helo=mail-pl1-x645.google.com; envelope-from=35iqpawokdisy8w39vw832v33v0t.r310x29c44r-sta0x787.3e0pq7.36v@flex--jthoughton.bounces.google.com; receiver=lists.ozlabs.org) smtp.mailfrom=flex--jthoughton.bounces.google.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=TwRYRpk8;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=flex--jthoughton.bounces.google.com (client-ip=2607:f8b0:4864:20::645; helo=mail-pl1-x645.google.com; envelope-from=35iqpawokdisy8w39vw832v33v0t.r310x29c44r-sta0x787.3e0pq7.36v@flex--jthoughton.bounces.google.com; receiver=lists.ozlabs.org)
Received: from mail-pl1-x645.google.com (mail-pl1-x645.google.com [IPv6:2607:f8b0:4864:20::645])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jfMRC3vP3z3dmy
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 02 Dec 2026 13:39:35 +1100 (AEDT)
Received: by mail-pl1-x645.google.com with SMTP id d9443c01a7336-2f0f5721453so47541505ad.0
        for <linuxppc-dev@lists.ozlabs.org>; Tue, 01 Dec 2026 18:39:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796179173; x=1796783973; darn=lists.ozlabs.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TMeReKoC4NvpZzCgrCHSVmIs0gx+dcl0dloObctf+IA=;
        b=TwRYRpk8jNLAfqat8UZd2FP3Iz55asNOiy1nixQZy+mVFY2t8JIi2drPXK7x+j00BS
         4mGkxzhjE8AvXg1hfgXEkdQEMHQLRK6Ob5zF4D1mQbcRo5XIf36vEJ60LL1scY9NB4SI
         JOVBtpORyG1vi2cGfKiDl95zHUA/aGlAp8jCEArX3D9YUc7fZ7VSVXK9OW5cL1HzFRBF
         29chXa678rUJ6p3sBUGCoPZHUEwVcvWWXZLllKQefIh5OZW1MIZ1BwW6wO8BiBB97fc0
         z3o5dZchifsb0ag+3dp9Hk3+3lzvpjmSk2yC2KQA7NGd47A7ff1F3wb2Vkhaa1HRZhtS
         lxCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796179173; x=1796783973;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TMeReKoC4NvpZzCgrCHSVmIs0gx+dcl0dloObctf+IA=;
        b=vYIA2aGSS+x0+Eg0uLOGRbQGFUWKW7ASM4xt9fhSbYnas8Q8Zu63/S0E65DksKgdtx
         Flb63Ak4dPH2pRdhc2cHGAfJgcA1ISPh8WyQcixfs4R0o9JSJ0Wopd0XbxivAQkA7RjC
         MNj0fw21tt8/JvOnKibPVTvh84GolN9ZyLQuQG3vPUSdInkLQx1lNs7v+iSJiSeHvll9
         LFIT2zG/l6hLhJhWDxhInpBSyMOM9FDMe2Lc1WmzKWaYRiz4G0jwCwLLAFB0o/jqcW4k
         AikjYexUbVf68h/ftlQx4o+obQ++3ldtvhH3N5Y7WLAqp6YyFSXuzOHdRMwgx1nTn0YP
         n54A==
X-Forwarded-Encrypted: i=1; AL+hErEapNDnx7WRYuuvfNjZwI9tFfJlfTdnWmd/f8aA6mwRv8MHrjD0lgnyKCyN7oAvEOpmch8EQVeu8moZsjc=@lists.ozlabs.org
X-Gm-Message-State: APuU4Z9+8p4LIyivymWeX8fs3BkAT6mS20C+YvwjwZZOGZTMmWMNIROs
	i77PVvpg+g2esk9Hbn8I+nvEIPylTCbEaPvdVLpw/IR5CgrP/J1TytIECCd7URDmhww6OwyV+oO
	fHcM0jCiLxJp8lJjOukoU4A==
X-Received: from plrc4.prod.google.com ([2002:a17:902:aa44:b0:2f0:43fa:d088])
 (user=jthoughton job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:903:440c:b0:2f1:4efb:5636 with SMTP id d9443c01a7336-2f14efb56c4mr81598785ad.61.1796179172966;
 Tue, 01 Dec 2026 18:39:32 -0800 (PST)
Date: Wed,  2 Dec 2026 02:39:12 +0000
In-Reply-To: <20261202023920.595207-1-jthoughton@google.com>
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
Mime-Version: 1.0
References: <20261202023920.595207-1-jthoughton@google.com>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
Message-ID: <20261202023920.595207-6-jthoughton@google.com>
Subject: [PATCH v2 05/12] perf/core: Don't unwind the user stack without an mm
From: James Houghton <jthoughton@google.com>
To: Andrew Morton <akpm@linux-foundation.org>, Alexander Viro <viro@zeniv.linux.org.uk>, 
	Arnd Bergmann <arnd@arndb.de>
Cc: Sean Christopherson <seanjc@google.com>, Paolo Bonzini <pbonzini@redhat.com>, 
	Jim Mattson <jmattson@google.com>, Jens Axboe <axboe@kernel.dk>, 
	David Hildenbrand <david@kernel.org>, Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, 
	Borislav Petkov <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org, 
	Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
	Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Madhavan Srinivasan <maddy@linux.ibm.com>, Chris Zankel <chris@zankel.net>, 
	Max Filippov <jcmvbkbc@gmail.com>, Dinh Nguyen <dinguyen@kernel.org>, 
	Simon Schuster <schuster.simon@siemens-energy.com>, David Sterba <dsterba@suse.com>, 
	Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, KP Singh <kpsingh@kernel.org>, 
	Matt Bobrowski <matt@bobrowski.net>, Peter Zijlstra <peterz@infradead.org>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Steven Rostedt <rostedt@goodmis.org>, Masami Hiramatsu <mhiramat@kernel.org>, linux-mm@kvack.org, 
	linux-arch@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	linux-block@vger.kernel.org, linux-btrfs@vger.kernel.org, bpf@vger.kernel.org, 
	linux-trace-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-riscv@lists.infradead.org, 
	linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org, 
	kvm@vger.kernel.org, io-uring@vger.kernel.org, 
	James Houghton <jthoughton@google.com>
Content-Type: text/plain; charset="UTF-8"
X-Spam-Status: No, score=-26.3 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

get_perf_callchain() only checks is_user_task(current) when the regs it
is given aren't user mode regs. That's fine for perf events: a task's
own events are torn down by perf_event_exit_task() before exit_mm(), and
samples from CPU-wide events go through perf_callchain(), which already
skips the user callchain if current isn't a user task with an mm.

However, BPF's bpf_get_task_stack() (and bpf_get_task_stack_sleepable())
call get_perf_callchain() directly, passing task_pt_regs(current) when
called on the current task. Those are user mode regs for a user task even
after it has gone through exit_mm(), e.g. when the helper is called from
a program attached to exit_files() or to the dying task's final
sched_switch.

perf_callchain_user() then unwinds the user stack without an mm. That
access does not reliably fail: the user half of the address space
belongs to whatever mm happens to be lazily loaded, if any, so the
unwinder may read another task's memory. This affects e.g. arm64,
riscv, loongarch and csky, whose perf_callchain_user() doesn't check
current->mm itself.

Check is_user_task(current) regardless of the regs' mode.

Fixes: fa28dcb82a38 ("bpf: Introduce helper bpf_get_task_stack()")
Signed-off-by: James Houghton <jthoughton@google.com>
---
 kernel/events/callchain.c | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/kernel/events/callchain.c b/kernel/events/callchain.c
index 9d24b6e0c91f..a451ca2a5573 100644
--- a/kernel/events/callchain.c
+++ b/kernel/events/callchain.c
@@ -245,11 +245,15 @@ get_perf_callchain(struct pt_regs *regs, bool kernel, bool user,
 	}
 
 	if (user && !crosstask) {
-		if (!user_mode(regs)) {
-			if (!is_user_task(current))
-				goto exit_put;
+		/*
+		 * Even if @regs are user mode regs, e.g. task_pt_regs(current)
+		 * passed in by bpf_get_task_stack(), current may already have
+		 * gone through exit_mm().
+		 */
+		if (!is_user_task(current))
+			goto exit_put;
+		if (!user_mode(regs))
 			regs = task_pt_regs(current);
-		}
 
 		if (defer_cookie) {
 			/*
-- 
2.56.1.911.g883d8bcb20-goog


