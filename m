Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8110606A32D
	for <linuxppc-dev@archiver.kernel.org>; Thu,  3 Dec 2026 10:50:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=IEQ+GkPm
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jgBH00wVpz2xrC;
	Thu, 03 Dec 2026 21:50:20 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796295020;
	cv=none; b=FUDkN6gJtVSoGvXPi3v4yz2P9OS02rfa3sBXO3tpPebzY50qc7vUY1ZmcXpZKfytLC99FKcuubGJBUpz5nWp3KnRNLg+lNaG17c8IkQERIOYgAG+dDMrDBqxfKHaH1emNAlzaLsxbpODIWnw23OnEA+jJXiu6DgEtmAs0h77ecrGGfHgde6GffT0adqmREA8W16lPQvNoALoNs4fxRSJc9e+lDVWX0IA0LHdwRS0u+dUp9aPW15Sj2x7twfezDFWrWleEkoVpb8xQh+kMGZbZGYfrmcyWqIkTCClaiWIm1TEcn1NGQSzT+eSk2mM+XJ0V3di4rsGDTx77OT4EF1o2Q==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796295020; c=relaxed/relaxed;
	bh=hU8CtQwEfWKgo9IfSBaWw+UEyApSMp9ikj7djOihGEk=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=A/CZUTPp8jYUVDozNL5WldGvQAKYfv1JFPIAckhM71thvw7P/eboKuv/2hKpywmoqIIBuY7K0RJTdoNn2HpHWRCyZFISG80FaurJ+p90dzhbbtdQqsNlvhaVXkFIPqv7WEk7TEqUGqHGSy0/NIPrBb5SXZI6boaYalqIuOFubJltzdZTZM1TApyntVrvp8U9aYM5EFDBsqNlM2UEEZTt9o1p3YSAu3Cng7rrq0UAkR2gG/4xr/hgN8AaO/KrWCu1Isf2Zpx5LI0/BogJwWEry0CW6wAkvxEwZC2XViskHSoyrgOqcxD7jQAmPBDiRWXDoQWoUhwT4iORNcsiIdOq+A==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com; dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=IEQ+GkPm; dkim-atps=neutral; spf=pass (client-ip=148.163.156.1; helo=mx0a-001b2d01.pphosted.com; envelope-from=hca@linux.ibm.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.ibm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=IEQ+GkPm;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.ibm.com (client-ip=148.163.156.1; helo=mx0a-001b2d01.pphosted.com; envelope-from=hca@linux.ibm.com; receiver=lists.ozlabs.org)
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jgBGy41YQz2xQr
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 03 Dec 2026 21:50:17 +1100 (AEDT)
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3AYTPe3167680;
	Thu, 3 Dec 2026 10:49:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pp1; bh=hU8CtQwEfWKgo9IfSBaWw+UEyApSMp
	9ikj7djOihGEk=; b=IEQ+GkPmWQjFjEgTpJzfVaa6TCN6D9tDUMJzIGiUni9/cx
	uwjyPBBW5TDTjJ3ENcQ7bKN679uGkGyd5/6a9JgpoA814tiUtreinJArUa5ZrWTq
	UdxJDDaCsOPyPjjOtAXzvaoAtxpZlU7FCuRJ7oFb0QNOrWHdjW1bQ1fqKuuD5Ifo
	AuJTZE8QyY53ULwIjvNIQycpzgQq4nOefwcnOkq4gxNNtq2fql0bnzdZeH5VzUrs
	QzmHwMcToNU7gliuQ+9vov+sfl93dw59GG6nKbob6vxn/9J3yDGOZBJqaqmAz3zz
	k91zHEwYLfqkHSQIKrTQNBti7fB8CHkixHD8wqHg==
Received: from ppma21.wdc07v.mail.ibm.com (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4j7pp66fnk-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 03 Dec 2026 10:49:33 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma21.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3AJMTS1784747;
	Thu, 3 Dec 2026 10:49:32 GMT
Received: from smtprelay01.fra02v.mail.ibm.com ([9.218.2.227])
	by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jb2wa0wba-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 03 Dec 2026 10:49:32 +0000 (GMT)
Received: from smtpav04.fra02v.mail.ibm.com (smtpav04.fra02v.mail.ibm.com [10.20.54.103])
	by smtprelay01.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B3AnS2f49480068
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 3 Dec 2026 10:49:28 GMT
Received: from smtpav04.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 758D72004D;
	Thu,  3 Dec 2026 10:49:28 +0000 (GMT)
Received: from smtpav04.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 0C2D620043;
	Thu,  3 Dec 2026 10:49:28 +0000 (GMT)
Received: from osiris (unknown [9.68.31.201])
	by smtpav04.fra02v.mail.ibm.com (Postfix) with ESMTPS;
	Thu,  3 Dec 2026 10:49:27 +0000 (GMT)
Date: Thu, 3 Dec 2026 11:49:25 +0100
From: Heiko Carstens <hca@linux.ibm.com>
To: "Mike Rapoport (Microsoft)" <rppt@kernel.org>
Cc: linux-mm@kvack.org, Adrian =?utf-8?Q?Barna=C5=9B?= <abarnas@google.com>,
        Alexander Gordeev <agordeev@linux.ibm.com>,
        Andrew Morton <akpm@linux-foundation.org>,
        Andy Lutomirski <luto@kernel.org>, Arnd Bergmann <arnd@arndb.de>,
        Borislav Petkov <bp@alien8.de>,
        Brendan Jackman <brendan.jackman@linux.dev>,
        Catalin Marinas <catalin.marinas@arm.com>,
        Dave Hansen <dave.hansen@linux.intel.com>,
        David Hildenbrand <david@kernel.org>,
        Gerald Schaefer <gerald.schaefer@linux.ibm.com>,
        Huacai Chen <chenhuacai@kernel.org>, Ingo Molnar <mingo@kernel.org>,
        Kevin Brodsky <kevin.brodsky@arm.com>,
        "Liam R. Howlett" <liam@infradead.org>,
        Lorenzo Stoakes <ljs@kernel.org>,
        Madhavan Srinivasan <maddy@linux.ibm.com>,
        Michal Hocko <mhocko@suse.com>, Palmer Dabbelt <palmer@dabbelt.com>,
        Paul Walmsley <pjw@kernel.org>, Peter Zijlstra <peterz@infradead.org>,
        Russell King <linux@armlinux.org.uk>,
        Suren Baghdasaryan <surenb@google.com>,
        Thomas Gleixner <tglx@kernel.org>, Vasily Gorbik <gor@linux.ibm.com>,
        Vlastimil Babka <vbabka@kernel.org>, Will Deacon <will@kernel.org>,
        linux-arch@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        linux-kernel@vger.kernel.org, linux-riscv@lists.infradead.org,
        linux-s390@vger.kernel.org, linuxppc-dev@lists.ozlabs.org,
        loongarch@lists.linux.dev, x86@kernel.org
Subject: Re: [PATCH RFC v2 46/54] s390: remove set_memory_rwnx()
Message-ID: <20261203104925.77590A0b-hca@linux.ibm.com>
References: <20261126-generic-set-memory-v0-1-v2-0-723f1e33c3d8@kernel.org>
 <20261126-generic-set-memory-v0-1-v2-46-723f1e33c3d8@kernel.org>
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
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261126-generic-set-memory-v0-1-v2-46-723f1e33c3d8@kernel.org>
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-GUID: vt1KbqcP_-wWRcRbmHSaQPwmSCeOhlht
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA0MiBTYWx0ZWRfX10QVg05Jce2n
 v8Q89xdeslW8LRxw8BcREEijpiL11QbNUq/B9gMOcigVdOSOSCkLmodRuMjS8yvduA3C3TJ3vCw
 I89tAQhrx17qUHozmyqS/cYepkOm448=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA0MiBTYWx0ZWRfX38rlyWE5i+/d
 vQuNWgnvAvLFsmMZfvE8MleT3cyVFLC4sQfvK9SVmdJbb9bWXxxVxhEaqvzq78ufPN2FXBsjwKU
 bFnviAMwZ5c/W18iBn5A8YiQq5xxP0dP2GIjNAXLnYxE3LbmwzG8JsOwXrikHwapBjydZc1GHqA
 1pvckxorxLu3RSPqkOKl7E6q2mnqZGukz+yfG/908YV7E5voJmXUz6XsWCNnSB3anmLq4ESaos1
 rs7HFhEtvPbaSwBLGT4LNhALI+VVxnCGNT4JKZoFfSbDUbHJWgjCjP0WUSqOfjD9qfTwiGDvEmq
 evqtUD0DSe5eZoiaFwmhhAbX49EHgW9YRa7Pl+9sJPZHpFyiQaIeTeBuyEb6RKQrL9z3jQ3C2Y+
 7OEtoijUKV7qw3inCQGQZfPj6yLJfmfvUuGStH1I8ElnRGwm0X84v3MEVFkxDXorAYhU6ARdAxK
 9QLGTUvG5BPnq2BmZog==
X-Authority-Analysis: v=2.4 cv=Ae8kjHXG c=1 sm=1 tr=0 ts=6b11493e cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=U7nrCbtTmkRpXpFmAIza:22 a=VwQbUJbxAAAA:8
 a=J2XX09t26SrUNmF2IVYA:9 a=CjuIK1q_8ugA:10
X-Proofpoint-ORIG-GUID: DjOG5fNf1JHKpWnyPRBCUhqIJ_T83M0P
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 adultscore=0 spamscore=0 malwarescore=0 phishscore=0
 lowpriorityscore=0 bulkscore=0 priorityscore=1501 impostorscore=0
 clxscore=1011 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030042
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Nov 26, 2026 at 01:14:59PM +0200, Mike Rapoport (Microsoft) wrote:
> set_memory_rwnx() has no users since commit 33bd8d153c33 ("s390: Keep
> inittext section writable").
> 
> Remove it.
> 
> Signed-off-by: Mike Rapoport (Microsoft) <rppt@kernel.org>
> ---
>  arch/s390/include/asm/set_memory.h | 1 -
>  1 file changed, 1 deletion(-)

I'd rather keep it, since it would be useful for execmem_force_rw(), which
is doing set_memory_nx() + set_memory_rw(), which could be replaced with
set_memory_rwnx().

set_memory*() calls are quite expensive on s390 (I guess that's true for all
architectures). Collapsing calls doesn't seem to be the worst idea.

Something like the below maybe?

diff --git a/arch/s390/include/asm/set_memory.h b/arch/s390/include/asm/set_memory.h
index b453dd2d6a8e..580d81324e82 100644
--- a/arch/s390/include/asm/set_memory.h
+++ b/arch/s390/include/asm/set_memory.h
@@ -23,6 +23,7 @@ enum {
 int __set_memory(unsigned long addr, unsigned long numpages, unsigned long flags);
 
 #define set_memory_rox set_memory_rox
+#define set_memory_rwnx set_memory_rwnx
 
 /*
  * Generate two variants of each set_memory() function:
diff --git a/include/linux/set_memory.h b/include/linux/set_memory.h
index 27c32fbabfec..0bbdb63a406d 100644
--- a/include/linux/set_memory.h
+++ b/include/linux/set_memory.h
@@ -100,6 +100,30 @@ static inline int set_memory_rox(unsigned long addr, int numpages)
 }
 #endif
 
+#ifndef set_memory_rwnx
+/**
+ * set_memory_rwnx - make a kernel mapping writable and non-executable
+ * @addr: page aligned start of the kernel virtual address range
+ * @numpages: number of pages in the range
+ *
+ * The mapping is made non-executable before it is made writable so that it is
+ * never writable and executable at the same time. A failure may leave the range
+ * non-executable but not writable.
+ *
+ * Flushes the TLB for the range.
+ *
+ * Return: 0 on success, negative error code on failure.
+ */
+static inline int set_memory_rwnx(unsigned long addr, int numpages)
+{
+	int ret = set_memory_nx(addr, numpages);
+
+	if (ret)
+		return ret;
+	return set_memory_rw(addr, numpages);
+}
+#endif
+
 #ifndef CONFIG_ARCH_HAS_SET_DIRECT_MAP
 /**
  * set_direct_map_invalid_noflush - remove pages from the direct map
diff --git a/mm/execmem.c b/mm/execmem.c
index 349cadd87486..16d795097878 100644
--- a/mm/execmem.c
+++ b/mm/execmem.c
@@ -118,13 +118,8 @@ static int execmem_force_rw(void *ptr, size_t size)
 {
 	unsigned int nr = PAGE_ALIGN(size) >> PAGE_SHIFT;
 	unsigned long addr = (unsigned long)ptr;
-	int ret;
 
-	ret = set_memory_nx(addr, nr);
-	if (ret)
-		return ret;
-
-	return set_memory_rw(addr, nr);
+	return set_memory_rwnx(addr, nr);
 }
 
 int execmem_restore_rox(void *ptr, size_t size)

