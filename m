Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBB8C606A33F
	for <linuxppc-dev@archiver.kernel.org>; Sun, 13 Dec 2026 04:06:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=ktOM7r5j
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jn8rg0s28z2ySS;
	Sun, 13 Dec 2026 15:06:43 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::62c"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797134803;
	cv=none; b=kO9ZSLV1WFhb0IRFV1OcPi3m1Qy0h/zBjlg0DesTZTo4WBiuit8Fz/rhq6k5V7wEsdE+rMSLVNao4KlsSUbl+EfUaqvoqbmEMxgI73YEVC9QIxtsVYlRNZJB5JoUISaPVcxk6Av9JztPBJFmBH4UqWmdEtPjnwH95su8QKBe9Z8cuiGsfGQrqqg1R4yaRSQMY2zNjnK9y+/cT7BBghBnSn5iu/4//XEypnoq9KQJiT9mhI9JPA5cHMyZNoLVNFDHYimOY1DuvlwYloPnqlKVOBOWV++BvyeF2N6GDstnsHEsOdc4XxbMKP04C6G/csqRT9PV1BwYD8qeDZT9iPjWUA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797134803; c=relaxed/relaxed;
	bh=zjWvk8E4MRQ6maJBtOjs5R14jcGbFDgPCYWVt4xiBp8=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version; b=DHUsaIyjHN+5RSP544gUix1JPUS6gzbvatSsTotQc24/I1c5T9uxEOOOtepE80Q6zN658vG84+jttwNpgxCthYmMaHXLLrGJtNqMoVy/eYQ0fnHaXgoeFPQezHpjFoBV+6Qwn5KrisUaq9MDhaLmAYIaoYxFEL4NrCmf7qHg/0hUIUmZGbnGbjhiVH1Tp3ziomckefTcgoU9vtkqS2hXtgoDRQ1iSkn3QJI0twuHMMunkc4Jx6HXjXGMX2udLnC/cok0r2sgk+HWBp0/jlZ9tiZoObzomqeBgzja9ACgRtlBC9eCEVaFufXrLmesbMR0IuKqd+I1tw4ezKO60k6xow==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com; dkim=pass (2048-bit key; unprotected) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=ktOM7r5j; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::62c; helo=mail-pl1-x62c.google.com; envelope-from=songmuchun@bytedance.com; receiver=lists.ozlabs.org) smtp.mailfrom=bytedance.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=ktOM7r5j;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=bytedance.com (client-ip=2607:f8b0:4864:20::62c; helo=mail-pl1-x62c.google.com; envelope-from=songmuchun@bytedance.com; receiver=lists.ozlabs.org)
Received: from mail-pl1-x62c.google.com (mail-pl1-x62c.google.com [IPv6:2607:f8b0:4864:20::62c])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jn8rc61F3z2y06
	for <linuxppc-dev@lists.ozlabs.org>; Sun, 13 Dec 2026 15:06:39 +1100 (AEDT)
Received: by mail-pl1-x62c.google.com with SMTP id d9443c01a7336-2f01f296937so19063975ad.3
        for <linuxppc-dev@lists.ozlabs.org>; Sat, 12 Dec 2026 20:06:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1797134797; x=1797739597; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=zjWvk8E4MRQ6maJBtOjs5R14jcGbFDgPCYWVt4xiBp8=;
        b=ktOM7r5jvGdVqSTAjgNnGPOl5HLra40twXJ7jFdmCABNn5VlFjlUIhM/1VKx5FQ7J5
         Uh8Hm3VSSauUYNQG2XmK8uuD/x6uPn6wHgfmmd9Z/XOR8GOYt2++QoxX9wRMPl06EGEM
         uKwUFq0MlNSbbBjG890cmQ5p6dj/8dAZpTL9me7vCQvLPROd6TiJoUxAIWXPwh+6MTnd
         LA+SKeI8tz0J6b3RCrCEDzV/Df/zjj/EW8bN/Kj/gV10vmvRasnY5sWPlNdEmQ7Twp3w
         7cNGdomECLNxTVeKuhzozYzKPgb3EORDdaYlRmonPR4MN8IE87byPDsyvAs1ZnJcLhCe
         nWOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797134797; x=1797739597;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zjWvk8E4MRQ6maJBtOjs5R14jcGbFDgPCYWVt4xiBp8=;
        b=Y+msIMqa2vnUzJyhxinMSMWBJLP4wE1X4Qvdy7f6Q0kT4rARuq02zs3GjwVtDMsVzk
         M7FBJ6QP9kMuDri0qlOcnCQ6j/gFNpNL62JWxUVcs+OS4sZKZRrOV6CP1tWMYBpUvU/W
         zKaPcc0SaxlK0Qc3ZLQjGeonFpgAcFEf3WGjmlr05P9Wzy5Q0ifta4K1TR0lEmiO7hWW
         cmh3RTCp8r/N9IdaIKHKX3nykFe1N4qI6i7+oRrbvzVCgZH0xPizY+Ubpc2gD6QEpqlo
         n/1hUtTMOiNji3kuQu4J7HwapX8gXBCWxqAPwVQInMBml/cRkDoRoL9VCtPwpAqFbHg+
         zdDw==
X-Forwarded-Encrypted: i=1; AL+hErFGCTz7jtQqbOFHHREUUI7BYPZ6k3iLg6x741Eq8gifcdpG+OWwkUMNkSPpwCF+haCkhS0Lc00XrrMFVe0=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uFCWHO45nxBx69ItFVY2fLczX18nuthyr+/YNYDNMSwRztzXfC8
	ETrZbAUjxEMex+OgCOrIUdhK32HAtF6wUs0QuWGnewF5nPfdbbkrbEYKITWGQ/s0d/k=
X-Gm-Gg: AZFdTZdLV/fYxgWGVbCo0gx2z8UIpKfpgcBE/MPVHgC+iox1k751itkLc12bTiTWwuX
	/fc7o3DHBDHlRpjsd+2sC0gbRUQCtUFfc1N1U3WFfJ8EBIqyKg1LTA+raEU8/x3pqe92/9a7pKP
	8HdMksh2+OJhZH3wfzP78QM4MPWak6MqFRlyN0JqFQwsyN4RJkBceV4UNwMzOgyksw0SQkkqlIY
	TZ6CLptIcpPC+I7CB8qmzU8ghpNEV0KTj0zcGZ1RuTjLWqJBpBAYgpApR92DvPOnWuYQMrG6FFK
	ARrTxZwfQ3SO48Mhl7l/2bvBGNiNvJB7NQn/I9tpgil+90Oj3VlBy6Ui0IaGAS6VvDry/+4MmHD
	G3W2R+6iAsIWgoVaJ8Q1BO889EYL/zBnUhHopthyVoOAUhtMzL+W8IThU45GTFrFLMNqcMuZ6Az
	5LXf8EdbzSK0uHEN795nVHFJtIiIUiBNIUl/aI6JBkRLuV9e9v6l9TC2IpNKIjOJXi18fd6ICrp
	2lirnAM0oqIgnV9JR7Z2wU9OeY6lo7wl0zMatKWWj6RNSWTzU1mV1lAIh8R4jx8jlEoAijJOzrS
	dLpLClDUE0l+S1qgHsvTCr4zoCB7R4eQHHalVmv8sFjgUykl2eMW0zIE4dDh
X-Received: by 2002:a17:903:1a8e:b0:2f0:6b8c:deac with SMTP id d9443c01a7336-2f49f38af5cmr26367145ad.4.1797134796850;
        Sat, 12 Dec 2026 20:06:36 -0800 (PST)
Received: from G6L4RL2QG9 ([2409:8a00:1832:bc00:ad4b:597b:c231:2a99])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b3b71e28sm11525615ad.53.2026.12.12.20.06.32
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 12 Dec 2026 20:06:36 -0800 (PST)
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
Subject: [PATCH 0/3] mm: Vmemmap optimization documentation updates
Date: Sun, 13 Dec 2026 12:05:55 +0800
Message-ID: <20261213040601.93822-1-songmuchun@bytedance.com>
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
uses the generic interface, and replaces
Documentation/mm/vmemmap_dedup.rst with a generic vmemmap optimization
document. The new document covers the HVO design, the section-based and
folio-based interfaces, and the architecture and hardware requirements
for enabling HVO.

No functional change.

Muchun Song (3):
  mm/vmemmap-optimization: redefine HVO as Hugepage Vmemmap Optimization
  Documentation/arch/powerpc: drop the vmemmap_dedup.rst document
  Documentation/mm: generalize vmemmap optimization documentation

 .../admin-guide/kernel-parameters.txt         |   2 +-
 Documentation/admin-guide/mm/hugetlbpage.rst  |   4 +-
 .../admin-guide/mm/memory-hotplug.rst         |   2 +-
 Documentation/admin-guide/sysctl/vm.rst       |   3 +-
 Documentation/arch/powerpc/index.rst          |   1 -
 Documentation/arch/powerpc/vmemmap_dedup.rst  |  47 ----
 Documentation/mm/index.rst                    |   2 +-
 Documentation/mm/vmemmap-optimization.rst     | 249 ++++++++++++++++++
 Documentation/mm/vmemmap_dedup.rst            | 207 ---------------
 MAINTAINERS                                   |   2 +-
 fs/Kconfig                                    |   9 +-
 mm/Kconfig                                    |   2 +-
 mm/hugetlb_vmemmap.c                          |   4 +-
 mm/hugetlb_vmemmap.h                          |   2 +-
 mm/vmemmap-optimization.c                     |   2 +-
 15 files changed, 267 insertions(+), 271 deletions(-)
 delete mode 100644 Documentation/arch/powerpc/vmemmap_dedup.rst
 create mode 100644 Documentation/mm/vmemmap-optimization.rst
 delete mode 100644 Documentation/mm/vmemmap_dedup.rst


base-commit: 1bfff9916632e78274678a161cd701e73af2957a
-- 
2.54.0


