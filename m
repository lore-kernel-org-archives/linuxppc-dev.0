Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8C30606A330
	for <linuxppc-dev@archiver.kernel.org>; Sat,  5 Dec 2026 03:26:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=XPKr6QNN
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jhDLQ70ddz2xwP;
	Sat, 05 Dec 2026 14:26:54 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::102d"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796441214;
	cv=none; b=exenMvC6+W8ZsHZaLJv3sLENj+ULYQlX4bD572OarrZu7pKryP0Gu++LY5vqaIFg8qYyWIVQXiUSuFdZ0mIQv1krANqHfk0B4absSkZ2s+cm0EW9BE0EDhutuHMQawmuBpBV0IGJmgeoV/f8U6XJuPI1WnsO1Neof+brpHQ2ZXOnwdzU9Y89BvNOEAbJ4GTB+mTnw7/uF9u1wKdMszWJKWTjLCD3dWK3zqJhibA4U1mAaSSkW9e+Wd+uiPv6R4UjovBP2GQjMp2CKwTxmSDtSoiXdwEbu/Ff2UoIrIOnJavPyAObri2uEDlj42jWJrHeV9e0ZZ5rgMcNPWkNTXdqXA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796441214; c=relaxed/relaxed;
	bh=QrtnfWaxQBcbM88dCwiPbWSGzluTIZgonWeFE3dWkcY=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version; b=DUavcPh8Acg69R+FtjJJWecqkfXNzgMIeVxtCXWzjaYj2XB9PDo4Nqnlb2I0v+qkwwXT0WlqRALyeYcQtTmn6fTN+6cjm4uuE/QFxenrUzR+OOKRFZsGyipxu4rLALYRNllBYlYE76xBWcLYr+/wPz1V96aMcnT3Oqgsmgtz5gmvAPCsdbi+ObnLw/N2GTJMn/D3el56L9jEV5aQTMMr6tNHbDWZTliZHzBNBnFhn2kMiHQw+Q5cUuVkm5rmTXouryTpajlqc+0tFJuRT30wM5tMuDWc8t3wqXK9AwI1PVQ4aoXSQQ4kaW7VnzsThy6pFUH/Eg5CfmrXMAKam0q+JQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com; dkim=pass (2048-bit key; unprotected) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=XPKr6QNN; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::102d; helo=mail-pj1-x102d.google.com; envelope-from=songmuchun@bytedance.com; receiver=lists.ozlabs.org) smtp.mailfrom=bytedance.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=XPKr6QNN;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=bytedance.com (client-ip=2607:f8b0:4864:20::102d; helo=mail-pj1-x102d.google.com; envelope-from=songmuchun@bytedance.com; receiver=lists.ozlabs.org)
Received: from mail-pj1-x102d.google.com (mail-pj1-x102d.google.com [IPv6:2607:f8b0:4864:20::102d])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jhDLN25LCz2xmV
	for <linuxppc-dev@lists.ozlabs.org>; Sat, 05 Dec 2026 14:26:50 +1100 (AEDT)
Received: by mail-pj1-x102d.google.com with SMTP id 98e67ed59e1d1-3ae1da332bcso847551a91.2
        for <linuxppc-dev@lists.ozlabs.org>; Fri, 04 Dec 2026 19:26:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796441208; x=1797046008; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=QrtnfWaxQBcbM88dCwiPbWSGzluTIZgonWeFE3dWkcY=;
        b=XPKr6QNNBmyHQYpqYQG4OROqLksenD5QFyBS26oPHM1aCvBKHCXyTx7dxwpfg7/1Ch
         DCOf5tX7RAa0eoAxH7ITx5Zr/iPwx8wkokEkYGTbBGSTNi8mcouzZKBc+FqPlA/OwJtf
         Uf8gg8eMK0Nje4Xe2vRnv4p9PYH8fWqnQ7yjb1jtK7sg6s0pRYJccduaeZ5kRQZbUYoR
         FyvV7cziC1NWef3rRB8d5lMrkn2tNP87Pt8znC3K69ZvyDTwWM/HEYtpntQRa0zLL49t
         Y/X9XB0LJlZ9EZ0tXbXFN1ZJfaSUplqGW9YkUGmk7V/lcienl1NfAyPorVfBbq5J/A+Y
         BlSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796441208; x=1797046008;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QrtnfWaxQBcbM88dCwiPbWSGzluTIZgonWeFE3dWkcY=;
        b=k2jLhqlK61y/qTS2FwSDZAn7IBtTaEw+yU50HggXMD/89TeDvKR0OZKUkz0CT6Dxt4
         9ptf0dMDFHhxdPuRo+1Dhwj2rOcWZzLyI1UAu4sDjaQpK8/ccgJPrMnS6aSusQ750iyI
         pAP7lMYqtMEcUq5Pow7/HXGrZOQgZMAMhrtvVtlNvZOjwIr2xh1LKD0bJSwGB55nglI1
         vOcMIG+nyCo9nKyAiqw5CwNfA3+4HVV8KJHdJkfRmTu8WytQL/wFDarYLmtqObpdSE6n
         PZhzogQs7oWeMJ0f/ISk6ODJW+alJi+/fA3OOL7uo+xNhoUUjldLasb8pfPttqYuPcue
         93yA==
X-Forwarded-Encrypted: i=1; AL+hErHP72gcZqwu/oXOZo8jvzDWK66lr7Y2YY1sxxdujOce5Hh5NtLZVlj7kH7G+Zdtzb2iO+Mdog3jkcbyg2w=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uHOWS2wLo/gJ5z1BXOXJTc5oOMvRA1vsZCfMsD0z/ttpT7a+1SE
	jsz+qd+JfTzcGKlz2Wm4h8RMI8qADxsXI+2lPF8DbZPjcfuMNDbTTtKRa5hhu13C11M=
X-Gm-Gg: AZFdTZfLkPqZbQs48y0ev4eMj9HK02RId+EofUpVz6rVsCx9BBjEeq1+gdRMdKJDowL
	YtEf4allpmSrKTfBiSsaFLGQrTlKGXhzJZiTVSH6CKxSbeo5lcvUJKYo9ozGgyGaqq4SEXHhMYC
	RlTJk87Tvm/LXFOdFFgPG/PmRYOHPEuy4xDyDe1T5LwsRRn7mvbOQZQXEBTp4lg56kQ0FUIU0Kh
	X7zql+e3icPTyL5JdBFubecdIXYCJhn1AFMGblGSKyiky00cZZHXEBqRvEZsnk/cNmdeREKr8y7
	vW4sLgrurmUnFaiarFitFY0OO3/cTTzaQj6dBMYSGE8RbOMchmgo6VfKj+1dKQngvpmQkUSLoiU
	7BuqaWKzLDJuleH3UDccL5y36SzG3ELwFS4mprBkMENImhyMlfFEU5H+4Y6Ujl/kIKMhukI2RzY
	spIlDotuLyWhvoDebahllxijr/sIXOYzRhZYFE7Yqb+iqwkK+eeOxDvtU11zvvGOfme/Vx4UGst
	0mSNGyVYos/Y9hXI/eRUatc4pqdSBQy/uape7sDkOzpauqp/tZDyZKWi2G1x6qpL0s34tcB7f+r
	zryu3XWHEyIE5igOXdCv2GlSnDQtbyxAYqcE1hem6P4bX5EX0O/QpyOchh2aZmnN1NMUWqJQ2YV
	p
X-Received: by 2002:a17:90b:3807:b0:3b3:cab4:5060 with SMTP id 98e67ed59e1d1-3b5e0657961mr3697382a91.17.1796441208292;
        Fri, 04 Dec 2026 19:26:48 -0800 (PST)
Received: from G6L4RL2QG9 ([2409:8a00:1832:6900:bdaf:c63b:725e:ac60])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d10d06sm12774893a91.3.2026.12.04.19.26.42
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 04 Dec 2026 19:26:47 -0800 (PST)
From: Muchun Song <songmuchun@bytedance.com>
To: Andrew Morton <akpm@linux-foundation.org>,
	Mike Rapoport <rppt@kernel.org>,
	Madhavan Srinivasan <maddy@linux.ibm.com>
Cc: Muchun Song <muchun.song@linux.dev>,
	David Hildenbrand <david@kernel.org>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Ritesh Harjani <ritesh.list@gmail.com>,
	"Aneesh Kumar K . V" <aneesh.kumar@linux.ibm.com>,
	Pavithra Prakash <pavrampu@linux.ibm.com>,
	Lance Yang <lance.yang@linux.dev>,
	Qi Zheng <qi.zheng@linux.dev>,
	linux-mm@kvack.org,
	linuxppc-dev@lists.ozlabs.org,
	Muchun Song <songmuchun@bytedance.com>,
	Chris Down <chris@chrisdown.name>
Subject: [PATCH v2 0/7] mm: Generalize HVO vmemmap population
Date: Sat,  5 Dec 2026 11:26:20 +0800
Message-ID: <20261205032627.4745-1-songmuchun@bytedance.com>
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

PowerPC radix currently uses a private HVO vmemmap population path because
the generic path lacks several properties it requires. This duplicates the
generic sparse-vmemmap page-table walk even though the HVO layout itself
does not require architecture-specific handling.

First, PowerPC uses the regular page-table allocators for runtime vmemmap
tables, while the generic path uses vmemmap_alloc_block() for intermediate
tables, bypassing the normal page-table constructor and destructor
lifecycle.

Second, with 64 KiB base pages, multiple sparsemem sections can share one
vmemmap PTE. The generic HVO path rejects an existing PTE even when it maps
the expected shared tail page.

Third, a PMD-sized vmemmap mapping can also span multiple sections. An
HVO-capable section can therefore encounter an ordinary mapping created
for a neighboring section. The generic path rejects it instead of reusing
it and disabling HVO for the current section.

Fourth, the HVO path maps the vmemmap with PTEs, and PowerPC needs a
ptesync once they are set. Its radix__vmemmap_pte_populate() issued one
for every PTE, while the generic vmemmap_pte_populate() did not. The
generic path now calls flush_cache_vmap() after population, which is a
ptesync on PowerPC, so the per-PTE ptesync can be removed.

This series removes these restrictions. Patches 1 and 2 address the first
issue, patch 3 the second, patch 4 the third, and patch 5 the fourth.

Patch 6 is a standalone fix posted earlier but not yet merged:

  https://lore.kernel.org/all/20261030115326.1005755-1-songmuchun@bytedance.com/

Since the final conversion removes the affected PowerPC code, carrying the
fix here preserves it as a distinct commit that can be backported to
kernels using the old implementation.

Patch 7 then removes the PowerPC HVO page-table walk and switches radix
to the generic path.

v2:
- Swap patches 5 and 6
- Patch 1: use memblock_alloc_try_nid() instead of an explicit memset()
  (suggested by Lance Yang)
- Patch 3: warn once when an existing PTE maps a page other than the
  expected shared tail page (suggested by Chris Down)
- Patch 5: note the removal of the per-PTE ptesync in the commit message
  (suggested by Lance Yang)
- Collect Reviewed-by from Chris Down for the series
- Collect Reviewed-by from Lance Yang and Tested-by from Chris Down

v1: https://lore.kernel.org/20261201115651.3400202-1-songmuchun@bytedance.com/

Muchun Song (7):
  mm/sparse-vmemmap: use page-table constructors for runtime tables
  mm/sparse-vmemmap: align page-table helpers with core MM
  mm/sparse-vmemmap: introduce vmemmap_optimizable_pte_populate
  mm/sparse-vmemmap: support PMD mappings spanning sections
  powerpc/mm: remove radix-specific vmemmap PMD overrides
  powerpc/mm: fix uninitialized ZONE_DEVICE struct pages with PMDs
  powerpc/mm: reuse generic HVO vmemmap population

 arch/powerpc/mm/book3s64/radix_pgtable.c | 167 ++---------------
 mm/sparse-vmemmap.c                      | 218 ++++++++++++++---------
 2 files changed, 147 insertions(+), 238 deletions(-)


base-commit: d0d65ff2e433e741c23715e8359c4a248d432179
-- 
2.54.0


