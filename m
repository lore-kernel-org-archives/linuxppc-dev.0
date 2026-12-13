Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8788C606A327
	for <linuxppc-dev@archiver.kernel.org>; Sun, 13 Dec 2026 14:57:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=X7IySPDL
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jnRHm45fqz30hg;
	Mon, 14 Dec 2026 01:57:40 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2001:41d0:1004:224b::15"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797173860;
	cv=none; b=GN+oAZfPCyoekOt5ks+DGAn13acKOkTE3nCBtwZMjCBcjtzuYiauzD2MhDs7TGAJN5xML8YIOAvliuIOlFzCF57xPxlPGxRS+uNdMdiK6/q51YOGKWp9AFa8+G3GF2eDyfFHNnJ6xt4B7N/Z20x86sCT8cp57vDD6gTDJA2G4HoGezY3sLO2EQ4Tv3F9NvSv9NQso9R+DUP/GJRsSSuXUVIKtoxVgjd/1iOzAxqJnn8ajgsvGz5qVLOHx/jQYS3lBonnn9v7TiA+fuoNFvT7QnFnjVGJDRVG9eSZvnP+QZLsWoRHUg5NxPyuNLqTwGyKbfC9RtbDpkY1hP1v0tB6vw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797173860; c=relaxed/relaxed;
	bh=pOBSjp9HoK1//JtwjOSGSHz4//v7oPnhuJlz/MmP3oo=;
	h=Message-ID:Date:MIME-Version:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type; b=UbxHnxYUBwupygDUzuZdA1A5NQHS82XcHmqPNmd23YsHxUKv64q+YLDEotH7GHPhxKifl6LsxxeKKEil2jsP9+SWXPmcOVJyRj0M2yvosWqQmXXneqFUhSq0aBzVkoYHeefwcbsWac02ZxwELishmSoX+QHXNdPQCvyMltQMkWO2TF3TPBU/nDL0brcenUaORNbcrQtHNLS5ye6aI+phaKAnw1AZFtcv4i6hMQgVN81uAFCnOYDCu2uhiDeSql0oN7RyK7e1EHMlaS7Wp/a6f+RMN2B/xg04lAtKKXmy7UA0Cc7Mb4zAqIBIYPuA8kT1ISiK4aS1jWQ4U00iCH+tYQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.dev; dkim=pass (1024-bit key; unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=X7IySPDL; dkim-atps=neutral; spf=pass (client-ip=2001:41d0:1004:224b::15; helo=mta0.migadu.com; envelope-from=qi.zheng@linux.dev; receiver=lists.ozlabs.org) smtp.mailfrom=linux.dev
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=X7IySPDL;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.dev (client-ip=2001:41d0:1004:224b::15; helo=mta0.migadu.com; envelope-from=qi.zheng@linux.dev; receiver=lists.ozlabs.org)
Received: from mta0.migadu.com (out-21.mta0.migadu.com [IPv6:2001:41d0:1004:224b::15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jnRHg2Qxmz30WF
	for <linuxppc-dev@lists.ozlabs.org>; Mon, 14 Dec 2026 01:57:32 +1100 (AEDT)
X-Envelope-To: linuxppc-dev@lists.ozlabs.org
DKIM-Signature: a=rsa-sha256; bh=Y9hryO2hyxwRRCA37N9Jccf+9biQb1G22QO13c3P4oo=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797173832; v=1; x=1797778632;
 b=X7IySPDLGzpEfrla3jEac3R+TwCAFc0rVAXXNzHPTZ0TOvk0zeG6GlcvXnvchaTrWHA+ZYD7
 wmPHorHkINA4GzzYbXIHVthY0fjalELoOJoXYqsKA+rBro2osCcpB5Z3QJXhOBI6AL4mh+IVnbZ
 MvRQxrqFGHZazsH2j6KoNVj8=
X-Envelope-To: linuxppc-dev@lists.ozlabs.org
Received: by smtp.migadu.com with ESMTPS id 4fe1a3bbceba5a21;
	Sun, 13 Dec 2026 14:57:12 +0000
X-Mizu-Trace-ID: 4fe1a3bbceba5a21
X-Migadu-Flow: FLOW_OUT
Message-ID: <da140c4a-1071-4f5d-b7e4-b6cbbc08a30e@linux.dev>
Date: Sun, 13 Dec 2026 22:57:06 +0800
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
Subject: Re: [PATCH v2 2/3] Documentation/arch/powerpc: drop the
 vmemmap_dedup.rst document
To: Muchun Song <songmuchun@bytedance.com>,
 Andrew Morton <akpm@linux-foundation.org>,
 Muchun Song <muchun.song@linux.dev>, Oscar Salvador <osalvador@suse.de>
Cc: linux-mm@kvack.org, linux-doc@vger.kernel.org,
 Jonathan Corbet <corbet@lwn.net>, David Hildenbrand <david@kernel.org>,
 Lance Yang <lance.yang@linux.dev>, linuxppc-dev@lists.ozlabs.org,
 linux-kernel@vger.kernel.org
References: <20261213085404.18807-1-songmuchun@bytedance.com>
 <20261213085404.18807-3-songmuchun@bytedance.com>
From: Qi Zheng <qi.zheng@linux.dev>
In-Reply-To: <20261213085404.18807-3-songmuchun@bytedance.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/13/26 4:54 PM, Muchun Song wrote:
> PowerPC now uses the generic vmemmap optimization interface, so its
> architecture-specific document is redundant. Remove it.
> 
> Signed-off-by: Muchun Song <songmuchun@bytedance.com>
> ---
> v2:
> - Drop the stale powerpc/vmemmap_dedup entry from
>    Documentation/.renames.txt (suggested by Sashiko)
> ---
>   Documentation/.renames.txt                   |  1 -
>   Documentation/arch/powerpc/index.rst         |  1 -
>   Documentation/arch/powerpc/vmemmap_dedup.rst | 47 --------------------
>   Documentation/mm/vmemmap_dedup.rst           |  1 -
>   4 files changed, 50 deletions(-)
>   delete mode 100644 Documentation/arch/powerpc/vmemmap_dedup.rst
> 

Acked-by: Qi Zheng <qi.zheng@linux.dev>

Thanks,
Qi



