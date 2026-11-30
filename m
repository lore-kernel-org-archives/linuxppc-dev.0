Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 226C2606A331
	for <linuxppc-dev@archiver.kernel.org>; Mon, 30 Nov 2026 07:03:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=LCP8/Zx2
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jdFNt1t8lz2xlP;
	Mon, 30 Nov 2026 18:03:42 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796022222;
	cv=none; b=H0v+Y3bzs62+hz91OL+jpNjHSlboZGrPv3t5oyl/oJORwKR+yMmbUj+0tnIeRcwgXisOarFLC1PLNmzO4BJf1BjdBB0TQE4KfQNGBM3uAPVfRtjkYZ9zJ8tvAwMRy52HqYkYCvUbLs/SrLucH9RG3LyLwWZFuOEUNsemcEIzG0M3LXGb/9WHYt5OSW1IQBJUDQFjtK/raByAHHRoQVkmDoIwTkPs6Imt6WXBewrnnLoghh5PHnzyeJrHxLoArtrIqK/y2HuC3KUn+QjYL0S0az6ZSV4H98M9D5BuWOGHtqvxwPYXoCy7Qvk420ePR0CHlhWkotyJOseX8PtFsTYpxQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796022222; c=relaxed/relaxed;
	bh=wEr6R+duqW9IevVEavNBDwUVJHDiozi3GJcAdNMNOSU=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version; b=AzsdtMeS+DyBoTewl10W315h/FV86x2YNGDIJikJxU3weA+3HtEysACGff6i83xNVDF48WhDfPGyZDn4ZIeK3gDwa3gXrXDm6ZDOYXXOXtn7+06jaoW3sHXokUbtUwhNmGUEI2jLnxln6vMSOzGNxAj7yDaL50wlZSQYfO4XXHtKEBn6aRLHgeMEvV8MN4cnOuAuddUdq+gnKE6nSf+eopVnRseu9Xzkzvdj9Q9dgYDxmkLRlbUh/fShSFBVOcxAgQ3k6hd0ZPeIUuJwypN4TOCHSrJ/4tcbfEhQoV8ycxFJLu3MUvKa5vuoye74P0P+kq9D1qf/CXvUkojnw91b9A==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com; dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=LCP8/Zx2; dkim-atps=neutral; spf=pass (client-ip=148.163.156.1; helo=mx0a-001b2d01.pphosted.com; envelope-from=shivani@linux.ibm.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.ibm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=LCP8/Zx2;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.ibm.com (client-ip=148.163.156.1; helo=mx0a-001b2d01.pphosted.com; envelope-from=shivani@linux.ibm.com; receiver=lists.ozlabs.org)
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jdFNs0r64z2xNT
	for <linuxppc-dev@lists.ozlabs.org>; Mon, 30 Nov 2026 18:03:40 +1100 (AEDT)
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU5YZGe690743;
	Mon, 30 Nov 2026 07:03:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=pp1; bh=wEr6R+duqW9IevVEavNBDwUVJHDiozi3GJcAdNMNO
	SU=; b=LCP8/Zx2CCjDMzz5PTIAY1RjRCQ5OajFRfXBuHj09Ye01d02YHbLYoTor
	YmocEhnBRTIP9oozssQgI72Nn8Z+VSirUJhDxNd+vWF9c7xOBjh2ElNqCzXPuf6O
	lkxyVMnRMBrj90rvEUfgEVlmOsjORPI820lCSwid5lMcGeL00gyUMMuxTOKPJgFK
	rSsnWJ+4Az6mDBZmFnwA2h3T4oCqYrPWjgnomk5ld1JMolmwvGUQ0rDzFjapvIJ2
	AyBdkweV2qf5fJl0bA9IBI2V52fceBrnIFB0vbV0c/jX5bZOAldTwgOqSpuL91Ak
	24sIF5jEFo68X5AN81MUtE2owkC3A==
Received: from ppma23.wdc07v.mail.ibm.com (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4j7pmsxka2-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 30 Nov 2026 07:03:16 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU5JO8w634116;
	Mon, 30 Nov 2026 07:03:15 GMT
Received: from smtprelay07.fra02v.mail.ibm.com ([9.218.2.229])
	by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4j8asgktx8-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 30 Nov 2026 07:03:15 +0000 (GMT)
Received: from smtpav07.fra02v.mail.ibm.com (smtpav07.fra02v.mail.ibm.com [10.20.54.106])
	by smtprelay07.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6AU73BFJ49283360
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 30 Nov 2026 07:03:11 GMT
Received: from smtpav07.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 952112004B;
	Mon, 30 Nov 2026 07:03:11 +0000 (GMT)
Received: from smtpav07.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 2355820040;
	Mon, 30 Nov 2026 07:03:09 +0000 (GMT)
Received: from li-1f41034c-3387-11b2-a85c-e9b9dc24f310.bl1-in.ibm.com (unknown [9.123.2.4])
	by smtpav07.fra02v.mail.ibm.com (Postfix) with ESMTP;
	Mon, 30 Nov 2026 07:03:08 +0000 (GMT)
From: Shivani Nittor <shivani@linux.ibm.com>
To: linuxppc-dev@lists.ozlabs.org
Cc: maddy@linux.ibm.com, hbathini@linux.ibm.com, chleroy@kernel.org,
        ast@kernel.org, daniel@iogearbox.net, andrii@kernel.org,
        eddyz87@gmail.com, shuah@kernel.org, bpf@vger.kernel.org,
        linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH 1/2] powerpc/bpf: Support indirect calls to BPF subprograms
Date: Mon, 30 Nov 2026 12:33:06 +0530
Message-ID: <20261130070307.126765-1-shivani@linux.ibm.com>
X-Mailer: git-send-email 2.55.0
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
X-Proofpoint-ORIG-GUID: JOLp6SV0e8IOevKO83I18CVDpPZOtI-S
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAyNiBTYWx0ZWRfX+9m5XMlhWZ9j
 /ZFruhcDoQsI7Mj6iy3wNERplCIgk+cPVgMd7Xtl+k23JXp0qInHddO4dIAywuwpFVPrfJK6p1m
 u5Bijr7cV3XoZyPijA1aO/R8FeIOQW2cnc+cdeHevbOWFOT0ZFZ5lVV2c2y59ERtJq3IHdLlYzK
 oJcEWVfStMJtRANt63KVUQ32vepz8xHUDD9TZIJLRYaWqEStOpcCIrATg0UwbBIcd2ghugzSuDj
 8Nj26pv97uFwrLTTu4qkrh9FoVH807OmMngAvpniJ4PxrhO/BuoglFVhBVWbF7sI418DYCmF/Hy
 UDPdJw7iVyGAuOyyZePAX20k/ce/91yXJlNdKFYSCDpXFBu8ClqyFmbxtGoOoAiGGSMjHj/bO5g
 EYMCRJcfb068F9FVC894OgSR6uY7n0rePm2yoVa7lfSe5gmtjkYG4E9Vy7G5VJghgkDEB8uEJCV
 0nJPK+ccxfgUYqJ+Brg==
X-Proofpoint-GUID: 7QwcXJNEinppqWXi20Eszoro9gYGhJ9g
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAyNiBTYWx0ZWRfXx9D2MovQidpJ
 BkZSLYn6Lfkn0Mj3NIMAEW00SpS0obcm2LXHmTwUBVS66qDSnihatWSHSSZm0vFrRXzwaAr2MzQ
 mxq5z+ONmho03D/48yzMIJaPMaDfCAU=
X-Authority-Analysis: v=2.4 cv=U9cHnuru c=1 sm=1 tr=0 ts=6b0d1fb5 cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=zJRp6_cAMcgA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=uAbxVGIbfxUO_5tXvNgY:22 a=VnNF1IyMAAAA:8 a=TVIZ5HJPoGsvUMDor7cA:9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 adultscore=0 phishscore=0 malwarescore=0 impostorscore=0
 lowpriorityscore=0 clxscore=1011 spamscore=0 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300026
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The BPF callx instruction allows indirect calls to BPF subprograms
through function pointers. Unlike direct calls, where the target
subprogram is known at JIT compilation time, callx requires the
target address to be obtained at runtime.

Add callx instruction support to the PowerPC BPF JIT for PPC64
ELF ABI v2.

Implement handling of BPF_CALL | BPF_X instructions by loading
the target register into the count register (CTR) using mtctr
and invoking the target subprogram using bctrl. Move the return
value from r3 into BPF_REG_0 after the call. Setting SEEN_FUNC
ensures the Link Register (LR) is preserved by the prologue and
epilogue.

Add bpf_jit_supports_callx() in bpf_jit_comp.c to indicate that
CALLX is supported when CONFIG_PPC64_ELF_ABI_V2 is enabled.

Signed-off-by: Shivani Nittor <shivani@linux.ibm.com>
---
 arch/powerpc/net/bpf_jit_comp.c   |  5 +++++
 arch/powerpc/net/bpf_jit_comp64.c | 21 +++++++++++++++++++++
 2 files changed, 26 insertions(+)

diff --git a/arch/powerpc/net/bpf_jit_comp.c b/arch/powerpc/net/bpf_jit_comp.c
index ce2966c52ac5..42762dc24198 100644
--- a/arch/powerpc/net/bpf_jit_comp.c
+++ b/arch/powerpc/net/bpf_jit_comp.c
@@ -564,6 +564,11 @@ bool bpf_jit_supports_subprog_tailcalls(void)
 	return IS_ENABLED(CONFIG_PPC64);
 }
 
+bool bpf_jit_supports_callx(void)
+{
+	return IS_ENABLED(CONFIG_PPC64_ELF_ABI_V2);
+}
+
 bool bpf_jit_supports_timed_may_goto(void)
 {
 	return IS_ENABLED(CONFIG_PPC64);
diff --git a/arch/powerpc/net/bpf_jit_comp64.c b/arch/powerpc/net/bpf_jit_comp64.c
index c1e86fe0bd79..e5fda9cbb44b 100644
--- a/arch/powerpc/net/bpf_jit_comp64.c
+++ b/arch/powerpc/net/bpf_jit_comp64.c
@@ -1745,6 +1745,27 @@ int bpf_jit_build_body(struct bpf_prog *fp, u32 *image, u32 *fimage, struct code
 			/* else fall through to the epilogue */
 			break;
 
+		/*
+		 * Indirect call to a BPF subprogram
+		 * Supported only on PPC64 ELF ABI v2 (gated via
+		 * bpf_jit_supports_callx()).
+		 *
+		 * Note: The verifier guarantees that the target is a JITed BPF
+		 * subprog, whose prologue does not depend on r12 (the ELFv2
+		 * global entry point convention): r2 is reloaded from
+		 * paca->kernel_toc, or isn't used with PCREL. So the target
+		 * only needs to be in CTR, and r12 need not be set up.
+		 */
+		case BPF_JMP | BPF_CALL | BPF_X:
+			ctx->seen |= SEEN_FUNC;
+
+			EMIT(PPC_RAW_MTCTR(dst_reg));
+			EMIT(PPC_RAW_BCTRL());
+
+			/* Move return value from r3 to BPF_REG_0 */
+			EMIT(PPC_RAW_MR(bpf_to_ppc(BPF_REG_0), _R3));
+			break;
+
 		/*
 		 * Call kernel helper or bpf function
 		 */
-- 
2.52.0


