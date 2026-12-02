Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77F57606A33A
	for <linuxppc-dev@archiver.kernel.org>; Wed,  2 Dec 2026 17:21:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=BkzwWUb7
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jfl0R1Jjlz3bmk;
	Thu, 03 Dec 2026 04:21:11 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796232071;
	cv=none; b=gUs1LjBG6VFjNaPGpDGzFe9XDx6gH+YIl65SGZVMSY85YibdMj1T1KXpKnSKxhk0uTIoq/VxzBBFQC/evfRZCV2v42ahnDZhqt6kfZiFspmD79G16bFB+L35oi8d1ne38AsJtmo641WobqW4Jp6R2HYysnBG8GwCWWW+U9Ea77zn9R/sXFgMRYHNVtoN+HtKY0hzcsote1JtdVd54cavYa4Obh7hsW2+tVJEC9yFwQ1nX06UB8XTWC7KX0idiW+yNvnZMuU3Ewcx/YyTPVET4OwAhOkSFtbVPdAhyuIh+KOAOMI+KEVimEfzN6GDcAhN/xZ4xqGOC0HBot/S2WUpUw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796232071; c=relaxed/relaxed;
	bh=XCGLzhj4cHdm2MdAGVAHHjuMZiWwMcC5nda9IkSnlZw=;
	h=From:To:Cc:Subject:Date:Message-Id:MIME-Version; b=H0Qo+rDf/s/2xa33UB+2Z5L2Md4WBfJl5S4BygD0BS3TswIql4I/h73U+TtANzHpiOP1Z//Dktk6awVCAq3mRT5CskQII1CC79VraB6zQW7cMLG2h+3R79u3IfT0A903PJ+Ur3nn3xT05ZTd5wl9ED4pObjfn0cC8UCf+H8ygk6c8ifsGnzkMLzVVtt4t/7xe3Cga/Tx7f5m7eR+1Nc5wSRIr2piMJg6z23D+xFuVyuR5kW9Co2axrrF6+5UwDasG4pOF49R1V32OvZdiH7GzRnAZJ1p5o5lovudyLQqop6bjvRdEYTQP/wSZPUWifWsr/uM/VWHFvGoA55cxV7ujg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com; dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=BkzwWUb7; dkim-atps=neutral; spf=pass (client-ip=148.163.156.1; helo=mx0a-001b2d01.pphosted.com; envelope-from=atrajeev@linux.ibm.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.ibm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=BkzwWUb7;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.ibm.com (client-ip=148.163.156.1; helo=mx0a-001b2d01.pphosted.com; envelope-from=atrajeev@linux.ibm.com; receiver=lists.ozlabs.org)
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jfl0Q1by6z3bmR
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 03 Dec 2026 04:21:09 +1100 (AEDT)
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2H4gqJ1069633;
	Wed, 2 Dec 2026 17:21:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=pp1; bh=XCGLzhj4cHdm2MdAGVAHHjuMZiWwMcC5nda9IkSnl
	Zw=; b=BkzwWUb7KXmJ/tOP62ZIqkLSrVXBAKxEIZOvl0EQgj5sQJNrvRUBKyEYy
	6kXKbbPmGgI1V1kqfh5r7LIL0ulz2RS/1qFEjAlq9FGL5jNX+5VFSZRzA4mjrBqQ
	i5Rr0TzCLBHK5/H6XOvKcLM044qf4jKRf7nNh2H1F1bUC6X6wvHzZmbEBCgwCJL2
	vb7OO/fvutKH/DJO7BB3pXNdmKZdb0A7kt6SPe0/5RyMYqN2qpz20PC5HfVtVPYW
	C3H2L9zOCZBgX4lSMUW1wuKLnU/xwwPwlL630pi4BCXzLW0VJhujDhHGVkGYXJTa
	KPs+Qkw7tRRsVKJtbrIn7rsOU2QaQ==
Received: from ppma23.wdc07v.mail.ibm.com (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4j7pp6324v-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 02 Dec 2026 17:21:01 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2H4HgL343414;
	Wed, 2 Dec 2026 17:21:00 GMT
Received: from smtprelay04.fra02v.mail.ibm.com ([9.218.2.228])
	by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4ja2uv4en8-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Wed, 02 Dec 2026 17:21:00 +0000 (GMT)
Received: from smtpav06.fra02v.mail.ibm.com (smtpav06.fra02v.mail.ibm.com [10.20.54.105])
	by smtprelay04.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B2HKt0728246702
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 2 Dec 2026 17:20:56 GMT
Received: from smtpav06.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id CFFCF20049;
	Wed,  2 Dec 2026 17:20:55 +0000 (GMT)
Received: from smtpav06.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 233E920040;
	Wed,  2 Dec 2026 17:20:52 +0000 (GMT)
Received: from localhost.localdomain (unknown [9.39.21.253])
	by smtpav06.fra02v.mail.ibm.com (Postfix) with ESMTP;
	Wed,  2 Dec 2026 17:20:51 +0000 (GMT)
From: Athira Rajeev <atrajeev@linux.ibm.com>
To: acme@kernel.org, jolsa@kernel.org, adrian.hunter@intel.com,
        james.clark@linaro.org, tmricht@linux.ibm.com, maddy@linux.ibm.com,
        irogers@google.com, namhyung@kernel.org, bradley.morgan@linux.dev
Cc: linux-perf-users@vger.kernel.org, linuxppc-dev@lists.ozlabs.org,
        atrajeev@linux.ibm.com, hbathini@linux.vnet.ibm.com,
        tejas05@linux.ibm.com, tshah@linux.ibm.com, sashiko-bot@kernel.org
Subject: [PATCH V3 1/2] perf disasm powerpc: Don't use a string literal as the instruction name
Date: Wed,  2 Dec 2026 22:50:47 +0530
Message-Id: <20261202172048.99786-1-atrajeev@linux.ibm.com>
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
X-Proofpoint-GUID: 9IawdOqYht1kSauS82vlFv8gmhaLUFPQ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA2OCBTYWx0ZWRfX2efYcWvQj7G+
 fYe0zQfzFx9/ZzBsUXnJJLVM8ntr8ZJaP/aJPmSj69T6j+iLXRSZytDidII1FDTAosOKUFPERST
 6yZFg3lGOjltagocUX9jpRlW6EBd5g8=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA2OCBTYWx0ZWRfX4CHFR1oFJu1Z
 zusdwSFxSjfdtJtbiimZJRqUtYzx/Jf8UzYbtBhAcXXlc+OJoil2RVnbedr36m+VThzZYQcJSJs
 4BeJJ5PT2j80Qm6v3i/a2g2n1vPI34qGMOUhBEBlA9ehFum1or0htgRU+5C1RwqxSe1tdLXsXoG
 DxXodgR+3BNJ6Z2JQcXmazT4wXOZPSYGbX9DkuS4K0P0uayeHvB2b+du1yVzILAIYHwy5KtZZU/
 3r6qAMTeg0I27R7Wd7rfibHXGJqTCzQA+URwjjZJvivqhzgjX8hshInWBUyC06JIaMCBPZxJTSR
 c3VyavkFv89HLTeNqgKc4fwWBlglWgddOobTjPlRd79ZL3BhAMif++gsolfQPN7uiqcy/SAsPDr
 UT8KyKP0cxCLT2SzqhKZ1C3JgQeSC338L2Qjx3HqCtMi0BPLhhnrnHYU4Z82hbUUnH+2D5uZpBq
 r2C8sopM5xM8m5e/oPg==
X-Authority-Analysis: v=2.4 cv=Ae8kjHXG c=1 sm=1 tr=0 ts=6b10537d cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=f4IBbExLPEGgho8q:21 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=U7nrCbtTmkRpXpFmAIza:22 a=VwQbUJbxAAAA:8
 a=VnNF1IyMAAAA:8 a=RSsrspnsNDbEDGXZRGgA:9
X-Proofpoint-ORIG-GUID: rRHaYYFzOnXuaXAHjpYF71DgReOQzIQE
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_04,2026-12-02_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 adultscore=0 spamscore=0 malwarescore=0 phishscore=0
 lowpriorityscore=0 bulkscore=0 priorityscore=1501 impostorscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020068
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When the disassembler isn't used, disasm_line__parse_powerpc() sets the
instruction name to the string literal "".  That name is owned by the
disasm_line: disasm_line__free() does zfree(&dl->ins.name), and
check_ppc_insn() replaces it with a strdup()ed name when the raw
instruction is a memory or arithmetic one.

For instructions that check_ppc_insn() doesn't name, the literal is
passed to free(), which makes glibc abort with "free(): invalid
pointer".

Use a heap allocated empty string instead, so the name is always
something that can be freed.  This also allows check_ppc_insn() to free
the previous name before replacing it, which is done in a follow up
patch to avoid leaking it.  Also free *namep if strndup() fails during
raw instruction parsing to avoid leaking it on error.

Fixes: 06dd4c5a561c ("perf annotate: Add disasm_line__parse() to parse raw instruction for powerpc")
Reported-by: sashiko-bot@kernel.org
Signed-off-by: Athira Rajeev <atrajeev@linux.ibm.com>
---
Changelog:
V3 : Free *namep (dl->ins.name) if strndup() fails to avoid leaking
     it on error (reported by Sashiko).
V2 : Use strdup("") instead of string literal "" in
     disasm_line__parse_powerpc() so disasm_line__free() does not
     trigger an invalid free() (reported by Sashiko).

 tools/perf/util/disasm.c | 17 +++++++++++++----
 1 file changed, 13 insertions(+), 4 deletions(-)

diff --git a/tools/perf/util/disasm.c b/tools/perf/util/disasm.c
index 5b9bc94be55e..169fc5acbfc5 100644
--- a/tools/perf/util/disasm.c
+++ b/tools/perf/util/disasm.c
@@ -908,14 +908,23 @@ static int disasm_line__parse_powerpc(struct disasm_line *dl, struct annotate_ar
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
-	if (tmp_raw_insn == NULL)
+	if (tmp_raw_insn == NULL) {
+		zfree(namep);
 		return -1;
+	}
 
 	remove_spaces(tmp_raw_insn);
 
-- 
2.52.0


