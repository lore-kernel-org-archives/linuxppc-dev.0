Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98EBC606B7FD
	for <linuxppc-dev@archiver.kernel.org>; Wed,  2 Dec 2026 02:40:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=IbpwecRA
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jfMRF5NS9z2yMl;
	Wed, 02 Dec 2026 13:39:37 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::547"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796179177;
	cv=none; b=Y8psCtpe4AqFkWfBLc+qY2MrKEy/YyVU0u5fyYFubaO3j8wm8b3G9xhhcPzKe7HU3SL42d1ivYVYugIEJk0e2Hr/ZPe4hsmbA3DCqOMnJdr8Xg1wfnFkeFY7yFhwUn32lkhjRciRXPDqr6pEmv3rnlI+pDGOy5rHy7bVXTkouzk1E3fJJZWP07AuMYT2rFRWg/vT5qLB7ZFtX5blxELk5/bkzUmcqW5dJa3U0DhWMu5vdqhG3FYiaAgMxCpNMM7azoVeVwq1Zw4G4tr5w1SQ/MElS4Os4t3cIQ3SEapDMgBK6O8Hkws/ZsJgov//wrg438BJ11Ww/aobahzj5AsZeA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796179177; c=relaxed/relaxed;
	bh=3uXIVrX8BEny3n8isWbyFCZpXQoSk0AEcS3T7yrtU/0=;
	h=Date:In-Reply-To:Mime-Version:References:Message-ID:Subject:From:
	 To:Cc:Content-Type; b=F39dM/TSJQzFtZEnABZVbwWZypWinMGrdY8hlppqlgEAk/3l1ZD6uMshhjDlgOXt9OUp7gI/PXFqxA4krUPyClIlYLnPAmKD5x8J/rclSyx+Jj6QXN9rwDkJ6psUlO/l3C3Yv+L5XL2UL7rIZZp8qBye2fQzSwjV/ML0kBqBIiJ7otRfHexVwZqdeQPyDTeR1kSrp+rrdMZx7/7fGGFYs5+QmFwkCFLp3WhGPZkidR3zfgq84IfRSlj8AJ0HY6ql5sVSdLAilmO1pjW9ZGNujVVP8GA93OZ9PjE9mQ02wN29YlLOFBqNZJPawNNGaaYR2abH8tRlV4gYwARFqRAUog==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=google.com; dkim=pass (2048-bit key; unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=IbpwecRA; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::547; helo=mail-pg1-x547.google.com; envelope-from=35oqpawokdi00ay5bxya54x55x2v.t532z4be66t-uvc2z9a9.5g2rs9.58x@flex--jthoughton.bounces.google.com; receiver=lists.ozlabs.org) smtp.mailfrom=flex--jthoughton.bounces.google.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=IbpwecRA;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=flex--jthoughton.bounces.google.com (client-ip=2607:f8b0:4864:20::547; helo=mail-pg1-x547.google.com; envelope-from=35oqpawokdi00ay5bxya54x55x2v.t532z4be66t-uvc2z9a9.5g2rs9.58x@flex--jthoughton.bounces.google.com; receiver=lists.ozlabs.org)
Received: from mail-pg1-x547.google.com (mail-pg1-x547.google.com [IPv6:2607:f8b0:4864:20::547])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jfMRF04DYz3fBf
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 02 Dec 2026 13:39:36 +1100 (AEDT)
Received: by mail-pg1-x547.google.com with SMTP id 41be03b00d2f7-cdb96533adfso7670264a12.3
        for <linuxppc-dev@lists.ozlabs.org>; Tue, 01 Dec 2026 18:39:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796179175; x=1796783975; darn=lists.ozlabs.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3uXIVrX8BEny3n8isWbyFCZpXQoSk0AEcS3T7yrtU/0=;
        b=IbpwecRAPgCOTPwLG+MwoZdls1hq00G/bH2CeansgGYvc2964+BrFk4wWmA8HiPb5R
         jci422RljPxqrbQhKmNiGnI4C5F0gJVLZgldk/RHk89A/YN5A95/DhChHDoXToGU3Ini
         b6tLIBAT/XZ1oSecUUUE31bTFOS0UvLfIq3h8vNQ+fzgbpPynuRU1Qc2EoUXe1dHcadD
         VOqhp5RaBeBfKBCZwQb1qlskhdFLvZUOEabG7hpTKsFItN9lOm5mxRiG0TErBU5v87VX
         cABbKiNmqjiE3+vBdYjaRGoQ+3KzaRuy/8jgBa/ZTgvJ6PccOUzUx18zXsLjr6Rsp4bU
         7BQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796179175; x=1796783975;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3uXIVrX8BEny3n8isWbyFCZpXQoSk0AEcS3T7yrtU/0=;
        b=aJSFrt4wCil67C5P0PK2VW/znBiEhqexJoEegC0RBbJ5S78uCjMrF/A8DqudAcmrvX
         Sdr1J7huyJRaDQfXSTrN6qiisMiQv1jmdZchiNpWss2fA35Lzg52/ibMsEXAagUIZtOi
         90lcDfdqXkeMif+n5SC5Y2whSwD9EQy7er4bDIiuYemhvd/fz9y442bzAF9f2XOQ0CeX
         86/4/c5jtDn0nxosp1Wy0pUBA+iHtmqF66Sl6VmqOdqdp5jYpCIX/lxEg7bKs0O99mOE
         EKslj7+Bd+DA0YZ3TH4Tc3CWaIakbgJVsIZZoIxENONtYq9LRbXVZmkbUIytWqNJQujQ
         YG4g==
X-Forwarded-Encrypted: i=1; AL+hErHDwGUQ4FeZTQGjIRkL3FwEHeKwj0YY/ty19RhE4gtl6QWvAh5OV6JAr0po0SB1ctROXUPG9rrRdpp4w4I=@lists.ozlabs.org
X-Gm-Message-State: APuU4Z85Rt5tKoElXWm923mW71NN+A65h9UHZGTB3xAmhyrBbkSgGHal
	uLu8yw4R2yQXuh1wB5E7hed9pmI1J48RtbiTsmi6d9I9d8EOzjklcesto39C4WqXUN/ZX2KIQZ5
	l13W+VhQqv9dWFNOuJZE1hw==
X-Received: from pfgs41.prod.google.com ([2002:a05:6a00:17a9:b0:888:e7c7:5580])
 (user=jthoughton job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6a21:32a0:b0:3e2:90da:9594 with SMTP id adf61e73a8af0-4014a37929emr39892245637.9.1796179174354;
 Tue, 01 Dec 2026 18:39:34 -0800 (PST)
Date: Wed,  2 Dec 2026 02:39:13 +0000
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
Message-ID: <20261202023920.595207-7-jthoughton@google.com>
Subject: [PATCH v2 06/12] bpf: Don't read user memory without an mm in tracing helpers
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

BPF tracing programs run in whatever context the function, tracepoint
or event they are attached to happens to run in, including kernel
threads and tasks that have already gone through exit_mm(). There is no
user memory to access there, so the helpers that access the current
task's user memory without faulting should simply fail:
bpf_probe_read_user{,_str}(), bpf_probe_write_user(),
bpf_probe_read_user{,_str}_dynptr(), and the user string arguments
("%s" or "%pus") of the bpf_bprintf_prepare() users, e.g.
bpf_trace_printk() and bpf_snprintf().

They currently call the user nofault helpers regardless. Without an mm,
those don't reliably fail: the user half of the address space belongs
to whatever mm happens to be lazily loaded, if any, so the program may
read another task's memory. (On x86, copy_from_user_nofault() already
refuses this, as nmi_uaccess_okay() returns false when current->mm is
not the loaded mm, but strncpy_from_user_nofault() doesn't.)

Check for a NULL current->mm in these helpers, and fail as if the access
had faulted. bpf_probe_write_user() already refuses to run in kernel
threads and exiting tasks; also refuse it without an mm, which covers
PID 1 and usermode helpers before they exec, as these don't have
PF_KTHREAD set.

A NULL mm here isn't a kernel bug, as the program doesn't choose the
context it runs in, so this also keeps these helpers from triggering the
warning that a later patch in this series adds to the uaccess helpers.

These helpers have read user memory without checking for an mm since
they were added: bpf_probe_read_user{,_str}() in
commit 6ae08ae3dea2 ("bpf: Add probe_read_{user, kernel} and
probe_read_{user, kernel}_str helpers"), the user string arguments of
bpf_trace_printk() (since moved to bpf_bprintf_prepare()) in
commit b2a5212fb634 ("bpf: Restrict bpf_trace_printk()'s %s usage and
add %pks, %pus specifier"), and the user dynptr kfuncs in
commit a498ee7576de ("bpf: Implement dynptr copy kfuncs").
bpf_probe_write_user() only became reachable without an mm with
commit 753550eb0ce1 ("fork: Explicitly set PF_KTHREAD"), which stopped
init and usermode helpers from inheriting PF_KTHREAD.

Fixes: 6ae08ae3dea2 ("bpf: Add probe_read_{user, kernel} and probe_read_{user, kernel}_str helpers")
Fixes: b2a5212fb634 ("bpf: Restrict bpf_trace_printk()'s %s usage and add %pks, %pus specifier")
Fixes: 753550eb0ce1 ("fork: Explicitly set PF_KTHREAD")
Fixes: a498ee7576de ("bpf: Implement dynptr copy kfuncs")
Signed-off-by: James Houghton <jthoughton@google.com>
---
 kernel/bpf/helpers.c     | 17 +++++++++++++++--
 kernel/trace/bpf_trace.c | 24 +++++++++++++++++++++---
 2 files changed, 36 insertions(+), 5 deletions(-)

diff --git a/kernel/bpf/helpers.c b/kernel/bpf/helpers.c
index 35f59fe203d8..64973cb04736 100644
--- a/kernel/bpf/helpers.c
+++ b/kernel/bpf/helpers.c
@@ -784,6 +784,19 @@ const struct bpf_func_proto bpf_this_cpu_ptr_proto = {
 	.arg1_type	= ARG_PTR_TO_PERCPU_BTF_ID,
 };
 
+static int bpf_trace_copy_user_string(char *buf, void __user *user_ptr,
+				      size_t bufsz)
+{
+	/*
+	 * BPF programs may run in any context, including kernel threads and
+	 * exiting tasks, which have no user memory to read. That's not a
+	 * kernel bug, so fail before the user copy helpers warn about it.
+	 */
+	if (unlikely(!current->mm))
+		return -EFAULT;
+	return strncpy_from_user_nofault(buf, user_ptr, bufsz);
+}
+
 static int bpf_trace_copy_string(char *buf, void *unsafe_ptr, char fmt_ptype,
 		size_t bufsz)
 {
@@ -795,13 +808,13 @@ static int bpf_trace_copy_string(char *buf, void *unsafe_ptr, char fmt_ptype,
 	case 's':
 #ifdef CONFIG_ARCH_HAS_NON_OVERLAPPING_ADDRESS_SPACE
 		if ((unsigned long)unsafe_ptr < TASK_SIZE)
-			return strncpy_from_user_nofault(buf, user_ptr, bufsz);
+			return bpf_trace_copy_user_string(buf, user_ptr, bufsz);
 		fallthrough;
 #endif
 	case 'k':
 		return strncpy_from_kernel_nofault(buf, unsafe_ptr, bufsz);
 	case 'u':
-		return strncpy_from_user_nofault(buf, user_ptr, bufsz);
+		return bpf_trace_copy_user_string(buf, user_ptr, bufsz);
 	}
 
 	return -EINVAL;
diff --git a/kernel/trace/bpf_trace.c b/kernel/trace/bpf_trace.c
index 0279169a37af..f073d3c7e016 100644
--- a/kernel/trace/bpf_trace.c
+++ b/kernel/trace/bpf_trace.c
@@ -204,7 +204,15 @@ bpf_probe_read_user_common(void *dst, u32 size, const void __user *unsafe_ptr)
 {
 	int ret;
 
-	ret = copy_from_user_nofault(dst, unsafe_ptr, size);
+	/*
+	 * Tracing programs may run in any context, including kernel threads
+	 * and exiting tasks, which have no user memory to read. That's not a
+	 * kernel bug, so fail before the user copy helpers warn about it.
+	 */
+	if (unlikely(!current->mm))
+		ret = -EFAULT;
+	else
+		ret = copy_from_user_nofault(dst, unsafe_ptr, size);
 	if (unlikely(ret < 0))
 		memset(dst, 0, size);
 	return ret;
@@ -241,7 +249,11 @@ bpf_probe_read_user_str_common(void *dst, u32 size,
 	 * and keys a hash map with it, then semantically identical strings can
 	 * occupy multiple entries in the map.
 	 */
-	ret = strncpy_from_user_nofault(dst, unsafe_ptr, size);
+	/* No user memory without an mm, see bpf_probe_read_user_common(). */
+	if (unlikely(!current->mm))
+		ret = -EFAULT;
+	else
+		ret = strncpy_from_user_nofault(dst, unsafe_ptr, size);
 	if (unlikely(ret < 0))
 		memset(dst, 0, size);
 	return ret;
@@ -368,7 +380,7 @@ BPF_CALL_3(bpf_probe_write_user, void __user *, unsafe_ptr, const void *, src,
 	 * required to prevent the use of temporary mm.
 	 */
 
-	if (unlikely(in_interrupt() ||
+	if (unlikely(in_interrupt() || !current->mm ||
 		     current->flags & (PF_KTHREAD | PF_EXITING)))
 		return -EPERM;
 	if (unlikely(!nmi_uaccess_okay()))
@@ -3585,6 +3597,9 @@ static __always_inline int __bpf_dynptr_copy(const struct bpf_dynptr *dptr, u64
 static __always_inline int copy_user_data_nofault(void *dst, const void *unsafe_src,
 						  u32 size, struct task_struct *tsk)
 {
+	/* No user memory without an mm, see bpf_probe_read_user_common(). */
+	if (unlikely(!current->mm))
+		return -EFAULT;
 	return copy_from_user_nofault(dst, (const void __user *)unsafe_src, size);
 }
 
@@ -3617,6 +3632,9 @@ static __always_inline int copy_kernel_data_nofault(void *dst, const void *unsaf
 static __always_inline int copy_user_str_nofault(void *dst, const void *unsafe_src,
 						 u32 size, struct task_struct *tsk)
 {
+	/* No user memory without an mm, see bpf_probe_read_user_common(). */
+	if (unlikely(!current->mm))
+		return -EFAULT;
 	return strncpy_from_user_nofault(dst, (const void __user *)unsafe_src, size);
 }
 
-- 
2.56.1.911.g883d8bcb20-goog


