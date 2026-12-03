Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8F23606A339
	for <linuxppc-dev@archiver.kernel.org>; Thu,  3 Dec 2026 02:01:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=mIf+61Cm
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jfyXM70YJz3cBx;
	Thu, 03 Dec 2026 13:01:07 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2001:41d0:1004:224b::80"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796263267;
	cv=none; b=QCwROijA+VbO7fegNtITAxoWaZhvVzeXnbEEkHFg3KA3m2dZWK5x+4AFdnzXrQoYK1appHohkdmUik9mAxF6DKzVZ7qWF9zUZB0NRJarBYzoypcqGiKNGLz0qMoaFDMVxUfmJoatdkgtKXntIUqzdW8ai336xy6zuwlnf4Grv68x5xFD1lk3l53Xm/NGKxZrnFghnnk89Bm3KVMufSDRlMO2jim5IOoZhhyoybZTWIXd4ny4L642inCqAmY2HDT/IvX/jzGPfijMvCS0b/FlKxs91xnUdKpzlXbrlz4WVZdhmAPss+rlu5FgdkP532g/XBHUzbhgx8xEvoZndjscrA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796263267; c=relaxed/relaxed;
	bh=Rhhm9LJHxw/M+ez9zo82aSj8KKX9iygJbpofcPf/6+E=;
	h=Content-Type:Mime-Version:Subject:From:In-Reply-To:Date:Cc:
	 Message-Id:References:To; b=cGA7coq6H0azdQkiJdJdO55+97JOIbNGsq3j7CZvQ6j7abLVIFhB2+Wi9ObdiCrUsYmiGeE0cw9PjF3DMcR2fXWgw4FjGO9xDJTNlK4vvLxxB08JBJbuzJRr7xgvUReg8f8b0Jt41JP0ZjJxGxPRFPpOPcwLUqifdTGbxnwaqDpQdDnUxOCbFyOhIP29XvBc73iJBraTCB7VjuPkaFG03a9bkM/8VEpvUCyXQWNQNsKhjh4x42MjrdxYKizEleRisgMHnPMAefOXAW1yqA0Ytrz4HcTzf4dbq4smTPofpS1POoaxWiKNkpEa4XXqPf4eYeewy/iycf4odkJRqu1cnw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.dev; dkim=pass (1024-bit key; unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=mIf+61Cm; dkim-atps=neutral; spf=pass (client-ip=2001:41d0:1004:224b::80; helo=mta0.migadu.com; envelope-from=muchun.song@linux.dev; receiver=lists.ozlabs.org) smtp.mailfrom=linux.dev
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=mIf+61Cm;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.dev (client-ip=2001:41d0:1004:224b::80; helo=mta0.migadu.com; envelope-from=muchun.song@linux.dev; receiver=lists.ozlabs.org)
Received: from mta0.migadu.com (out-128.mta0.migadu.com [IPv6:2001:41d0:1004:224b::80])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jfyXJ0Csvz3btj
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 03 Dec 2026 13:01:03 +1100 (AEDT)
X-Envelope-To: linuxppc-dev@lists.ozlabs.org
DKIM-Signature: a=rsa-sha256; bh=YcAyuHykk3NM6I4Ft1ytGK4u7l1sTCHoNqdfg+9SV14=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796263244; v=1; x=1796868044;
 b=mIf+61CmyWXwlbRv64bXfgsFt07zwOUGH0YfkU9LM1W2kMKo6gC6vtnOEbEyKLoCmIAFJnha
 Yv5iqqvA+PE5vZ3FUfaXjEdtcCxo7BO1zZrM8meqWEZN54e3nMg1tZU6BO2jeQeqYa14b9XHBDS
 wOMZImhJpnfv+v3SHRwSPM+0=
X-Envelope-To: linuxppc-dev@lists.ozlabs.org
Received: by smtp.migadu.com with ESMTPS id 7bca58944be4db63;
	Thu, 03 Dec 2026 01:59:16 +0000
X-Mizu-Trace-ID: 7bca58944be4db63
X-Migadu-Flow: FLOW_OUT
Content-Type: text/plain;
	charset=us-ascii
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
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [PATCH 3/7] mm/sparse-vmemmap: introduce
 vmemmap_optimizable_pte_populate
From: Muchun Song <muchun.song@linux.dev>
In-Reply-To: <axCiCut6xqnljRq7@chrisdown.name>
Date: Thu, 3 Dec 2026 09:58:57 +0800
Cc: Muchun Song <muchun.song@linux.dev>,
 Muchun Song <songmuchun@bytedance.com>,
 Andrew Morton <akpm@linux-foundation.org>,
 Mike Rapoport <rppt@kernel.org>,
 Madhavan Srinivasan <maddy@linux.ibm.com>,
 David Hildenbrand <david@kernel.org>,
 Michael Ellerman <mpe@ellerman.id.au>,
 Ritesh Harjani <ritesh.list@gmail.com>,
 "Aneesh Kumar K . V" <aneesh.kumar@linux.ibm.com>,
 Pavithra Prakash <pavrampu@linux.ibm.com>,
 Lance Yang <lance.yang@linux.dev>,
 Qi Zheng <qi.zheng@linux.dev>,
 linux-mm@kvack.org,
 linuxppc-dev@lists.ozlabs.org
Content-Transfer-Encoding: 7bit
Message-Id: <5886A604-7E20-4F28-8CAC-6ABBB2AB8071@linux.dev>
References: <20261201115651.3400202-1-songmuchun@bytedance.com>
 <20261201115651.3400202-4-songmuchun@bytedance.com>
 <axCiCut6xqnljRq7@chrisdown.name>
To: Chris Down <chris@chrisdown.name>
X-Mailer: Apple Mail (2.3901.200.71.1.16)
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



> On Dec 3, 2026, at 06:56, Chris Down <chris@chrisdown.name> wrote:
> 
> Hi Muchun,

Hi,

> 
> Muchun Song writes:
>> + 	if (!pte_none(entry))
>> + 		return pte_page(entry) == page ? 0 : -EOPNOTSUPP;
> 
> Not a big deal, but the old code warned when it found a populated PTE in
> the shared tail range, and now a PTE pointing at some other page fails
> silently. vmemmap_populate_basepages() turns every error into -ENOMEM, so
> all one sees is a failed hot-add with no real direction on why that
> happened.
> 
> Maybe keep a WARN_ON_ONCE() for a PTE that points at another page?

Make sense, I'll add it back.

Thanks,
Muchun

> 
> Thanks,
> 
> Chris


