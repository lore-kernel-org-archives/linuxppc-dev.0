Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92F2E606A689
	for <linuxppc-dev@archiver.kernel.org>; Wed,  2 Dec 2026 02:40:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=hwyoCGYx
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jfMRP1RVlz3fMB;
	Wed, 02 Dec 2026 13:39:45 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=209.85.214.198
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796179185;
	cv=none; b=WyJdvEgkI3jDJF9LFi0R94AhDcXeBENvaEVT9HRmWd3NvOjCMA4khphHlqXYoaKRB8CittzrcJMaE6LKbEq8U6mn4lqylypUtdG0Uk90D6oditi7SU5eR+A8e3TvKr0JQXAunQYvH7CN3rlAOryv2xxUkvSv7846G/eAS6n7DdJyqHIBaf68cI+30g7yTuahfKzUU9j6oY0EAz5AHyFumEhVLWJjQuFP0PSn58R5g7u0WmEHJpkOXw2HNIEYPiWo9RtVWFde9TXytH2TnaYDw8L/+Dbm8Xyxkd8JT1Xb+Aj44LJwmaDaBejGi6h5+cVxWfNyNc36VLtMyv8+R/TNZQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796179185; c=relaxed/relaxed;
	bh=a+7inMn7vYrz09vu/nTsgINnd+XMgL31rmcpqUu51d8=;
	h=Date:In-Reply-To:Mime-Version:References:Message-ID:Subject:From:
	 To:Cc:Content-Type; b=f3O0evYtBT8y4sYRiL5wLjgAIVW6MUKtx+34CnMxBIeYqczZ5FGfkCPYvGBr3SYFAd1j9pEPTWRVslblTNakWgAJPwguvc+fZRd2NeCDyBOwRB5Pl0j8MeKareQprhKjkwTF2KMGtqa4ERbCuFRD95u+lwihoBb9Ner7EA57MfwCuxdAf+u3WcmBlqzYMpHl7n5zSICDXiCFa5ceWxo3y+UbR8LBSWmpAu4C/eqpBp3U3NVwNljPDnrY1gb0I749OVvdwZ6WV+NCBKsfaeMatLbgV7rf3X4ktb9ZRY2kp4HwGiskyOKHYRDv3wVZ3OD8u283YHNsgpAEB3Va6a3dIQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=google.com; dkim=pass (2048-bit key; unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=hwyoCGYx; dkim-atps=neutral; spf=pass (client-ip=209.85.214.198; helo=mail-pl1-f198.google.com; envelope-from=37yqpawokdjq7h5ci45hcb4cc492.0ca96bildd0-12j96ghg.cn9yzg.cf4@flex--jthoughton.bounces.google.com; receiver=lists.ozlabs.org) smtp.mailfrom=flex--jthoughton.bounces.google.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=hwyoCGYx;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=flex--jthoughton.bounces.google.com (client-ip=209.85.214.198; helo=mail-pl1-f198.google.com; envelope-from=37yqpawokdjq7h5ci45hcb4cc492.0ca96bildd0-12j96ghg.cn9yzg.cf4@flex--jthoughton.bounces.google.com; receiver=lists.ozlabs.org)
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jfMRM74kXz3fRL
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 02 Dec 2026 13:39:43 +1100 (AEDT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f0e3ffabe0so85278555ad.0
        for <linuxppc-dev@lists.ozlabs.org>; Tue, 01 Dec 2026 18:39:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796179181; x=1796783981; darn=lists.ozlabs.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=a+7inMn7vYrz09vu/nTsgINnd+XMgL31rmcpqUu51d8=;
        b=hwyoCGYxc8RXHtYFEqHt9ykxRC0ff5tqQyfaPVSwfB8irVm7Yc+bwlb38dI+R5L0j6
         dQF3r4VeArtjc196IVmU38T+pr7Ap3ZOdFMYpl77qNjjrFnZ0QUldbOw2Zt8cdH+2rNk
         9IC5/18ckVnZsC2T4rGbSMXXQ8fvSFial/vesFC/j0simFgfx835XYHCGqXTxhhk2E66
         0pQwVTiE3rgHYQzgDnWMpMsgPC2my8xzxHzYsBUYAJxALAklXfvGy4OLIPIiMyyVpdez
         hEVOOp3zyC/sV8vOR6HZndvsRHxkfFv5859+QtbjL5c5vEVWHUgJ+1Dd/MUjsUupAQXh
         WT4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796179181; x=1796783981;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=a+7inMn7vYrz09vu/nTsgINnd+XMgL31rmcpqUu51d8=;
        b=AKFIHj9ocYLIV/N9APsF3HY3ylr63wlJQ/YnriMVxUbOinwC2BGZZ7KJ5O7aCkHeEF
         E/XvQiGbBCcp39yQsnHvL15UnWKdd4RF0YRauGi8Ua9vtM0Fj8G+E0Npu9Uec4Eu7UdP
         1NeG/NR+9re4WDMCg9foR7xCsmEqWproe5rgNP9PdvY1aXhEpEaCEOmJZm8kqELef/TW
         SXtw/c+67gdmcJiSgZ95Oq0yLtjgMBkEIZIETOzqMgW9zQToV7M+6+uRsR7e/mEVD9ag
         lm0CB2hD6xHf9PH/5kEQLvJhwq3vf7Af+P5mQBoHt075m7zxTbVlThDYVAL78NGPF23t
         Ms/g==
X-Forwarded-Encrypted: i=1; AL+hErH+DCl6vrov7wFDPQ25a6jTVjcxmmFPqMqSHSbcngHTZm8NvddKUWQqydQJ/1Zhfb+dKFxKKcYSgkljc6Y=@lists.ozlabs.org
X-Gm-Message-State: APuU4Z+x01jjjzzkQLwsS2uMr5IWJzl6pqkObDhfdTDw7qYPZtKVaHb/
	Ah/cKJ3HyKPw7kzkEmtcjm79zUi5J2opmC00Hp6n9NuTTp/yHIHKUqkEOsewg5MlCG0hg1Ts/Jb
	JzR3FKPt/ykbnDv7edwyLdA==
X-Received: from plbkb11.prod.google.com ([2002:a17:903:338b:b0:2ef:d980:1df7])
 (user=jthoughton job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:902:f708:b0:2e9:5772:9ab2 with SMTP id d9443c01a7336-2f03f24bf61mr385032495ad.41.1796179181112;
 Tue, 01 Dec 2026 18:39:41 -0800 (PST)
Date: Wed,  2 Dec 2026 02:39:18 +0000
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
Message-ID: <20261202023920.595207-12-jthoughton@google.com>
Subject: [PATCH v2 11/12] uaccess: Refuse and warn on masked user accesses
 without an mm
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
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

With masked user access (x86-64 and powerpc), mask_user_address() and
masked_user_*_access_begin() take the place of access_ok(), so the
NULL current->mm check that the previous patch added to access_ok()
doesn't cover these paths.

Check for a NULL current->mm explicitly in their callers, and fail
without attempting the access if there is none:

 - _inline_copy_from_user(), i.e. copy_from_user().
 - The generic copy_from_user_inatomic_nontemporal().
 - copy_from_user_iter(), used by the user-backed iov_iters.
 - strncpy_from_user() and strnlen_user().
 - __scoped_user_access_begin(), i.e. scoped_user_*_access() and
   get_user_inline()/put_user_inline().
 - x86's copy_from_user_inatomic_nontemporal() and
   copy_user_flushcache().
 - powerpc's futex operations and copy_from_user_flushcache().

These are all the callers of the masking helpers. In the generic
paths, the check is only needed when masking is used, as the other
branch calls access_ok().

Signed-off-by: James Houghton <jthoughton@google.com>
---
 arch/powerpc/include/asm/futex.h  |  4 ++++
 arch/powerpc/lib/pmem.c           |  2 ++
 arch/x86/include/asm/uaccess_64.h |  2 ++
 arch/x86/lib/usercopy_64.c        |  2 ++
 include/linux/uaccess.h           | 16 ++++++++++++----
 lib/iov_iter.c                    |  3 +++
 lib/strncpy_from_user.c           |  3 +++
 lib/strnlen_user.c                |  3 +++
 8 files changed, 31 insertions(+), 4 deletions(-)

diff --git a/arch/powerpc/include/asm/futex.h b/arch/powerpc/include/asm/futex.h
index 8cf3b2e97e17..412e74006328 100644
--- a/arch/powerpc/include/asm/futex.h
+++ b/arch/powerpc/include/asm/futex.h
@@ -33,6 +33,8 @@ static inline int arch_futex_atomic_op_inuser(int op, int oparg, int *oval,
 {
 	int oldval = 0, ret;
 
+	if (uaccess_without_mm())
+		return -EFAULT;
 	uaddr = masked_user_access_begin(uaddr);
 
 	switch (op) {
@@ -68,6 +70,8 @@ futex_atomic_cmpxchg_inatomic(u32 *uval, u32 __user *uaddr,
 	int ret = 0;
 	u32 prev;
 
+	if (uaccess_without_mm())
+		return -EFAULT;
 	uaddr = masked_user_access_begin(uaddr);
 
         __asm__ __volatile__ (
diff --git a/arch/powerpc/lib/pmem.c b/arch/powerpc/lib/pmem.c
index 0f0f2d851ac6..9a20f12629c0 100644
--- a/arch/powerpc/lib/pmem.c
+++ b/arch/powerpc/lib/pmem.c
@@ -71,6 +71,8 @@ size_t copy_from_user_flushcache(void *dest, const void __user *src,
 {
 	unsigned long not_copied, start = (unsigned long) dest;
 
+	if (uaccess_without_mm())
+		return size;
 	src = mask_user_address(src);
 	not_copied = __copy_from_user(dest, src, size);
 	clean_pmem_range(start, start + size);
diff --git a/arch/x86/include/asm/uaccess_64.h b/arch/x86/include/asm/uaccess_64.h
index 5ef55e67f112..9be404c080a5 100644
--- a/arch/x86/include/asm/uaccess_64.h
+++ b/arch/x86/include/asm/uaccess_64.h
@@ -158,6 +158,8 @@ copy_from_user_inatomic_nontemporal(void *dst, const void __user *src,
 {
 	long ret;
 	kasan_check_write(dst, size);
+	if (uaccess_without_mm())
+		return size;
 	src = mask_user_address(src);
 	stac();
 	ret = copy_to_nontemporal(dst, (__force const void *)src, size);
diff --git a/arch/x86/lib/usercopy_64.c b/arch/x86/lib/usercopy_64.c
index c47d8cd0e243..df845d00d774 100644
--- a/arch/x86/lib/usercopy_64.c
+++ b/arch/x86/lib/usercopy_64.c
@@ -48,6 +48,8 @@ size_t copy_user_flushcache(void *dst, const void __user *src, size_t size)
 	unsigned long flushed, dest = (unsigned long) dst;
 	unsigned long rc;
 
+	if (uaccess_without_mm())
+		return size;
 	src = masked_user_access_begin(src);
 	rc = copy_to_nontemporal(dst, (__force const void *)src, size);
 	user_access_end();
diff --git a/include/linux/uaccess.h b/include/linux/uaccess.h
index 6801afaabbc7..ff7132cdda65 100644
--- a/include/linux/uaccess.h
+++ b/include/linux/uaccess.h
@@ -170,9 +170,12 @@ _inline_copy_from_user(void *to, const void __user *from, unsigned long n)
 	might_fault();
 	if (should_fail_usercopy())
 		goto fail;
-	if (can_do_masked_user_access())
+	if (can_do_masked_user_access()) {
+		/* Masking doesn't go through access_ok(), so check here. */
+		if (uaccess_without_mm())
+			goto fail;
 		from = mask_user_address(from);
-	else {
+	} else {
 		if (!access_ok(from, n))
 			goto fail;
 		/*
@@ -331,11 +334,14 @@ static inline __must_check unsigned long
 copy_from_user_inatomic_nontemporal(void *to, const void __user *from,
 				  unsigned long n)
 {
-	if (can_do_masked_user_access())
+	if (can_do_masked_user_access()) {
+		if (uaccess_without_mm())
+			return n;
 		from = mask_user_address(from);
-	else
+	} else {
 		if (!access_ok(from, n))
 			return n;
+	}
 	return __copy_from_user_inatomic(to, from, n);
 }
 
@@ -751,6 +757,8 @@ static __always_inline void __scoped_user_rw_access_end(const void *p)
 	typeof(uptr) __retptr;						\
 									\
 	if (can_do_masked_user_access()) {				\
+		if (uaccess_without_mm())				\
+			goto elbl;					\
 		__retptr = masked_user_##mode##_access_begin(uptr);	\
 	} else {							\
 		__retptr = uptr;					\
diff --git a/lib/iov_iter.c b/lib/iov_iter.c
index af005ef5cb82..0bce317e2961 100644
--- a/lib/iov_iter.c
+++ b/lib/iov_iter.c
@@ -50,6 +50,9 @@ size_t copy_from_user_iter(void __user *iter_from, size_t progress,
 	if (should_fail_usercopy())
 		return len;
 	if (can_do_masked_user_access()) {
+		/* Masking doesn't go through access_ok(), so check here. */
+		if (uaccess_without_mm())
+			return res;
 		iter_from = mask_user_address(iter_from);
 	} else {
 		if (!access_ok(iter_from, len))
diff --git a/lib/strncpy_from_user.c b/lib/strncpy_from_user.c
index 5bb752ff7c61..ee8cbd21b3f5 100644
--- a/lib/strncpy_from_user.c
+++ b/lib/strncpy_from_user.c
@@ -126,6 +126,9 @@ long strncpy_from_user(char *dst, const char __user *src, long count)
 	if (can_do_masked_user_access()) {
 		long retval;
 
+		/* Masking doesn't go through access_ok(), so check here. */
+		if (uaccess_without_mm())
+			return -EFAULT;
 		src = masked_user_read_access_begin(src);
 		retval = do_strncpy_from_user(dst, src, count, count);
 		user_read_access_end();
diff --git a/lib/strnlen_user.c b/lib/strnlen_user.c
index 4a6574b67f82..7eebac5a4134 100644
--- a/lib/strnlen_user.c
+++ b/lib/strnlen_user.c
@@ -99,6 +99,9 @@ long strnlen_user(const char __user *str, long count)
 	if (can_do_masked_user_access()) {
 		long retval;
 
+		/* Masking doesn't go through access_ok(), so check here. */
+		if (uaccess_without_mm())
+			return 0;
 		str = masked_user_read_access_begin(str);
 		retval = do_strnlen_user(str, count, count);
 		user_read_access_end();
-- 
2.56.1.911.g883d8bcb20-goog


