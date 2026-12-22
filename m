Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67EA2606A699
	for <linuxppc-dev@archiver.kernel.org>; Tue, 22 Dec 2026 13:38:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=rtRj9WVy
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jtx5l6SqBz3c2t;
	Wed, 23 Dec 2026 00:38:03 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797946683;
	cv=none; b=BSmZwdxWYci18jkiaype6veG49A/3wykvPmSmxYeStdBbUbRZrDQIqBAac9IrR2N2G5US/PdEpTiclPiPkiH1HtEAB7q7lEJlxh+Hm2jRcm92CvYEeWvS4PjBmUa5RT2unW1C0ESDJ1Z72LU9D1Rdsflu5mDPTOvj3Fe+2L3lpropfqkX1FJuN92tIcqWjH5MHmXObFoFVrxHq5cPG5oHoNutX0tS/y/aHR2r54Tutycb7Is0fINoOl89DeY3lqHbjfHFdu2HDRLHIBkUl0s17YYMykP49GRXaptiRhgkMItHBk+ETwPul0ZnzC8x5EFoB78QrdL47KNQb+ldB5prA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797946683; c=relaxed/relaxed;
	bh=o2h5LIKiMejLFlpP+Tijozs5X2Ypd5mLEpfUm2SMvrc=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=dS9/XydNDpUfozEBF+z6ItHDbMoO51z6KIIqKnOBzZT91jiO+zaWKrqGnI0Eqy8AdcuZxwc79BFav7aHR9WHnursNsxGlnMEaBDa/lVubJo9/iGuf4eyRX8Wywf37AAhCe38vm9DmeaxA1ZTZRt6c0ueR2a8Eez6Gf+ej6uQlZ9rViP4hNOxWoDSQ4/P2c7AsjlGjJFWH8VpM2RlOikGohuhifhZ8E1nieZX/08xcxoxpcYalPlh4/gChhunK+g0tMa4z88778ypciGzHBhqBFmA/zHfIqdDm3nU1Zok6xoxaxrEMBA953cCimNPswjbi+0Zv+Ju++Aq9do6G4gkPA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com; dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=rtRj9WVy; dkim-atps=neutral; spf=pass (client-ip=148.163.156.1; helo=mx0a-001b2d01.pphosted.com; envelope-from=sshegde@linux.ibm.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.ibm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=rtRj9WVy;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.ibm.com (client-ip=148.163.156.1; helo=mx0a-001b2d01.pphosted.com; envelope-from=sshegde@linux.ibm.com; receiver=lists.ozlabs.org)
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jtx5l0M8Bz3bgq
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 23 Dec 2026 00:38:02 +1100 (AEDT)
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMDXWfO3180463;
	Tue, 22 Dec 2026 13:37:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=o2h5LIKiMejLFlpP+
	Tijozs5X2Ypd5mLEpfUm2SMvrc=; b=rtRj9WVyugJGXXtGm1zwkFvC1z1VNyMES
	QfHiChipASG/WI7+oCWn6h16C3X4XfU0e7xmN7PlCS4q7kroUmeh9D3C+qT8eqsW
	1CBBy4w0Zd4Lu5iX8w4Je75noUi2yzq9yqejOjRxEjBcDtg6RdkEjkho6Mufbxkb
	bViQJgh0WhcsijgsXCWelv9rtxBIX5Z0SFI88dpxIV+S88eS3jiyEUG9nwSVa81Z
	869DMKLw544XSL0YR2vkueSZg9KsW/bxgCBQEgBAoIH7cKP4/OIkQJNnytIwYfup
	R5YMTgz6cvfdzdzprObhFH3OmtPmNB7NRvaiPdyBgTzSt13NvsYrw==
Received: from ppma23.wdc07v.mail.ibm.com (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jnkpm691a-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 22 Dec 2026 13:37:53 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMDYQLQ1948917;
	Tue, 22 Dec 2026 13:37:52 GMT
Received: from smtprelay02.wdc07v.mail.ibm.com ([172.16.1.69])
	by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jp5rh0ugt-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 22 Dec 2026 13:37:52 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (smtpav03.dal12v.mail.ibm.com [10.241.53.102])
	by smtprelay02.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BMDbpOT22151886
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 22 Dec 2026 13:37:51 GMT
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 095525805A;
	Tue, 22 Dec 2026 13:37:51 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id D41EC5803F;
	Tue, 22 Dec 2026 13:37:47 +0000 (GMT)
Received: from li-7bb28a4c-2dab-11b2-a85c-887b5c60d769.ibm.com.com (unknown [9.39.20.174])
	by smtpav03.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Tue, 22 Dec 2026 13:37:47 +0000 (GMT)
From: Shrikanth Hegde <sshegde@linux.ibm.com>
To: maddy@linux.ibm.com, linuxppc-dev@lists.ozlabs.org
Cc: sshegde@linux.ibm.com, christophe.leroy@csgroup.eu,
        linux-kernel@vger.kernel.org, ritesh.list@gmail.com, npiggin@gmail.com,
        mpe@ellerman.id.au
Subject: [PATCH 05/11] pseries: Remove redundant CONFIG_SMP checks
Date: Tue, 22 Dec 2026 19:07:20 +0530
Message-ID: <20261222133726.206675-6-sshegde@linux.ibm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAzNyBTYWx0ZWRfX2PN8Ggb17NRc
 yKHMxQrdzpUqK11OfYwUOZO5lSspkhchMGz8HIjuR4gxLXMEOKmnUK0DGJGIqCIqV8RakWrziKz
 vBQYStHH10oxJCPBHX7S7LrGo7do8fBRikZYWm4sXhQ7SaLizS0nFVke4EbPlcZR4PRRcYRnVC+
 Jg2DpqkIq6n59eR1drNT3HNifd9Fw9zIXBecLtTVdJHNKnerDHEDP1Ab1wVD+1ln1RSc17rjzAL
 yHa/VjAHjHPUUSA5P2fDpdC6LBvKKRuC12SUgPk7nWJMJUk9JO/DRxl2g+Xmf5w9bEQjg0pSD+u
 2YrJrAEqhyWOiOr6hQ6MNkyw41KlgULaM7+jUSccZgk4W1aIsEYsUw/D2ukGFO3+WhVhHvZtX5a
 Wr/mzD6EGuFm1j6lbzZvdsUEkhGOsHgFMQ/qN5mqLsjxMWtyzCQlgVGrAChV4NRnjIOUebh4ALF
 o1XmhovuRZIhFDykePA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAzNyBTYWx0ZWRfX3Y2jJIjH2XGk
 mAfo7ux8p4zogomLLjkjrLs4GVWVVKAKW+vhesqbOoE0mkYagHm7FzGkw3Tnn0HPUHihlLFeW8V
 ph8X98t4VVPBvLalhnB+YJuG/hnsc28=
X-Proofpoint-GUID: 7895bK4M_Si8X10tyvCcD93JYEBZXtpm
X-Authority-Analysis: v=2.4 cv=fphJ914f c=1 sm=1 tr=0 ts=6b2a7d32 cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=uAbxVGIbfxUO_5tXvNgY:22 a=VnNF1IyMAAAA:8 a=QrmyTV8RnuvuGEoT2CIA:9
X-Proofpoint-ORIG-GUID: -pJQRshlR832kPDh9FmczvDkMCyw4KLW
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_04,2026-12-22_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 priorityscore=1501 lowpriorityscore=0
 clxscore=1015 malwarescore=0 adultscore=0 impostorscore=0 bulkscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612220037
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

PPC_PSERIES unconditionally selects FORCE_SMP, which in turn selects
SMP. Therefore, CONFIG_SMP is always enabled when pSeries is built.

Remove the redundant CONFIG_SMP checks from the pSeries Makefile
and header, and build smp.o unconditionally.

Signed-off-by: Shrikanth Hegde <sshegde@linux.ibm.com>
---
 arch/powerpc/platforms/pseries/Makefile  | 3 +--
 arch/powerpc/platforms/pseries/pseries.h | 5 -----
 2 files changed, 1 insertion(+), 7 deletions(-)

diff --git a/arch/powerpc/platforms/pseries/Makefile b/arch/powerpc/platforms/pseries/Makefile
index d5f9beec33cc..df9cf6f6e774 100644
--- a/arch/powerpc/platforms/pseries/Makefile
+++ b/arch/powerpc/platforms/pseries/Makefile
@@ -12,8 +12,7 @@ obj-y			:= lpar.o hvCall.o nvram.o reconfig.o \
 			   setup.o iommu.o event_sources.o ras.o \
 			   firmware.o power.o dlpar.o mobility.o rng.o \
 			   pci.o pci_dlpar.o eeh_pseries.o msi.o \
-			   papr_platform_attributes.o dtl.o
-obj-$(CONFIG_SMP)	+= smp.o
+			   papr_platform_attributes.o dtl.o smp.o
 obj-$(CONFIG_KEXEC_CORE)	+= kexec.o
 obj-$(CONFIG_PSERIES_ENERGY)	+= pseries_energy.o
 
diff --git a/arch/powerpc/platforms/pseries/pseries.h b/arch/powerpc/platforms/pseries/pseries.h
index 3968a6970fa8..315ba735d0f5 100644
--- a/arch/powerpc/platforms/pseries/pseries.h
+++ b/arch/powerpc/platforms/pseries/pseries.h
@@ -22,8 +22,6 @@ extern int pSeries_system_reset_exception(struct pt_regs *regs);
 extern int pSeries_machine_check_exception(struct pt_regs *regs);
 extern long pseries_machine_check_realmode(struct pt_regs *regs);
 void pSeries_machine_check_log_err(void);
-
-#ifdef CONFIG_SMP
 extern void smp_init_pseries(void);
 
 /* Get state of physical CPU from query_cpu_stopped */
@@ -33,9 +31,6 @@ int smp_query_cpu_stopped(unsigned int pcpu);
 #define QCSS_NOT_STOPPED 2
 #define QCSS_HARDWARE_ERROR -1
 #define QCSS_HARDWARE_BUSY -2
-#else
-static inline void smp_init_pseries(void) { }
-#endif
 
 extern void pseries_kexec_cpu_down(int crash_shutdown, int secondary);
 
-- 
2.52.0


