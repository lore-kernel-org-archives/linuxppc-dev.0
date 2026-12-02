Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3434F606A336
	for <linuxppc-dev@archiver.kernel.org>; Wed,  2 Dec 2026 07:42:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=feKLlQ/p
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jfV860gG6z2xNC;
	Wed, 02 Dec 2026 18:41:58 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796197318;
	cv=none; b=J4BHjMIAKoOhzL3LWtzVwYxcXTVALe6ahU6sz4SpbpQ/Pa3fY/GnzwWQnkHGCFYKD0oiayxdXjulPq7GxZPF71ThwwZXUL/QcvLRA9TLqiXb9tAYFtr5xJ0zzm88aEfTDVFqMJzGySqapvZbeK8ZzWD8z4mjkdVBeT+4pqKidB7+VQoBGMh7hAn5U2ah5sx0tZwVIkBipI6vpBtgFd8Ul/KsuxnmSZ90H/4FWfeSBTvydrWZv4lGP9c9taLGeETaF2rbL71xkYjPoqv1yYHKM80TO9kcoHCSa15GGfTgBHoaIYRZo/9QipLLNWU/g8ffer5VKqSqX/30zETwAM0RhA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796197318; c=relaxed/relaxed;
	bh=HE5c6EhbYFAN7xEtw3RLNJyQYQqXm0oLM2JlFaL0E4U=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=Cin/7mTNxaQPm5BUqCoJGAgCyMCD61Li43K9YCQ4PxmsL2g15KvQ8S3tLuBa82AC6/ofgRKxVolXR1fXm/efD9HXnGt5qXvBmL6MDxusMiYEcqhhM5xhzwdz82zG69lHRxTbW0Lmg+fTWz8S5n+wtEpWJGjKHpIjYRNQud35lFvnPmxh3Z1GXpBKXDV9bSnWwP1+2N835XIwh5850wxdazLRJuhXzdkn0zUu4Eb3XD1E6vxH6YLn/DU4s7fuwvrJxl80qYr9JHOkPdikvidu7QcYCYWCkNUPCeYyvM8Zxzcv8q1aFmM9Yiqk8In4wuuSaLAuHumOBFDTbTYw1bI75w==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com; dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=feKLlQ/p; dkim-atps=neutral; spf=pass (client-ip=148.163.156.1; helo=mx0a-001b2d01.pphosted.com; envelope-from=shivangu@linux.ibm.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.ibm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=feKLlQ/p;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.ibm.com (client-ip=148.163.156.1; helo=mx0a-001b2d01.pphosted.com; envelope-from=shivangu@linux.ibm.com; receiver=lists.ozlabs.org)
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jfV852zBjz2xLf
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 02 Dec 2026 18:41:57 +1100 (AEDT)
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B274ipx4034256;
	Wed, 2 Dec 2026 07:41:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=HE5c6EhbYFAN7xEtw
	3RLNJyQYQqXm0oLM2JlFaL0E4U=; b=feKLlQ/pI1Xr7gAV1Oy8PLd+cwXBu7RCT
	xj+QMBPKONHPC+zJsY/Ws1/SBC1cddpf5lSGd1ta+Sy2d/5+3FAwgR+n1XME/wjZ
	l2r0vkoZIRJg5AMvX4/IJSwufo/VX1jxGayhUL0ti5gJHY7kPlR3DRZEfU+N86GJ
	UW6w5S1jw6SjR6BHRgRNCKPwGy2rW9vXabLQH+Ya6CTn6FhCw0vG3kYCP3gcYSRB
	kIkpHm/M2hzSOt6Kxq+irtg0LlLPYBZ20D/AgtUZFwqKuzuhJ7QWUMjZl8c2vYYp
	GHUPlixzoFf0SYzOxj9Y7oca0Xc06zlx4cbNMZq3fn1VOrCoPWWJg==
Received: from ppma23.wdc07v.mail.ibm.com (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4j7pp60m7s-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 02 Dec 2026 07:41:45 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26nFpN3858151;
	Wed, 2 Dec 2026 07:41:44 GMT
Received: from smtprelay01.fra02v.mail.ibm.com ([9.218.2.227])
	by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4ja2uv2gqd-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Wed, 02 Dec 2026 07:41:44 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (smtpav02.fra02v.mail.ibm.com [10.20.54.101])
	by smtprelay01.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B27fc5Z49611070
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 2 Dec 2026 07:41:38 GMT
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 6339A20043;
	Wed,  2 Dec 2026 07:41:38 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id E49E320040;
	Wed,  2 Dec 2026 07:41:30 +0000 (GMT)
Received: from shivang.com (unknown [9.67.68.246])
	by smtpav02.fra02v.mail.ibm.com (Postfix) with ESMTP;
	Wed,  2 Dec 2026 07:41:30 +0000 (GMT)
From: Shivang Upadhyay <shivangu@linux.ibm.com>
To: linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org
Cc: maddy@linux.ibm.com, mpe@ellerman.id.au, npiggin@gmail.com,
        chleroy@kernel.org, ritesh.list@gmail.com, sshegde@linux.ibm.com,
        jpoimboe@kernel.org, peterz@infradead.org, shivangu@linux.ibm.com,
        ardb@kernel.org, will@kernel.org, sv@linux.ibm.com,
        joe.lawrence@redhat.com, song@kernel.org, mingo@kernel.org,
        mbenes@suse.cz
Subject: [PATCH v3 03/11] objtool: Keep the layout of linked objects when writing them back
Date: Wed,  2 Dec 2026 13:10:50 +0530
Message-ID: <20261202074059.899491-4-shivangu@linux.ibm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202074059.899491-1-shivangu@linux.ibm.com>
References: <20261202074059.899491-1-shivangu@linux.ibm.com>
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
X-Proofpoint-GUID: LA1aq2T762saZfJgr5UxEFAblodMjA3A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAzMCBTYWx0ZWRfX9XgVgTJyRB/V
 bdVfcfVymMCc/nV5lh2NXJdeO55yp0hn+aN2Y/rsnb3PHpDz5CpYuXZcr6Wn6hQ0kKLMcOWe7q4
 tPGYaEVtheSCr9jwuy97u7mU368A8N0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAzMCBTYWx0ZWRfX8oeX3M+5cZx3
 4C699CKQ6n5ptPOVHFR1JQLXb0vezH/iFzeNzLv/6h3K09Xp8Acg3tnFFwYZeMcTSw7TQya0bg9
 4BZyD5GHklXJg/bMldeFjz/IH3Q9BL8EV2yGRaveT7y45AoPN866b25M/5VCpscGO6aYZ9BsU6Q
 mMT8gSuoSX7/19azG6/ORwtsPT79Zz7B7997Vp6rE90raxHDZqN0Ba/sF4E4sHQBLCn/BhBy69o
 aCw+Zl46gkUSqNd6s/RUmwAm2j5XcPi8Tr6djkJXnQrIyehEOcbFttuBXVqotAhyf6J6qjpn7lP
 +MTIgQaroRrJrs/R4CynNNzzEEEbCs1BkBQl2fQSQWB9m7sg34RVvezaaU35YRtaGQ0vZhAl3uM
 bGQPrF6PltrYVJgbgMmqTRRxda15U9lW3E8M/e6tT08IKlRh1y4GkAw/vcb7wCKeg+ztBeSHPS6
 5VZCY22EAuvv7eOaYRA==
X-Authority-Analysis: v=2.4 cv=Ae8kjHXG c=1 sm=1 tr=0 ts=6b0fcbb9 cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=U7nrCbtTmkRpXpFmAIza:22 a=VnNF1IyMAAAA:8 a=_XHLp9VMqrTiD8beNOsA:9
X-Proofpoint-ORIG-GUID: 2_wXm3BUqAw2FPEjurVWxAuRHAQvGqsK
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 adultscore=0 spamscore=0 malwarescore=0 phishscore=0
 lowpriorityscore=0 bulkscore=0 priorityscore=1501 impostorscore=0
 clxscore=1011 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020030
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When objtool modifies a file, libelf recomputes section offsets and
rewrites it. That is fine for a relocatable object, but a linked object
has a layout already fixed by the linker: program headers refer to file
offsets, and section contents are what gets loaded. Letting libelf
rearrange that layout corrupts the file.

Set ELF_F_LAYOUT for anything that is not ET_REL so libelf preserves the
existing layout. Objtool only patches bytes in place in that case.

Signed-off-by: Shivang Upadhyay <shivangu@linux.ibm.com>
---
 tools/objtool/elf.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/tools/objtool/elf.c b/tools/objtool/elf.c
index 493cb9f21dde..cb5e9f75a16e 100644
--- a/tools/objtool/elf.c
+++ b/tools/objtool/elf.c
@@ -1250,6 +1250,13 @@ struct elf *elf_open_read(const char *name, int flags)
 		goto err;
 	}
 
+	/*
+	 * A linked object has a layout fixed by the linker (segments etc.);
+	 * don't let libelf rearrange it when writing back.
+	 */
+	if (elf->ehdr.e_type != ET_REL)
+		elf_flagelf(elf->elf, ELF_C_SET, ELF_F_LAYOUT);
+
 	if (read_sections(elf))
 		goto err;
 
-- 
2.56.1


