Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8227D606A337
	for <linuxppc-dev@archiver.kernel.org>; Wed,  2 Dec 2026 02:40:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Zms9OENT
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jfMRN0BBbz3fRM;
	Wed, 02 Dec 2026 13:39:44 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=209.85.214.199
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796179183;
	cv=none; b=TVMmdO8h5xZ70yGFPxji6WhocIhVKZW+0Lx3evYrA1vRafzvjXgm7oxoMuku/C1kNu6ZUxx6fPfT+e3/Z5mRpJnzQx2QujbF57nxidrPqx4fxMvA1RAyKlbM29cMR3zc8C908EhTqnJqjWcslYtYukTBMx/0jV9E6kwulFDKxCMMxCMRQsSCy8FKpNbSR8jBjUr9pkwt3ysb6Q5D/0/p351llNes7xgHvj+ikoA4HrUBdNJeJUwQLtf85JScamjaQ+P/wFgzYPbChEFfYJO165s9LyuJlwDZBtFznSbeFq0aPWxEG+TcLc7uZ4f8fWyhbVLobVyMhm6t2WD7wYovJg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796179183; c=relaxed/relaxed;
	bh=xlOBT8x0wV+tgyk9xaufOuV39hP7kLI2luCCt3iyyds=;
	h=Date:In-Reply-To:Mime-Version:References:Message-ID:Subject:From:
	 To:Cc:Content-Type; b=FtN0dv8WSAlPYjABrjDRoBomupf3lsNoIp4ymTM9B4681i1ZLE1p97MB4Ofl5iPxkl2TzLN3x6lrBxVSrYAH1Frh+HmTQ6D9zkzTLuc9DynUMIybk9odiWLbEEopZi6gY+Nuz3CVlANoq9Fva4m1rNSwfSkAS+MB/plBNqwpfYhMvMGNu7vF6Oyvq/QAf8NmCIZsHKxfHY68MypTJeRc33iaZz8RGEauzaxjI9lWonBalWIRL4eGppGb24BAYAwOs4ZIGJOF/dt64XI5hmg62NUdRB6kKg5oA4IBpgfSbJ7FSG/ajwtTPZwYUrOtJNE4GZZ8hdSrtBOedzlYb3cCVw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=google.com; dkim=pass (2048-bit key; unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Zms9OENT; dkim-atps=neutral; spf=pass (client-ip=209.85.214.199; helo=mail-pl1-f199.google.com; envelope-from=364qpawokdji5f3ag23fa92aa270.ya8749gjbby-z0h74efe.al7wxe.ad2@flex--jthoughton.bounces.google.com; receiver=lists.ozlabs.org) smtp.mailfrom=flex--jthoughton.bounces.google.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Zms9OENT;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=flex--jthoughton.bounces.google.com (client-ip=209.85.214.199; helo=mail-pl1-f199.google.com; envelope-from=364qpawokdji5f3ag23fa92aa270.ya8749gjbby-z0h74efe.al7wxe.ad2@flex--jthoughton.bounces.google.com; receiver=lists.ozlabs.org)
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jfMRM02Txz3fMB
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 02 Dec 2026 13:39:42 +1100 (AEDT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f0e3ffabe0so85278225ad.0
        for <linuxppc-dev@lists.ozlabs.org>; Tue, 01 Dec 2026 18:39:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796179180; x=1796783980; darn=lists.ozlabs.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xlOBT8x0wV+tgyk9xaufOuV39hP7kLI2luCCt3iyyds=;
        b=Zms9OENTVVw2VAn7RIsVpN6fWs6PxL183+ypmsb7hgoVRG/M8oAytFve0C3aXoETMR
         ENs++htdgWIyVTEh9riyRC8AGCPF5zrOwHUEw9j32Tlj/ZGBON+OtgJYe6+q28b3Fz9n
         mHNDAc6b1Uu9L86n9Pf+kL9ivcST/e5LkUEj5mEZ6lnq0WnJmeOWL8S0evXe5bLoH0bB
         k8ORN36dRQW3RbuQwPgGz6mWSsiNxffMgRvKcSwN9DqL8CYVI18A/lTb0lbmxzOC5S/5
         UrRNEcObtfEEsgZYfkykPeWDiNfw4ZWN92ZcZbAjbL43noohwj3s/C4JflKiTdbXFUN6
         g1WQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796179180; x=1796783980;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xlOBT8x0wV+tgyk9xaufOuV39hP7kLI2luCCt3iyyds=;
        b=i1LpXSZYXN/RgXwqkwP97x0NU2Ek1ZTmNuo7AwjIIPdp6NG4ulBklIFSAWJwrSxRzX
         iA4xNB6Xc3U1z0jxr9FJESDEOXMNs1ONQoOtf+1SL90L5m299n+wsSkpyfdJJYauKsjz
         UtK/66meQK3cUNDdHbgqSSZtS8lgZd1/wpvkWfD6BJ7pKUPoG+1QjylCUVinwerkvA6m
         VgWaH4H6SZYf6teGl4L5oGTIxcj2aOs35gyMeiZUrg9mvd1QeCXR2u4Mdc+llcqM4zQH
         XzsOIK3tbdo2m1XnjKCPjq3UBPaJePdbMuGG1h9DCOsi9NxjlzrLTU92UlEazLOWovR9
         0+2g==
X-Forwarded-Encrypted: i=1; AL+hErFwTtm6vyuWEd9/zAz0K6gyCUZcZT9vSPsJp0AacVjEPcDDJS7Nz8yO3eBHDzmykirzMsqou/73UNF1UPc=@lists.ozlabs.org
X-Gm-Message-State: APuU4Z+teM24NZXiVQGFFjrG/b6JoDQw0ELZ2C5nTaZPfGtvybuejwTk
	O/E1O9x+Gt2NqjeRMuGb6BSqKv2OM34fJoDU9vvRIqOX7LrXZVCsGn4Bd/qNCnfp4cSVuVoRGOm
	FUxRcpjFu8sL1K47YI8tBmw==
X-Received: from plie7.prod.google.com ([2002:a17:903:3787:b0:2f0:c7c6:ae63])
 (user=jthoughton job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:902:e5c5:b0:2ed:a96:8a03 with SMTP id d9443c01a7336-2f03f27e77amr371944505ad.55.1796179179748;
 Tue, 01 Dec 2026 18:39:39 -0800 (PST)
Date: Wed,  2 Dec 2026 02:39:17 +0000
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
Message-ID: <20261202023920.595207-11-jthoughton@google.com>
Subject: [PATCH v2 10/12] uaccess: Refuse and warn in access_ok() when
 current->mm is NULL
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

Accessing user memory from a task that has no mm is always a bug. This
can happen from a kernel thread that is not using kthread_use_mm(), or
from a task that has already gone through exit_mm() (e.g. when the last
reference to a file is dropped from task_work at exit). KVM has had
bugs of exactly this kind, and other drivers may have them too.

Such an access does not reliably fail. The user portion of the address
space belongs to whatever mm happens to be lazily loaded, if any. If
the access faults, the fault handler refuses to handle it and the copy
fails, but if the page is already mapped, the access silently reads or
writes another task's memory.

Almost every user access calls access_ok() first, so make access_ok()
refuse the access, and warn, when current->mm is NULL. Callers already
handle access_ok() failing as an inaccessible user range, so no access
to user memory takes place. Add uaccess_without_mm() for this, in a new
<linux/uaccess_mm.h> that <asm-generic/access_ok.h> and the x86 and
arm64 <asm/uaccess.h> headers include. That way, the generic
access_ok(), the arm64 and riscv versions and the other inline functions
in <asm/uaccess.h> can use it, even in files that include
<asm/uaccess.h> without, or before, <linux/uaccess.h>.

This covers copy_{to,from}_user() where masked user access isn't used,
user_access_begin() and everything built on it (unsafe_*() accesses,
check_zeroed_user(), strncpy_from_user(), strnlen_user() and scoped
user accesses without masking), and get_user(), put_user() and
clear_user() on the architectures that use access_ok() for them.
x86's clear_user() calls __access_ok() directly, as access_ok() isn't
defined yet where it is, so add the check to it explicitly.

__access_ok() stays a pure range check, as it is used by callers that
may legitimately run without an mm and handle that themselves, e.g.
copy_from_user_nofault() and x86's copy_from_user_nmi(), which both
fail when nmi_uaccess_okay() is false.

The callers of the user nofault helpers that may legitimately run
without an mm check for it first (see the previous patches), so they
don't trigger the warning, e.g. through copy_to_user_nofault().

Not covered yet are the masked user access paths, which don't call
access_ok(), and the unchecked accessors such as __copy_from_user(),
which expect the caller to have called access_ok() earlier, possibly
from a different context. The next patches add the check to those.
Also not covered are x86's get_user() and put_user(), which do their
own range check in assembly, and the few other architecture-specific
paths that call __access_ok() directly, e.g. on alpha and sparc32.

These checks are only meant for user addresses, so they don't affect
kernel addresses: e.g. the generic kernel nofault accessors don't use
access_ok(), so copy_from_kernel_nofault() keeps working from tasks
without an mm.

Signed-off-by: James Houghton <jthoughton@google.com>
---
 arch/arm64/include/asm/uaccess.h  |  4 ++++
 arch/riscv/include/asm/uaccess.h  |  3 ++-
 arch/x86/include/asm/uaccess_64.h |  4 ++++
 include/asm-generic/access_ok.h   | 10 +++++++++-
 include/linux/uaccess.h           |  1 +
 include/linux/uaccess_mm.h        | 33 +++++++++++++++++++++++++++++++
 6 files changed, 53 insertions(+), 2 deletions(-)
 create mode 100644 include/linux/uaccess_mm.h

diff --git a/arch/arm64/include/asm/uaccess.h b/arch/arm64/include/asm/uaccess.h
index 9f5bd9c69c24..6ce7d0fe3bf9 100644
--- a/arch/arm64/include/asm/uaccess.h
+++ b/arch/arm64/include/asm/uaccess.h
@@ -17,6 +17,7 @@
 #include <linux/bitops.h>
 #include <linux/kasan-checks.h>
 #include <linux/string.h>
+#include <linux/uaccess_mm.h>
 
 #include <asm/asm-extable.h>
 #include <asm/cpufeature.h>
@@ -37,6 +38,9 @@ static inline int __access_ok(const void __user *ptr, unsigned long size);
  */
 static inline int access_ok(const void __user *addr, unsigned long size)
 {
+	if (uaccess_without_mm())
+		return 0;
+
 	/*
 	 * Asynchronous I/O running in a kernel thread does not have the
 	 * TIF_TAGGED_ADDR flag of the process owning the mm, so always untag
diff --git a/arch/riscv/include/asm/uaccess.h b/arch/riscv/include/asm/uaccess.h
index 5d4ec15584cf..efe4638c7eed 100644
--- a/arch/riscv/include/asm/uaccess.h
+++ b/arch/riscv/include/asm/uaccess.h
@@ -39,7 +39,8 @@ static inline unsigned long __untagged_addr_remote(struct mm_struct *mm, unsigne
 	(__force __typeof__(addr))__untagged_addr_remote(mm, __addr);		\
 })
 
-#define access_ok(addr, size) likely(__access_ok(untagged_addr(addr), size))
+#define access_ok(addr, size) \
+	(!uaccess_without_mm() && likely(__access_ok(untagged_addr(addr), size)))
 #else
 #define untagged_addr(addr) (addr)
 #endif
diff --git a/arch/x86/include/asm/uaccess_64.h b/arch/x86/include/asm/uaccess_64.h
index 20de34cc9aa6..5ef55e67f112 100644
--- a/arch/x86/include/asm/uaccess_64.h
+++ b/arch/x86/include/asm/uaccess_64.h
@@ -8,6 +8,7 @@
 #include <linux/compiler.h>
 #include <linux/lockdep.h>
 #include <linux/kasan-checks.h>
+#include <linux/uaccess_mm.h>
 #include <asm/alternative.h>
 #include <asm/cpufeatures.h>
 #include <asm/page.h>
@@ -203,6 +204,9 @@ static __always_inline __must_check unsigned long __clear_user(void __user *addr
 
 static __always_inline unsigned long clear_user(void __user *to, unsigned long n)
 {
+	/* access_ok() isn't defined yet here, so check for an mm explicitly. */
+	if (uaccess_without_mm())
+		return n;
 	if (__access_ok(to, n))
 		return __clear_user(to, n);
 	return n;
diff --git a/include/asm-generic/access_ok.h b/include/asm-generic/access_ok.h
index 2866ae61b1cd..d8fdd0691b88 100644
--- a/include/asm-generic/access_ok.h
+++ b/include/asm-generic/access_ok.h
@@ -2,6 +2,8 @@
 #ifndef __ASM_GENERIC_ACCESS_OK_H__
 #define __ASM_GENERIC_ACCESS_OK_H__
 
+#include <linux/uaccess_mm.h>
+
 /*
  * Checking whether a pointer is valid for user space access.
  * These definitions work on most architectures, but overrides can
@@ -41,8 +43,14 @@ static inline int __access_ok(const void __user *ptr, unsigned long size)
 }
 #endif
 
+/*
+ * access_ok() also refuses, and warns about, any user access from a task
+ * without an mm, see uaccess_without_mm() in <linux/uaccess_mm.h>.
+ * __access_ok() is only a range check.
+ */
 #ifndef access_ok
-#define access_ok(addr, size) likely(__access_ok(addr, size))
+#define access_ok(addr, size) \
+	(!uaccess_without_mm() && likely(__access_ok(addr, size)))
 #endif
 
 #endif
diff --git a/include/linux/uaccess.h b/include/linux/uaccess.h
index 67cdb0a4f583..6801afaabbc7 100644
--- a/include/linux/uaccess.h
+++ b/include/linux/uaccess.h
@@ -9,6 +9,7 @@
 #include <linux/nospec.h>
 #include <linux/sched.h>
 #include <linux/ucopysize.h>
+#include <linux/uaccess_mm.h>
 
 #include <asm/uaccess.h>
 
diff --git a/include/linux/uaccess_mm.h b/include/linux/uaccess_mm.h
new file mode 100644
index 000000000000..dd22d9e3e587
--- /dev/null
+++ b/include/linux/uaccess_mm.h
@@ -0,0 +1,33 @@
+/* SPDX-License-Identifier: GPL-2.0 */
+#ifndef __LINUX_UACCESS_MM_H__
+#define __LINUX_UACCESS_MM_H__
+
+#include <linux/bug.h>
+#include <linux/sched.h>
+
+/*
+ * Return true, and warn, if the current task has no mm, in which case user
+ * memory must not be accessed.
+ *
+ * Accessing user memory without an mm (e.g. from a kernel thread that is not
+ * using kthread_use_mm(), or from a task that has already gone through
+ * exit_mm()) is always a bug: the user portion of the address space belongs to
+ * whatever mm happens to be lazily loaded, if any, so the access could
+ * silently hit another task's memory.
+ *
+ * Note that this only catches a missing mm. It cannot catch a valid mm that
+ * isn't the one the caller expects, e.g. when a file's release or ioctl
+ * handlers run in a different process than the one that created it. Code
+ * that keeps user addresses belonging to a specific mm must check
+ * current->mm against that mm itself (see e.g. KVM's kvm->mm checks).
+ *
+ * This is in its own header, rather than in <linux/uaccess.h>, so that
+ * <asm/uaccess.h> can use it in inline functions (e.g. through access_ok())
+ * even when it is included before <linux/uaccess.h>.
+ */
+static __always_inline bool uaccess_without_mm(void)
+{
+	return WARN_ON_ONCE(!current->mm);
+}
+
+#endif /* __LINUX_UACCESS_MM_H__ */
-- 
2.56.1.911.g883d8bcb20-goog


