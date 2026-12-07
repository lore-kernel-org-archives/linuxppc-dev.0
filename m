Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F28CA606A31D
	for <linuxppc-dev@archiver.kernel.org>; Mon,  7 Dec 2026 07:21:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=xkcpFmbD
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jjYSK56w3z2yDc;
	Mon, 07 Dec 2026 18:21:37 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2001:41d0:1004:224b::48"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796628097;
	cv=none; b=FB6jBzTXRdnEJxwNzYjZklf5r52XjvCOLBAJ1E4KWnzx8eFZC43TfmIQ977kpKuwuqn70I5rvR57OSWT6kf4T9swHfw3Cd8PUcOCiK1gyUvUuaoWjvVQl93nheD/4FBSZdg8EtXoJ4rohIJjol08SsdSvdGIUY8hT04/eqjfYNiD/qX8oXuEfJOd62kVc7oIlRVUuptrT/X2nQrUtfIua8sZkhfw3e5nW5r5ikfme2x1e11zZcE8gjGcwYxZmMPhKnZZXDmyNEwK53GojWFOVhBLNJ2iYnvnqoGbZklcMfX2chwkJHQesm+5T6UPz5Z3Yca/PQS6v5bIB6+LgwAACA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796628097; c=relaxed/relaxed;
	bh=O6m6pCrGDPygHpc7VM57ayEHEak/DebPxPsCFm7j7q4=;
	h=Message-ID:Date:MIME-Version:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type; b=gkvftvmYeclDOj5VMfpfrsofdS5YOKJwweD+KgtLS4WLEfeZxXaT8z90OkfPdSIYbkiXDYmmWTgNAV8G1cl0d/oXxCXlUa/SVd5c+E+NAeFh4LF3e988zE/7wrpDWfGIEqRtr0ieLkQAtipcZ7X3uzqR6BoDyHsYyYa8Xv8gG+ijAO/GF6oQ1m1NFnyTAlLJiMKAtabuQdcKbeQkO7854xd4slaNmBWCWhvauEtym++65cfoy548z72SyRe5gK47+XCnrm4/xKTK13Q1giqDkC6A00FwHH8o7YxPDQZ2HOUlu2jYGKe6w4kuTFKpBI/Uwkhl7VN6gVAUZp1rH9ct9g==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.dev; dkim=pass (1024-bit key; unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=xkcpFmbD; dkim-atps=neutral; spf=pass (client-ip=2001:41d0:1004:224b::48; helo=mta0.migadu.com; envelope-from=qi.zheng@linux.dev; receiver=lists.ozlabs.org) smtp.mailfrom=linux.dev
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=xkcpFmbD;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.dev (client-ip=2001:41d0:1004:224b::48; helo=mta0.migadu.com; envelope-from=qi.zheng@linux.dev; receiver=lists.ozlabs.org)
X-Greylist: delayed 2539 seconds by postgrey-1.37 at boromir; Mon, 07 Dec 2026 18:21:34 AEDT
Received: from mta0.migadu.com (out-72.mta0.migadu.com [IPv6:2001:41d0:1004:224b::48])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jjYSG6GWQz2xjN
	for <linuxppc-dev@lists.ozlabs.org>; Mon, 07 Dec 2026 18:21:33 +1100 (AEDT)
X-Envelope-To: linuxppc-dev@lists.ozlabs.org
DKIM-Signature: a=rsa-sha256; bh=Y03waOwVdCwNFKZGjqx5b/alDFU7tzekOOvuUEt1Dcw=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796628075; v=1; x=1797232875;
 b=xkcpFmbDZCR9Ag0Oua4Z7stK/xyKnF5v5EsTeojanKzghtr/tKc8Ec4bVYGfipls9r8CjUXK
 ulh6ZtLgrFo1fSrVwOmv7Gp4NODDFPIbR5F+USPomJln8FFZXl8t8v3igbptwjGus9EyGyfvtuy
 Di7dOPTKWzgCYX23/cXjziFw=
X-Envelope-To: linuxppc-dev@lists.ozlabs.org
Received: by smtp.migadu.com with ESMTPS id 724d165c3a4c7008;
	Mon, 07 Dec 2026 07:21:15 +0000
X-Mizu-Trace-ID: 724d165c3a4c7008
X-Migadu-Flow: FLOW_OUT
Message-ID: <66e1c3a2-cc25-40cb-acdb-e44f0bd9f8dc@linux.dev>
Date: Mon, 7 Dec 2026 15:21:07 +0800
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
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 2/7] mm/sparse-vmemmap: align page-table helpers with
 core MM
To: Muchun Song <songmuchun@bytedance.com>,
 Andrew Morton <akpm@linux-foundation.org>, Mike Rapoport <rppt@kernel.org>,
 Madhavan Srinivasan <maddy@linux.ibm.com>
Cc: Muchun Song <muchun.song@linux.dev>, David Hildenbrand
 <david@kernel.org>, Michael Ellerman <mpe@ellerman.id.au>,
 Ritesh Harjani <ritesh.list@gmail.com>,
 "Aneesh Kumar K . V" <aneesh.kumar@linux.ibm.com>,
 Pavithra Prakash <pavrampu@linux.ibm.com>, Lance Yang
 <lance.yang@linux.dev>, linux-mm@kvack.org, linuxppc-dev@lists.ozlabs.org,
 Chris Down <chris@chrisdown.name>
References: <20261205032627.4745-1-songmuchun@bytedance.com>
 <20261205032627.4745-3-songmuchun@bytedance.com>
From: Qi Zheng <qi.zheng@linux.dev>
In-Reply-To: <20261205032627.4745-3-songmuchun@bytedance.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/5/26 11:26 AM, Muchun Song wrote:
> Core MM page-table allocators take a parent entry and address and return
> the next-level entry. The sparse-vmemmap helpers instead return the entry
> they just populated, leaving the following helper to derive the next
> level.
> 
> Make each intermediate helper take the entry it populates and return the
> next-level entry, matching the core MM convention. No functional change
> is intended.
> 
> Signed-off-by: Muchun Song <songmuchun@bytedance.com>
> Reviewed-by: Lance Yang <lance.yang@linux.dev>
> Reviewed-by: Chris Down <chris@chrisdown.name>
> Tested-by: Chris Down <chris@chrisdown.name>
> ---
> v2:
> - Collect Reviewed-by from Lance Yang and Chris Down
> - Collect Tested-by from Chris Down
> ---
>   mm/sparse-vmemmap.c | 80 +++++++++++++++++++++------------------------
>   1 file changed, 37 insertions(+), 43 deletions(-)
> 

LGTM, so:

Reviewed-by: Qi Zheng <qi.zheng@linux.dev>

Thanks,
Qi


