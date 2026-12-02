Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7E10606A336
	for <linuxppc-dev@archiver.kernel.org>; Wed,  2 Dec 2026 02:40:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=W8v74HYs
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jfMRK3b93z3fKb;
	Wed, 02 Dec 2026 13:39:41 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::645"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796179181;
	cv=none; b=UG0qgqb00kBT9Y69xCAzX3v0Ky3oRPVsZdodHnwk5+EamkhG3/ZmvK6guCn8b7ElmW+6vw18cV+qhdqngvFB5mePatAlxwxHW47aiLildOCN62O+o4xb3WAzNIRiSC1hE8vB2/du6CDrB7G8KdmbkmlIumxmxUmGkwoK0FIOxWSqNHVzcnCuzqYQaoC3tnZl34tn41ph96/NjR7AJI58Q7X3TtxUUQUCdhmgVpCLtdhHnRzEQtXvfnFxj7ZgrBTSJdlPWaEpRYngMGffGaeCoar980KwryhKBfXksFjVeJD+T9ozJwUv8TiUTKZynCBhgU9aTsxmjaP1FkwxQC/DIg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796179181; c=relaxed/relaxed;
	bh=noHP8aN68sunvxfqocXFOD0nEi7082hmsuoyid6KhcI=;
	h=Date:In-Reply-To:Mime-Version:References:Message-ID:Subject:From:
	 To:Cc:Content-Type; b=jrzoiDuOWHuR3BDYBtSo4z4mnzP8WQBVNLrsk8TV72PjzraDR6ZJKkjw7dz5a44mBb7P6cd8nSZNqY+QeHQ8r+WUGh16egYHE2unONun1GFmLk0dXDMGYFM+d8AGx02JKT51tXLZiENpQqHODQDvvEtIRql6pD7G9Frljp19ICDwXGGAgAZodP5KTbpU+bXp96bjJi2DJo6oHFry2ycI25tfPcNJzpM7ZC8DMyXYtHlyXgXgq+m1bxhsxxuWqilpkXKlTvDbIvhX+n8Hfq5x4QAAUVDx/ZXFgSZj+163IvzY6SpXrBSQaMTD7HZRmLxRSPzXHGogaEMyE/jLJVZZ3Q==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=google.com; dkim=pass (2048-bit key; unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=W8v74HYs; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::645; helo=mail-pl1-x645.google.com; envelope-from=36oqpawokdje4e29f12e9819916z.x97638fiaax-yzg63ded.9k6vwd.9c1@flex--jthoughton.bounces.google.com; receiver=lists.ozlabs.org) smtp.mailfrom=flex--jthoughton.bounces.google.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=W8v74HYs;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=flex--jthoughton.bounces.google.com (client-ip=2607:f8b0:4864:20::645; helo=mail-pl1-x645.google.com; envelope-from=36oqpawokdje4e29f12e9819916z.x97638fiaax-yzg63ded.9k6vwd.9c1@flex--jthoughton.bounces.google.com; receiver=lists.ozlabs.org)
Received: from mail-pl1-x645.google.com (mail-pl1-x645.google.com [IPv6:2607:f8b0:4864:20::645])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jfMRJ5fn6z3fMB
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 02 Dec 2026 13:39:40 +1100 (AEDT)
Received: by mail-pl1-x645.google.com with SMTP id d9443c01a7336-2f040056fd0so69148025ad.1
        for <linuxppc-dev@lists.ozlabs.org>; Tue, 01 Dec 2026 18:39:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796179179; x=1796783979; darn=lists.ozlabs.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=noHP8aN68sunvxfqocXFOD0nEi7082hmsuoyid6KhcI=;
        b=W8v74HYs1jDDvQN+dyEiRLeLD28lzk2/9lJMHQQr6fEcf8rGQnoyEEHKTCl4ThBtlG
         Wp0QYb2IEJTj6btF7jpp41TY1TzQKJlkNW7AUYNJ2ISKVCwPNzkNd/D3BROjqwEDbsfP
         co60Co59Rif4jGbHN0ZpjupA2qXTO88WozkyaEGM8SASZoWuS/sqDNZGqXKDmtyo7iX0
         hAEMpB2qF3GU7ulZFzUxCawbK/LNO8OJHV9SEGzo94t3j1+SYBN/mUDSE91bI+x6z43/
         5F7fus8l1ut24d7YESiRnRJWj+9nKdA4LXz4tkMF6TTgzOeg/zEhzw3VZS6ETk7vLMmH
         5MHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796179179; x=1796783979;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=noHP8aN68sunvxfqocXFOD0nEi7082hmsuoyid6KhcI=;
        b=dl9dHGPn5Nw2H8JHo6pOweXtIpqHktIYjdASUn2+h4MY0bUkYF8rStjxfpZ4ZBrgEX
         677eBuBw9M/+eQNnFSwIAjdUwxDKdlB83foI+WGrPUdlOX0y7VEJcnsQmx1pHv3tv2jv
         V8tw4N8cpFWRs0vtCsvYweYakusebcjuEG2fFaQUoaEtxgklGKstJkhl+yjKzbg3zgJh
         fJga+LHnBhLT5KOe63Ni31BcVneSN3xcmLTJSf707c2WCugxQ2QcUQER7qepTA33TTJ4
         bmNZEPEa1uJ3jSijqGuEJ2BWPysEEdmxrK2m6NuB6zp1pQgf1PnJNYlxq+W+ForQcsrd
         xWRw==
X-Forwarded-Encrypted: i=1; AL+hErFZONyP+3tOG3JbGY16skw8fG4y1OhrTYRqLrxjOQkkzYS4bo+/P37dz8qQr59RAdeO3m5qwrVbUIxareM=@lists.ozlabs.org
X-Gm-Message-State: APuU4Z+aL88ivqWY4cea4l4gDgATRoYoLVyX94/1DMADcVd+zQevDuQN
	GuGtvd9Acgm9GcYpTiaJ45UZ1zeTYmI0WbEHLzj7+7EM11aTO7CZGvWMxmsf4GwBkqJ+gE5QIsL
	HF23ahgTRXXA8XORlJbginA==
X-Received: from plco2.prod.google.com ([2002:a17:902:e282:b0:2f1:6daa:948f])
 (user=jthoughton job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:902:e5c5:b0:2e9:528c:b9ea with SMTP id d9443c01a7336-2f03f18ed69mr305109975ad.11.1796179178435;
 Tue, 01 Dec 2026 18:39:38 -0800 (PST)
Date: Wed,  2 Dec 2026 02:39:16 +0000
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
Message-ID: <20261202023920.595207-10-jthoughton@google.com>
Subject: [PATCH v2 09/12] uaccess: Document that the user nofault helpers need
 an mm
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

The callers of the user nofault helpers (copy_{from,to}_user_nofault(),
strncpy_from_user_nofault() and strnlen_user_nofault()) that may run in
any context now check for a NULL current->mm themselves (see the
previous patches). Document that requirement, so that new callers do
too.

The remaining callers don't need to, as a NULL mm would be a bug there.
The next patch makes the uaccess helpers warn in that case.

 - btrfs's tree search ioctl, and vread_iter() through
   copy_page_to_iter_nofault(), run in process context. They use the
   nofault helpers only because they can't take page faults there.
 - KVM's steal time update already returns early when current->mm is
   not the VM's mm.
 - riscv's and powerpc's dumping of user instructions on faults, and the
   Freescale PCI machine check handler, only access user memory when
   the faulting context is in user mode.
 - The architectures' perf_callchain_user(), e.g. powerpc's, which is
   only called by get_perf_callchain(), and only for a user task with
   an mm.

Signed-off-by: James Houghton <jthoughton@google.com>
---
 mm/maccess.c | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/mm/maccess.c b/mm/maccess.c
index 486559d68858..b99a1e465b1c 100644
--- a/mm/maccess.c
+++ b/mm/maccess.c
@@ -116,6 +116,10 @@ long strncpy_from_kernel_nofault(char *dst, const void *unsafe_addr, long count)
  *
  * Safely read from user address @src to the buffer at @dst. If a kernel fault
  * happens, handle that and return -EFAULT.
+ *
+ * The current task must have an mm. Callers that may run without one, e.g.
+ * tracing helpers that can run in kernel threads, must check current->mm
+ * themselves first.
  */
 long copy_from_user_nofault(void *dst, const void __user *src, size_t size)
 {
@@ -145,6 +149,10 @@ EXPORT_SYMBOL_GPL(copy_from_user_nofault);
  *
  * Safely write to address @dst from the buffer at @src.  If a kernel fault
  * happens, handle that and return -EFAULT.
+ *
+ * The current task must have an mm. Callers that may run without one, e.g.
+ * tracing helpers that can run in kernel threads, must check current->mm
+ * themselves first.
  */
 long copy_to_user_nofault(void __user *dst, const void *src, size_t size)
 {
@@ -179,6 +187,10 @@ EXPORT_SYMBOL_GPL(copy_to_user_nofault);
  *
  * If @count is smaller than the length of the string, copies @count-1 bytes,
  * sets the last byte of @dst buffer to NUL and returns @count.
+ *
+ * The current task must have an mm. Callers that may run without one, e.g.
+ * tracing helpers that can run in kernel threads, must check current->mm
+ * themselves first.
  */
 long strncpy_from_user_nofault(char *dst, const void __user *unsafe_addr,
 			      long count)
@@ -217,6 +229,10 @@ long strncpy_from_user_nofault(char *dst, const void __user *unsafe_addr,
  *
  * Unlike strnlen_user, this can be used from IRQ handler etc. because
  * it disables pagefaults.
+ *
+ * The current task must have an mm. Callers that may run without one, e.g.
+ * tracing helpers that can run in kernel threads, must check current->mm
+ * themselves first.
  */
 long strnlen_user_nofault(const void __user *unsafe_addr, long count)
 {
-- 
2.56.1.911.g883d8bcb20-goog


