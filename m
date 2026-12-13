Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AF2F606A31D
	for <linuxppc-dev@archiver.kernel.org>; Sun, 13 Dec 2026 08:54:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=gn2aBCk/
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jnHDf0HSXz2ySS;
	Sun, 13 Dec 2026 19:54:26 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::52f"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797152065;
	cv=none; b=lfyWz+gCU/U+JqQDt2ZLJfoDxeIow8UrUrs4q9yGqwym5AGGZ/cZWt7OJHb/ATZs85rv21ZeN6T8/tcboNnyINZ43rWxh/93ZltBtYETboyRju26RmX00iaUhC124JwQHyXW+b4y4BafdOl6qH6GEKYA+jzQt47LDYHT6Elk4BcivqsvJwm6CI6ZZCRRg+e9Pr+w9PsHFBMGJRAVoOYze7F6zkyKuTPMDgu5pCdWdfc2tGKfY39/LbDTHYHOBV/jlTJXo6CMO3x9yxlUaDYcVBrTpXXZRPkxa579kqUHcSvBJOjrmgwf8k3TwCweNhMeKR9YZW0hZHM8SIKp98xGng==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797152065; c=relaxed/relaxed;
	bh=woWQt3bUEWLWr7MwOrQiNaJrNbeARUecINUFe5Bd5KA=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version; b=gHLE4PWk7aWrrhCKOMK25XdHSfQhatFMBdPIuAdF48S9lcikH35dX++hjA8DlhMkDMDNwD5RiLPmbBJs4cDfzezWjM/9j/Ox6qEmhgtDgRjpzWABQH00DuTz1ksbvo0gx8lidA/nzIFLTWskrFbFi17u1paHOFCnvCkwrf3cvmWalduz7v0KebuRpuOVmdTtwwLu7TWEmXtPk6nfPEY3goy53C0oneKtzvMKwMnlCfGWywEI+KSoRtGgsIYD6eKYKcHzrK3Zu9QsNTf+gcEQv075EEhiDOrYYIQXhE+O3lQVZH26t/rycaouZ6I6Uur7JDvr3M84A6T44WSR1qWxwg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com; dkim=pass (2048-bit key; unprotected) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=gn2aBCk/; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::52f; helo=mail-pg1-x52f.google.com; envelope-from=songmuchun@bytedance.com; receiver=lists.ozlabs.org) smtp.mailfrom=bytedance.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=gn2aBCk/;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=bytedance.com (client-ip=2607:f8b0:4864:20::52f; helo=mail-pg1-x52f.google.com; envelope-from=songmuchun@bytedance.com; receiver=lists.ozlabs.org)
Received: from mail-pg1-x52f.google.com (mail-pg1-x52f.google.com [IPv6:2607:f8b0:4864:20::52f])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jnHDc3twRz2yMn
	for <linuxppc-dev@lists.ozlabs.org>; Sun, 13 Dec 2026 19:54:23 +1100 (AEDT)
Received: by mail-pg1-x52f.google.com with SMTP id 41be03b00d2f7-cd6028ff33fso1219174a12.0
        for <linuxppc-dev@lists.ozlabs.org>; Sun, 13 Dec 2026 00:54:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1797152061; x=1797756861; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=woWQt3bUEWLWr7MwOrQiNaJrNbeARUecINUFe5Bd5KA=;
        b=gn2aBCk/+NQFsWQPKkqhvUW0SnhBMCbopOD2LXhKPPAq641jyHbarritxJCW5VWMNv
         Sylz3V5uRxHlMJOJ4t0mkKSyz09Au1c3Dayjuxnvs8A7r1RkLl9Q3+dAQzR9iWjH8dEl
         p9HLlRs5VMFIW83MDahS3fswR/A0RueFDInUs8JIuq14cBzgUl6XN/u2vW2B29Ruf7zj
         RSOA4b5+7uLiN7Z0cTqQ7sakVRmxF+BdbjEHOn6WY0Sm/A23kGflrQAm1wlz/MUmzoz6
         bSC3mBjvHEq6dmkCM9gb6ywAx740Xpg7dqXgmb2+nhgvnRgdmif3OXOhTGLtjEYeK/nJ
         n0Iw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797152061; x=1797756861;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=woWQt3bUEWLWr7MwOrQiNaJrNbeARUecINUFe5Bd5KA=;
        b=1D1V+X8d4YDXr6byxc5qZgvCCSfnsD4TSzRvpX48poXRo9L31mQFToq+h7kl/kTBGj
         i03fV/6FP4iirPfITcDDbZZaQt9GFUxVAIk5+sPlgxIXh5AOc6tVv5Yxkp9bRhxM6OJQ
         193Nf94nKKd0/luJYNxxVLG5wBdZJg/auXcZvKdIp2ApBPchUucjKrgxNLYaPIZJx4za
         NuimUPGJtdMpQmxqVD4+jXXq+r+G/EzMSVn5Q1armonGW39xB0+Eh7GdsnqsN3E5T6sP
         wV48rFchlXfSQ6GTdCGRgzNIX9o2pEnO7B8/Q++caUZu8ZK7txQKgF+VaqntyNg5vv0d
         nrUg==
X-Forwarded-Encrypted: i=1; AL+hErE6GrvhQR4Hvjn16XpLR0YLEr9AZFjU16gcb4zE02OYO3yofVjJFUyz+L/puNUS0OeANsXftriiLiYc14o=@lists.ozlabs.org
X-Gm-Message-State: APuU4Z88px305zr22limYQ18mMAyGZQl5lv7bgok9UqB2zW3vSEoI5Qg
	+VA8Ctfe5E5EhYqW8JTFkJXIKKbV1XaAY9KH3rW0+JQs87q4n6eeEn1x++U5oPCsvnA=
X-Gm-Gg: AZFdTZdWF+od6kS/pk+77lkk0eRlUDgfysD98K3M2BxOQPWhOH9IBKUb7ZC2bjcfA7a
	/7f14i/EeZHCHRpYckVsGXp4JbfGhDcj4Pmwr5a2wwdZ1obrHaeWHiMm8ciCZBFuvHC4nMDRrWy
	ugni36dy8jjQqHcNi6G/ZHqdBoOd6fWDc8XhJ+/VMoGBceReXPNQuoT2hY6jmG7nuZtqeqKB7kc
	MKHkQ6/gh62tiVFAMuh8sWCTgyNtGvy6W0du49F8V2+gqP2iM0Br/6/OgHW5+l3j/UpZDdT64yR
	VtMRMKvVUhZDY/unBGRMi1Ym2doxWJmbxVGCC6eB2rjP5W3kBK4EjtoLrn/72Yfg0a03Yx5cZW+
	Dk4GPEMoU+P/5qP0z3CMkxTwVWE7wzRYU2xrjQULE4ZmCXxQMtxLO9iRFAu5zxRFhFFpjHicOhP
	9vHza5ixA49IGO85bkeglvdqBAavJz8XiJ+AysfwS6YQilrTAH6Jor/pI1EBf7KaZodEuXPjp5T
	Y/JHVxwGS+OeEyC8LpuZwZvWSwnaw8rcTojMdzUPz2tx6zC9ABUs6uH71LLhvenwnIhK97xNUmX
	Lp/n80Bgi7DrbIv5cH+eyb4rZ8rnYFZpgTvMcJRqkW48Arbv4gGucn8LC/U4gg==
X-Received: by 2002:a05:6a20:4311:b0:41b:5e47:874 with SMTP id adf61e73a8af0-42340c2a047mr2735959637.15.1797152060859;
        Sun, 13 Dec 2026 00:54:20 -0800 (PST)
Received: from G6L4RL2QG9 ([2409:8a00:1832:bc00:ad4b:597b:c231:2a99])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1bbc0064csm704374a12.28.2026.12.13.00.54.15
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 13 Dec 2026 00:54:20 -0800 (PST)
From: Muchun Song <songmuchun@bytedance.com>
To: Andrew Morton <akpm@linux-foundation.org>,
	Muchun Song <muchun.song@linux.dev>,
	Oscar Salvador <osalvador@suse.de>
Cc: linux-mm@kvack.org,
	linux-doc@vger.kernel.org,
	Jonathan Corbet <corbet@lwn.net>,
	David Hildenbrand <david@kernel.org>,
	Lance Yang <lance.yang@linux.dev>,
	Qi Zheng <qi.zheng@linux.dev>,
	linuxppc-dev@lists.ozlabs.org,
	linux-kernel@vger.kernel.org,
	Muchun Song <songmuchun@bytedance.com>
Subject: [PATCH v2 0/3] mm: Vmemmap optimization documentation updates
Date: Sun, 13 Dec 2026 16:53:58 +0800
Message-ID: <20261213085404.18807-1-songmuchun@bytedance.com>
X-Mailer: git-send-email 2.54.0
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
Content-Transfer-Encoding: 8bit
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series updates the vmemmap optimization documentation to match the
current design. HVO no longer refers only to HugeTLB vmemmap optimization:
the same optimization is now used for large compound pages in general,
including device DAX, so the existing HugeTLB-focused terminology and
description are too narrow.

The series first redefines HVO as Hugepage Vmemmap Optimization and
updates the generic documentation, Kconfig text, and comments. It then
drops the powerpc-specific vmemmap_dedup.rst document, since PowerPC now
uses the generic interface, and replaces vmemmap_dedup.rst with a generic
vmemmap optimization document. The new document covers the HVO design,
the section-based and folio-based interfaces, their locking and TLB-flush
rules, and the architecture and hardware requirements for enabling HVO.
The interfaces and helpers are also documented with kernel-doc comments
included through a reference section.

No functional change.

v2:
- Collect Reviewed-by from Qi Zheng for patch 1
- Drop the stale powerpc/vmemmap_dedup redirect entry from
  Documentation/.renames.txt (suggested by Sashiko)
- Rewrite the locking and deferred TLB flush rules for pteify,
  optimize, and restore separately (suggested by Sashiko)
- Drop the stale vm/vmemmap_dedup redirect entry from
  Documentation/.renames.txt
- Introduce the vmemmap concept in the introduction, reference
  memory-model.rst, and state that the optimization applies only to the
  sparse vmemmap
- Add kernel-doc comments and a reference section for the vmemmap
  optimization interfaces

v1: https://lore.kernel.org/20261213040601.93822-1-songmuchun@bytedance.com/

Muchun Song (3):
  mm/vmemmap-optimization: redefine HVO as Hugepage Vmemmap Optimization
  Documentation/arch/powerpc: drop the vmemmap_dedup.rst document
  Documentation/mm: generalize vmemmap optimization documentation

 Documentation/.renames.txt                    |   2 -
 .../admin-guide/kernel-parameters.txt         |   2 +-
 Documentation/admin-guide/mm/hugetlbpage.rst  |   4 +-
 .../admin-guide/mm/memory-hotplug.rst         |   2 +-
 Documentation/admin-guide/sysctl/vm.rst       |   3 +-
 Documentation/arch/powerpc/index.rst          |   1 -
 Documentation/arch/powerpc/vmemmap_dedup.rst  |  47 ---
 Documentation/mm/index.rst                    |   2 +-
 Documentation/mm/vmemmap-optimization.rst     | 268 ++++++++++++++++++
 Documentation/mm/vmemmap_dedup.rst            | 207 --------------
 MAINTAINERS                                   |   2 +-
 fs/Kconfig                                    |   9 +-
 include/linux/vmemmap-optimization.h          |  33 ++-
 mm/Kconfig                                    |   2 +-
 mm/hugetlb_vmemmap.c                          |   4 +-
 mm/hugetlb_vmemmap.h                          |   2 +-
 mm/vmemmap-optimization.c                     |  22 +-
 17 files changed, 336 insertions(+), 276 deletions(-)
 delete mode 100644 Documentation/arch/powerpc/vmemmap_dedup.rst
 create mode 100644 Documentation/mm/vmemmap-optimization.rst
 delete mode 100644 Documentation/mm/vmemmap_dedup.rst


base-commit: 1bfff9916632e78274678a161cd701e73af2957a
-- 
2.54.0


