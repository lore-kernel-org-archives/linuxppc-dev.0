Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4958B606A31A
	for <linuxppc-dev@archiver.kernel.org>; Wed,  2 Dec 2026 07:42:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=h/nJj2C0
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jfV9G07fyz2yD3;
	Wed, 02 Dec 2026 18:42:58 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796197377;
	cv=none; b=hA5ZuUpnpTfH8dctVGumrtpMS7+kLFVBFv/AlJeepXD5biR/jAZDqvolI2GXBT6dZmQ3aSjxv++HKdoHG/wo/1dETfLOaoyMNeb59/Ezb7lNbDoue1V7lGrITaiS7/oXwDZxTGEprAHmuCXZB4/WjXtT++J1sVUeejSlaGahQfD6JD5mqCkrF7o3kaI3AenQr8r6MNva7o+rC1k2OIaMgHTSRlDQVQtSKCE4c9iS4EOoBu6Jao44RWUobidVkNMlob8wjzF7kDVDttpfLEc21sNuCt6IxFUDqNJoKe69rqtQGtLPAxcRzQLcvxqzWORVmzThPBNemrCh0zJlZ6My7w==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796197377; c=relaxed/relaxed;
	bh=W1H1if0Ggei7Z0m3ZP2SHnxtQ/yO6T4Fv54p9LEQn7I=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=h50zYnh0XcIR4eYJJh/XiFvGnjm7RInHCMvtp2Fo0EhNXvpbHgYm+hIupQQs5Y5hYiESAhDGKjGkzogyJqr37g0sSgdZKA+IgpMqbbKd/ks1n6e70DzCDqc3dkaSM/EzGhytErwpPXevSi8kjhmxuoUJQ5Om9XuBbrp0vlxyYnMaYE57C8zBUhBz7dXmdxdifk14pD1Cq/rkVeKQfAdlgQfOPXIydjmDqdw4XdewRgj6QTaSzHyS16oeV1NTrFWOJGLoXevYRkvGvwIeuDtPhamoN2GWrf6UVc2mQLTCkWBQv0Sjg+ngafOqHsvO2GA5FhlFJ2Sa/XjSy7EaFSIEaA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com; dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=h/nJj2C0; dkim-atps=neutral; spf=pass (client-ip=148.163.156.1; helo=mx0a-001b2d01.pphosted.com; envelope-from=shivangu@linux.ibm.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.ibm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=h/nJj2C0;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.ibm.com (client-ip=148.163.156.1; helo=mx0a-001b2d01.pphosted.com; envelope-from=shivangu@linux.ibm.com; receiver=lists.ozlabs.org)
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jfV9F2PV5z2yCr
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 02 Dec 2026 18:42:57 +1100 (AEDT)
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B274dHM4034115;
	Wed, 2 Dec 2026 07:42:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=W1H1if0Ggei7Z0m3Z
	P2SHnxtQ/yO6T4Fv54p9LEQn7I=; b=h/nJj2C0aHAd8i6KYVWxyHmBy1Rhy+5Y+
	sS1NbW503dVwQ2Uun9IdYVUVMALIxXSwNM210Xbr04zIn1/EL1/3LA3vszynqYcz
	n47Oyy6eeIom/gnng7ol0CZ2sNz3m7V1mGWJeOv3kyevxg7DG7Q/YrObodFgyGY3
	J8NGk78biKP9Ct5st2pfpSPDhfX31lXp8EwLjyafg+Mbss0yrbBkyY6JP35339Wv
	mRwcuKVTuriMrd9ffBa/U4FLldtyFAR4v5L4Eg/H4UuXSzHBHMEvcxbHq9Xcg0Eo
	mf8MUtQsmH7nnERwsAV0WuBqNhSCU3H+FALuexgEZcjnKzdVfODBA==
Received: from ppma11.dal12v.mail.ibm.com (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4j7pp60ma1-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 02 Dec 2026 07:42:33 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
	by ppma11.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26nGxm2799582;
	Wed, 2 Dec 2026 07:42:32 GMT
Received: from smtprelay01.fra02v.mail.ibm.com ([9.218.2.227])
	by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4j9v5w41uu-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Wed, 02 Dec 2026 07:42:32 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (smtpav02.fra02v.mail.ibm.com [10.20.54.101])
	by smtprelay01.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B27gRw949873272
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 2 Dec 2026 07:42:27 GMT
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id E8DF72004B;
	Wed,  2 Dec 2026 07:42:26 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 8CAC320043;
	Wed,  2 Dec 2026 07:42:19 +0000 (GMT)
Received: from shivang.com (unknown [9.67.68.246])
	by smtpav02.fra02v.mail.ibm.com (Postfix) with ESMTP;
	Wed,  2 Dec 2026 07:42:19 +0000 (GMT)
From: Shivang Upadhyay <shivangu@linux.ibm.com>
To: linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org
Cc: maddy@linux.ibm.com, mpe@ellerman.id.au, npiggin@gmail.com,
        chleroy@kernel.org, ritesh.list@gmail.com, sshegde@linux.ibm.com,
        jpoimboe@kernel.org, peterz@infradead.org, shivangu@linux.ibm.com,
        ardb@kernel.org, will@kernel.org, sv@linux.ibm.com,
        joe.lawrence@redhat.com, song@kernel.org, mingo@kernel.org,
        mbenes@suse.cz
Subject: [PATCH v3 09/11] powerpc: Mark feature section alternatives as executable
Date: Wed,  2 Dec 2026 13:10:56 +0530
Message-ID: <20261202074059.899491-10-shivangu@linux.ibm.com>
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
X-Proofpoint-GUID: k34ghBiaGL5ULRYmL2jS52jz4hytXXhP
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAzMCBTYWx0ZWRfXzaZrVxsafSGk
 MYM9JzDszcFLH9yaEJn61RyEK6AwgTCkvmuAoKJbVr90ZkS+yacs3TY6yhuP44uU4q52ZVv1G+t
 MK1pouHvWB8V3LUAAPfhqryBHwXL478=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAzMCBTYWx0ZWRfXyP9lCMRnmIMt
 BL/6QE/abQ6Ds/0dkOc+CSMOraiTlodgp4oDe43vOTtz5m7Ps9s/Rx9sX1L/mKUKhOMWNUvbVX/
 RUFXWto9QjtLFv+eqNeFraYzfxslhotIhpT8HXu/E3GOl36u4O+z3ABc7/uqBhgnKzt9lGUOJ+T
 icV7NmTGuCy0qwS5LGjXTS6Mvl3OaEy+ICOg4rnSx3gsxod5y1kcp+4nOFmv08fRCzdKOLtj4aR
 WXXAVYv/uzjWLZuwIUbuibQMitf+645wg5qcd2ys2oWHpbbSgAyQcFUmAP8+ugKtRoVpSsrP/Uh
 PIoCvSQiFngVbZuPhMZRbwfowoByEH3igEpF85wSxchPXN9sa/cSk9g8ETfyC1KegIwfKRtuPkS
 8+GlPE937GELfWH8ISLGwmu/AoGdtk8BPSNcxg/wMcqiG3TzBGcPmq60nwkIJSmhvt0J2mFMhDp
 e0b0eOYmNB/LEC0O1DA==
X-Authority-Analysis: v=2.4 cv=Ae8kjHXG c=1 sm=1 tr=0 ts=6b0fcbea cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=U7nrCbtTmkRpXpFmAIza:22 a=pGLkceISAAAA:8 a=VnNF1IyMAAAA:8
 a=pz-aWA6GwEQw_Ef0neIA:9 a=O8hF6Hzn-FEA:10
X-Proofpoint-ORIG-GUID: 1kVb7efIHse_fnyqCkYNP0y-w7nNcHHJ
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

The replacement code of a feature section is put in __ftr_alt_<label>,
which is an allocatable section but not an executable one, even though it
holds instructions. Mark it with 'x' flag.

The replacement code of a feature section (__ftr_alt_*) is linked inside
.text.  Collect it in .__ftr_alternates.text instead, placed after the
init text. It is never run from where it is linked: it is only copied
over the original code at boot.

Co-developed-by: Nicholas Piggin <npiggin@gmail.com>
Signed-off-by: Nicholas Piggin <npiggin@gmail.com>
Co-developed-by: Sathvika Vasireddy <sv@linux.ibm.com>
Signed-off-by: Sathvika Vasireddy <sv@linux.ibm.com>
Signed-off-by: Shivang Upadhyay <shivangu@linux.ibm.com>
---
 arch/powerpc/include/asm/feature-fixups.h | 2 +-
 arch/powerpc/kernel/vmlinux.lds.S         | 7 +++++--
 2 files changed, 6 insertions(+), 3 deletions(-)

diff --git a/arch/powerpc/include/asm/feature-fixups.h b/arch/powerpc/include/asm/feature-fixups.h
index 756a6c694018..2c1d033cbb85 100644
--- a/arch/powerpc/include/asm/feature-fixups.h
+++ b/arch/powerpc/include/asm/feature-fixups.h
@@ -32,7 +32,7 @@
 
 #define FTR_SECTION_ELSE_NESTED(label)			\
 label##2:						\
-	.pushsection __ftr_alt_##label,"a";		\
+	.pushsection __ftr_alt_##label,"ax";		\
 	.align 2;					\
 label##3:
 
diff --git a/arch/powerpc/kernel/vmlinux.lds.S b/arch/powerpc/kernel/vmlinux.lds.S
index 8fc11d6565bf..07f3d6b35a7e 100644
--- a/arch/powerpc/kernel/vmlinux.lds.S
+++ b/arch/powerpc/kernel/vmlinux.lds.S
@@ -99,8 +99,7 @@ SECTIONS
 	.text : AT(ADDR(.text) - LOAD_OFFSET) {
 		ALIGN_FUNCTION();
 #endif
-		/* careful! __ftr_alt_* sections need to be close to .text */
-		*(.text.hot .text.hot.* TEXT_MAIN .text.fixup .text.unlikely .text.unlikely.* .fixup __ftr_alt_* .ref.text);
+		*(.text.hot .text.hot.* TEXT_MAIN .text.fixup .text.unlikely .text.unlikely.* .fixup .ref.text);
 		*(.tramp.ftrace.text);
 		NOINSTR_TEXT
 		SCHED_TEXT
@@ -267,6 +266,10 @@ SECTIONS
 		_einittext = .;
 	} :text
 
+	.__ftr_alternates.text : AT(ADDR(.__ftr_alternates.text) - LOAD_OFFSET) {
+		*(__ftr_alt_*);
+	}
+
 	/* .exit.text is discarded at runtime, not link time,
 	 * to deal with references from __bug_table
 	 */
-- 
2.56.1


