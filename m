Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59F23606A332
	for <linuxppc-dev@archiver.kernel.org>; Mon, 21 Dec 2026 09:04:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=Di1BvG8d
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jtC4b6bQjz2yb9;
	Mon, 21 Dec 2026 20:04:31 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797843871;
	cv=none; b=O9bWEg16sqaFmPZy1mfL7NhJCXISYAwUrFg2AgqlzGHW/KKHS7LKkcGTWt/N7d5dgbZguTNZ3oD9qI5yjnV+yGu/c33EMKCFMmEbVt2E3oEti7SKx2tMzvjmVOO9D45NSa8rvdk76IEWiWJPQOTVOMj9nlNB6Zq+m2Vmg2ZQBHAZMy/QIS/r3c+2YdzrzHJNqL+qZiB4aixiBKWDvsgb3QWll3Nj4M74Ly2CBPeP+e5p8/wn6RyZ5ylKQ2uKCCfg6R8XxPj7MvgftRZWEDOhXYZGpQCs2ixgR7j+5NdENtSWVOmmVWkV0psXXFe94zvcd+sFcjA+dF7slA3PzXZYQQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797843871; c=relaxed/relaxed;
	bh=7168EbDAvSyA9EJvXSgTM/zWQO09fj4TLXjyypmtGpc=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version; b=Yxit/YS1rh23r8rXji8unzfFnBpujFOu1+ZOHXZrO0P++A/DjorDzZ/sUKkdoDpu2nTQcfexxsI+zHoxnUrJsGlh4orfVcsFvXunYm96J65RT9r88rEorhEdyqHNz7Mqn8JKelvlBUCnTMFCOTMSqsumfBamlkIcimsO58VFoLonAA3AtbBkXzACekHzOBoEYQdsRM5w5CW+tEUJz9w9lxLoL1CYG3DI82TxilPCnk7mOaJjd+eAdLeK42VOgczejYaZA1J5N8DWhPpSrk8jOgBHnO+d+KPeEiSyqIn7KgkrgjeNV1hjtB8sTHjcX2sE3WfbjqA7Gp8ju5XAFnZD5w==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com; dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=Di1BvG8d; dkim-atps=neutral; spf=pass (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=ssrish@linux.ibm.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.ibm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=Di1BvG8d;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.ibm.com (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=ssrish@linux.ibm.com; receiver=lists.ozlabs.org)
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jtC4Z4Vbmz2yYs
	for <linuxppc-dev@lists.ozlabs.org>; Mon, 21 Dec 2026 20:04:30 +1100 (AEDT)
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL80NRp952449;
	Mon, 21 Dec 2026 09:04:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=pp1; bh=7168EbDAvSyA9EJvXSgTM/zWQO09fj4TLXjyypmtG
	pc=; b=Di1BvG8dNMPw+YFkFBV2Bzerhxu+rXRuqB+StBhAmoCXJQdFJANcln1Tj
	QKsTy82KhEXo/cy28sOuzgmL+jjQM+7QsqDRnaXsdXXqopIsD9oC1vENoCSkcSA2
	xbcEugn+84GIUE7ygWCoxz7KhGJrS6rwQHvVGWaPuDhnHadMk9cNO/cWu8FlOxzF
	j/OQ6ENdR/bRoYpc5QESX+O1s+dT5uL1y0bbzCriQVp9EQxHcUb0LlLZ6n+KODKd
	sLI5fNyHU4XSLlrdA1bJEmkfmtTblEUClfmBJqOKDUGJfMSiD9ahqjOu2EO2FEsy
	Q7+xCXOqZwpWxc5Nl/Q1Obo1kTP2w==
Received: from ppma21.wdc07v.mail.ibm.com (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jnkmk7s5j-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 21 Dec 2026 09:04:16 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma21.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL7oUNI399899;
	Mon, 21 Dec 2026 09:04:16 GMT
Received: from smtprelay03.dal12v.mail.ibm.com ([172.16.1.5])
	by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jp58jv4em-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 21 Dec 2026 09:04:16 +0000 (GMT)
Received: from smtpav02.wdc07v.mail.ibm.com (smtpav02.wdc07v.mail.ibm.com [10.39.53.229])
	by smtprelay03.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BL94Eb215270598
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 21 Dec 2026 09:04:14 GMT
Received: from smtpav02.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 6EBB058060;
	Mon, 21 Dec 2026 09:04:14 +0000 (GMT)
Received: from smtpav02.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 70B795805C;
	Mon, 21 Dec 2026 09:04:06 +0000 (GMT)
Received: from li-fc74f8cc-3279-11b2-a85c-ef5828687581.ibm.com (unknown [9.67.84.197])
	by smtpav02.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Mon, 21 Dec 2026 09:04:06 +0000 (GMT)
From: Srish Srinivasan <ssrish@linux.ibm.com>
To: linux-integrity@vger.kernel.org, keyrings@vger.kernel.org,
        linuxppc-dev@lists.ozlabs.org
Cc: maddy@linux.ibm.com, ritesh.list@gmail.com, sshegde@linux.ibm.com,
        mpe@ellerman.id.au, npiggin@gmail.com, christophe.leroy@csgroup.eu,
        James.Bottomley@HansenPartnership.com, jarkko@kernel.org,
        zohar@linux.ibm.com, linux-kernel@vger.kernel.org,
        linux-security-module@vger.kernel.org, nayna@linux.ibm.com,
        rnsastry@linux.ibm.com, ssrish@linux.ibm.com
Subject: [PATCH v10 0/9] Extend PKWM to support user-created wrapping keys
Date: Mon, 21 Dec 2026 14:33:53 +0530
Message-ID: <20261221090402.848667-1-ssrish@linux.ibm.com>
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
X-Proofpoint-GUID: WXwRdRUYnjCV5zUaznc-7IVQjoVt45jQ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyNCBTYWx0ZWRfX/oqyGhoMriI6
 H/4OesuYhPKnnytSBOGERWLRqQy0U+gMzyJ7RFIOAVMAphTSuMnj+fzYamKtBaN7cjw186yrNSn
 FEjH6xIM0EcNQUcEbP2398Qp9vuhGow=
X-Proofpoint-ORIG-GUID: aBFdFQdSm3GKaT5vdbrx7gg876FIYYhV
X-Authority-Analysis: v=2.4 cv=W5mtxhWk c=1 sm=1 tr=0 ts=6b28eb91 cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=RzCfie-kr_QcCd8fBx8p:22 a=VwQbUJbxAAAA:8 a=VnNF1IyMAAAA:8
 a=zteDqQaQ9p8UQes46LIA:9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyNCBTYWx0ZWRfX4m3jH5VXeQUN
 klHkYdAXhFiYe84PGXDnsRXbBZ2almuKSqlAWPFEnRz7Z9k2aYpUoi7bvTT1GqbKR9UovRSTeeT
 QVQfMJ4SPznOMCVbqasSzmuaPZzATmuvjE1LFyFVmjp3dSa1jaJa2jxy99UPmtdjrHLkM+T/Si9
 CB8t/mWd1eaFo9dR/NcU6pGhM7SdlaeF9vBCKmkFTh2rVfGbuBGsL8rd0ZkLG07ICSqBz8vCgK1
 DkrA1/+NSUn+VObu2Z3sF3BjOjRVLtqq/XOUu4mAxKOEJaGzhikr/AzCFmpBMoEtLqNSKuJ+05D
 3ckO7rfQ21AqNU9YO1XEzxFn3oDG9GPdJ4U0w39t8es6B5o5qb+0Y4G08T+zOHxqm1VMglOsfiU
 7IeE19B0ful9RA+4t8UG2yFjyw/m1AZLxHEyOZas/h4JagIQn1TQYm/WgkoxKKELOrNUElfN7eo
 ta8aCVExEDpvRaT0iqw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 clxscore=1015 impostorscore=0 priorityscore=1501 malwarescore=0
 adultscore=0 lowpriorityscore=0 spamscore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210024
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

v9 -> v10:
- Addressed issues reported by Sashiko:
  - Rolled back a created wrapping key on any flush failure, not only on
    a timeout
  - Documented that the object labels buffer is freed with kvfree()

v8 -> v9:
- Addressed issues reported by Sashiko:
  - Reinstated the wrapping key check in plpks_read_var()
  - Removed wrapkey sysfs entries on initialization failure
  - Avoided large physically contiguous allocations when listing object
    labels
  - Matched the OS value of object labels when listing them
  - Rolled back a created wrapping key when its flush is not confirmed

v7 -> v8:
- Addressed issues reported by Sashiko:
  - Hardened PLPKS object label retrieval against malformed responses
  - Hardened wrapkey sysfs initialization and key deletion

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
 .../platforms/pseries/plpks-wrapkey-sysfs.c   | 410 ++++++++++++
 arch/powerpc/platforms/pseries/plpks.c        | 621 ++++++++++++++++--
 include/keys/trusted_pkwm.h                   |   3 +
 security/keys/trusted-keys/trusted_pkwm.c     |  52 +-
 12 files changed, 1236 insertions(+), 59 deletions(-)
 create mode 100644 arch/powerpc/platforms/pseries/plpks-wrapkey-sysfs.c

-- 
2.52.1


