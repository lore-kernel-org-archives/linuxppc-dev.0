Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA1B6606A31A
	for <linuxppc-dev@archiver.kernel.org>; Tue, 22 Dec 2026 13:38:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=phqmmYsC
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jtx5t733bz3cC9;
	Wed, 23 Dec 2026 00:38:10 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797946690;
	cv=none; b=bUoQt1r74tbezApf1sW1Shotb7NRgYxq8DQOoatQ79p2KMbws/fCi2RAj6tcuPXZltj4f6BVfnHGl/emuRskte0KnLHhs+FBknw5kvWdC79jFXYZ1473g7OJLSpcSuogbMP3HtuhYAOEpCgccasd12soRtBJuQnoU2QvYmeSzAzQ5MT69C5DW6vYrrDQgcUu+k3Ym7Zez5/8qk18gzCoaYFrf2tXI3YdGFniH8VkwFsQvVy96BhS7ET/6QfPYGVP/CjAqeTv+kAWP6Zlby/L9XfoDm6CP2K2YScKJup236BG2DMtwXRjBZTaDwnQZFllBYdR210gHQt+TR9kR33YHA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797946690; c=relaxed/relaxed;
	bh=7xI4e12mdJmGnZoxwMyoqaJjx04j8yBsVnQb5jN4Pqg=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=dTuSPBUomWMnlM6rp/Ubmn3zGo+nRiKj660GPIBxOLkl9afOl0RjTSHOCZUODYUp1FK3Mc+l4sIK5WmUgW/FZpgU9Z/BYcn6IcgShE1c7PRFR6O3iLvUZoJJ7ISgxQwvYaAhmVeqC/rU9N4+MQyoVQsS0y6XmkBlRSJuC8U2fYFwU5iCjuFKJJY6auXqs9zCDipLzD4FDVBXZqmw5NvNk04iDXXj2O8Bxxpq+p1LAZTI3uPhjRP0fzvYVdePAXeOnV6MM+pjWg2ENOMjHKh+Ht53c3+iizlym/B24LrwGeE/56rWr0TcDoEFZvC9E+13UIUR/Ian3Rkg7RNNs/TuxQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com; dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=phqmmYsC; dkim-atps=neutral; spf=pass (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=sshegde@linux.ibm.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.ibm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=phqmmYsC;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.ibm.com (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=sshegde@linux.ibm.com; receiver=lists.ozlabs.org)
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jtx5t12qTz3bj7
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 23 Dec 2026 00:38:09 +1100 (AEDT)
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMDXhUe612177;
	Tue, 22 Dec 2026 13:38:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=7xI4e12mdJmGnZoxw
	MyoqaJjx04j8yBsVnQb5jN4Pqg=; b=phqmmYsCop3TuVjPEoF+qzmNZqNfY3mE+
	pcgmn3NG0QOcyDKpmUE2Rbf9CptkCiUvCmvLS0jY49agaRHVXYkROPN8Y54gHujm
	yrRvPEs2YuApn5NdEpCRMF/v405M9ekl8MfcSsDYgAAnt60Bl0u/4ZFvm8/7CpgW
	LPpOkvhuH4R3jvw3ajBhpzlsEh623XQ4VemPFSas77yNOz8Cd3ZY4ZfTKaqG75z6
	kTohTupJ/WQQW1jHwKT3glc/kX1s2d+SKM0KKMnG0jjGofGAsmdAVleOLQxDTJXz
	+V5WU8KK3tGVIFw6wg4v80d9lxLTOJWsHY0SlLMrU4q79Zk0cs29w==
Received: from ppma22.wdc07v.mail.ibm.com (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jnkmkdxv5-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 22 Dec 2026 13:38:00 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma22.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMDYVmN087008;
	Tue, 22 Dec 2026 13:37:59 GMT
Received: from smtprelay04.dal12v.mail.ibm.com ([172.16.1.6])
	by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jp4mvgydy-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 22 Dec 2026 13:37:59 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (smtpav03.dal12v.mail.ibm.com [10.241.53.102])
	by smtprelay04.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BMDbwmW29491798
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 22 Dec 2026 13:37:58 GMT
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 646E558056;
	Tue, 22 Dec 2026 13:37:58 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 422D35805A;
	Tue, 22 Dec 2026 13:37:55 +0000 (GMT)
Received: from li-7bb28a4c-2dab-11b2-a85c-887b5c60d769.ibm.com.com (unknown [9.39.20.174])
	by smtpav03.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Tue, 22 Dec 2026 13:37:54 +0000 (GMT)
From: Shrikanth Hegde <sshegde@linux.ibm.com>
To: maddy@linux.ibm.com, linuxppc-dev@lists.ozlabs.org
Cc: sshegde@linux.ibm.com, christophe.leroy@csgroup.eu,
        linux-kernel@vger.kernel.org, ritesh.list@gmail.com, npiggin@gmail.com,
        mpe@ellerman.id.au
Subject: [PATCH 07/11] pseries: Remove redundant CONFIG_HOTPLUG_CPU checks
Date: Tue, 22 Dec 2026 19:07:22 +0530
Message-ID: <20261222133726.206675-8-sshegde@linux.ibm.com>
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
X-Proofpoint-GUID: crslfsARnftMzVTs-TwFk8B_1So3V4EV
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAzNyBTYWx0ZWRfXyi5u59UId6oq
 3KEEhd/TvFgSpcFOVD1YlLExcxDREQGOrkXe3/crTcRJUR8jkia97Z/Y2UgGhTlOPznhiW+6fW+
 gv5HVB1bvjj0/4aESr5sSToTZkYJwrg=
X-Proofpoint-ORIG-GUID: Ctjojvdbj0ShDYn1h2F2UuoeudvIgfQK
X-Authority-Analysis: v=2.4 cv=W5mtxhWk c=1 sm=1 tr=0 ts=6b2a7d38 cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=RzCfie-kr_QcCd8fBx8p:22 a=VnNF1IyMAAAA:8 a=8iPwOXQIg1YpHG2_OUoA:9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAzNyBTYWx0ZWRfX7Y7r/ecRqlio
 dFSfV6YN9b1puTdCJh5T+TDsHgPbZtZtFxbRH+1DAXpY+0qSeqRaIiC+n7c7xgRjPhbEuC7DiIh
 5fU5GFTv2kBRjNgjxsGGUdWb5KXg7c1k1zKcoXlrLmFNDJcmkyKN+5sxxUB9GApbR4/Dwoog/Ql
 gaV60t44GMI8+U269lzVt4DlD/kBstBdUZdaA4pZK+vC+ui/c9Do+Qn5N5yL6uvwIINFHa5RMva
 iGfDwlw0SlwvzDotqqXDpJGiWyJ78dqNaVzGDiItKhpy0R5Pj1KUsajd9KoBEFHsQXOev30Kp4B
 3ywKToUK/peR4K5UkUOwtJDd0CHMDcfD2ThnbV89SmPmFIeqk24FyqKUR4CqRTa1qVwU2BOGez7
 8uw5x4GveU6O6xXtX0dvRmLNW3ph329UHRLwrIZFNBkfyjmBxBcrWbcMm7uwH7Fl1FwpvQir9u9
 i6fld5H/Lpx46CZviEg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_04,2026-12-22_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 clxscore=1015 impostorscore=0 priorityscore=1501 malwarescore=0
 adultscore=0 lowpriorityscore=0 spamscore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220037
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

PPC_PSERIES unconditionally selects HOTPLUG_CPU, so
CONFIG_HOTPLUG_CPU is always enabled when pSeries is built.

Remove the redundant CONFIG_HOTPLUG_CPU checks from the pSeries
Makefile and header, and build hotplug-cpu.o unconditionally.

Signed-off-by: Shrikanth Hegde <sshegde@linux.ibm.com>
---
 arch/powerpc/platforms/pseries/Makefile  | 3 +--
 arch/powerpc/platforms/pseries/pseries.h | 8 --------
 2 files changed, 1 insertion(+), 10 deletions(-)

diff --git a/arch/powerpc/platforms/pseries/Makefile b/arch/powerpc/platforms/pseries/Makefile
index df9cf6f6e774..3c57279ce2ab 100644
--- a/arch/powerpc/platforms/pseries/Makefile
+++ b/arch/powerpc/platforms/pseries/Makefile
@@ -12,11 +12,10 @@ obj-y			:= lpar.o hvCall.o nvram.o reconfig.o \
 			   setup.o iommu.o event_sources.o ras.o \
 			   firmware.o power.o dlpar.o mobility.o rng.o \
 			   pci.o pci_dlpar.o eeh_pseries.o msi.o \
-			   papr_platform_attributes.o dtl.o smp.o
+			   papr_platform_attributes.o dtl.o smp.o hotplug-cpu.o
 obj-$(CONFIG_KEXEC_CORE)	+= kexec.o
 obj-$(CONFIG_PSERIES_ENERGY)	+= pseries_energy.o
 
-obj-$(CONFIG_HOTPLUG_CPU)	+= hotplug-cpu.o
 obj-$(CONFIG_MEMORY_HOTPLUG)	+= hotplug-memory.o pmem.o
 
 obj-$(CONFIG_HVC_CONSOLE)	+= hvconsole.o
diff --git a/arch/powerpc/platforms/pseries/pseries.h b/arch/powerpc/platforms/pseries/pseries.h
index 315ba735d0f5..1ed41db5ef80 100644
--- a/arch/powerpc/platforms/pseries/pseries.h
+++ b/arch/powerpc/platforms/pseries/pseries.h
@@ -68,16 +68,8 @@ static inline int dlpar_hp_pmem(struct pseries_hp_errorlog *hp_elog)
 }
 #endif
 
-#ifdef CONFIG_HOTPLUG_CPU
 int dlpar_cpu(struct pseries_hp_errorlog *hp_elog);
 void pseries_cpu_hotplug_init(void);
-#else
-static inline int dlpar_cpu(struct pseries_hp_errorlog *hp_elog)
-{
-	return -EOPNOTSUPP;
-}
-static inline void pseries_cpu_hotplug_init(void) { }
-#endif
 
 /* PCI root bridge prepare function override for pseries */
 struct pci_host_bridge;
-- 
2.52.0


