Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99AD0606A31A
	for <linuxppc-dev@archiver.kernel.org>; Tue,  1 Dec 2026 11:57:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=T/gVGgzC
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jdzsq2Xl5z3cTt;
	Tue, 01 Dec 2026 22:57:51 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::632"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796126271;
	cv=none; b=JNgAIhEh+EJNFyP4pQrsZ9P4tKDdE23AxsifN7XIxAdMGmFlW9ynFaMDfKNDNV6v2uoS4ywnYZnh2A2EVyJM2nlpzsk5gyuxbHp/Dj3jLKZ1goVjL8m1pIDHacetoneVQqrZM0gpBYxXtWDZWqhCFqBjFHxj/VGWusIXT4mvpxebRA43Yt8SclZz59EAkY+CX+b7lxVm0uiCSRqoMt15tyRadO2lirsw1orcTGMiRndZtKGdA0MygRcPtUQ2VC8KSzLx80EPikivp0DUlRh14QXDoSHR+nAfI9Fwv6JYjDGcsPrESIk5WD5wW0S4+2O+H8fEmo8104wvqZ2+9MLsGw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796126271; c=relaxed/relaxed;
	bh=9wsSWz8vXawQXfhwODOZGPxK+9N18SdZVLc5mskjPpU=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version; b=Lpty25byl63MiIdybqBnX3G3mWi3XxpTWzU85pf0642ykDi28kOwbZ0qsvOttlvwzO0ZmqoyRKYP4+VXoAaIyRnoJiSCg2pMJIGl/Ud3kLo5ZsPXX45QkfI0wipwbXDZp7e8xr2uxBByOgvujn1LVF5iaESQxaL2RyaOw+bOveWtSfOh0UcnXTNrRYjMxT4v7tSQwaDg3KY5CzdM/Rb6Wp4u0qsUOd45RW4/4wgSJNYRV65Cdtzf/srYSVN8vgX2rxsqM0YzFUkUpPnMotBRmPXHtL7KpKkljftIWJBj6YToJnnJx6fvrJI5tNuE3qWle+OJAf26r2zaQPhEoiHrKQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com; dkim=pass (2048-bit key; unprotected) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=T/gVGgzC; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::632; helo=mail-pl1-x632.google.com; envelope-from=songmuchun@bytedance.com; receiver=lists.ozlabs.org) smtp.mailfrom=bytedance.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=T/gVGgzC;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=bytedance.com (client-ip=2607:f8b0:4864:20::632; helo=mail-pl1-x632.google.com; envelope-from=songmuchun@bytedance.com; receiver=lists.ozlabs.org)
Received: from mail-pl1-x632.google.com (mail-pl1-x632.google.com [IPv6:2607:f8b0:4864:20::632])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jdzsn4Kx4z3cHS
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 01 Dec 2026 22:57:49 +1100 (AEDT)
Received: by mail-pl1-x632.google.com with SMTP id d9443c01a7336-2e9ae391a05so79060075ad.1
        for <linuxppc-dev@lists.ozlabs.org>; Tue, 01 Dec 2026 03:57:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796126267; x=1796731067; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=9wsSWz8vXawQXfhwODOZGPxK+9N18SdZVLc5mskjPpU=;
        b=T/gVGgzCIntbii5IuWBkUeyUbE9MDkGikAZHDmQdRW6Hc/FDJKkDSVBDSQjkD3nijU
         Q6jpFhUi00PFo4FO3+L218sbkmDsSVCdD2Gamt525ajKcdqTdcNfAHM5049pVoG9pOt/
         2r3tTbWY9LBileClVpkTRYW8gbVRQYnlVUA0tVwx0ah1iakmSetyETDbC1equNnCIvK4
         vcGyJP/zqL7yB8XWWOPckW9b33Gio/QdedRvz0YXWfkU9gwgiAsodekKbA7E4KSC9Evc
         KLPfxIynu3zS0DMnivBxUDiMPmM3iuzbLIkjyD3XJeZiJCJzxi44yC5gBP22bYTDsWR2
         BSWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796126267; x=1796731067;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9wsSWz8vXawQXfhwODOZGPxK+9N18SdZVLc5mskjPpU=;
        b=jOUwOzYEWXhMcOftWD2VzlPdNyATKgMH8VnCmz34PLUu2LQ42nx3pamhmKSiIxrzXl
         P2RKTDPPf4dE073lPMSHs97eZTnD9KP+KCasdrtpjsqS5TK9BguIkHsvjnJNJ3EAATkP
         RrEHeagJqVYaKqVbwTq79CK00BGgsB081YbH4QBctDGwwZvUglhKyM0uSkq5TOaQsX2j
         fBxClpiwnacSmeXfBRemJnjaBW8YFirw3ESyEE81INCDpoMFB8taDNqkas47/l52boFt
         2ePNH2FgsraNDeXWHdNso0HVj9UbfwYZMAKGnmnMSb/P3orZBrt1CwZcQYexvYdwJKOX
         a2vg==
X-Forwarded-Encrypted: i=1; AL+hErGAiVCflYcsm4TAauEmxrm130Lnz2lzmknIusN0W3E6eRPNEuuUEm6qIARLvAfUF0gm7RmYsOqDnDLgi+Q=@lists.ozlabs.org
X-Gm-Message-State: APuU4Z8Q2QoOFH5s4aMkcES/topWpjUzyeRvBwGlIgUH3jnmux0tJkAQ
	SzvCWl0DUfoZ5crvOpUm2i6Z8XFNuw1JhbB8qXhcbvAKnvi2Enk8vH4vqh1LNmav+qc=
X-Gm-Gg: AZFdTZf9TAhfJV3WxqucBI7fwHtyxxflVmQFoEV1K7Jdi1tC5gGR9TZ7CGz4ijc81iY
	9wVLcvUTA9nCKzEMwmcxhPMqX5sQQdnH7WY3xK8X2TFFmyQgZrTCQrg5LtjT6+X+40pHl+CXr6i
	59NU18noQhBIVLrc6kTaACIkXooVTFjVI4y1YMpnqBxcdrZfCeGG9HsX+HTLs+eZoaDEGz0P2GH
	xKUT+vXcaxA6sFXqIcpdfAVllhaa5E6MqE49QE2dl8rR25Rw94CXjNYJMkKWXDTphNi7eZrUyUf
	eJ+B8S6bs8XbvdhuqN0KkteEy8TZ89NY8ZhOxChr+X7OVofgCjiVA9/xLFYrooUe01+tUoYoPEs
	O49WEewevcGMiXAVi8aCIzZkRyGeNK8UQpYyA0fqf8gCCsSpXUd39WZqRWOdmJ4nKl3O7ps1FKk
	RN8VrSGP92KS0ELd6dCqsqQU3TIhKOMsQl0afQkANmNghDnDHZUZJki95x6BQQWOnXyjHdpTr/1
	is9HPHVZICxpL6nNXdgtTag6MoR7hCZLnDTP8xqGEWcDrnwlOeN7o5moUvHqXbVDUG2Elc7Sxky
	HRs6kwRStfSxlQ/dII39LZM5C/AeGECqDSWdBg14eiPr64dZ8as=
X-Received: by 2002:a17:902:c406:b0:2f0:5a4a:2d9d with SMTP id d9443c01a7336-2f05a4a3812mr270337875ad.19.1796126267121;
        Tue, 01 Dec 2026 03:57:47 -0800 (PST)
Received: from n232-176-004.byted.org ([36.110.163.103])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f08d73dfe0sm145746915ad.69.2026.12.01.03.57.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 03:57:46 -0800 (PST)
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
	Muchun Song <songmuchun@bytedance.com>
Subject: [PATCH 0/7] mm: Generalize HVO vmemmap population
Date: Tue,  1 Dec 2026 19:56:44 +0800
Message-ID: <20261201115651.3400202-1-songmuchun@bytedance.com>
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
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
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

This series removes these restrictions. Patches 1 and 2 address the first
issue, patch 3 the second, and patch 4 the third.

Patch 5 is a standalone fix posted earlier but not yet merged:

  https://lore.kernel.org/all/20261030115326.1005755-1-songmuchun@bytedance.com/

Since the final conversion removes the affected PowerPC code, carrying the
fix here preserves it as a distinct commit that can be backported to
kernels using the old implementation.

Patches 6 and 7 then remove the PowerPC-specific PMD overrides and HVO
page-table walk, and switch radix to the generic path.

Muchun Song (7):
  mm/sparse-vmemmap: use page-table constructors for runtime tables
  mm/sparse-vmemmap: align page-table helpers with core MM
  mm/sparse-vmemmap: introduce vmemmap_optimizable_pte_populate
  mm/sparse-vmemmap: support PMD mappings spanning sections
  powerpc/mm: fix uninitialized ZONE_DEVICE struct pages with PMDs
  powerpc/mm: remove radix-specific vmemmap PMD overrides
  powerpc/mm: reuse generic HVO vmemmap population

 arch/powerpc/mm/book3s64/radix_pgtable.c | 167 ++---------------
 mm/sparse-vmemmap.c                      | 219 ++++++++++++++---------
 2 files changed, 148 insertions(+), 238 deletions(-)


base-commit: 872ceec1e3caf227655a58f7407a9c8493dcf56f
-- 
2.54.0


