Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E31B606A31A
	for <linuxppc-dev@archiver.kernel.org>; Tue, 22 Dec 2026 13:39:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=I78eA95t
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jtx6B6rkVz2y2T;
	Wed, 23 Dec 2026 00:38:26 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797946706;
	cv=none; b=oaPaBcs/HfqH2WpRSUJkk3um2OgShTRz+H4M7CHtvSCRhSPdY2V/Wv2tPwyoRYQinEcD3RRbzLqi6ewZIRrii2z1fe9nkZcGuXaJaITwEoiJ8ZZHT7d7nbm0s4dyhLNdUIJ+h+IcX9ln7ZMkYNRbajP0I4jTsSohxtua3YeBa/r+6QNX5/0RKsI3ZJJO/zLstE4VV11SCoWnUhZxAXgeE0iiVAfAW+g1qSmRUFxWXNL/GixYyzoSu9s1OazbKJM6I93mZI0lQhgxlyI3x4JtKZP/l1eXtW/DSAFBbzn6kLuBpOlkcH0CreFmS/TIiuUbvNhAI4RhXWyUW0g4ZbaoxA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797946706; c=relaxed/relaxed;
	bh=Tp54vPMpK6wS9yRQ+JijAjoJIF6MHPT89UFxsh+fjr0=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=Xrzzcl+ZZcFb2vo+lSKPmnk08Ve3Nb3TRKwyXLP4BK10Tf5ih6P48+A3OMlFzghY6+9GNrvYCt+8RwYNC2EjLNKyj/BmY7kt5snwiFYu8LphJgwWLVkyfRx31yLVEI0Blx74pN3zeS/CTdnvcAu5NyJvyWaxUq5icb0no0wLHtMC/PGpEfahk7ySl2A+KOkz/UnQMnKeEk38QpB1G/ekkw2xUU94EFQvDYFh3H93kEkl5PCDrF2wrqb6I4WBgs+A7OtDjwyzn6i+4/Au8XoRTgQc9dGoecd02WFDxDXrUNUhTsy9//1uJo4fx0g6AtENOgUi74VUGxNyPnoof+bKnA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com; dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=I78eA95t; dkim-atps=neutral; spf=pass (client-ip=148.163.156.1; helo=mx0a-001b2d01.pphosted.com; envelope-from=sshegde@linux.ibm.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.ibm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=I78eA95t;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.ibm.com (client-ip=148.163.156.1; helo=mx0a-001b2d01.pphosted.com; envelope-from=sshegde@linux.ibm.com; receiver=lists.ozlabs.org)
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jtx6B2H6jz3bl1
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 23 Dec 2026 00:38:26 +1100 (AEDT)
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMDXcYA585186;
	Tue, 22 Dec 2026 13:38:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=Tp54vPMpK6wS9yRQ+
	JijAjoJIF6MHPT89UFxsh+fjr0=; b=I78eA95t/fcAweZUOpFus/nLK1VcHT9i2
	WCwSFUYsjyigSRRW8JnBDkxTGkhp1bQ39oC5y5qv5tJfWJ1HDkWw3lZYmWBxEkp6
	GMlDa7k9lVRTSTHyWBkcw2sVQtjpq/ibdX/LZLyuvgT5I8SCy8BlI3Yxgsp671AW
	6wd6OnXzjvLciLfTmtq9d9Pre5YFTOZTunRXCnpqVxbPnKgyz3aHHZdKMt3uARxq
	RcKRvlMk9CtrxsWocy+CaA7X5oVPCi5rjFjah6KuzaML1sbv4usB2ycV70iyEQ9e
	oBfPCu4sLtNpRhCqEjc69ArPFPpVzQ9nOuPEY7kbxgZJvsjwzz/rw==
Received: from ppma23.wdc07v.mail.ibm.com (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jqeefjew1-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 22 Dec 2026 13:38:16 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMDYQLT1948917;
	Tue, 22 Dec 2026 13:38:15 GMT
Received: from smtprelay06.dal12v.mail.ibm.com ([172.16.1.8])
	by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jp5rh0uj5-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 22 Dec 2026 13:38:15 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (smtpav03.dal12v.mail.ibm.com [10.241.53.102])
	by smtprelay06.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BMDcDke64881126
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 22 Dec 2026 13:38:13 GMT
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id B8E3358056;
	Tue, 22 Dec 2026 13:38:13 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 90D265803F;
	Tue, 22 Dec 2026 13:38:10 +0000 (GMT)
Received: from li-7bb28a4c-2dab-11b2-a85c-887b5c60d769.ibm.com.com (unknown [9.39.20.174])
	by smtpav03.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Tue, 22 Dec 2026 13:38:10 +0000 (GMT)
From: Shrikanth Hegde <sshegde@linux.ibm.com>
To: maddy@linux.ibm.com, linuxppc-dev@lists.ozlabs.org
Cc: sshegde@linux.ibm.com, christophe.leroy@csgroup.eu,
        linux-kernel@vger.kernel.org, ritesh.list@gmail.com, npiggin@gmail.com,
        mpe@ellerman.id.au
Subject: [PATCH 11/11] powerpc/eeh: Remove unused eeh_addr_cache_print
Date: Tue, 22 Dec 2026 19:07:26 +0530
Message-ID: <20261222133726.206675-12-sshegde@linux.ibm.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261222133726.206675-1-sshegde@linux.ibm.com>
References: <20261222133726.206675-1-sshegde@linux.ibm.com>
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
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Authority-Analysis: v=2.4 cv=d9NgWhjE c=1 sm=1 tr=0 ts=6b2a7d48 cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=U7nrCbtTmkRpXpFmAIza:22 a=VnNF1IyMAAAA:8 a=N8Qx6X2r8MLMmU7sbF8A:9
X-Proofpoint-ORIG-GUID: BwFjlBDMarPyUMaSTIIvEg_yUXeEKp4s
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAzNyBTYWx0ZWRfX6AWJsvxfrDVe
 o1REMbhwA8tJnAhWGeAxNtGOAP8qUkETCKzuBpzGsaeU+QPK/gHtNz+dmjEz7OGHrhyFiJBbk6O
 chgUbmP74I47VOOcq9HHwtjjFCIyHLqjPR7nx0qquHF/cakDFuLae7sroXLTbniPXLr+Tqf/BCT
 LzsvRKKINF89343+GVjyguwCurpf/cH7IaNtnq+fjWhdhC/Baz3HAbL3NCGcI4uzL7fHSOtTBOj
 cpxqq2RoOTbky6u3pgZI5/e6G/yB+eeHHqkBRjjw6HSMUAnZqU39no9rhQehjvkbkQ2qLMp1LQW
 vxLXhwFfTXO4LQLYecfSiHbqOE3Ltr/xkQCVXxApx4uo+Qh18aHKqYolXJxHa1VjbMmJsWirryu
 h7Ip2yOM8ldrtLNUTpwLRTPV/n58R36OjpSju11zg6l6/Pw0mOlJoHX67ljtbEpZFzwyoibXFyC
 9JFnM1ubJUST1O1Ik7w==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAzNyBTYWx0ZWRfX2imm1/XlHSXF
 tPrMnZjuAz4pt/TWw91UNZvzDeQVG+18pdFvE9anC97v1IIPBakYHH3vZqd/Mlj/9jDJ62cdRwl
 6Bz4fE4IUEHeV0Z8SuIAf8phW21C8H0=
X-Proofpoint-GUID: 71MWnxYc5lJoFI4nzKd47pL0Fh45qKvF
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_04,2026-12-22_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 adultscore=0 lowpriorityscore=0 phishscore=0
 suspectscore=0 priorityscore=1501 bulkscore=0 clxscore=1015 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220037
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

eeh_addr_cache_print() is a debugging helper that prints the
contents of the EEH address cache.

eeh_addr_cache_show exists to print based on the debugfs eeh_addr_cache.
One can write the similar code if really needed for debugging.

eeh_addr_cache_print has no callers, even when DEBUG is enabled.
Remove the unused helper.

Signed-off-by: Shrikanth Hegde <sshegde@linux.ibm.com>
---
 arch/powerpc/kernel/eeh_cache.c | 23 -----------------------
 1 file changed, 23 deletions(-)

diff --git a/arch/powerpc/kernel/eeh_cache.c b/arch/powerpc/kernel/eeh_cache.c
index 57e5382f790a..d47b16d057c8 100644
--- a/arch/powerpc/kernel/eeh_cache.c
+++ b/arch/powerpc/kernel/eeh_cache.c
@@ -90,29 +90,6 @@ struct eeh_dev *eeh_addr_cache_get_dev(unsigned long addr)
 	return edev;
 }
 
-#ifdef DEBUG
-/*
- * Handy-dandy debug print routine, does nothing more
- * than print out the contents of our addr cache.
- */
-static void eeh_addr_cache_print(struct pci_io_addr_cache *cache)
-{
-	struct rb_node *n;
-	int cnt = 0;
-
-	n = rb_first(&cache->rb_root);
-	while (n) {
-		struct pci_io_addr_range *piar;
-		piar = rb_entry(n, struct pci_io_addr_range, rb_node);
-		pr_info("PCI: %s addr range %d [%pap-%pap]: %s\n",
-		       (piar->flags & IORESOURCE_IO) ? "i/o" : "mem", cnt,
-		       &piar->addr_lo, &piar->addr_hi, pci_name(piar->pcidev));
-		cnt++;
-		n = rb_next(n);
-	}
-}
-#endif
-
 /* Insert address range into the rb tree. */
 static struct pci_io_addr_range *
 eeh_addr_cache_insert(struct pci_dev *dev, resource_size_t alo,
-- 
2.52.0


