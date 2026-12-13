Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE021606A31D
	for <linuxppc-dev@archiver.kernel.org>; Sun, 13 Dec 2026 02:23:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IDY/ePrD
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jn6YW32xgz2ySS;
	Sun, 13 Dec 2026 13:23:27 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::132c"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797128607;
	cv=none; b=PiD/u7dGwCxCAY9D/9GAF0biGbJROk3NTQwmyBuc+YpN2W9WZ7w2Vp0Z26WCye44I7Ia4GKGGQndI4d4P21TbGZhLRS5WHTfEWaguriYvJP1FaQO3JLin4kemQuGtXrZtPYwTcrjDvrXGpwUf8K2C4yqP/IQsyAn4eenjxZNrmXFBhFsZ9QdHotV7iedA7FnydVjO9TsbyZETXe36IqouXntOdoVLYDkiTl6ZK5n4KkxeEXOOFq0h2PSjZfVsHMbpitLRWVD36VVvmt8VVPowsRc4kuZIWpEIue7k649TVuVw5+97WYH6TgtllAqkAeMkperj+/UdyznQMSdq8sweQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797128607; c=relaxed/relaxed;
	bh=Jo91u3AWkFoAMjt1AQH5kIQbkE/vfZPoBwxCACZX6d8=;
	h=From:To:Cc:Subject:In-Reply-To:Date:Message-ID:References; b=T2YAYts0d6ek0oQvwPIfKUawspFL9bjZlQkToRLo62qizNySnKzUwPJG92K+cWqclzINMQnBT6sI6iUW6GD7UJpPVkcVEmPtHuRsfHwWulMj5iUPjgNfDiHMgQlC/PWwaZf2JS3fDssJqilbsMlzWT14+yfhmTIBxoAlYZ0lm7H+6DE5lwMCiUhkBmNE/KTxXljSb8ItbJ/egAUxXNqbppVe4GVxNYGTQzVycnRMqcDBTRWpjVNV9Fijli5PcGuEA/DYWv7u3XICGcDMTZQTYExTIFlhqrdOS4cWre488l4R0wM8CWaTaFlRzvTdFleYN8p9Nl4CxoqyaeW5vBwohA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IDY/ePrD; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::132c; helo=mail-dy1-x132c.google.com; envelope-from=ritesh.list@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IDY/ePrD;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::132c; helo=mail-dy1-x132c.google.com; envelope-from=ritesh.list@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-dy1-x132c.google.com (mail-dy1-x132c.google.com [IPv6:2607:f8b0:4864:20::132c])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jn6YV5s16z2yMn
	for <linuxppc-dev@lists.ozlabs.org>; Sun, 13 Dec 2026 13:23:26 +1100 (AEDT)
Received: by mail-dy1-x132c.google.com with SMTP id 5a478bee46e88-386d1859e1cso1736458eec.0
        for <linuxppc-dev@lists.ozlabs.org>; Sat, 12 Dec 2026 18:23:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797128604; x=1797733404; darn=lists.ozlabs.org;
        h=references:message-id:date:in-reply-to:subject:cc:to:from:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=Jo91u3AWkFoAMjt1AQH5kIQbkE/vfZPoBwxCACZX6d8=;
        b=IDY/ePrDf1BSqklsM0PEdDENV4FiMuqnaa45algm9Chw42syyDoUh8eOHAdxcpXZ9l
         STkffZf/XmNhSoZMLYuezXwNQcwz5NDXql6IKQ2UfCx/0hCtW9LSkzij6nTwoXgS5uHG
         LRaA0/dymVzKfRSTmo+TwwaQBGvGqq1c3iPP5hbpXeQ+sNgyqE2QJZ5xTsr3VNsY5UP1
         CONfnJrzxbj3MvQRzll3wZDqVh9U+2eKAD+K2vJunuumfHkZpW7DvLHHvrkvOToov1O6
         eOT1Nd9QPraEkdbbtp4XBRx8XsT58ocl8fBVBLv5Sl2hZ4taMRqmWJC5ZdAYzT9zqFra
         4HFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797128604; x=1797733404;
        h=references:message-id:date:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Jo91u3AWkFoAMjt1AQH5kIQbkE/vfZPoBwxCACZX6d8=;
        b=XV7iImb3fb41B63cm6GNlAlNfS6GLJfke5LODaVC8AnwuJOGtuKiIMcqEm+HSQ7Oyx
         Ftr+X5XY2EMYjJ2s8N2NSqlbimiSkqkRb+Oq7+PY7LSos/iU2DiBv5PZ7QlG/G6lqGr1
         CSa0MovSyYNOOshFSrgIX3aO70KMjQlxsCTjrv6pXiWGG+vgIX38AEVpFo80WiXM0c1V
         0/NtEktB8ew637cGlWSP8LwE3uKLbV88MBowNHWxXxC1ALJOoKpZkEaHyrBtS125udBe
         r83LILHEiCNiZnFHe9FvFyYlu0sCVbmHxP8Jtg+de7h06VdN/s3Q+V8rngGohkBKSDpU
         TQnQ==
X-Forwarded-Encrypted: i=1; AL+hErEfbQeFCgHOQDfBFQcK637S2LSztdt7Qh1UIriD30QSFKPneWf8zMdrBMtxzganfHP2YMv4e33FKwXV2dI=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uGDwwunKrerCCZwH1Hxz2LAt0VcVSEuqSWqRH7CROTJXxLjbi4N
	vlFwvo2pLgietoyivB8ypa8XhTYu3L2hHi1XcGdG2fIuME2eaD81mSFF
X-Gm-Gg: AZFdTZexf9TTqz65aoHsi/yDIFQVMZ/xDOT6fNeqveplz2y10VTTap/o+jMtxJd/+hS
	qOsLrDT/IF0VLvwKUv8nmeGRRvJRi9+IildxdUdCaGaBgRlbjBX7HgF2+Kqpw+VbPWL+zAAguQw
	H4RcHJySvkSxn1tpC90goVPe7iN4TsI6F9gm9EPOQxcJr2NKjPgTobcv1EdVgkpusP59isBUSfG
	15JT6P+j0Z2Okt0zU1qmbG3QNNinN8iqBHnCbufzcYXw1N5sDUd58cIcJEhfpyU5wm3gTE794fH
	sG5RVYBE/pVDIw7zQDhNiPmO3WfNp8VCNOnYMIg6K2NcL/qF9j7bpIEgLd/PWpP0kdYOQxywfBO
	v7lmbUw4DbjcIoRGJJarcE0Ibvb29eORTaDltac5HsYlSHFwBVYZX8Q3dEXtrbA0BwVYtGYUFxT
	PWSqxtcRrQz57dn0wy/BthbywRMChn/g6mmBakdv1AbZhgwS2hlSyPZjZmGgYpiesfqWjaTVRFN
	2iKGeGdmQkaLhBqrFrBVW6SqJxXz5xRhitblCNyVXVERgxjvOnCwMZTABlR/mSpQsJcni7uzcTQ
	efpFDevUaQj+k2nFMRIsGNLJT0a6f5ZNiHkr5dmNC+E1cS5Low==
X-Received: by 2002:a05:7300:190c:b0:385:5ea7:73f with SMTP id 5a478bee46e88-389f4c1c5b2mr4425972eec.7.1797128604582;
        Sat, 12 Dec 2026 18:23:24 -0800 (PST)
Received: from pve-server ([49.205.216.49])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f758f7aesm21943237eec.6.2026.12.12.18.23.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 18:23:23 -0800 (PST)
From: Ritesh Harjani (IBM) <ritesh.list@gmail.com>
To: Muchun Song <songmuchun@bytedance.com>, Andrew Morton <akpm@linux-foundation.org>, Mike Rapoport <rppt@kernel.org>, Madhavan Srinivasan <maddy@linux.ibm.com>
Cc: Muchun Song <muchun.song@linux.dev>, David Hildenbrand <david@kernel.org>, Michael Ellerman <mpe@ellerman.id.au>, "Aneesh Kumar K . V" <aneesh.kumar@linux.ibm.com>, Pavithra Prakash <pavrampu@linux.ibm.com>, Lance Yang <lance.yang@linux.dev>, Qi Zheng <qi.zheng@linux.dev>, linux-mm@kvack.org, linuxppc-dev@lists.ozlabs.org, Muchun Song <songmuchun@bytedance.com>, Chris Down <chris@chrisdown.name>
Subject: Re: [PATCH v2 5/7] powerpc/mm: remove radix-specific vmemmap PMD overrides
In-Reply-To: <20261205032627.4745-6-songmuchun@bytedance.com>
Date: Sun, 13 Dec 2026 07:52:25 +0530
Message-ID: <y09tudge.ritesh.list@gmail.com>
References: <20261205032627.4745-1-songmuchun@bytedance.com> <20261205032627.4745-6-songmuchun@bytedance.com>
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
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

Muchun Song <songmuchun@bytedance.com> writes:

> PowerPC radix vmemmap population has private implementations of
> vmemmap_set_pmd() and vmemmap_check_pmd() that duplicate the generic
> helpers in mm/sparse-vmemmap.c.
>
> Remove the radix-specific overrides so the common helpers are used
> instead, along with the per-PTE ptesync in
> radix__vmemmap_pte_populate(). Since commit 4edd70ee6a7d
> ("mm/sparse-vmemmap: flush_cache_vmap() after hotplugging vmemmap"),
> the generic sparse vmemmap code calls flush_cache_vmap() after vmemmap
> population. On PowerPC, that provides the necessary ptesync.

Sure. Make sense.

>
> Signed-off-by: Muchun Song <songmuchun@bytedance.com>
> Reviewed-by: Chris Down <chris@chrisdown.name>
> Reviewed-by: Lance Yang <lance.yang@linux.dev>
> ---
> v2:
> - Note the removal of the per-PTE ptesync in the commit message
>   (suggested by Lance Yang)
> - Collect Reviewed-by from Chris Down and Lance Yang
> ---
>  arch/powerpc/mm/book3s64/radix_pgtable.c | 26 ------------------------
>  1 file changed, 26 deletions(-)

LGTM. Feel free to add:

Reviewed-by: Ritesh Harjani (IBM) <ritesh.list@gmail.com>

