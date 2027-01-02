Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67E25606A683
	for <linuxppc-dev@archiver.kernel.org>; Sat,  2 Jan 2027 07:35:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tle.id.au header.i=@tle.id.au header.a=rsa-sha256 header.s=google header.b=LOC94qon
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4k1XXf5QXFz3bjW;
	Sat, 02 Jan 2027 18:35:46 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::1336"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798875346;
	cv=none; b=TIocfVnhHlnJWzF1UmOLQx58TTml904bj7p6c6bOR0OppOuW03kwutJ0UxCVMZ+9v1YI23/PFNrXLU+C0G7ooPoVLzu014za8bILlZHeLejdDS9OuTEuCUk4bkMU+7UyEYam/UPolBx5/iHatN5aDv7bACLpV6GV80BprasMBzJfoF/KPvqPpZ0haSIsVIdLT8ABbmGbIMaH6tABQIxiNjszNXzXltMc3lsRJU3S4ms81oX/T9SesMXCzkYgkPzNIJKttOp/+XNA+WyeQqkzi5Zm5W68oqe/cQceSCSof5BJDO/prjqPs8m1l8Pql0qRhsE8Aad2TmtfHuP1cc7rjQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798875346; c=relaxed/relaxed;
	bh=pUwwYD3/eDa2+x5b6h17vKj+fY3w5tuKRsGEnhH4FyQ=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type; b=oyneQW98tSEW8cKP1QLQey4/HFkepG1fA/7UZnDbv2iI7WE4pNtoAddNlVDmgA4zTIz5sSTK/CPlPLpFq4EanatLBm4SE8uwzDWXcMy9waSho6r9T95tXwaU7XLQH7q9ZVLqQNY14n55/tARfil3YxaqUqAqNYoMy+KDan9O8ohkCCCmxKE62sV8G3GwnUOsGK2bJpdD37F3v5lEe2lfaI+gR6ZhM8koRr94ShyGXJ2lwTYHAsNratD1zFq40sH5uZsqKz5t0ENp7UqI5fn1YX+39/aLvHX8ggCUaGjpG3p88cAZIeHLtB+/xobYXjV1u6HeEUXr+Al9QoqB1ZID1A==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=tle.id.au; dkim=pass (2048-bit key; unprotected) header.d=tle.id.au header.i=@tle.id.au header.a=rsa-sha256 header.s=google header.b=LOC94qon; dkim-atps=neutral; spf=none (client-ip=2607:f8b0:4864:20::1336; helo=mail-dy1-x1336.google.com; envelope-from=8@tle.id.au; receiver=lists.ozlabs.org) smtp.mailfrom=tle.id.au
Authentication-Results: lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=tle.id.au
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=tle.id.au header.i=@tle.id.au header.a=rsa-sha256 header.s=google header.b=LOC94qon;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=none (no SPF record) smtp.mailfrom=tle.id.au (client-ip=2607:f8b0:4864:20::1336; helo=mail-dy1-x1336.google.com; envelope-from=8@tle.id.au; receiver=lists.ozlabs.org)
Received: from mail-dy1-x1336.google.com (mail-dy1-x1336.google.com [IPv6:2607:f8b0:4864:20::1336])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4k1XXf0bgrz2y8p
	for <linuxppc-dev@lists.ozlabs.org>; Sat, 02 Jan 2027 18:35:46 +1100 (AEDT)
Received: by mail-dy1-x1336.google.com with SMTP id 5a478bee46e88-38abd922fc3so14807661eec.0
        for <linuxppc-dev@lists.ozlabs.org>; Fri, 01 Jan 2027 23:35:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=tle.id.au; s=google; t=1798875344; x=1799480144; darn=lists.ozlabs.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=pUwwYD3/eDa2+x5b6h17vKj+fY3w5tuKRsGEnhH4FyQ=;
        b=LOC94qonI8v1zUbn4ApWkk56d9XB0GIKDkkLA6+ClXr+Hsbp/aNJzfb0kwNomjT/U7
         wPC/k44gRatxNYfOAdxvrpmUpXsyeYeRUwBaUwHipaC9o89prOokBBRmwpTVcmwZgTz5
         Kurdt2m5aIS34ZG2WxjQPIUrqtmUEDaX+lJMybXu591ITgyGW42xzU7WVMzXZW2LfOap
         oCNO8Oegq63Ahw+eh0KL5atsVvlN9M6/r727pIcsN0HvkQVnIfTCWvhGOI6XNy6hhy/u
         a1pXUl9oMuFMAE2CoK+cvi+2Lt7XCwSXNY3M3DFjh4U5xfPDRhAoyKeOIAvsBSIqyVQt
         huNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798875344; x=1799480144;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pUwwYD3/eDa2+x5b6h17vKj+fY3w5tuKRsGEnhH4FyQ=;
        b=RotAr8TAJ2M6SYmlJSu3f9JoWDRDil1tqeur5cNMnAkylmFvT+EzKKc0XSE6546MK1
         qntn5oE9vqe2h8NdpK5ya7nXtS7gYKNuXe1zHjmiPj2mno52yXevcgAhmM6S4Fp2Le9Q
         T/w2Q3G4/x1oeBGOVBNYMYND1XTSECcTZjFJL4VPw3w1sp77PY7Qb5uyyCqcqFgjzUPI
         nkTbg/DU45DqPj+UaK3FFQLolFiStdu4C4Sr5/B6bzuLymOdIga6aa2gIZohI7QW3bih
         VG3I7qZcIZ9VD3Z0/yLSU4etP9UWbvOVrr2+q+O3RrJPDSmjpglUapOtVULLGkPGBwEG
         mvWA==
X-Gm-Message-State: AB4q+uFQ0qtWY/Y1I4+nrh7tDTdSkESBP9uqZK6X5xehChTJINpRgtnT
	Dl5fuhSQw2yFQOAN28k1CNXDCNByN+ug6UW310GYvzqAKixX8dySEMDTEAZFP29YFs+mHBlN2TA
	gZxfdMbmXJg==
X-Gm-Gg: AZFdTZdD2Wz7sjQ0Z9wz/yjVsimu/FylzZCE9nWPUdXqsp3buf0j/baYq+EGist1mhG
	r2qRxvlk8jFPhUM24ACNVZs3aB5FYdjlIPnGemPN3OIBOPb8a94zetZID3vqEv1g4n/YtjgIXxN
	NID67DTK5aF1V1Xwu3x2RlITVEp9ExJff8ZSdy3B+PbMOfmhHizQo8HAiCfRfnD30UvX9kUtgN0
	FLIVAubK6gfwUp0VGoaV5xeMDDTVve15unGk0w8H4kp3QyCG0kyCs6Rx+oYzIL9ctF0INKMiY6c
	FLc27Q1HnZz/syx4PycVckjOMtzkcN1I50w9X+dakdYYjVqEAakqI5f4wW/hYQzptvdDKJUDl93
	yfo4DyF3Jm+FRerB8WNjnax2BSsPA2bu/sujquW3POiQDtXmFrc6epXxtGVAhWRnfOAD26DCY4S
	oy7QrNB7AXKk8V0xpsfbWWE3/2GEvqdvAMUS7wbsBT4a69qomSzYzBFt/XVp9E17AAXyLIq4xBS
	XTE5gU5GNyGr6eIMd0Of4J2bDxhh7yDd/jxc2LQ/qBVgl+9mY97Q4Qlxnmp3fNacPrsXJO1s1pG
	1WiDmo0FEbi4k4OkIa++td3p2O2SDbZKGBdLMda+d9I3c6sP1z62RPBYeU6VFjN8Hu6eQ8oXXWl
	4iFqmb13qmW6XlP7VqHTCYdc6UOie/Bl1PIEekPePvyajRrNloquMlMGrkAlV/kdcVwS8VY3QzE
	l5AxbTM9rRf5D6HwY=
X-Received: by 2002:a05:7300:72c3:b0:38a:b324:3aa8 with SMTP id 5a478bee46e88-38b27839c19mr47944649eec.11.1798875344175;
        Fri, 01 Jan 2027 23:35:44 -0800 (PST)
Received: from MacBookPro.lan (2403-4800-34cf-9200-20fc-6b41-4b2f-ea98.sta.dodo.net.au. [2403:4800:34cf:9200:20fc:6b41:4b2f:ea98])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d10adacf8sm90123891eec.8.2027.01.01.23.35.38
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 01 Jan 2027 23:35:43 -0800 (PST)
From: =?UTF-8?q?Trung=20L=C3=AA?= <8@tle.id.au>
To: linuxppc-dev@lists.ozlabs.org
Cc: Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Nicholas Piggin <npiggin@gmail.com>,
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Pavel Machek <pavel@kernel.org>,
	Len Brown <lenb@kernel.org>,
	Alexander Potapenko <glider@google.com>,
	Marco Elver <elver@google.com>,
	Dmitry Vyukov <dvyukov@google.com>,
	linux-pm@vger.kernel.org,
	kasan-dev@googlegroups.com,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?Trung=20L=C3=AA?= <8@tle.id.au>
Subject: [PATCH 1/2] mm: Let an architecture provide kernel_page_present() on its own
Date: Sat,  2 Jan 2027 18:35:25 +1100
Message-ID: <20270102073526.32191-2-8@tle.id.au>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20270102073526.32191-1-8@tle.id.au>
References: <20270102073526.32191-1-8@tle.id.au>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

kernel_page_present() tells the hibernation snapshot whether a page can
be read through the direct map. An architecture can only provide it by
selecting ARCH_HAS_SET_DIRECT_MAP; without that it is a stub that
returns true.

KFENCE takes pages out of the direct map on architectures that do not
have ARCH_HAS_SET_DIRECT_MAP, and the snapshot then reads them, faults,
and gets a KFENCE report for each. Selecting the option for that brings
in more than the answer to the question: vm_reset_perms() starts to
call set_direct_map_invalid_noflush() and
set_direct_map_default_noflush(), and SECRETMEM gets built.

Let an architecture define kernel_page_present() without the option,
the way can_set_direct_map() can be overridden with it.

The comment at safe_copy_page() said that the stub is what is used
without CONFIG_DEBUG_PAGEALLOC, which has not been so for a while; say
what decides it now.

hibernate_map_page() maps a page that is not present with
debug_pagealloc_map_pages() when the option is not selected, which does
nothing unless debug_pagealloc is on. So an architecture that does this
must only report pages as not present that the snapshot does not copy,
which is the case for reserved pages. Say so where the stub is.

Only an architecture with ARCH_HAS_SET_MEMORY can do it, since that is
what has asm/set_memory.h included.

Signed-off-by: Trung Lê <8@tle.id.au>
---
 include/linux/set_memory.h | 9 +++++++++
 kernel/power/snapshot.c    | 6 +++---
 2 files changed, 12 insertions(+), 3 deletions(-)

diff --git a/include/linux/set_memory.h b/include/linux/set_memory.h
index 27c32fbabfec..37bfda7aed47 100644
--- a/include/linux/set_memory.h
+++ b/include/linux/set_memory.h
@@ -134,10 +134,19 @@ static inline int set_direct_map_default_noflush(struct page *page,
 	return 0;
 }
 
+/*
+ * An architecture that takes pages out of the direct map without
+ * ARCH_HAS_SET_DIRECT_MAP, for KFENCE for example, can provide this. The
+ * hibernation snapshot cannot map a page for it then, so the pages that it
+ * reports as not present must be ones that the snapshot does not copy, such
+ * as reserved pages.
+ */
+#ifndef kernel_page_present
 static inline bool kernel_page_present(struct page *page)
 {
 	return true;
 }
+#endif
 #else /* CONFIG_ARCH_HAS_SET_DIRECT_MAP */
 /*
  * Some architectures, e.g. ARM64 can disable direct map modifications at
diff --git a/kernel/power/snapshot.c b/kernel/power/snapshot.c
index d5dba0e50b2e..a34466f3cad4 100644
--- a/kernel/power/snapshot.c
+++ b/kernel/power/snapshot.c
@@ -1444,9 +1444,9 @@ static inline bool do_copy_page(long *dst, long *src)
  * safe_copy_page - Copy a page in a safe way.
  *
  * Check if the page we are going to copy is marked as present in the kernel
- * page tables. This always is the case if CONFIG_DEBUG_PAGEALLOC or
- * CONFIG_ARCH_HAS_SET_DIRECT_MAP is not set. In that case kernel_page_present()
- * always returns 'true'. Returns true if the page was entirely composed of
+ * page tables. kernel_page_present() always returns 'true' unless
+ * CONFIG_ARCH_HAS_SET_DIRECT_MAP is set or the architecture provides its
+ * own. Returns true if the page was entirely composed of
  * zeros, otherwise it will return false.
  */
 static bool safe_copy_page(void *dst, struct page *s_page)
-- 
2.98.0


