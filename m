Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9332606C3FB
	for <linuxppc-dev@archiver.kernel.org>; Wed,  2 Dec 2026 02:40:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=KA8lyM/f
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jfMRH0Xs4z3fBf;
	Wed, 02 Dec 2026 13:39:39 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::647"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796179179;
	cv=none; b=ZC5WrFgc3tHJ+Ek9lVWrlBskOPY1q8NJbOuhOh2624bWBIsLGPuU8ZM10qorCOp74BbowE63fH8E4wMn+ZyaRn7ataYTlN8rCZHOUZvxA6lTD3HeES+y4rlP2aacr+mkapzbpeuHbePQm+nTFKLh0tmKotr4kouwyc9p5Mv7xzN6P/ADoArEWnFmPlswvoDIzlQTnb0gPv0FkL+CCR9hfrdC4e6LHLgsgQFYIN1aeuk+5B8P5r3Nxubbu31STl5POpiuG0+QZErJrP3Hf/4T/DA+Tc77fxqnV+838iHHp3AZrF97COrGoZ4fdZUQA5T9DR6qF/f5LaeMpH24zHEz+Q==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796179179; c=relaxed/relaxed;
	bh=vGR2T8bmQigorWaWi0H/3t/L8Ok3QHm5tkAKSaLx8/0=;
	h=Date:In-Reply-To:Mime-Version:References:Message-ID:Subject:From:
	 To:Cc:Content-Type; b=oIndpbroQJSjd2A3Sc6+afQWMhCow2M2YItBXtGbLOlL7efXdFAATOhW5ca9O9ZDNwtNWjJrsRlJ2Tr1VFxrQ1DDn/1wNVqxDOC18m38UPQyaCwzpDTbyT7gKGhsgyinH++hchevc/4S+aokVB8IVv3m9b/kXU9avjmBobGkqw4AEIXllb07tsNqezp+e+/1+6CRf7dupP/Qg9L7pc2s531X0mJTol2qi7UJQGGxKGA/cQNAHWyCMYv4LWgChdPPQtPQZez5U9fEx0ewtBqPIDX1WKumdXUzw+gSWRdLmPLxiGA/K/dxjn0kxLbOGT7XctZwxlUiCTWvQNcTjdQf7g==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=google.com; dkim=pass (2048-bit key; unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=KA8lyM/f; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::647; helo=mail-pl1-x647.google.com; envelope-from=354qpawokdi41bz6cyzb65y66y3w.u64305cf77u-vwd30aba.6h3sta.69y@flex--jthoughton.bounces.google.com; receiver=lists.ozlabs.org) smtp.mailfrom=flex--jthoughton.bounces.google.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=KA8lyM/f;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=flex--jthoughton.bounces.google.com (client-ip=2607:f8b0:4864:20::647; helo=mail-pl1-x647.google.com; envelope-from=354qpawokdi41bz6cyzb65y66y3w.u64305cf77u-vwd30aba.6h3sta.69y@flex--jthoughton.bounces.google.com; receiver=lists.ozlabs.org)
Received: from mail-pl1-x647.google.com (mail-pl1-x647.google.com [IPv6:2607:f8b0:4864:20::647])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jfMRG38Rrz3fF2
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 02 Dec 2026 13:39:38 +1100 (AEDT)
Received: by mail-pl1-x647.google.com with SMTP id d9443c01a7336-2f04561ee04so72632095ad.1
        for <linuxppc-dev@lists.ozlabs.org>; Tue, 01 Dec 2026 18:39:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796179176; x=1796783976; darn=lists.ozlabs.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vGR2T8bmQigorWaWi0H/3t/L8Ok3QHm5tkAKSaLx8/0=;
        b=KA8lyM/fXr/+qS+NU5LDi6ZgM2aIiNfRZLW8L9zRhwYAsnmFCecYbvJ2t4r4Pvu3Ov
         0PrrLa/JOVZN0178/OUJCX4tvUuesHXFUp3FBglTYBrTM8P/qtFO0pxjXsz5CgYDL0Ci
         nVQhZTkbr2Hzq+eZNBFb7q02jF61ridgPVAStlGgZbFy4qQolWOHneUBvaerxQG0Ss8F
         s0Bdgfdk3lfIIQma8Qi3GUsA9ZMF3+Zh1Z4q/sMgouBmNS2J03L045/E7Gbqsn4hQOWa
         NslIYR5WPgItnNzg3Cdp37I3E/2RYeFyXj2D123R+1LRoY0yUvrAvJYeiqnTBflN3dBa
         4DjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796179176; x=1796783976;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vGR2T8bmQigorWaWi0H/3t/L8Ok3QHm5tkAKSaLx8/0=;
        b=iHDXDH+bzveiC47lTSEX9Gkfd5hAa+pb+v502m/FCA8+kzbaLJt28pHRzhU33Imezv
         QkmLk0tLGjBjLJUOeWnoTSpsCZI7ObIyFZvWjWVPerwO2NrfCp7XT6pqOzadEdAfFhlP
         layik8C8QRIhNJ4LSmw9UPRIWqBry5q9spG0dp6WccG0UOq5udfyP9UzBUWqEvDExRDp
         vOV3LjamP4kmT69uXg4N2Kmw5VD43b687ohBvkJpEGZf3ARgLUfbbERUTz/3Pv6X4IGp
         3ROaZ/+v9GWMPX3dNHDP7V0v95H04DnZkJXFWZE58tZV0PudbG1PmaW59AsfbdmHug3P
         q1gg==
X-Forwarded-Encrypted: i=1; AL+hErHfnYq4tqvLJbadpCpjJQjo9vKwn3Zwd9LVhDQrVTbrSUiKORspptrGsQ8p35f3mDWox7GXe/DzuU3jv30=@lists.ozlabs.org
X-Gm-Message-State: APuU4Z9FHXJTomVgQNMmr0wk3WCSxFpTjzawqgkr+fVvEnh9qB6/9JyF
	0JMGRISIuTTCbbNSIDKgOTSqIKt5e1UCzS/cXTqRZxc+GfvdPXlh9tz5tnK30lua8az1tBrG2Q9
	GqXvTj2VdC61SzVOiZ2Tv0w==
X-Received: from plpw13.prod.google.com ([2002:a17:902:9a8d:b0:2f1:6dde:ca73])
 (user=jthoughton job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:903:2b0f:b0:2ef:d9b8:463 with SMTP id d9443c01a7336-2f03f186250mr409981955ad.35.1796179175681;
 Tue, 01 Dec 2026 18:39:35 -0800 (PST)
Date: Wed,  2 Dec 2026 02:39:14 +0000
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
Message-ID: <20261202023920.595207-8-jthoughton@google.com>
Subject: [PATCH v2 07/12] tracing: Don't read user memory without an mm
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

Probe events (kprobe, eprobe and fprobe events) fetching user memory,
event filters on user space strings (filter_pred_pchar_user()) and
synthetic events with user space string fields can fire in any context,
including kernel threads and tasks that have already gone through
exit_mm(). There is no user memory to access there, so these accesses
should simply fail.

They currently call the user nofault helpers regardless. Without an mm,
those don't reliably fail: the user half of the address space belongs
to whatever mm happens to be lazily loaded, if any, so the event may
record another task's memory.

Check for a NULL current->mm before these accesses, and fail as if the
access had faulted.

A NULL mm here isn't a kernel bug, as these events don't choose the
context they fire in, so this also keeps them from triggering the
warning that a later patch in this series adds to the uaccess helpers.

Each of these has read user memory without checking for an mm since it
was added: user memory fetches in probe events in commit e65f7ae7f4da
("tracing/probe: Support user-space dereference") and commit
88903c464321 ("tracing/probe: Add ustring type for user-space string"),
user space strings in event filters in commit 77360f9bbc7e ("tracing:
Add test for user space strings when filtering on string pointers"),
and user space strings in synthetic events in commit 0934ae9977c2
("tracing: Fix reading strings from synthetic events").

Fixes: e65f7ae7f4da ("tracing/probe: Support user-space dereference")
Fixes: 88903c464321 ("tracing/probe: Add ustring type for user-space string")
Fixes: 77360f9bbc7e ("tracing: Add test for user space strings when filtering on string pointers")
Fixes: 0934ae9977c2 ("tracing: Fix reading strings from synthetic events")
Signed-off-by: James Houghton <jthoughton@google.com>
---
 kernel/trace/trace_events_filter.c |  8 ++++++++
 kernel/trace/trace_events_synth.c  | 15 ++++++++++++---
 kernel/trace/trace_probe_kernel.h  | 16 +++++++++++++++-
 3 files changed, 35 insertions(+), 4 deletions(-)

diff --git a/kernel/trace/trace_events_filter.c b/kernel/trace/trace_events_filter.c
index b3ac2519a62d..2161c78e0223 100644
--- a/kernel/trace/trace_events_filter.c
+++ b/kernel/trace/trace_events_filter.c
@@ -832,6 +832,14 @@ static __always_inline char *test_ustring(char *str)
 	ubuf = this_cpu_ptr(ustring_per_cpu);
 	kstr = ubuf->buffer;
 
+	/*
+	 * Events may fire in any context, including kernel threads and exiting
+	 * tasks, which have no user memory to read. That's not a kernel bug,
+	 * so fail before the user copy helpers warn about it.
+	 */
+	if (unlikely(!current->mm))
+		return NULL;
+
 	/* user space address? */
 	ustr = (char __user *)str;
 	if (strncpy_from_user_nofault(kstr, ustr, USTRING_BUF_SIZE) < 0)
diff --git a/kernel/trace/trace_events_synth.c b/kernel/trace/trace_events_synth.c
index e2870212e58d..d40d0c30db54 100644
--- a/kernel/trace/trace_events_synth.c
+++ b/kernel/trace/trace_events_synth.c
@@ -449,9 +449,18 @@ static unsigned int trace_string(struct synth_trace_event *entry,
 		str_field = (char *)&entry->fields[*n_u64].as_u64;
 
 #ifdef CONFIG_ARCH_HAS_NON_OVERLAPPING_ADDRESS_SPACE
-		if ((unsigned long)str_val < TASK_SIZE)
-			ret = strncpy_from_user_nofault(str_field, (const void __user *)str_val, STR_VAR_LEN_MAX);
-		else
+		if ((unsigned long)str_val < TASK_SIZE) {
+			/*
+			 * Synthetic events may fire in any context, including
+			 * kernel threads, which have no user memory to read.
+			 */
+			if (unlikely(!current->mm))
+				ret = -EFAULT;
+			else
+				ret = strncpy_from_user_nofault(str_field,
+						(const void __user *)str_val,
+						STR_VAR_LEN_MAX);
+		} else
 #endif
 			ret = strncpy_from_kernel_nofault(str_field, str_val, STR_VAR_LEN_MAX);
 
diff --git a/kernel/trace/trace_probe_kernel.h b/kernel/trace/trace_probe_kernel.h
index 4eb4acfa09ba..b8ff2a275f92 100644
--- a/kernel/trace/trace_probe_kernel.h
+++ b/kernel/trace/trace_probe_kernel.h
@@ -14,6 +14,13 @@ fetch_store_strlen_user(unsigned long addr)
 {
 	const void __user *uaddr = (__force const void __user *)addr;
 
+	/*
+	 * Probes may fire in any context, including kernel threads and exiting
+	 * tasks, which have no user memory to read. That's not a kernel bug,
+	 * so fail (like a fault would) before the user copy helpers warn.
+	 */
+	if (unlikely(!current->mm))
+		return 0;
 	return strnlen_user_nofault(uaddr, MAX_STRING_SIZE);
 }
 
@@ -61,7 +68,11 @@ fetch_store_string_user(unsigned long addr, void *dest, void *base)
 
 	__dest = get_loc_data(dest, base);
 
-	ret = strncpy_from_user_nofault(__dest, uaddr, maxlen);
+	/* No user memory without an mm, see fetch_store_strlen_user(). */
+	if (unlikely(!current->mm))
+		ret = -EFAULT;
+	else
+		ret = strncpy_from_user_nofault(__dest, uaddr, maxlen);
 	set_data_loc(ret, dest, __dest, base);
 
 	return ret;
@@ -103,6 +114,9 @@ probe_mem_read_user(void *dest, void *src, size_t size)
 {
 	const void __user *uaddr =  (__force const void __user *)src;
 
+	/* No user memory without an mm, see fetch_store_strlen_user(). */
+	if (unlikely(!current->mm))
+		return -EFAULT;
 	return copy_from_user_nofault(dest, uaddr, size);
 }
 
-- 
2.56.1.911.g883d8bcb20-goog


