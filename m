Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D43C606A31A
	for <linuxppc-dev@archiver.kernel.org>; Wed,  2 Dec 2026 07:43:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=YXI/ruCy
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jfV9N6rqsz2yGT;
	Wed, 02 Dec 2026 18:43:04 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796197384;
	cv=none; b=P4xdT5b16dI9+9Lv+y5uAHokkeGAsoRDn5hYfxoXBq5uU96O20ZFUSOJJ8qLs9vcdR3KZpxmoaJ+TSahhgOIK+LOgPn132sFguJSxoxDUfd4uZrtpCy4d4L282ELyMXQ+lUbd0Ln5Hfzo1ijKTh+jhVYx5b1YyAIFcznpqn/o+zQhkLBLmr0BAG7DNzDPx7+rI3sZ3yKqHH/V1eYx1p5Cb4WwlXccnNxNM3tLnrd9dwUVtqQaOzq6tTN0qzZh1CVaYJrWueSlcYTyf3PJQRGZ31gQlUZX3x810BvWxhPlPbxrkW9y8Utpw7Es/nnHViHuk8/c0/dS7LpbU41Akv7qQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796197384; c=relaxed/relaxed;
	bh=MKbCb7CRT7V4Sbez9jLH4Okq34QAfNTQ3misOT0nQx0=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=VZJKLtdnbX8AYB2dWz6byIyfuLa2Lq6/pqYHutEzG8e12L7QnJYVaIf8dlHvca8o9K0LlnTNpeMTqJrNYGlKWPHY8V942Q8O9zty8FnfZxYk26xomEymLqb893Y5+iVMuRDCxGENEUB7wkRATbc4nkxdsNg4zhyW6ym/PkYoNs3VBnSGZgv+VO8wlaX4oVjD9lrtZrIl8nZcZ/GaqZrjqgr5rLiGYshq24sgNw4yZ9Olshhp8m+Asnfsl/WXm2ery4FXMGMGCjk8FMjzW74TpmL+8yNqqb8Sj7aVhzkhrnYts2mngU1LGJ4apRkXSeuUYFGI9q8il2cVXvE8Ch0ZdA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com; dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=YXI/ruCy; dkim-atps=neutral; spf=pass (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=shivangu@linux.ibm.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.ibm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=YXI/ruCy;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.ibm.com (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=shivangu@linux.ibm.com; receiver=lists.ozlabs.org)
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jfV9N0zsnz2yCr
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 02 Dec 2026 18:43:03 +1100 (AEDT)
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B274cDh2760053;
	Wed, 2 Dec 2026 07:42:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=MKbCb7CRT7V4Sbez9
	jLH4Okq34QAfNTQ3misOT0nQx0=; b=YXI/ruCyJ9N7BzjUDaP4wZDjOLZLQMQoz
	CaDrhZ61TxDD1U6TUNCJiiCCCdWMQSX5fuJBi/9htiKf3YGT/kHepz0QNuguT74a
	jc+Y7N6k+lrM1mHMcb9zJ8uYhogooD/peCI3t7VOG0M2LrUVStr6qUrhJcy4irNR
	QS9Kiwr29/xdgj7XQ5XxCQi4aNRaUyG7RsmHr9evHGz9fpRMttWqKfUPb4QrpKNr
	4NF1c0TvSQISioJHqFoMFiw2a+jdHn5qlldT8jDNc/u0xb2xUaZbY/07YqkJowGw
	ANBJZhgmNpCpQUY4HMGVmOu1QVDF6obxmwNNxYvt4MeR4HcRhRdbQ==
Received: from ppma22.wdc07v.mail.ibm.com (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4j7nchrhfq-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 02 Dec 2026 07:42:41 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma22.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26nQZb2046287;
	Wed, 2 Dec 2026 07:42:41 GMT
Received: from smtprelay01.fra02v.mail.ibm.com ([9.218.2.227])
	by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jaajs8tvp-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Wed, 02 Dec 2026 07:42:40 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (smtpav02.fra02v.mail.ibm.com [10.20.54.101])
	by smtprelay01.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B27gYbe42533160
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 2 Dec 2026 07:42:34 GMT
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id BB60E20040;
	Wed,  2 Dec 2026 07:42:34 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id B3CB320043;
	Wed,  2 Dec 2026 07:42:27 +0000 (GMT)
Received: from shivang.com (unknown [9.67.68.246])
	by smtpav02.fra02v.mail.ibm.com (Postfix) with ESMTP;
	Wed,  2 Dec 2026 07:42:27 +0000 (GMT)
From: Shivang Upadhyay <shivangu@linux.ibm.com>
To: linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org
Cc: maddy@linux.ibm.com, mpe@ellerman.id.au, npiggin@gmail.com,
        chleroy@kernel.org, ritesh.list@gmail.com, sshegde@linux.ibm.com,
        jpoimboe@kernel.org, peterz@infradead.org, shivangu@linux.ibm.com,
        ardb@kernel.org, will@kernel.org, sv@linux.ibm.com,
        joe.lawrence@redhat.com, song@kernel.org, mingo@kernel.org,
        mbenes@suse.cz
Subject: [PATCH v3 10/11] powerpc: Always build objtool for powerpc
Date: Wed,  2 Dec 2026 13:10:57 +0530
Message-ID: <20261202074059.899491-11-shivangu@linux.ibm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAzMCBTYWx0ZWRfX+wHwNfOYcdQm
 PkpZuIFVnltiF8n16V1SPg8IiNUesu55oENA1OujmDJSSGFFVNQehY13Woiy57Iq+wQfXWExjrH
 EtpX7lSBnl0czbAg/dP2QHDP/Ck6djW9IpcwKNyRzkXnW9A4bD/BUd9gIc0Z1i21BLeH988Eosw
 psPI/CijH95zEbUbfO/nPZZsnH3JYESBTEqdyDzDchdO8bBufQa//ghuszfZQWU5fCzCnWUgR96
 jHyydPpI4Nlf4ip5hw+0NgMXP03X2aMe+6bj1+AxhakE3I5UzrP3EI/1AqZbVtMNtvuyVaabggj
 0mqTAJ1zPGhVg+ybX7IMqqgV7AvFytnEReXOHgtvaMQ8cGWQ7ZF333MEHGeBPpJdW3dzL3NyMVd
 7Jqjo5rtj9PxpWESOLhynYChb7Ts0+HPjTvnEGH65q1oQ6ufsXOpcsJ2zPCtCi2ZVBudfweTT9z
 sib82itbLWTsehW+yBg==
X-Authority-Analysis: v=2.4 cv=Tt5zFzXh c=1 sm=1 tr=0 ts=6b0fcbf1 cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=V8glGbnc2Ofi9Qvn3v5h:22 a=pGLkceISAAAA:8 a=VnNF1IyMAAAA:8
 a=1p1SQwEAz84y01K1u1cA:9
X-Proofpoint-ORIG-GUID: vf_H2MN2Yci_SnEV0Hwy7eidQohLAKcO
X-Proofpoint-GUID: VCRPtSFXHjbRQyfwwi9TuIiSMGP6ZrWI
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAzMCBTYWx0ZWRfX6G54I6bh992x
 VHgkQHectL38sI8sfbByK6QtIHHX/C8Ky+OiY3k819fZn/H4mXiW6Jq7n+bs4/BcliQrEUARSrC
 UTNq9SV6i1syQzMpQ0Bt308/2MFTcxk=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 suspectscore=0 spamscore=0 bulkscore=0 clxscore=1015
 adultscore=0 malwarescore=0 impostorscore=0 lowpriorityscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020030
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

- Unconditionally build objtool on powerpc
- Select ARCH_VMLINUX_NEEDS_RELOCS, so that relocations are kept in
  vmlinux.unstriped file
- Add vmlinux.unstripped rule in Makefile.postlink that runs
  objtool with --alt-fixup --link option on 64-bit Book3S.

Co-developed-by: Nicholas Piggin <npiggin@gmail.com>
Signed-off-by: Nicholas Piggin <npiggin@gmail.com>
Co-developed-by: Sathvika Vasireddy <sv@linux.ibm.com>
Signed-off-by: Sathvika Vasireddy <sv@linux.ibm.com>
Signed-off-by: Shivang Upadhyay <shivangu@linux.ibm.com>
---
 arch/powerpc/Kconfig           | 1 +
 arch/powerpc/Makefile          | 2 +-
 arch/powerpc/Makefile.postlink | 4 ++++
 3 files changed, 6 insertions(+), 1 deletion(-)

diff --git a/arch/powerpc/Kconfig b/arch/powerpc/Kconfig
index c3b6cd655606..a759392ea855 100644
--- a/arch/powerpc/Kconfig
+++ b/arch/powerpc/Kconfig
@@ -273,6 +273,7 @@ config PPC
 	select HAVE_NMI				if PERF_EVENTS || (PPC64 && PPC_BOOK3S)
 	select HAVE_OPTPROBES
 	select HAVE_OBJTOOL			if ARCH_USING_PATCHABLE_FUNCTION_ENTRY || MPROFILE_KERNEL || PPC32
+	select ARCH_VMLINUX_NEEDS_RELOCS
 	select HAVE_OBJTOOL_MCOUNT		if HAVE_OBJTOOL
 	select HAVE_PERF_EVENTS
 	select HAVE_PERF_EVENTS_NMI		if PPC64
diff --git a/arch/powerpc/Makefile b/arch/powerpc/Makefile
index 9385db478c59..b246e5ab8ba4 100644
--- a/arch/powerpc/Makefile
+++ b/arch/powerpc/Makefile
@@ -398,7 +398,7 @@ vdso_prepare: prepare0
 		$(build)=arch/powerpc/kernel/vdso include/generated/vdso64-offsets.h)
 endif
 
-archprepare: checkbin
+archprepare: tools/objtool checkbin
 
 archheaders:
 	$(Q)$(MAKE) $(build)=arch/powerpc/kernel/syscalls all
diff --git a/arch/powerpc/Makefile.postlink b/arch/powerpc/Makefile.postlink
index bb601be36173..5a1f6493581c 100644
--- a/arch/powerpc/Makefile.postlink
+++ b/arch/powerpc/Makefile.postlink
@@ -43,6 +43,10 @@ ifndef CONFIG_PPC64_ELF_ABI_V1
 endif
 endif
 
+# Fix branches in __ftr_fixup segment, with help of objtool
+vmlinux.unstripped: FORCE
+	$(objtree)/tools/objtool/objtool --alt-fixup --link "$@"
+
 clean:
 	rm -f .tmp_symbols.txt
 
-- 
2.56.1


