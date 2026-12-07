Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AB40606A31D
	for <linuxppc-dev@archiver.kernel.org>; Mon,  7 Dec 2026 07:49:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=uUlh0XJ4
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jjZ4C2bG2z2yqx;
	Mon, 07 Dec 2026 18:49:15 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2001:41d0:1004:224b::8c"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796629755;
	cv=none; b=kiooFnj/0laviCyLZJofaq8Q5AyVVmhyKInIanFf0Hfk7n4Tfj4UlytJgaWog68ZN0rT2QKBafj1eSyMDTZXfRjZigU2dQDni+jWinsbRuWTvw42ueW1FYYnNVZBgp2c1yXAN3esqrDAAGMHKK1+zS9Krp5qSkYDfMa9V81TxGJWsROxAG637NK+GJ+HA2iZEZUe+HUwXJUUD0Q412XYYE0yXQUml3KJC070XpPbfn4ya7B5mMVuhV0SivGfC4Pu0y4GUJRggmNOqgMJ52X/GvAINlRy+qXgv0O4jHridNaVJT2dqY34IBaEiNSO6RVmXQnM7JqLERY+Zod3opl0Kg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796629755; c=relaxed/relaxed;
	bh=zC6iigz897lOXiy8FaiDdICySElc6ng20pV3ASlocIY=;
	h=Message-ID:Date:MIME-Version:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type; b=enWL8O9UIAwVei0XnceD6YhRicrfSuXKLOIIKD45TRlMeoHHc9DOFHmY0FJpGixiWKI5VzoQhiKSynRUok+BgTElcLbLRDVcIEUKXfJKH44/QPplxLAdqfNYg9wHp+gLxmPRsxSyXvpyuRYrsB2TJXLKopZ8qyjjlLtNLC14YEcDlHc9ERFlxltYc6+TPbqZhqQcJiqp3MSQ1s4l4CiGAYDJ4FXUYvx47ba03zw4+xNrWSlWByNDKox9YiEvfxP0SejtKNIX/mmu8su65laikZ5CMez+wYfZM4hFUv3HLOQf03utK0X9Gl6OmVPvJfT2+589+8Iermhn8OPDYM3luQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.dev; dkim=pass (1024-bit key; unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=uUlh0XJ4; dkim-atps=neutral; spf=pass (client-ip=2001:41d0:1004:224b::8c; helo=mta0.migadu.com; envelope-from=qi.zheng@linux.dev; receiver=lists.ozlabs.org) smtp.mailfrom=linux.dev
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=uUlh0XJ4;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.dev (client-ip=2001:41d0:1004:224b::8c; helo=mta0.migadu.com; envelope-from=qi.zheng@linux.dev; receiver=lists.ozlabs.org)
Received: from mta0.migadu.com (out-140.mta0.migadu.com [IPv6:2001:41d0:1004:224b::8c])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jjZ483S36z2ylm
	for <linuxppc-dev@lists.ozlabs.org>; Mon, 07 Dec 2026 18:49:10 +1100 (AEDT)
X-Envelope-To: linuxppc-dev@lists.ozlabs.org
DKIM-Signature: a=rsa-sha256; bh=fdwSmMgdjmsxKIlL48RD9uDzCtahhTkCz0QF0RxjdfA=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796629731; v=1; x=1797234531;
 b=uUlh0XJ4nXXP6ohzhY4MoWwlaEBUV2ozVbPrli+1MezWFwiIRtFXfkN1Ia5adWZkTxJVeaJn
 EP7cNXgw1I4iINcAlC/NkVDV/PJxUozAYroM7rTq+EAOHRPYVhEby5A1qTPbEEt/5OyI3DIHQzl
 QrRTtK8AL4tkKO3Hw4lszeVA=
X-Envelope-To: linuxppc-dev@lists.ozlabs.org
Received: by smtp.migadu.com with ESMTPS id ac4b16841fe7d446;
	Mon, 07 Dec 2026 07:48:51 +0000
X-Mizu-Trace-ID: ac4b16841fe7d446
X-Migadu-Flow: FLOW_OUT
Message-ID: <93011aee-a582-475c-90ff-4f2c1154f708@linux.dev>
Date: Mon, 7 Dec 2026 15:48:43 +0800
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
Subject: Re: [PATCH v2 4/7] mm/sparse-vmemmap: support PMD mappings spanning
 sections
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
 <20261205032627.4745-5-songmuchun@bytedance.com>
From: Qi Zheng <qi.zheng@linux.dev>
In-Reply-To: <20261205032627.4745-5-songmuchun@bytedance.com>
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
> Some architectures can use a PMD-sized vmemmap mapping that covers the
> vmemmap space for more than one sparsemem section.  When such a mapping
> is created for one section, a later HVO-capable section covered by the
> same PMD can find the PMD mapping already populated.
> 
> That PMD entry is ordinary vmemmap backing, not an HVO-specific mapping
> for this section.  So mark the section as not HVO-enabled.
> 
> An existing PMD mapping can be reused only if it came from ordinary
> vmemmap population for a neighboring section in the same PMD-sized
> vmemmap range.  If the naturally aligned HVO-capable compound page spans
> that whole range, the mapping must have been left behind by an earlier
> removal path, so warn and fail instead.
> 
> Signed-off-by: Muchun Song <songmuchun@bytedance.com>
> Reviewed-by: Chris Down <chris@chrisdown.name>
> Reviewed-by: Lance Yang <lance.yang@linux.dev>
> ---
> v2:
> - Collect Reviewed-by from Chris Down and Lance Yang
> ---
>   mm/sparse-vmemmap.c | 19 +++++++++++++++++--
>   1 file changed, 17 insertions(+), 2 deletions(-)

Reviewed-by: Qi Zheng <qi.zheng@linux.dev>

Thanks,
Qi


