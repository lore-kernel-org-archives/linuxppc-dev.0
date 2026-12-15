Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42613606A32C
	for <linuxppc-dev@archiver.kernel.org>; Tue, 15 Dec 2026 08:45:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=CC9azs65
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jpVxp61zSz30Qv;
	Tue, 15 Dec 2026 19:45:50 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797324350;
	cv=none; b=TVvgP7tADLVpTJZd1Qg5ad1xzpqo75MEK8W1FbvdJHktR1s1tH0rHsPCA5sqq6XXyXRbF6hcYmfgi2L/Y21rBVFlE5AoMOl+2T9kCe3iUlYD8D3FIjlLQxY3nsN2tHkJP+NGzz67pgebd/qdXPSDLI/q9wG44S6kG8ylwViulEPr55WFrAXUo+5pl02/7nQt/uh3DBDM7/C27qkxGYPgOFE8rXjkCfTk51xSVePsKZZFTXt9EOsrytE2p+hi8+VvDB1QbVscotnDRaDm8VLVgLDd5oW/lNA8okBOZCnGeg51m18xYhnCpH4nL5uaueFCcffQc/I9mcbHq5KbnIriiw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797324350; c=relaxed/relaxed;
	bh=Ia47f2Tk2LFAL6TFVdwOz7bmWaDCcb09EHiZEEfZeww=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version; b=LQy0Creq9RfyOJSNCZ49G0Smdx3Pm5NtxvKTIquWoaY0Gbo0G7WenM4KLVYlOfcfJo1bwHLVY712FTK6dvONRyFtZ3EUKKNQVqrm/u6i2d6tPju2oYmJgfBQVAP/Lh4JDnt8a1oZRIA4MgGTBkf721sNyXKnjT0rrHlC5TGZ0KLJ9QELrw9R0kGUY+5xBqoNHcAHQ/NQKU8OquE08o5q+99VCSGS5D9Jo/aEADWzGbrlIA/JnNMsEiS//9j/NDFi+MpZmiesxb9pFAHuEh81tCYF7Ofz3JVyLpB9LhaivovUkAw8HPeYmdaWjQiLdjgkWsaAZhrscn4tz77juqVcrA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com; dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=CC9azs65; dkim-atps=neutral; spf=pass (client-ip=148.163.156.1; helo=mx0a-001b2d01.pphosted.com; envelope-from=ssrish@linux.ibm.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.ibm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=CC9azs65;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.ibm.com (client-ip=148.163.156.1; helo=mx0a-001b2d01.pphosted.com; envelope-from=ssrish@linux.ibm.com; receiver=lists.ozlabs.org)
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jpVxn4v8Jz30DY
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 15 Dec 2026 19:45:49 +1100 (AEDT)
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF3U6SD3624780;
	Tue, 15 Dec 2026 08:45:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=pp1; bh=Ia47f2Tk2LFAL6TFVdwOz7bmWaDCcb09EHiZEEfZe
	ww=; b=CC9azs65vjK6qASeaCqdb9yrD0PyxoIXNouzrM1nVyUorri6XjllcVD6e
	cMYe0PIJP7Ap1dzWx0Ih8GmW86mp297jiWdOeyZYQu6nGKbKwb2XPLDJTIOpOEAG
	u8aXPoFr1eFB9i46YwgSxGmnHcQNOJVzrM1WmIXFRg/p42ke2/lq5lr47GsSED+I
	wtARDrBdnnDyJaUC0rDKAB7n/BQf0H1O+OKKCNSXRwTzQ8LM93VgF1eBk8A1f5se
	xg50eoxysQlCkoQTfNd7Mkpcfy8YNC3LY66eS2kq3UCH5txC+Bm2pW61ryxMJhBV
	TXlT6xQRsIqjRQroY9PBsLxDgu7uQ==
Received: from ppma13.dal12v.mail.ibm.com (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jhhjpjtra-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 15 Dec 2026 08:45:28 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
	by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF8IWFq740338;
	Tue, 15 Dec 2026 08:45:27 GMT
Received: from smtprelay04.wdc07v.mail.ibm.com ([172.16.1.71])
	by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jhjtggeg6-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 15 Dec 2026 08:45:27 +0000 (GMT)
Received: from smtpav02.dal12v.mail.ibm.com (smtpav02.dal12v.mail.ibm.com [10.241.53.101])
	by smtprelay04.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BF8jPDD13042324
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 15 Dec 2026 08:45:26 GMT
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id B420558060;
	Tue, 15 Dec 2026 08:45:25 +0000 (GMT)
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 1BE055805C;
	Tue, 15 Dec 2026 08:45:20 +0000 (GMT)
Received: from li-fc74f8cc-3279-11b2-a85c-ef5828687581.ibm.com (unknown [9.67.122.238])
	by smtpav02.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Tue, 15 Dec 2026 08:45:19 +0000 (GMT)
From: Srish Srinivasan <ssrish@linux.ibm.com>
To: linux-integrity@vger.kernel.org, keyrings@vger.kernel.org,
        linuxppc-dev@lists.ozlabs.org
Cc: maddy@linux.ibm.com, ritesh.list@gmail.com, sshegde@linux.ibm.com,
        mpe@ellerman.id.au, npiggin@gmail.com, christophe.leroy@csgroup.eu,
        James.Bottomley@HansenPartnership.com, jarkko@kernel.org,
        zohar@linux.ibm.com, linux-kernel@vger.kernel.org,
        linux-security-module@vger.kernel.org, nayna@linux.ibm.com,
        rnsastry@linux.ibm.com, ssrish@linux.ibm.com
Subject: [PATCH v7 0/9] Extend PKWM to support user-created wrapping keys
Date: Tue, 15 Dec 2026 14:15:07 +0530
Message-ID: <20261215084516.445037-1-ssrish@linux.ibm.com>
X-Mailer: git-send-email 2.56.1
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
X-Proofpoint-GUID: G9G8QD2aLlyccLTZ-A0934grKLwNoLi4
X-Authority-Analysis: v=2.4 cv=cZZHPXDM c=1 sm=1 tr=0 ts=6b20fe29 cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=iQ6ETzBq9ecOQQE5vZCe:22 a=VwQbUJbxAAAA:8 a=VnNF1IyMAAAA:8
 a=nZs6LokO8riUzepm8dwA:9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzMyBTYWx0ZWRfXwj1tjjejovn5
 5WeeQqsjeVO3BWoh82PsUs1HQ+Ata8Ody/TPM7vC5TzHQm1hHk8EZsbbpXdf2BDaTfibBrOz9tD
 +Kg14m89+BuKA9kZgW+94uqtOj2eoaI=
X-Proofpoint-ORIG-GUID: 7wuFVtPuVLv7PSgngMG3bXNGmC7KIhMY
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzMyBTYWx0ZWRfX+W9wy7JbnatL
 0kkixKqT14QwgseAKIsm/Zligsp9Ni6UTZ66Gdlk2aEcLgWuu0dVfKnAvGkOaACEaFf3/C2ckXC
 Aq/0rN2hc0lZsPNeGBsNMp0qx0Z3rVXcEg48ecq8Y8uzJps5ju4obUwj6epHQljAwvmCuMFOIYX
 g6I+Z7/+IABzAfHtYx6EstbQhGcOUgQoRFJ2RuJUnWIrBnu79hHgK7sYFpw6bZNQWiZSHgaYCDA
 f5tDLWEsd6KCuARbHpnswtBIxzvcYhgWnIxL/Q7eRPzMqm4MJe+DTsKSGwGAmPj40KzpDils5Zx
 aZrcF24Q4izh4075AedvEUgKyK15Pmtpt2QdZ+SZrqpihZO0qj8LYSUpJpbKmg68zcqa1F41Kw7
 8zMLmy0WBoenkTop25xlHsyROWYMsCsgoUUi8fWc5zoeoJYzPcr12vwc8atJ5SYOqUM/3qESb56
 JV1gXD9yYyfGc/jWvtg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1011 lowpriorityscore=0 phishscore=0 priorityscore=1501 adultscore=0
 spamscore=0 impostorscore=0 bulkscore=0 suspectscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150033
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The PKWM trusted source currently uses a single default wrapping key per
LPAR. This key is created during trusted source initialization, and all
trusted keys backed by PKWM are sealed and unsealed using it.

Recent versions of PKWM allow users to create and manage their own wrapping
keys through a set of lifecycle operations. This patch series brings these
PKWM capabilities into the kernel, allowing users to create, manage, and
select wrapping keys for sealing their trusted keys, rather than requiring
all trusted keys to use the default wrapping key.

This series extends PKWM to support user-created wrapping keys. It adds
the required HCALLs, allows users to select a wrapping key by label when
creating PKWM-backed trusted keys, and introduces a sysfs interface for
managing wrapping keys from userspace.

This patchset also includes six preparatory fixes. These correct double
conversion of PLPKS write, remove, and wrapping key flush errors; align
wrapping length types with the underlying HCALL interfaces; preserve the
original error returned when default wrapping key generation fails;
initialize PKWM output buffer pointers before cleanup; and clear sensitive
PKWM seal and unseal buffers before freeing them.

Changelog:

v6 -> v7:
- Addressed issues reported by Sashiko:
  - Fixed handling of no-match and empty H_CONTINUE responses in
    plpks_get_object_labels()
  - Replaced the PAGE_SIZE-limited list_active and list_revoked
    attributes with per-key directories
  - Serialized wrapping key lifecycle operations to prevent races
    between deletion and state changes
- Replaced the revoke and unrevoke attributes with a per-key state
  attribute
- Excluded the default wrapping key from the sysfs interface

v5 -> v6:
- Hardened wrapping key lifecycle HCALL helpers
  - Default wrapping key check
  - Component prefix and wrapping key handling
  - Label length validation
  - -ENXIO when revoke/unrevoke are unsupported
- Rejected non-ASCII characters in wrapping key labels
- Added stable prerequisite to the wrapping key flush error fix
- Re-ordered the stable fixes

v4 -> v5:
- Addressed issues reported by Sashiko
  - Added HCALL-defined length validation for wrapping operations
  - Cleared stale PLPKS sysfs kobject pointers on initialization failure
  - Documented "default-wrapping-key" as a reserved label without assuming
    it exists
- Dropped Tested-by tags from modified patches

v3 -> v4:
- Addressed issues reported by Sashiko
  - Fixed double conversion of PLPKS object flush errors
  - Initialized PKWM output buffer pointers before cleanup
  - Corrected the documented H_PKS_GET_OBJECTLABELS output field order
  - Prevented stale policy use and caller data modification during
    revocation checks
  - Fixed wrapping key sysfs kobject cleanup
  - Restricted wrapping key sysfs initialization to pseries
- Dropped Tested-by tags from modified patches

v2 -> v3:
- Moved most of the refactoring and hardening patches into a separate
  series:
  https://lore.kernel.org/all/20260923182816.151451-1-ssrish@linux.ibm.com/
- Added a fix to clear sensitive PKWM seal and unseal buffers before
  freeing them
- Added Nageswara's Tested-by tag
- Refined error handling and documented default wrapping key restrictions

v1 -> v2:
- Addressed parameter validation issues reported by Nageswara
- Tweaked PLPKS_WRAPKEY_SYSFS Kconfig help text
- Added two preparatory bug-fix patches
- Cc'd stable@vger.kernel.org where applicable

Srish Srinivasan (9):
  keys/trusted_keys: propagate wrapping key generation errors
  keys/trusted_keys: fix PKWM output buffer cleanup
  keys/trusted_keys: clear sensitive PKWM buffers
  pseries/plpks: fix double conversion of write and remove flush errors
  pseries/plpks: fix double conversion of wrapping key flush errors
  pseries/plpks: fix length types for wrapping operations
  pseries/plpks: add HCALLs for PKWM wrapping key life cycle management
  keys/trusted_keys: enable PKWM wrapping key selection by label
  pseries/plpks: expose PKWM wrapping key management to userspace via
    sysfs

 .../ABI/testing/sysfs-firmware-plpks          |  97 +++
 Documentation/arch/powerpc/papr_hcalls.rst    |  33 +
 .../security/keys/trusted-encrypted.rst       |   4 +-
 arch/powerpc/include/asm/hvcall.h             |   5 +-
 arch/powerpc/include/asm/plpks.h              |  40 +-
 arch/powerpc/platforms/pseries/Kconfig        |  15 +
 arch/powerpc/platforms/pseries/Makefile       |   1 +
 arch/powerpc/platforms/pseries/plpks-sysfs.c  |  14 +
 .../platforms/pseries/plpks-wrapkey-sysfs.c   | 363 +++++++++++
 arch/powerpc/platforms/pseries/plpks.c        | 600 ++++++++++++++++--
 include/keys/trusted_pkwm.h                   |   3 +
 security/keys/trusted-keys/trusted_pkwm.c     |  52 +-
 12 files changed, 1165 insertions(+), 62 deletions(-)
 create mode 100644 arch/powerpc/platforms/pseries/plpks-wrapkey-sysfs.c

-- 
2.52.1


