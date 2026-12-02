Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 843C9606A323
	for <linuxppc-dev@archiver.kernel.org>; Wed,  2 Dec 2026 02:40:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=XY0fqd9V
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jfMRC00v6z2yLY;
	Wed, 02 Dec 2026 13:39:35 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::548"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796179174;
	cv=none; b=e1x46f+nWdExzabYWiR5gwk1OuwQFsjMurVFBGeCCZ8r70bDTnejDVf3DqF7ncPKomELNKy8Yiz2EsW6Wss89A8MVgyErCioy4RzSO0euqpZ3MgWkjDNsTAd3tZvoNzWWPHWiydGSI50YIGpBVvLVuSaukJxrkIVMq+twm2zMMJmHuaYflJET574vpeDmDG39cJnt0XBUELkEPKc2mq3IL/8vFRQvkT11jwmqsMmE0BWswAR56cjD+R2GuDpHN+fJuEZPqwfe4pBlN8d0QwpVzIoeJ5N3dyp3nWW6git/+Hnk+NEeB/9evy8uQyWdXKetPa2DFj8uj+PqC21piTvWw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796179174; c=relaxed/relaxed;
	bh=07DNobY33VZaSbTxdp80jhubPI2w45YNR/JgVYA6NIs=;
	h=Date:In-Reply-To:Mime-Version:References:Message-ID:Subject:From:
	 To:Cc:Content-Type; b=aJGi3Hk4lgmP8poGI0pIXViZ8Q11cf3KZR+JFGLJxwHXEefcXDQQ9xj1kkMNhw9ykK3ysgLGkElaxFj0AsjqN3rZvmHsXI3cj20jC+9P0E9XbUaHf2rsvGu/thUW59YVtJ4wicesPxZqzAm+d8UCDeub2nca8UD/b+hl2Ke+afWh+lEmMteVt8gjbTwieS14DCEf7u7qtuTh0fGwSX1FUETFZfeNX/hQ8XWKztxqHjTClvNJ/4Bx3rWtqdhfpKvmA4MOWX8IS5IL+WNtA9SDsvuKcylHkHjQMXp3+FtniNUy4DOZXPkXdg2SSIobSv+YQLzjMZhKonEYbmLV0X9WPA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=google.com; dkim=pass (2048-bit key; unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=XY0fqd9V; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::548; helo=mail-pg1-x548.google.com; envelope-from=344qpawokdiox7v28uv721u22uzs.q20zw18b33q-rs9zw676.2dzop6.25u@flex--jthoughton.bounces.google.com; receiver=lists.ozlabs.org) smtp.mailfrom=flex--jthoughton.bounces.google.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=XY0fqd9V;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=flex--jthoughton.bounces.google.com (client-ip=2607:f8b0:4864:20::548; helo=mail-pg1-x548.google.com; envelope-from=344qpawokdiox7v28uv721u22uzs.q20zw18b33q-rs9zw676.2dzop6.25u@flex--jthoughton.bounces.google.com; receiver=lists.ozlabs.org)
Received: from mail-pg1-x548.google.com (mail-pg1-x548.google.com [IPv6:2607:f8b0:4864:20::548])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jfMRB243Pz3ckc
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 02 Dec 2026 13:39:34 +1100 (AEDT)
Received: by mail-pg1-x548.google.com with SMTP id 41be03b00d2f7-cddc4bde4adso7282174a12.2
        for <linuxppc-dev@lists.ozlabs.org>; Tue, 01 Dec 2026 18:39:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796179172; x=1796783972; darn=lists.ozlabs.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=07DNobY33VZaSbTxdp80jhubPI2w45YNR/JgVYA6NIs=;
        b=XY0fqd9VZv6hjjZqQrAsQztHmMbH3FrVu2TEz9dbdgppPbKoRrkXFOjli/VEmqEzFv
         CfPZ2N7nRExdvf2qJ7fMPj+dZWbBrC6c1zPhNQNMQZS8GZJSOIu6mvbd53V51peSWmZ/
         c8qxlvN33hcT/tBjn3iqXkHO+MRMh34wJ/ujfqu0J6XrZrz6DVKicuKGe+GlErT/Ay9w
         xl7uPSxYLPZ57T/u6pvAW9IK/4+WQ2CRmCeEXyh0VQUBjKj8KKxjd7JnkSHthqdESEc7
         HOWmrvbp+7dIdGBiW0VT3hiYhtE8MYaKBNxjYsyHnMc6zO2SYZo5WMiW9TpWfxQA70oa
         8NLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796179172; x=1796783972;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=07DNobY33VZaSbTxdp80jhubPI2w45YNR/JgVYA6NIs=;
        b=mIJlqCOORB++AbWYflqG67XwMYDWjWkA5aIWpZ1jiHh4i967UYUveeo3ykIweqPQbW
         VWfV41zWb+J/uABRfBPONuw9SXWf2uUjgXnspVtBRylC22maHhNqeic4qhhM7jDZdT5Z
         jnpf1u2v82Vpy81ejL9bSaUf+ZqneIYKKoAahqsnjIgug0/8wqZguO3xCdJLyD9/aAzO
         RQag46YrJGvFBTDBRENhc3oPPpY9wBESY/W0AqXWyLNlYoIFcXcCWmSB5yHrxDeXw1lE
         oQSLd2rSLr8+EHRX8inFuNlw6//HVMpt1lo8OLv4pTMti6FbJxED7dLqGZ0MhVHoS4Yf
         tJLg==
X-Forwarded-Encrypted: i=1; AL+hErF1EC/IIDR9mFKODqW3xInQSOEQlnZtrn2St/IErCHHSEEFLKr0EfcLWPLI3LEIlHFrAxYglpzr8hktKbY=@lists.ozlabs.org
X-Gm-Message-State: APuU4Z9cUjbWnwmLYest35a11mgUBTkn1AfcFtJT+dSTDKh6ckCTZrOd
	pqT+sB2pwDLqLwhX7dPZDRCPpLdp59T4rFMOpcmHtYJE0mbvkDiDbvcTiBy+K2cL5kvBlfec/1F
	qINDXSratvty18BRHZxntng==
X-Received: from plbaz1.prod.google.com ([2002:a17:902:a581:b0:2ef:d0d7:afa3])
 (user=jthoughton job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:902:c942:b0:2ed:4456:fb2a with SMTP id d9443c01a7336-2f03f1bfa64mr384086535ad.36.1796179171595;
 Tue, 01 Dec 2026 18:39:31 -0800 (PST)
Date: Wed,  2 Dec 2026 02:39:11 +0000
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
Message-ID: <20261202023920.595207-5-jthoughton@google.com>
Subject: [PATCH v2 04/12] stacktrace: Don't unwind the user stack without an mm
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

stack_trace_save_user() only refuses to unwind the user stack of tasks
with PF_KTHREAD set. It used to check for !current->mm, but commit
7e8e6816c649 ("stacktrace: Use PF_KTHREAD to check for kernel threads")
switched to PF_KTHREAD, as kernel threads can temporarily use a user mm.
However, that doesn't cover all tasks without an mm:

 - A user task that has already gone through exit_mm(), e.g. when an
   event fires from exit_files(), exit_task_work() or the final context
   switch in do_exit().
 - PID 1 before it execs init, and usermode helper children before they
   exec, which are created with user_mode_thread() and don't have
   PF_KTHREAD set. E.g. booting with trace_options=userstacktrace and
   an event enabled with trace_event= unwinds PID 1's "user stack"
   during initcalls.

With the ftrace userstacktrace option enabled, the architecture
unwinders then read the user stack without an mm. That access does not
reliably fail: the user half of the address space belongs to whatever
mm happens to be lazily loaded, if any, so the unwinder may read
another task's memory.

Use is_user_task() instead, which also checks current->mm, as perf
already does for the same reason since commit 76ed27608f7d ("perf:
sched: Fix perf crash with new is_user_task() helper"). This also stops
unwinding the user stack of PF_USER_WORKER threads, which never run in
user space, matching perf.

Fixes: 7e8e6816c649 ("stacktrace: Use PF_KTHREAD to check for kernel threads")
Signed-off-by: James Houghton <jthoughton@google.com>
---
 kernel/stacktrace.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/kernel/stacktrace.c b/kernel/stacktrace.c
index afb3c116da91..f96a5ec12f6c 100644
--- a/kernel/stacktrace.c
+++ b/kernel/stacktrace.c
@@ -228,8 +228,12 @@ unsigned int stack_trace_save_user(unsigned long *store, unsigned int size)
 		.size	= size,
 	};
 
-	/* Trace user stack if not a kernel thread */
-	if (current->flags & PF_KTHREAD)
+	/*
+	 * Trace user stack only if this is a user task that still has an mm,
+	 * i.e. not a kernel thread or user worker, and not a task that has
+	 * already gone through exit_mm().
+	 */
+	if (!is_user_task(current))
 		return 0;
 
 	arch_stack_walk_user(consume_entry, &c, task_pt_regs(current));
-- 
2.56.1.911.g883d8bcb20-goog


