Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F431606A31A
	for <linuxppc-dev@archiver.kernel.org>; Wed,  2 Dec 2026 13:56:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=mOpMjnfp
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jffRj0Hsjz2yR1;
	Thu, 03 Dec 2026 00:56:01 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2001:41d0:1004:224b::da"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796219760;
	cv=none; b=H0U4gIQkLT9cPW8wrQ/UVyRDdw1Y52jG6qlL4W6g6l8kC2BfidRWcn3FLsq/bSjtiG18EY4U+qwahQHQJJqgiNLOogw5scR/wk4R5++8mqDLwN696h5fugig9J3WFhirFbTvsZijD6YEMVKCI6BjGq17CvrCYKkoCApPqwZe6a4y8mdZBFaBKjhDYdcqyJZJlPQuBHlxyFJURUuOSkEAu4jMxE6FzvXJNsVkQR8r5HPyWPWsM8s+Nf7vlGuFl7FQGThZe/9IUfFAdzuQrOxfIqIKolbwWXaSMUmKe6cTpBjjZasRUv4R9+nx3o87yjHlcOfi+pLlp8O3nwQYCTw39Q==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796219760; c=relaxed/relaxed;
	bh=YIzZU/8x2yLvEcoLpI2oXMEBqNPOimmNgOtGST0thek=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type; b=acYdPwMLYxyWLj+iYv+pfYm49lsHO2dYBBZkPgi39wQ4HEv+gDLbJOA6hXduxWE2FPcHzGQSQoXzhdG+rZY0jsAxReWBUuQKpsQ96x/sBAZQq7wPIWdvf2CiVOCQHUhY+TkU1SPSlTvYFJGjF9Ja/sIp41v1VmPksYZlt86V0bItibwc3zQUCk8ESAr9OOzgu+ZHd4ueUkS++ZBwXL3zknBsaV8MtG+6muNWAQXjr5T3/+9cVNT1HmnBEi/DJvTrzQT6qRj40DGSRj+Gpdjp8RRJ6N2qUQNeSHZVhSXTFVrwBRg4i+HKdUnn8AwXwPOcuyzttkFtXN38U85Eypx1vA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.dev; dkim=pass (1024-bit key; unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=mOpMjnfp; dkim-atps=neutral; spf=pass (client-ip=2001:41d0:1004:224b::da; helo=mta0.migadu.com; envelope-from=lance.yang@linux.dev; receiver=lists.ozlabs.org) smtp.mailfrom=linux.dev
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=mOpMjnfp;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.dev (client-ip=2001:41d0:1004:224b::da; helo=mta0.migadu.com; envelope-from=lance.yang@linux.dev; receiver=lists.ozlabs.org)
Received: from mta0.migadu.com (out-218.mta0.migadu.com [IPv6:2001:41d0:1004:224b::da])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jffRc5Z3nz2yMl
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 03 Dec 2026 00:55:55 +1100 (AEDT)
X-Envelope-To: linuxppc-dev@lists.ozlabs.org
DKIM-Signature: a=rsa-sha256; bh=YIzZU/8x2yLvEcoLpI2oXMEBqNPOimmNgOtGST0thek=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796219736; v=1; x=1796824536;
 b=mOpMjnfp65TYkhcbk97iZYGTcMvN8kMPJl2N8hWLjPaPTpRIAQHYdkTnf4cdwVtlE8a67F0M
 CycGdTPG7Hwh94ZYrqv4OWcyaa0+cUo/U1I9qaa51MkpASKA2MExwln/ia2phZtlGwpZmeSTnZY
 dGwjJPJFnUJL4Yv36PJUxrK0=
X-Envelope-To: linuxppc-dev@lists.ozlabs.org
Received: by smtp.migadu.com with ESMTPS id 0a77c4c063ca3abc;
	Wed, 02 Dec 2026 13:55:31 +0000
X-Mizu-Trace-ID: 0a77c4c063ca3abc
X-Migadu-Flow: FLOW_OUT
From: Lance Yang <lance.yang@linux.dev>
To: songmuchun@bytedance.com
Cc: akpm@linux-foundation.org,
	rppt@kernel.org,
	maddy@linux.ibm.com,
	muchun.song@linux.dev,
	david@kernel.org,
	mpe@ellerman.id.au,
	ritesh.list@gmail.com,
	aneesh.kumar@linux.ibm.com,
	pavrampu@linux.ibm.com,
	lance.yang@linux.dev,
	qi.zheng@linux.dev,
	linux-mm@kvack.org,
	linuxppc-dev@lists.ozlabs.org
Subject: Re: [PATCH 2/7] mm/sparse-vmemmap: align page-table helpers with core MM
Date: Wed,  2 Dec 2026 21:55:26 +0800
Message-ID: <20261202135526.88223-1-lance.yang@linux.dev>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <20261201115651.3400202-3-songmuchun@bytedance.com>
References: <20261201115651.3400202-3-songmuchun@bytedance.com>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Tue, Dec 01, 2026 at 07:56:46PM +0800, Muchun Song wrote:
>Core MM page-table allocators take a parent entry and address and return
>the next-level entry. The sparse-vmemmap helpers instead return the entry
>they just populated, leaving the following helper to derive the next
>level.
>
>Make each intermediate helper take the entry it populates and return the
>next-level entry, matching the core MM convention. No functional change
>is intended.
>
>Signed-off-by: Muchun Song <songmuchun@bytedance.com>
>---

LGTM. Feel free to add:

Reviewed-by: Lance Yang <lance.yang@linux.dev>

