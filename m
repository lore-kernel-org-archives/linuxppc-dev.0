Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29266606A333
	for <linuxppc-dev@archiver.kernel.org>; Mon, 21 Dec 2026 14:32:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=Ca7qDQ1+
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jtLLg5MHMz3bgq;
	Tue, 22 Dec 2026 01:32:11 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797863531;
	cv=none; b=F0WB8bmDj4jXHkcC8v9P1A6tcRevqC4wkGbkgKzOfCwegg+a+CGCqrzJKjosy+pHinZeCAFbckRi5MgFlUcOYhchG3KSlKitOAwcJe9VgRFYsTQm6cvKAsXHKjA3XFU4CPYOCivb3ONR2pSZWKHKlU8XuQS296Xw+oEQwubeKBk/81ifycALejV1BSVCB1X/PZBq2WpyPKfi/YM9vilQKdeCN+NDlvqfINKNUCCpHUq1fIHngZpVjG9z6WHPtsBnIr6cqdp6yFGKxImcsM3lJHeOJlOIlGYFed1EOcMEGvuZbM8YhfL90NuJPaXUXvFEg29SJA99p1yGW3Df91T1xA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797863531; c=relaxed/relaxed;
	bh=frm+I7hiTOdUNcRSwZGzaWxR99V92XIYBIh2Bw6o+ZQ=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=Tq87TQ/deLpplHzd5/qfIDGPNr+sqtFlBsBN0YjjDeTlWeP1lGgnsMURRDF56mZNFuMIoQK0eYIeVwfFef+jUdyZN932KiaPwn9IhQByqRIKIqN4ZA4a7COtc5L5+Hd0GDbt8/wpl3yZSAtinWitFZ5QzKFgFDY2JpuJhKusZR2dt5ZE7EsvTuStqwhEswW4vxmu0OFUpkOPRGAB3stYu/gFtAgTQDYTGMHc9VSMWljyWbxXLzABNblZJt3kPVzj1OqCe1Vof+p5xLAX+3XSSbwDMPf3D0CiT9TwDYNF5/XdU3Ifg8HI5notLF3FFZfjR+kz+37Ojfyl8JOKReOccA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com; dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=Ca7qDQ1+; dkim-atps=neutral; spf=pass (client-ip=148.163.156.1; helo=mx0a-001b2d01.pphosted.com; envelope-from=nnmlinux@linux.ibm.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.ibm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=Ca7qDQ1+;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.ibm.com (client-ip=148.163.156.1; helo=mx0a-001b2d01.pphosted.com; envelope-from=nnmlinux@linux.ibm.com; receiver=lists.ozlabs.org)
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jtLLg0Rdxz3bTj
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 22 Dec 2026 01:32:10 +1100 (AEDT)
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLBUHUU1561421;
	Mon, 21 Dec 2026 14:31:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=frm+I7hiTOdUNcRSw
	ZGzaWxR99V92XIYBIh2Bw6o+ZQ=; b=Ca7qDQ1+NsTx9bESvHvyJrA1gNKSUOWij
	MCTBoBQ9L4g2Qb5DOMJdm3KcjzrD3XWT0MAMX0gMLVYId/XhdPiVNcIr010fp7oA
	0N/mm9P+nXlXaX/wr4fdUpOVFr9Pg6BrhqpSIDj6sQqJ8Ad5o2otQ3T2sEWQ9BZZ
	8acmW1oJSCcRfEubvQwmuN79+sgZikI/YCpOXphKmtYBRVH8/yHq8XDfuak/+OW8
	CGf7VwS4VTrOT0eIIM189/kabGaHJv3xTStjFYKfUF6tI0PkhBDLMNAL1642m89b
	RL344C5yymEfYoicKSMRCCtw1A2RB4JGnmhasEkLC+AOnSDrl6FkA==
Received: from ppma12.dal12v.mail.ibm.com (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jnkp5150k-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 21 Dec 2026 14:31:58 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
	by ppma12.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLBYNLu3214373;
	Mon, 21 Dec 2026 14:31:57 GMT
Received: from smtprelay05.dal12v.mail.ibm.com ([172.16.1.7])
	by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jp48pw9st-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 21 Dec 2026 14:31:57 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (smtpav04.dal12v.mail.ibm.com [10.241.53.103])
	by smtprelay05.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BLEVugJ23397056
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 21 Dec 2026 14:31:56 GMT
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id B862E58063;
	Mon, 21 Dec 2026 14:31:56 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 325A958066;
	Mon, 21 Dec 2026 14:31:48 +0000 (GMT)
Received: from Narayanas-MacBook-Pro.ibm.com (unknown [9.39.20.4])
	by smtpav04.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Mon, 21 Dec 2026 14:31:47 +0000 (GMT)
From: Narayana Murty N <nnmlinux@linux.ibm.com>
To: David Matlack <dmatlack@google.com>, Alex Williamson <alex@shazbot.org>
Cc: Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
        Randy Dunlap <rdunlap@infradead.org>,
        Nathan Chancellor <nathan@kernel.org>,
        Nick Desaulniers <ndesaulniers@google.com>,
        Bill Wendling <morbo@google.com>,
        Justin Stitt <justinstitt@google.com>,
        Vipin Sharma <vipinsh@google.com>,
        Raghavendra Rao Ananta <rananta@google.com>,
        Alex Mastro <amastro@fb.com>, Sean Christopherson <seanjc@google.com>,
        Jason Gunthorpe <jgg@ziepe.ca>, Rubin Du <rubind@nvidia.com>,
        Josh Hilke <jrhilke@google.com>,
        Shivaprasad G Bhat <sbhat@linux.ibm.com>,
        Harsh Prateek Bora <harshpb@linux.ibm.com>, kvm@vger.kernel.org,
        linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-kselftest@vger.kernel.org, llvm@lists.linux.dev,
        linuxppc-dev@lists.ozlabs.org
Subject: [PATCH 01/15] vfio: selftests: Fix 64-bit assertion format specifiers
Date: Mon, 21 Dec 2026 20:00:55 +0530
Message-ID: <20261221143109.90438-2-nnmlinux@linux.ibm.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261221143109.90438-1-nnmlinux@linux.ibm.com>
References: <20261221143109.90438-1-nnmlinux@linux.ibm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzNSBTYWx0ZWRfXzp4fn79Sybgc
 vIgCUnvH2jO92WVftAW0zCgFEJUJWmU9wY2A/8WqiMKA6t2osfXlfPCwsObDAt8yM28JNRK4AiZ
 g4jX3mXZS5QaaTsJb6eJJ8f3hZoCBmc=
X-Proofpoint-GUID: SpZMSr7cLGDqmRXn3VKPiZItxtUBr8jL
X-Proofpoint-ORIG-GUID: -eOXCwpeEmUZG-6rEJEqw2--jpov0uTB
X-Authority-Analysis: v=2.4 cv=ccZHPXDM c=1 sm=1 tr=0 ts=6b29385f cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=iQ6ETzBq9ecOQQE5vZCe:22 a=VnNF1IyMAAAA:8 a=pwe5wRbZjYsKWlS6fhEA:9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzNSBTYWx0ZWRfX92RX1aHaRCg6
 R8Tk7AHMI5Sb73bI/nRHcJdXTcwtuTBKMEtPib7aBxLb/5nnUaL8oDtwQMKKS0Ah7AJWayg+3P9
 QY6Ihps10GNUF/2lhLUKOCrJzNek/xca9bRwgkU4Rj704Z9b3/FsayXcr8iJAGOGX6fsED+K4sk
 YTZzB4cH7qJId0ummom3CIMCzs/k4Ft4j/6BW/sPLuZBJs/3NjNniITW2SJuR8bAtDbdKb/9Wed
 6P9h9VCDPKW6QgK5sR5iwTM4IKND9w3/xPXH4RxxRtyG0tSRN2y/uZ73nLic1KbZzNTCi30nGJ0
 +opHAlqdIGgI64CMg5LhQSxmkW+iMX+zNI2EvKRLE7AjHmaYRYNX7asVEMe6jlcVLxjvwaW8xE5
 kpok/yjj9GmNnpYNhygE/pOnxHGAg/zDkhvzwOeJvw+TF6SE37GyoEm3HciMZWAkuOCkiiUaS91
 jqw8LleJuCQWqAfLalQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 bulkscore=0 adultscore=0 impostorscore=0 priorityscore=1501
 phishscore=0 clxscore=1011 malwarescore=0 spamscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210035
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The VFIO_ASSERT_*() macros print their operands with %#lx after casting
them to u64. u64 is unsigned long long on some architectures, which
makes the compiler warn about the mismatch.

Cast the operands to unsigned long long and print them with %#llx.

Signed-off-by: Narayana Murty N <nnmlinux@linux.ibm.com>
---
 tools/testing/selftests/vfio/lib/include/libvfio/assert.h | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/tools/testing/selftests/vfio/lib/include/libvfio/assert.h b/tools/testing/selftests/vfio/lib/include/libvfio/assert.h
index 9fff88f6e4e1..9c3b14ba0f78 100644
--- a/tools/testing/selftests/vfio/lib/include/libvfio/assert.h
+++ b/tools/testing/selftests/vfio/lib/include/libvfio/assert.h
@@ -24,8 +24,9 @@
 										\
 	fprintf(stderr, "%s:%u: Assertion Failure\n\n", __FILE__, __LINE__);	\
 	fprintf(stderr, "  Expression: " #_lhs " " #_op " " #_rhs "\n");	\
-	fprintf(stderr, "  Observed: %#lx %s %#lx\n",				\
-			(u64)__lhs, #_op, (u64)__rhs);				\
+	fprintf(stderr, "  Observed: %#llx %s %#llx\n",				\
+			(unsigned long long)(u64)__lhs, #_op,			\
+			(unsigned long long)(u64)__rhs);			\
 	fprintf(stderr, "  [errno: %d - %s]\n", errno, strerror(errno));	\
 	VFIO_LOG_AND_EXIT(__VA_ARGS__);						\
 } while (0)
-- 
2.54.0


