Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC1B6606A31A
	for <linuxppc-dev@archiver.kernel.org>; Wed,  2 Dec 2026 07:42:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=mrxjJPhD
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jfV9233wfz2y7W;
	Wed, 02 Dec 2026 18:42:46 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796197366;
	cv=none; b=fdAO7D6D4ZzaGYsnk+GMGV/q/OsAIaoxzTPaXw1UKPnevDru6TWSexvF6DiNhgUBOVnvup92o0hOfcfD6ssdUDf7Jxa4sDvJX5aspz55Z+yV/9rntq2b3IpeKbzRGAyNJBWFUFwQhk/u/Ao6qAi1hiAa+c7V3s3Mr2HqikT0Oh0FNInKe7zLWEoDwqWC3l4S6EQXbNfyMWJrEgbLd2eVq9/d7kfvVYk9zUGIccwXlipxxl/kAdRBfi8xfQtrI0t3uj7EVl9Y8Xa3k41LSMxbU7Oq6y88GYVB/DblMCJHLlf72WdoTVAs62hGNH2LPfif7nqSu8kEe7EI8aSYO481Ng==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796197366; c=relaxed/relaxed;
	bh=VPOed/i0L2Qu5s9fykVnQwYWr3mAvenyXPWJsIzH6k4=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=gKgVibk2+ZI8aKiMvpjR7N9F3K0WBlhN/m6G4nylzTK3L63gG7k1k+iE5QRSAYGTDKSx5us4kExxya4rUYMn3GJdx8EgbsyWXZf0zuhO2enAvaxyn5Y9v9nwy0zUEn7gyieuW5ncsSKUfNWl2hnzD0M5gr7vakgpAxBau9xy+lyKVnsxBzEoPSkPBREN/boKLZCWKmkAv9TS6fxIqCz/5B/HBkQA8UPpjaS6p7NViqWy67JYeEQbJBqpRP0TIfyP+ylr8RPXpha2C7N4nVRrFLjEtxlTxvSXOVdo9YRJvRFmHfBxa0JJSGuIIwPbp58MLvqvWacuL2MPr8NnseVmqQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com; dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=mrxjJPhD; dkim-atps=neutral; spf=pass (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=shivangu@linux.ibm.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.ibm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=mrxjJPhD;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.ibm.com (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=shivangu@linux.ibm.com; receiver=lists.ozlabs.org)
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jfV914nyJz2y1W
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 02 Dec 2026 18:42:45 +1100 (AEDT)
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B274fEn4025458;
	Wed, 2 Dec 2026 07:42:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=VPOed/i0L2Qu5s9fy
	kVnQwYWr3mAvenyXPWJsIzH6k4=; b=mrxjJPhD4uVNZJVN+5OYpcYQ2k3GbGcvB
	DdfVjWB6HGDiRp0spxhKRwyiv76NdyeFMbIeRd8/sUG0Ttf+mM18pxeF6LTV9GsC
	7fN7U/eNDP/3U17fjMeamX+HAWnUEE43MMQo5tX032ALXFK3rTrvKpbMJACo5fVC
	9K/1PTJGNjujEGgZljScHuh5iHpEMJjsFU0eqygVi1CzhK8PpwBc4LWSb8qauQL3
	OYwWelD0MruoGBuo/5kn83IkIJvjydcCx8rbdc0W3u+Nr5BuysrXZHVoo2+u9Mxh
	kt41QIJNkaEpDJO49EpKzqQZG0dhIr3K/gEQ4+yxJJ8+CwU6zpXKg==
Received: from ppma11.dal12v.mail.ibm.com (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4j7pku8f8n-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 02 Dec 2026 07:42:25 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
	by ppma11.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26nOUm2799670;
	Wed, 2 Dec 2026 07:42:24 GMT
Received: from smtprelay06.fra02v.mail.ibm.com ([9.218.2.230])
	by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4j9v5w41u7-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Wed, 02 Dec 2026 07:42:24 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (smtpav02.fra02v.mail.ibm.com [10.20.54.101])
	by smtprelay06.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B27gIF052494800
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 2 Dec 2026 07:42:19 GMT
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id CB15D2004B;
	Wed,  2 Dec 2026 07:42:18 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 87D1D20043;
	Wed,  2 Dec 2026 07:42:11 +0000 (GMT)
Received: from shivang.com (unknown [9.67.68.246])
	by smtpav02.fra02v.mail.ibm.com (Postfix) with ESMTP;
	Wed,  2 Dec 2026 07:42:11 +0000 (GMT)
From: Shivang Upadhyay <shivangu@linux.ibm.com>
To: linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org
Cc: maddy@linux.ibm.com, mpe@ellerman.id.au, npiggin@gmail.com,
        chleroy@kernel.org, ritesh.list@gmail.com, sshegde@linux.ibm.com,
        jpoimboe@kernel.org, peterz@infradead.org, shivangu@linux.ibm.com,
        ardb@kernel.org, will@kernel.org, sv@linux.ibm.com,
        joe.lawrence@redhat.com, song@kernel.org, mingo@kernel.org,
        mbenes@suse.cz
Subject: [PATCH v3 08/11] objtool/powerpc: Implement arch_support_alt_relocation()
Date: Wed,  2 Dec 2026 13:10:55 +0530
Message-ID: <20261202074059.899491-9-shivangu@linux.ibm.com>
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
X-Authority-Analysis: v=2.4 cv=KZZHIgYD c=1 sm=1 tr=0 ts=6b0fcbe1 cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=RzCfie-kr_QcCd8fBx8p:22 a=pGLkceISAAAA:8 a=VnNF1IyMAAAA:8
 a=cGIp2M3Sk4gq4VGCKw0A:9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAzMCBTYWx0ZWRfX+gcn+ovx6cE0
 EXDrp4CXQ9eot3L+ftWJJPq+/4X9T/e1riFA5PBWPuf7O+iwnlvT02tfTwI+lqLaq2N2a9twq4M
 nfgJKr8YCUAzwMKp8f74oJxbIThjtC12gcN3jWk8ZmbjrmRsH+H/pjaRn7MH7EDNJzJwrsihCbq
 HO43wrs0X3tDOF9MWOFES545kRE69N0QAehwWB9KcbGI9SYjBnYRezz4Q6zzF4+6QGrEoM1o5Yx
 J1H4nIsz/6jIrLHFGT9Gcx+ogocil5Gme4JZBDLzxExitC09tf9KkTLTkClSFSFrdXWGjmBcm9N
 vec/6P/aZB3RZ8DFw46ujd+PfgVwTKgSeNLFExC6acnp578lBmN7co9A3jTfb77xPiGl1j9cDAA
 +jlu2P7cHL0QPFg0D/wqUpzsIkRsTlwHLkAwwZ8HJXPGgXJK1JOWNTAWbm+0i6RnfcPGB587SEA
 uhiNJb3ukGH9asnCVFQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAzMCBTYWx0ZWRfX87HtIJ9LwLk3
 kApjrz5VsxQX4NOuZkUpb/f0haDLEK3ZN5NZz3+hzVXrIeHn2SmJiHtxyqmxFFeIjsuz2rR0NGm
 QrCgCCfn98iCB794JgLyMImSzTA4dCU=
X-Proofpoint-ORIG-GUID: w_Le3nhPSkmSmITwZ5GcSY6quD6jMmV0
X-Proofpoint-GUID: 1vzNaQZ0D-kNmluPqAF87-6WxYWl47BV
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 malwarescore=0 adultscore=0 spamscore=0
 suspectscore=0 lowpriorityscore=0 priorityscore=1501 clxscore=1015
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020030
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Feature section replacement code is copied over the original code at
boot, but its PC-relative branches are resolved for the address it is
linked at, so they point to the wrong place after the copy.  The kernel
currently corrects them at boot in patch_feature_section().

Have objtool correct them at build time instead, by rewriting each such
branch in the replacement code so it is valid at its final location.
Report an error if a branch cannot be encoded there, for example because
it is out of range.

Also make arch_pc_relative_reloc() recognise the powerpc branch
relocations so that they reach arch_support_alt_relocation().

Co-developed-by: Nicholas Piggin <npiggin@gmail.com>
Signed-off-by: Nicholas Piggin <npiggin@gmail.com>
Co-developed-by: Sathvika Vasireddy <sv@linux.ibm.com>
Signed-off-by: Sathvika Vasireddy <sv@linux.ibm.com>
Signed-off-by: Shivang Upadhyay <shivangu@linux.ibm.com>
---
 tools/objtool/arch/powerpc/decode.c  |  6 +----
 tools/objtool/arch/powerpc/special.c | 39 +++++++++++++++++++++++++++-
 2 files changed, 39 insertions(+), 6 deletions(-)

diff --git a/tools/objtool/arch/powerpc/decode.c b/tools/objtool/arch/powerpc/decode.c
index e534ac1123b3..2273cab73087 100644
--- a/tools/objtool/arch/powerpc/decode.c
+++ b/tools/objtool/arch/powerpc/decode.c
@@ -102,11 +102,7 @@ unsigned long arch_jump_destination(struct instruction *insn)
 
 bool arch_pc_relative_reloc(struct reloc *reloc)
 {
-	/*
-	 * The powerpc build only allows certain relocation types, see
-	 * relocs_check.sh, and none of those accepted are PC relative.
-	 */
-	return false;
+	return reloc_type(reloc) == R_PPC_REL24 || reloc_type(reloc) == R_PPC_REL14;
 }
 
 void arch_initial_func_cfi_state(struct cfi_init_state *state)
diff --git a/tools/objtool/arch/powerpc/special.c b/tools/objtool/arch/powerpc/special.c
index 2db320796fee..1a34b08d6118 100644
--- a/tools/objtool/arch/powerpc/special.c
+++ b/tools/objtool/arch/powerpc/special.c
@@ -3,14 +3,51 @@
 #include <stdlib.h>
 #include <objtool/special.h>
 #include <objtool/builtin.h>
+#include <objtool/warn.h>
 
+#include <asm/text-patching.h>
+#include <asm/inst.h>
+
+#include "../../../arch/powerpc/lib/code-patching-branch.c"
 
 bool arch_support_alt_relocation(struct objtool_file *file,
 				 struct special_alt *special_alt,
 				 struct instruction *insn,
 				 struct reloc *reloc)
 {
-	exit(-1);
+	struct elf *elf = file->elf;
+	u64 alt = special_alt->new_sec->sh.sh_addr + special_alt->new_off;
+	u64 orig = special_alt->orig_sec->sh.sh_addr + special_alt->orig_off;
+	u64 insn_addr = insn->sec->sh.sh_addr + insn->offset;
+	struct symbol *sym = reloc->sym;
+	u64 target = sym->sym.st_value + reloc_addend(reloc);
+	u64 dest;
+	u32 *word = insn->sec->data->d_buf + insn->offset;
+	u32 val = bswap_if_needed(elf, *word);
+	ppc_inst_t instr = ppc_inst(val);
+	int err;
+
+	/* The linker points direct calls to the local entry point */
+	if (is_func_sym(sym))
+		target += PPC64_LOCAL_ENTRY_OFFSET(sym->sym.st_other);
+
+	dest = insn_addr + orig - alt;
+
+	if (instr_is_branch_iform(instr))
+		err = create_branch(&instr, (const u32 *)dest, target, ppc_inst_val(instr));
+	else if (instr_is_branch_bform(instr))
+		err = create_cond_branch(&instr, (const u32 *)dest, target, ppc_inst_val(instr));
+	else
+		err = 1;
+
+	if (err) {
+		ERROR_INSN(insn, "alternative branch out of range");
+		return false;
+	}
+
+	val = bswap_if_needed(elf, ppc_inst_val(instr));
+	return !elf_write_insn(elf, insn->sec, insn->offset, sizeof(val),
+			       (const char *)&val);
 }
 
 struct reloc *arch_find_switch_table(struct objtool_file *file,
-- 
2.56.1


