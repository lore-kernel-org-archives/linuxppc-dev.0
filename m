Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13AAB606A339
	for <linuxppc-dev@archiver.kernel.org>; Thu,  3 Dec 2026 02:07:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ZCDwVvwe
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jfygx5LjNz3cdZ;
	Thu, 03 Dec 2026 13:07:41 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2001:41d0:203:375::33"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796263661;
	cv=none; b=YzppqfVJXICq9bkhC+zHrmJDkBRRg95elhpBkLLkrgKFPo1/qZ1lELceKQlsNr7ObkweOiDnXIUn/On1o+ERui5nuBzLp9mET9SkICIXmHLoF+QgFxy04EE7dAQ1OVhQzuSg39O1D4swbtrbaqBPBr/IcznN8QDQVdkfj7xD2sxnX5dY3+lxqzleeanygXpOcgtNTE91f1pSGUQAKb3qtqmUvnYUxG5WoV4K09+9s4q9wDu/mvvuMChUUoxHz6QYnRwEZU7ro3tQLRYphX6UcVSRdGYzHUEcJhGXvFKGjLFhPur7WE0wf8ydJFOBeOdauT6WfNw/ShqiMvzZKTkxUQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796263661; c=relaxed/relaxed;
	bh=VkgtPgv5ibP5hDS2o1C/7oMKg+gpOrw+PEn3V//LTAY=;
	h=Content-Type:Mime-Version:Subject:From:In-Reply-To:Date:Cc:
	 Message-Id:References:To; b=Uv9FSFW2a7oxeH7aeqa8OwIrXclUJDcVi0xrrRp6N6fz491ukxqmeqAtXPLFcTnzHdjy+abZRE7kZOOylmxoRy8N7qlGlnGb/WCZiM+LEq7r8ZRPqXdvhD9rzFuQMt6Rc5agsSKOw1WitB5BGEP0G9EO1EJljfk9QiRAlEpi38o67MoRLMjMvaTBtQaidT4aErdEQoiJPL8KeWqi6BGP22KqOuO1LtI8xLynBGG3ddUqOF5kwNL+SML47ojlVrUgqn8XF1VP7cDgt4aawErV0EiiTVCi09zsNSBYfjA8T1GbVTXj38AzbmYCzpQnBwPa9NM3nI4rOBMVTEO9O4IrEQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.dev; dkim=pass (1024-bit key; unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ZCDwVvwe; dkim-atps=neutral; spf=pass (client-ip=2001:41d0:203:375::33; helo=mta1.migadu.com; envelope-from=muchun.song@linux.dev; receiver=lists.ozlabs.org) smtp.mailfrom=linux.dev
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ZCDwVvwe;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.dev (client-ip=2001:41d0:203:375::33; helo=mta1.migadu.com; envelope-from=muchun.song@linux.dev; receiver=lists.ozlabs.org)
Received: from mta1.migadu.com (out-51.mta1.migadu.com [IPv6:2001:41d0:203:375::33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jfygw3Qshz3cZt
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 03 Dec 2026 13:07:40 +1100 (AEDT)
X-Envelope-To: linuxppc-dev@lists.ozlabs.org
DKIM-Signature: a=rsa-sha256; bh=j2fWCnWsBNHTGuQOirL41bwZYGMx4dj3G84jRdLfxZI=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796263642; v=1; x=1796868442;
 b=ZCDwVvweEWb6cn1WvJDYbRMGr0fgAbmJePmpQ2dmNDXPw+7fIVQyqUyx7gK9Z1kcVVcWgq51
 UtvvTxEipFGTkdDtxovn/5zTIQ0nocww+HSrCUSlgHj9896qQ/4X/xw07klNkTydFHqqQ/T86V2
 xEuLKOCcM/YXlzR4H4hUOlUo=
X-Envelope-To: linuxppc-dev@lists.ozlabs.org
Received: by smtp.migadu.com with ESMTPS id 06f4d182655c6178;
	Thu, 03 Dec 2026 02:07:22 +0000
X-Mizu-Trace-ID: 06f4d182655c6178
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
Subject: Re: [PATCH 0/7] mm: Generalize HVO vmemmap population
From: Muchun Song <muchun.song@linux.dev>
In-Reply-To: <axCiBtE_UXTe4_Mb@chrisdown.name>
Date: Thu, 3 Dec 2026 10:07:07 +0800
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
Message-Id: <6F0D4CC4-B4F6-48F2-9284-1AD3C1AEED55@linux.dev>
References: <20261201115651.3400202-1-songmuchun@bytedance.com>
 <axCiBtE_UXTe4_Mb@chrisdown.name>
To: Chris Down <chris@chrisdown.name>
X-Mailer: Apple Mail (2.3901.200.71.1.16)
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



> On Dec 3, 2026, at 06:56, Chris Down <chris@chrisdown.name> wrote:
> 
> Hi Muchun,

Hi,

> 
> Thanks, this looks good, and it's nice to see the powerpc copy of the HVO
> walk go away.
> 
> I ran the series on x86 with device DAX at 2M and 1G alignment and with a
> boot-time 1G hugetlb page using HVO. The runtime vmemmap PTE tables are
> now constructed page tables, they are all freed again when the namespace
> is reconfigured, and KASAN and DEBUG_VM didn't show anything amiss.
> 
> For the series:
> 
> Reviewed-by: Chris Down <chris@chrisdown.name>

Really thanks for reviewing

> 
> For patches 1-3:
> 
> Tested-by: Chris Down <chris@chrisdown.name>

and testing.

Thanks,
Muchun

> 
> Chris


