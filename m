Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0944B606A31A
	for <linuxppc-dev@archiver.kernel.org>; Wed,  2 Dec 2026 02:40:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=bpb2JzdI
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jfMRQ48vkz3fRL;
	Wed, 02 Dec 2026 13:39:46 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=209.85.215.197
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796179186;
	cv=none; b=RlJ9kqQGeb2XPDsOEwg6jTsQEatN/XZABNWx3yO5A7pixUM3gZX2k4G+JvVInFI22bcAeAmGcjGSs6k41ZFvZ6LNSPMcIerxSvv+wxcvdj6+kSlmuuIb6WY24ILaP3Uk08uUFN903ejqfQ8Uog4DCwL3qU6CELCA1RZQrUSYU0/uIIVm9UkIPruCCJ0vnuTHYMyG8O3rWtB1oiQW9Aw3yOmULHClwyquBitqsCsPpfEQwE7HbpmXZZIvbWrYUDoXpepr8ZPOeazoOIs4PqZovGYZ2KcAq0D+94ajdKQsOJ3ylXbeeEkaHkoKxeoq4zYTo/kQ/lL6XqnIUnrp0VDd0g==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796179186; c=relaxed/relaxed;
	bh=YzwDy+tWxS+4zgdZfjchBFrZz6WSRxFROtgSmfrulws=;
	h=Date:In-Reply-To:Mime-Version:References:Message-ID:Subject:From:
	 To:Cc:Content-Type; b=A5ySk2u4KvgNQ0vH1rMV2zEqW7w3a2JsFkFMRDFR2irf9nCYo6j/IsVhUyEDGFyGafF7jV6BF1gQuHNjJgGlEpI2ySPiuafujFByiYbauaLsmHiM6S6RaC+BjDPBzcLvqGyMb+BXtqERF+Klkr0bS8jMj8pjqhQ1miDI3WhceS8UKA6r7HdsMv7PfmG6l+2c51935s64zYxAng+4rzH9fEk4UXFeRzEEyDp0H+p6GW4W1xFJqU/NTtIaMfebA+13wtYUVYl1GJ7LcxJYtF5gOlBFjxVJpF8tVJ+8r6/oahq4YmyX9UeytyAO7f78g2tSwOd3nhvA9e1PdWj2911nTQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=google.com; dkim=pass (2048-bit key; unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=bpb2JzdI; dkim-atps=neutral; spf=pass (client-ip=209.85.215.197; helo=mail-pg1-f197.google.com; envelope-from=37oqpawokdju8i6dj56idc5dd5a3.1dba7cjmee1-23ka7hih.doaz0h.dg5@flex--jthoughton.bounces.google.com; receiver=lists.ozlabs.org) smtp.mailfrom=flex--jthoughton.bounces.google.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=bpb2JzdI;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=flex--jthoughton.bounces.google.com (client-ip=209.85.215.197; helo=mail-pg1-f197.google.com; envelope-from=37oqpawokdju8i6dj56idc5dd5a3.1dba7cjmee1-23ka7hih.doaz0h.dg5@flex--jthoughton.bounces.google.com; receiver=lists.ozlabs.org)
Received: from mail-pg1-f197.google.com (mail-pg1-f197.google.com [209.85.215.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jfMRP69mHz3fSP
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 02 Dec 2026 13:39:45 +1100 (AEDT)
Received: by mail-pg1-f197.google.com with SMTP id 41be03b00d2f7-cc7361c62b9so8104150a12.3
        for <linuxppc-dev@lists.ozlabs.org>; Tue, 01 Dec 2026 18:39:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796179183; x=1796783983; darn=lists.ozlabs.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YzwDy+tWxS+4zgdZfjchBFrZz6WSRxFROtgSmfrulws=;
        b=bpb2JzdIzn5oNcG87Ig7x7jMesUcw7wX0g+Xz/RL5p7Ttzc8yQlFj0X/i80+EtNSau
         kxm+Uku67OROoJ379R6XupINN5/MFe9W102EKXBUMHB6vCeogNuL28VvjHAvQRfNr4EV
         mlqyDNy+u4wmfgF9dKFCSTl59iqktmDXnQ9g+lRU3FSGG9vS6M3ZYSzQf8pHzpJKcSr9
         3m/3zV997/rtwkc3WfGlo3PlaulesGs/CsElHdRPr/rJJJSKo4BKkfM6e9879xOdp7N2
         ZYh/LeV1XGmXeTN8vYL9L5Vs7xzw6pwiJkBWmZ4IDdomM6vsGNGGouMyGKWVqz1Y1/3X
         5vKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796179183; x=1796783983;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YzwDy+tWxS+4zgdZfjchBFrZz6WSRxFROtgSmfrulws=;
        b=yyXGbyeLYQZmdSfmUVarIb215x7b4XIn+zQr0dJqDjMChk57Osht+pNGS7wdXDjL6T
         bvXAmg+H1VZksfkBd12a5aSoSlgrPU2t1idlH9n4OXaCBhYvgw0xl3eBXz5J5qragUhz
         M6QCJ1BWeV5nMN0NdlZf666zIIvMahUaYHokP3ZIAwp95vAk7ZJIdxjFmb35gz2kp01I
         DzflbCSbCvWdKpIpz7Na3kn2Zk1nE9cP8WEagZJCe2VaihhukV+NdTCgGQyHvJOxCKJ/
         X4Wr5t+IpEz9yKp4qKHjby6Sq1EZVrO62YWRCum4Umyml55quB0rFO9Sq1+mkInEThNA
         gnIg==
X-Forwarded-Encrypted: i=1; AL+hErFkSVxMIhHAV8KTcEjNHLoQNCcmQI9pcqklqEKjxhLzhYTj3PTJmLu6Rnk28sOPsc01siXxD0y3QQpjLNk=@lists.ozlabs.org
X-Gm-Message-State: APuU4Z8hAjtIPUtCk85GmgDl1ilDirdExS4LMgYjNRrjwqQJichy45Ia
	38Mfw8hUuOmKII3aLxFQYoGIx52MWC5SPUED7oR/3VpzwNshvRAw8g8kW5FUQQO3LdWsswsmn81
	Nlc6A7OIpoBcpOFOBiXXhEA==
X-Received: from pjbgj2.prod.google.com ([2002:a17:90b:1082:b0:3b4:119b:5835])
 (user=jthoughton job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:1dc2:b0:3b5:32db:117 with SMTP id 98e67ed59e1d1-3b532db0508mr18734575a91.53.1796179182548;
 Tue, 01 Dec 2026 18:39:42 -0800 (PST)
Date: Wed,  2 Dec 2026 02:39:19 +0000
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
Message-ID: <20261202023920.595207-13-jthoughton@google.com>
Subject: [PATCH v2 12/12] uaccess: Refuse and warn on unchecked user accesses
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
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

__copy_{from,to}_user() and __copy_{from,to}_user_inatomic() don't call
access_ok(): they rely on the caller having called it earlier. That
earlier check may have happened in a different context, e.g. KVM checks
a guest's memory slots when they are set up, and then accesses them
through __copy_{from,to}_user() from whichever task happens to run the
vCPU, or to tear down the VM. So the check in access_ok() doesn't cover
these accesses.

Add uaccess_should_fail(), which combines the NULL current->mm check
with the existing should_fail_usercopy() fault injection, and use it in
place of should_fail_usercopy() in __copy_{from,to}_user() and
__copy_to_user_inatomic(). __copy_from_user_inatomic() never called
should_fail_usercopy(), so only add the NULL mm check there, rather than
start injecting failures that some of its callers don't expect, e.g.
__wp_page_copy_user() warns if the copy fails twice.

arm64's copy_from_user_flushcache() also relies on an earlier
access_ok(), so add the check to it as well.

Ideally, the remaining users of these unchecked accessors would be
converted to the checked ones, which would make these checks
unnecessary, but that can be done separately.

The callers of copy_from_user_nofault() that may run without an mm
check for it first (see "uaccess: Document that the user nofault
helpers need an mm"), and the generic user stack unwinding entry points
(perf_callchain(), get_perf_callchain() and stack_trace_save_user())
only unwind the user stack of a user task with an mm, so neither is
affected by the check in __copy_from_user_inatomic().

Signed-off-by: James Houghton <jthoughton@google.com>
---
 arch/arm64/include/asm/uaccess.h |  3 +++
 include/linux/uaccess.h          | 17 ++++++++++++++---
 2 files changed, 17 insertions(+), 3 deletions(-)

diff --git a/arch/arm64/include/asm/uaccess.h b/arch/arm64/include/asm/uaccess.h
index 6ce7d0fe3bf9..be4d34dfe63f 100644
--- a/arch/arm64/include/asm/uaccess.h
+++ b/arch/arm64/include/asm/uaccess.h
@@ -484,6 +484,9 @@ extern unsigned long __must_check __copy_user_flushcache(void *to, const void __
 static inline size_t copy_from_user_flushcache(void *dst, const void __user *src, size_t size)
 {
 	kasan_check_write(dst, size);
+	/* Like __copy_from_user(), this relies on an earlier access_ok(). */
+	if (uaccess_without_mm())
+		return size;
 	return __copy_user_flushcache(dst, __uaccess_mask_ptr(src), size);
 }
 #endif
diff --git a/include/linux/uaccess.h b/include/linux/uaccess.h
index ff7132cdda65..dc60acd25617 100644
--- a/include/linux/uaccess.h
+++ b/include/linux/uaccess.h
@@ -11,6 +11,15 @@
 #include <linux/ucopysize.h>
 #include <linux/uaccess_mm.h>
 
+/*
+ * Return true if a user copy must not be attempted, either because the
+ * current task has no mm, or because a failure is being injected.
+ */
+static __always_inline bool uaccess_should_fail(void)
+{
+	return uaccess_without_mm() || should_fail_usercopy();
+}
+
 #include <asm/uaccess.h>
 
 /*
@@ -101,6 +110,8 @@ __copy_from_user_inatomic(void *to, const void __user *from, unsigned long n)
 {
 	unsigned long res;
 
+	if (uaccess_without_mm())
+		return n;
 	instrument_copy_from_user_before(to, from, n);
 	check_object_size(to, n, false);
 	res = raw_copy_from_user(to, from, n);
@@ -115,7 +126,7 @@ __copy_from_user(void *to, const void __user *from, unsigned long n)
 
 	might_fault();
 	instrument_copy_from_user_before(to, from, n);
-	if (should_fail_usercopy())
+	if (uaccess_should_fail())
 		return n;
 	check_object_size(to, n, false);
 	res = raw_copy_from_user(to, from, n);
@@ -139,7 +150,7 @@ __copy_from_user(void *to, const void __user *from, unsigned long n)
 static __always_inline __must_check unsigned long
 __copy_to_user_inatomic(void __user *to, const void *from, unsigned long n)
 {
-	if (should_fail_usercopy())
+	if (uaccess_should_fail())
 		return n;
 	instrument_copy_to_user(to, from, n);
 	check_object_size(from, n, true);
@@ -150,7 +161,7 @@ static __always_inline __must_check unsigned long
 __copy_to_user(void __user *to, const void *from, unsigned long n)
 {
 	might_fault();
-	if (should_fail_usercopy())
+	if (uaccess_should_fail())
 		return n;
 	instrument_copy_to_user(to, from, n);
 	check_object_size(from, n, true);
-- 
2.56.1.911.g883d8bcb20-goog


