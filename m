Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB4BF606A33C
	for <linuxppc-dev@archiver.kernel.org>; Wed, 16 Dec 2026 10:50:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=ov5GkSIp
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jq9gW0sRDz3cdM;
	Wed, 16 Dec 2026 21:50:47 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797418247;
	cv=none; b=iDvjAmARpY5T+0MVtDTBX9oGwJ8daIH78GILpxQESkyn6JLh+NNes8vZ+Hf6ohx7G3FIU8o8V+dYV4AhDZr8+l0xLdrFbnZ8Gke6+e2p8CLpb1zIGlLSFPGEgaOm9UcvaAkOxdReXdD7uHNzZETH6cs3V3kqC8ciftGOwWVeoO3+zMwc3j6uKS/XVjwVVV+4K1E+3uKTQytw9VM1Zqb1omr4Jj8YYpgKOjCdKJYHLAxkku2cFveQbZNVNcmHgEm4zqTKS2jkhwg4JRH52A3c7YXniXw8gq6ukA42Q0T8QWMKw09dcJTEOU0HzsWbjP7mtS6/FXVGxY4JRnOkxlA70g==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797418247; c=relaxed/relaxed;
	bh=68lSw8uGm1Dm76PM3LXZUlLWAsDH3iArHkBXKVmW+UY=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version; b=SRLg7rHy9955oRaZeLkkxEUEytrfmMJu02659VqDxcMOD1mm5WX/V6wMxKnrmNWGhE1WUuvsp59aJiIFYtJYYxeQU016iAzJht9KjZBGizH6fYRR9nhfr/lTUtpPb6DGUsHyY0TA/Hz2Rc/8JLZwpphVQ2GSzF1Un42Xc7ATuyl9aeQOydqi702lWclXE//7Tr8am+l276fbsQtpHafJKCLuH+Hlw0lfUP4UAjTBKRW3SW0BbJJFl2UCGNtacJ62m8RkObmIZ+iWme47xri5CyyLBsQPuaIppfbDnMERA7tQEmvBSsomTDguq7D4qjMpWS4XtrL0jGywJRuFVL1E3A==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com; dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=ov5GkSIp; dkim-atps=neutral; spf=pass (client-ip=148.163.156.1; helo=mx0a-001b2d01.pphosted.com; envelope-from=ssrish@linux.ibm.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.ibm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=ov5GkSIp;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.ibm.com (client-ip=148.163.156.1; helo=mx0a-001b2d01.pphosted.com; envelope-from=ssrish@linux.ibm.com; receiver=lists.ozlabs.org)
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jq9gV0qC3z3cdD
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 16 Dec 2026 21:50:45 +1100 (AEDT)
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG8UTYQ3191459;
	Wed, 16 Dec 2026 10:50:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=pp1; bh=68lSw8uGm1Dm76PM3LXZUlLWAsDH3iArHkBXKVmW+
	UY=; b=ov5GkSIpoAwjIVtCj0wFMJlVbytHqosuI4rPVq69cl+OgXSS8wFLx11GY
	puoSGkeoKXpBuMa2ajFjIwqJy7VV1whCBXbCKUV2kf65xHfPkbsTT0ifw7ueZPQV
	F3MY2Bc69KFiHJkYzI19jZGAqRlGPoYAtsB2j9W5NVzRVIREZXPki3OIGqStYqef
	IBpA6bLOPsIDNFsED5hAHG+gQH5T/XQ4eESH8xrrYsewzO3uKm6bnCznbh2MRwju
	m5GWV9eYZWlbgwpFW2rqlPX4FLftjhgJMwul+aLS/RXVbgsbhGntuawvqsr8b+3e
	5vhjwa2hl+IzjefZmZamoSYj4QvOQ==
Received: from ppma13.dal12v.mail.ibm.com (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgyfwdb0h-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 16 Dec 2026 10:50:31 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
	by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG8JHOO2672943;
	Wed, 16 Dec 2026 10:50:30 GMT
Received: from smtprelay07.dal12v.mail.ibm.com ([172.16.1.9])
	by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jkdcbad12-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Wed, 16 Dec 2026 10:50:30 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (smtpav01.dal12v.mail.ibm.com [10.241.53.100])
	by smtprelay07.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BGAoTJo23462480
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 16 Dec 2026 10:50:29 GMT
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id B375D5805D;
	Wed, 16 Dec 2026 10:50:29 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 1406558058;
	Wed, 16 Dec 2026 10:50:24 +0000 (GMT)
Received: from li-fc74f8cc-3279-11b2-a85c-ef5828687581.ibm.com (unknown [9.67.109.149])
	by smtpav01.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Wed, 16 Dec 2026 10:50:23 +0000 (GMT)
From: Srish Srinivasan <ssrish@linux.ibm.com>
To: linux-integrity@vger.kernel.org, keyrings@vger.kernel.org,
        linuxppc-dev@lists.ozlabs.org
Cc: maddy@linux.ibm.com, ritesh.list@gmail.com, sshegde@linux.ibm.com,
        mpe@ellerman.id.au, npiggin@gmail.com, christophe.leroy@csgroup.eu,
        James.Bottomley@HansenPartnership.com, jarkko@kernel.org,
        zohar@linux.ibm.com, linux-kernel@vger.kernel.org,
        linux-security-module@vger.kernel.org, nayna@linux.ibm.com,
        rnsastry@linux.ibm.com, ssrish@linux.ibm.com
Subject: [PATCH v8 0/9] Extend PKWM to support user-created wrapping keys
Date: Wed, 16 Dec 2026 16:20:10 +0530
Message-ID: <20261216105019.981823-1-ssrish@linux.ibm.com>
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
X-Authority-Analysis: v=2.4 cv=Rb4FmFtv c=1 sm=1 tr=0 ts=6b226cf7 cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=U7nrCbtTmkRpXpFmAIza:22 a=VwQbUJbxAAAA:8 a=VnNF1IyMAAAA:8
 a=EXf1E-1SCksvYwJBXGEA:9
X-Proofpoint-ORIG-GUID: v_CxBoGsw-tMz1HOXW2CR9mOSNXDWWTy
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0MSBTYWx0ZWRfX8hyd49CcbeG8
 GLFZIDtjrkLoxLvgH7fVMhw8qi5xEynj39tLersbrSnv/i9FSjEM/sypfpv0uyMt3QUMCF1aE/F
 6v9TknSZrjmu2pQ1j0qO9VGVWjWrwlM=
X-Proofpoint-GUID: 82aY12mBVPkix-xjfwyWF-LM1Ce3Ivyc
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0MSBTYWx0ZWRfX809iA6W83aPQ
 R2KhS8UDFK3PsvQ9Uj356h+SqLvnVZJhmxPDtyjP8A164BmbhCoCCdTNkPcb2BSV2SJJ4gkk49S
 9fN/i+UggEOc//5WUYDb4I6JK1DE6DrehhoNEzXam8mMxlSplY3xhDgZQccnupHdxnfDRbeoNl5
 ydY6uV+a2gYMQMKd40ibV2u4ME0MMVN4IgX140gx6g0MF+RfONYLnsk+wB+TclIndnBJaD25TP+
 BP/ptWOKQBKPe++KLkk5rdFLe553Ir38GUOo9/OseyF/8e0Vwfk0RkvUl1E0B6JyIrtepGUo87C
 74HR3lNFCHljVLLivS6xOQmZJQNDnJwDbaXkel53n1lio+lbxDQ5K0aKuqqoJvubqxxMZTOkV22
 tPMYtQDKCijL3jNHywnlyqpjjM8qSsG5dAWw/PsLwEIlWzlR4dOTp6ib0bFsHYuvDEw7QCh70T2
 gv2QlEzfhPZ/A10EA0g==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 impostorscore=0 phishscore=0 clxscore=1015
 priorityscore=1501 malwarescore=0 adultscore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160041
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
 .../platforms/pseries/plpks-wrapkey-sysfs.c   | 389 +++++++++++
 arch/powerpc/platforms/pseries/plpks.c        | 612 ++++++++++++++++--
 include/keys/trusted_pkwm.h                   |   3 +
 security/keys/trusted-keys/trusted_pkwm.c     |  52 +-
 12 files changed, 1203 insertions(+), 62 deletions(-)
 create mode 100644 arch/powerpc/platforms/pseries/plpks-wrapkey-sysfs.c

-- 
2.52.1


