Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AE6E606A32E
	for <linuxppc-dev@archiver.kernel.org>; Wed,  2 Dec 2026 12:44:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=P4vkMUQa
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jfcrn6zTGz2xSN;
	Wed, 02 Dec 2026 23:44:09 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796215449;
	cv=none; b=oz8Dhv4fmmPTS7oMPSqw4u5jUtTv5+GxdSDMxp3SvAlKVSkDKJFho81AiDaq0CoOJPoNbwvgVXmaWOL9cugRxgKKLBWb9ljmEj4HnShcR4TqntuEp0W5k1B8KfWq30rcyCOEjcs433wooG7PXjn1Pny/AYM28R3f1nCHIr/GNToYWyQimHW8RKNg5W8sOj+i3WAJnokNCMa5PFfb2vEu135OXiDJn0gsUALniLSC2xLRYYH1QuTRJU7Mq7GAUS8BKzRrf2OIohf1o1EjFFozSSQOyLOaz9A1KVEtNkk4u3/I9Fi1v/aY/brg5EvtkMemhDbqZ+sM24XGcngnLAa8Lw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796215449; c=relaxed/relaxed;
	bh=8HsqVQZMAe2fTDJpOY6r5gAKuv1P4tcUYUijV5jPsFc=;
	h=From:To:Cc:Subject:Date:Message-Id:MIME-Version; b=IaFyIjG9OsM6VGTqKCmJ/e93pZ6ZFeaTX2RTEivOjONhWn0YomeiZoa7oKoI+4CSNG6cVkI7nXhfQXwSkUWSLuHP7zsBMHAmph7jopAEmESty02nXmUmvClDoVm5KizmIKEbNbyq5zv6Fk/nSlL/XkqeuYUBee5DEtciaZqFcCx78HJ7BxI8YmNp/RCH1RKb79SGdj6h4bND1NazdxQ3eaLFAQ2D/rhp25KHrw8PXUI6VM+0Q3pfgeO3sdo5ig8NYI2eWUuh7yHwVR2ZVU6JpEqwisxPtdyMDL8nnjQVI8DLfvqjfqq3cj/HzVpwUvgvYJt8rI9iGlHHcmq119gaFw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com; dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=P4vkMUQa; dkim-atps=neutral; spf=pass (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=atrajeev@linux.ibm.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.ibm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=P4vkMUQa;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.ibm.com (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=atrajeev@linux.ibm.com; receiver=lists.ozlabs.org)
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jfcrm0p32z2xRm
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 02 Dec 2026 23:44:07 +1100 (AEDT)
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2AM8oC233491;
	Wed, 2 Dec 2026 12:43:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=pp1; bh=8HsqVQZMAe2fTDJpOY6r5gAKuv1P4tcUYUijV5jPs
	Fc=; b=P4vkMUQaj437oCEdckR9jLHt1CNnWl2/Ap6OvpfswUe83UBUig/9i4Hpt
	X/g9F4lnu4YmFhhk9nhXUoe8SHvoDkJ0BA5MI+qL1V2PK2bILtWwy2HnDYHP7zVp
	zpT43xTF6EFl+Aw19XhwjYPZxXwMQPDccSJ98txbwutCZc6T2+lb01R3VFnz2ekO
	kpAlg3hMGPBvWioCE/usc71Mp5Q8H3ETPmXGe6Ppf9tZqdZaoapMR70FYuYV9FVG
	Lrc3+GpZMGKpdwWmlkPVlwBqXtIsx1LHkJ9SbUYiUg+RBVVYG9whdOJdzm13qT0g
	1mDOPNU+b7QlT9P0cto57sZ7LiHEQ==
Received: from ppma23.wdc07v.mail.ibm.com (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4j7pku9jxd-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 02 Dec 2026 12:43:50 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2BXDus3858151;
	Wed, 2 Dec 2026 12:43:50 GMT
Received: from smtprelay02.fra02v.mail.ibm.com ([9.218.2.226])
	by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4ja2uv3fvm-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Wed, 02 Dec 2026 12:43:50 +0000 (GMT)
Received: from smtpav06.fra02v.mail.ibm.com (smtpav06.fra02v.mail.ibm.com [10.20.54.105])
	by smtprelay02.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B2ChkbA54067588
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 2 Dec 2026 12:43:46 GMT
Received: from smtpav06.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id F0F2C2004B;
	Wed,  2 Dec 2026 12:43:45 +0000 (GMT)
Received: from smtpav06.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 5A77520040;
	Wed,  2 Dec 2026 12:43:42 +0000 (GMT)
Received: from localhost.localdomain (unknown [9.39.21.253])
	by smtpav06.fra02v.mail.ibm.com (Postfix) with ESMTP;
	Wed,  2 Dec 2026 12:43:42 +0000 (GMT)
From: Athira Rajeev <atrajeev@linux.ibm.com>
To: acme@kernel.org, jolsa@kernel.org, adrian.hunter@intel.com,
        james.clark@linaro.org, tmricht@linux.ibm.com, maddy@linux.ibm.com,
        irogers@google.com, namhyung@kernel.org, bradley.morgan@linux.dev
Cc: linux-perf-users@vger.kernel.org, linuxppc-dev@lists.ozlabs.org,
        atrajeev@linux.ibm.com, hbathini@linux.vnet.ibm.com,
        tejas05@linux.ibm.com, tshah@linux.ibm.com, sashiko-bot@kernel.org
Subject: [PATCH V2 1/2] perf disasm powerpc: Don't use a string literal as the instruction name
Date: Wed,  2 Dec 2026 18:13:36 +0530
Message-Id: <20261202124337.10434-1-atrajeev@linux.ibm.com>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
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
X-Authority-Analysis: v=2.4 cv=KZZHIgYD c=1 sm=1 tr=0 ts=6b101287 cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=f4IBbExLPEGgho8q:21 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=RzCfie-kr_QcCd8fBx8p:22 a=VwQbUJbxAAAA:8
 a=VnNF1IyMAAAA:8 a=ACtSHrE6y_D2awW9wAIA:9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA1MCBTYWx0ZWRfX/2R3iwtPb5ic
 yCp5UqxFTICEHo4Kh6vO9QLyJNvm+0kRGahvQKGtpSYoXrCavQlvwwWc9GYDb9DXIKOJ+pDrzck
 T6XaTQN3E2FDQbX6LHcLCdlHyd14XRzCIJLTy7h9TIwFSFLpw6Sk+I4t7AH5X/Xb+Qpfrf6GEjA
 6/fOfGJsXWhL0CXSZkhDdW4SwQujT5ojK2ebtONz7ceCQzST1ZWhD/yuc6s24yyizXKLEb/0rNR
 /rgj12Y9n0PaB8Es+PQ+gETn406+MXZrwFJajXaUmSkOMnJQapNpagCJxBoZIRZzTSHd7Ca302L
 N+bbmFzYWnxGC428SW5nVH8oo/0YZAbw/ywq4qTpSxLUUTeSn1VUOPCXZMqXt+U6JFFM/X41tIW
 cGnqYbvftuvAHwmYaJVYD8X9cIgYa5rLEsXQGp+nRzAvNeKe0RUGC9D8o3Y9NbE1cNJJmizMjjK
 OJrmXuRP+PXGJXcx+tg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA1MCBTYWx0ZWRfXzgXbDIJEblaz
 HyTwYAw4J3RESMX90rPOu9ygMy//uP8pdYawQyLycIJE3hnai5UOvno61/GWSod945IL86JHwJC
 3H7xkKejw5gWuzkmHX3kv2ZU+idzyB4=
X-Proofpoint-ORIG-GUID: tHuIjREKkNhzOknjKejcjgooBDrymcgF
X-Proofpoint-GUID: myWq1S9Ya-WDoSJm19du-RTJtfnE9slb
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 malwarescore=0 adultscore=0 spamscore=0
 suspectscore=0 lowpriorityscore=0 priorityscore=1501 clxscore=1011
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020050
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When the disassembler isn't used, disasm_line__parse_powerpc() sets the
instruction name to the string literal "".  That name is owned by the
disasm_line. disasm_line__free() does zfree(&dl->ins.name), and
check_ppc_insn() replaces it with a strdup()ed name when the raw
instruction is a memory or arithmetic one.

For instructions that check_ppc_insn() doesn't name, the literal is
passed to free(), which will make glibc abort with "free(): invalid
pointer".

Use a heap allocated empty string instead, so the name is always
something that can be freed.  This also allows check_ppc_insn() to free
the previous name before replacing it, which is done in a follow up
patch to avoid leaking it.

Fixes: 06dd4c5a561c ("perf annotate: Add disasm_line__parse() to parse raw instruction for powerpc")
Reported-by: sashiko-bot@kernel.org
Signed-off-by: Athira Rajeev <atrajeev@linux.ibm.com>
---
Changelog:
V2 : This is a new update in V2 to address issue
reported by Sashiko during review. disasm_line__parse_powerpc()
sets the instruction name to string literal "" which could trigger
invalid free() at later point

 tools/perf/util/disasm.c | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/tools/perf/util/disasm.c b/tools/perf/util/disasm.c
index 5b9bc94be55e..a1787a9c4bfd 100644
--- a/tools/perf/util/disasm.c
+++ b/tools/perf/util/disasm.c
@@ -908,10 +908,17 @@ static int disasm_line__parse_powerpc(struct disasm_line *dl, struct annotate_ar
 	if (name_raw_insn[0] == '\0')
 		return -1;
 
-	if (disasm)
+	if (disasm) {
 		ret = disasm_line__parse(name, namep, rawp);
-	else
-		*namep = "";
+	} else {
+		/*
+		 * The name is freed in disasm_line__free() and may be replaced
+		 * by check_ppc_insn(), so it must be heap allocated.
+		 */
+		*namep = strdup("");
+		if (*namep == NULL)
+			return -1;
+	}
 
 	tmp_raw_insn = strndup(name_raw_insn, 11);
 	if (tmp_raw_insn == NULL)
-- 
2.52.0


