Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91FAF606A31D
	for <linuxppc-dev@archiver.kernel.org>; Mon,  7 Dec 2026 07:31:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=gfhVNNed
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jjYgF1fRBz2yLY;
	Mon, 07 Dec 2026 18:31:05 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2001:41d0:1004:224b::64"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796628665;
	cv=none; b=Pt/F5Ya6QtqrJEH2AEDuVYwLDodoyCuKv8fbhg+THSFCuZ7Ec+/f94HWnHQglMEqamnzdc03Oa0UioQEWB/Uh8hHZ5AulMrhLg54qG2xhYpZ/7TyTv/IFx521dwN1hVqu7+Aq16ncWVc7sE/nwO6Eq4WCoX7dzvRBzmdg9+9NQqnNyEqTHP+jFrH0qBs3vs3XMMkTpCLYiJzbfDJ6E3nDjssd2TyynAvE4SvCZHTiscDqiKh7Zk0gZzcOznDsVqVsIU3uQLcSQWsluqkXPKJ60DAhW+YWjiFw/jW01QIRXOk+M/cTVcEYRb7+tfK7cIOo36AlaqpsU/O0Kx3cSG9lA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796628665; c=relaxed/relaxed;
	bh=F/2QME6xsBgxtKD9q9TY3o6IA9vp2ZV0+n2+FAfhIkg=;
	h=Message-ID:Date:MIME-Version:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type; b=PvtW2fNFW91bBwd/DdLj0W87Xd3h0XOCMtufqNBMpthjmsXLwPAaTyoRLGbFDo36+8ediUC9+wlSbeST+IlJnSuv3fgznibO0+/jEu0BIRhTWmBBIKZ+OgUqO21FEF6gVv08awdIW0QMPe1k0Pe0c42LHFUSSIUCB7NhKC4ZlR1kj09LCrjgBBXxcTutxsXzBLXcgw63GCz24pd7PY2GPjXWRBNLTpljh4jfNkX5a19TQL1eFAgGyccAKl37EBPf2n9Nfc9wkr5+2K/fehDJNKIQsUyxnIHR8ewwhqKwANgyqVOPQ5W+f9UYWybt2eMU9tU78Aj1PNEVuHrHiaQutw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.dev; dkim=pass (1024-bit key; unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=gfhVNNed; dkim-atps=neutral; spf=pass (client-ip=2001:41d0:1004:224b::64; helo=mta0.migadu.com; envelope-from=qi.zheng@linux.dev; receiver=lists.ozlabs.org) smtp.mailfrom=linux.dev
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=gfhVNNed;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.dev (client-ip=2001:41d0:1004:224b::64; helo=mta0.migadu.com; envelope-from=qi.zheng@linux.dev; receiver=lists.ozlabs.org)
Received: from mta0.migadu.com (out-100.mta0.migadu.com [IPv6:2001:41d0:1004:224b::64])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jjYgC51KHz2yDc
	for <linuxppc-dev@lists.ozlabs.org>; Mon, 07 Dec 2026 18:31:03 +1100 (AEDT)
X-Envelope-To: linuxppc-dev@lists.ozlabs.org
DKIM-Signature: a=rsa-sha256; bh=q2vbbYVuYdllN5RGNiM2AocBvnzRjIGeUA8UOHJ7BWA=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796628645; v=1; x=1797233445;
 b=gfhVNNedFlxXV05+zAg9YcsDnL69kz7as/xqZS+89yBvAz7gp8TroHnn0HrfykdX8WDQuV9a
 JcZ8y5E7nT8h0Em1RYYexSUl5GfxRJ9sAXFKYEefhSEHXefLo1fC5fp4ixUbQlkXYOgebU5CZBC
 whHtLiYN6kD8cCXR/haWYlF8=
X-Envelope-To: linuxppc-dev@lists.ozlabs.org
Received: by smtp.migadu.com with ESMTPS id c18c75bd3523503b;
	Mon, 07 Dec 2026 07:30:43 +0000
X-Mizu-Trace-ID: c18c75bd3523503b
X-Migadu-Flow: FLOW_OUT
Message-ID: <bf4a878d-edf2-4398-8639-eb58b248bb21@linux.dev>
Date: Mon, 7 Dec 2026 15:30:34 +0800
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
Subject: Re: [PATCH v2 3/7] mm/sparse-vmemmap: introduce
 vmemmap_optimizable_pte_populate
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
 <20261205032627.4745-4-songmuchun@bytedance.com>
From: Qi Zheng <qi.zheng@linux.dev>
In-Reply-To: <20261205032627.4745-4-songmuchun@bytedance.com>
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
> Generic vmemmap population rejects existing PTEs in optimized tail
> ranges, even when they already map the expected shared tail page.
> On PowerPC with 64 KiB pages, multiple sparsemem sections can share
> one vmemmap PTE, so successive section population may encounter an
> existing shared tail mapping.
> 
> Allow an existing optimized PTE to be reused only when it maps the
> expected shared tail page, without acquiring another reference.
> This is needed before PowerPC radix can switch to the generic HVO
> vmemmap population path.
> 
> Factor this handling into a separate helper to ease a later move of
> the generic vmemmap optimization code into a dedicated source file.
> 
> Signed-off-by: Muchun Song <songmuchun@bytedance.com>
> Reviewed-by: Chris Down <chris@chrisdown.name>
> Reviewed-by: Lance Yang <lance.yang@linux.dev>
> Tested-by: Chris Down <chris@chrisdown.name>
> ---
> v2:
> - Warn once when an existing PTE maps a page other than the expected
>    shared tail page (suggested by Chris Down)
> - Collect Reviewed-by from Chris Down and Lance Yang
> - Collect Tested-by from Chris Down
> ---
>   mm/sparse-vmemmap.c | 48 +++++++++++++++++++++++++--------------------
>   1 file changed, 27 insertions(+), 21 deletions(-)
> 

LGTM, so:

Reviewed-by: Qi Zheng <qi.zheng@linux.dev>

Thanks,
Qi


