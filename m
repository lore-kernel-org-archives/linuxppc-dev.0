Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89257606A33E
	for <linuxppc-dev@archiver.kernel.org>; Sun, 20 Dec 2026 17:52:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=crx+LmSx
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jspr359V8z30gY;
	Mon, 21 Dec 2026 04:52:19 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797789139;
	cv=none; b=W93CtGTws5Gwgl7EeQHMWeYZRBUFw8O6yZ/nLUw9WnBPVLy5MGmAiYf9/PGAGGQYEKEWD+dYzxDM8E+I+IT+BDuZUh8gDi2hBcvwlAiEJaaHv5tBveUvekX8vuR4/uvVXA6/HfFImaoyCw97BrIkQof89Nwouslny5e9KBMzBIx5zg/XxSkVYR4uZbi6GLEtp5DMI2qTnWJCjBiP2xPgLvS0IaULXAC1zW/Ro3Pz8mytK4Yl6pJH/D4qkZGDhw/Hv2CoYxQrHlMdf74CfNVg9/FjKjhkqa7COYCxzRQ2vIJKBNvhzOTROuM/h8lbD0cfdrw78Sw7eqbhi9zBfZti0w==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797789139; c=relaxed/relaxed;
	bh=focWcqXmozF2Bq2tfWFM1Lb2mejJWrMYyHqpOBVqiGg=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version; b=UA0YXkzt7F/tMpbP7RBNP+tIl1DeAinytFkzlFfhZ7jTqNyUETclOINOhbVAg+xGOuu3XIqDhWwpHV71qICi4/LFZdHIGun1/ipyJ0gQ1L1VU2y0X44RI55fmhGTZxyGK//G2KU/i9Rtop1PldDRYxGgUq0P6R+hlDHN4Ayg9FD7IavcnXZnIFLSB8U3OhRil7fLk0xQHQdcYINV9DvG09QG9YnDPcTfVRKqEKGr/xZaru+1JbiEYsYQxQj6TG+BjTlNxbhoCdGH3PBnyS18reYIca1qcrlAjiFvW0Gb/vCYT9c2XGmnH0qXRJpouiHMtgBF7pr41FXXYN43e3am0A==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com; dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=crx+LmSx; dkim-atps=neutral; spf=pass (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=ssrish@linux.ibm.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.ibm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=crx+LmSx;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.ibm.com (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=ssrish@linux.ibm.com; receiver=lists.ozlabs.org)
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jspr251GCz30VT
	for <linuxppc-dev@lists.ozlabs.org>; Mon, 21 Dec 2026 04:52:18 +1100 (AEDT)
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BKHfi4I3388991;
	Sun, 20 Dec 2026 17:51:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=pp1; bh=focWcqXmozF2Bq2tfWFM1Lb2mejJWrMYyHqpOBVqi
	Gg=; b=crx+LmSxfAfrgVF529KQpIT1MmEi5oIB4jA+goTpVyprmhpXKwfbMB22Y
	wMDhB3BLhX/vGc0vQ76zRIaHDPgUgGhgz66lhZvPAScEJv++eY0i76yGlG2IO+Gn
	6Li1aLks/df4/FNmucLO5utVKOdyUu/HJQo9VSykSZi9Msb3+oZ1uSiOn7EzcpNm
	oVxZLWdktJ7coLkWR8eLgSpJPBc6krGqdRoEVMkWi4Ebm6Quh+cyGeOxfHRh4mcW
	2lFknM6ggKyr8rQ/h9a56OJsGOvKSlyA4Djj8XWy506KeQiuiuakrFosxfiX6X0j
	5KG2GFPe/XSsg7aXhHA9D0SvaYeaw==
Received: from ppma11.dal12v.mail.ibm.com (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jp2uej7cv-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Sun, 20 Dec 2026 17:51:57 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
	by ppma11.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BKHnwNU2213114;
	Sun, 20 Dec 2026 17:51:56 GMT
Received: from smtprelay06.wdc07v.mail.ibm.com ([172.16.1.73])
	by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jp6xy9sf0-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Sun, 20 Dec 2026 17:51:56 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (smtpav01.dal12v.mail.ibm.com [10.241.53.100])
	by smtprelay06.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BKHpsJa21955236
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Sun, 20 Dec 2026 17:51:54 GMT
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 7F65D58058;
	Sun, 20 Dec 2026 17:51:54 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 9794558057;
	Sun, 20 Dec 2026 17:51:45 +0000 (GMT)
Received: from li-fc74f8cc-3279-11b2-a85c-ef5828687581.ibm.com (unknown [9.67.84.154])
	by smtpav01.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Sun, 20 Dec 2026 17:51:45 +0000 (GMT)
From: Srish Srinivasan <ssrish@linux.ibm.com>
To: linux-integrity@vger.kernel.org, keyrings@vger.kernel.org,
        linuxppc-dev@lists.ozlabs.org
Cc: maddy@linux.ibm.com, ritesh.list@gmail.com, sshegde@linux.ibm.com,
        mpe@ellerman.id.au, npiggin@gmail.com, christophe.leroy@csgroup.eu,
        James.Bottomley@HansenPartnership.com, jarkko@kernel.org,
        zohar@linux.ibm.com, linux-kernel@vger.kernel.org,
        linux-security-module@vger.kernel.org, nayna@linux.ibm.com,
        rnsastry@linux.ibm.com, ssrish@linux.ibm.com
Subject: [PATCH v9 0/9] Extend PKWM to support user-created wrapping keys
Date: Sun, 20 Dec 2026 23:21:30 +0530
Message-ID: <20261220175139.503636-1-ssrish@linux.ibm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIwMDA0OSBTYWx0ZWRfX7m/Bw3naOdO9
 ruquFXE9SF1/aTPWfxqqqmOkFRTTZtXVgCM0mp6Bbt1P4hx54nvDF/2QK5TabzTOF5i+4o5ne3P
 8vrCtHLCEfsMMVtXLQkKzxHwXqHFZCcMRYdnjE1EIKNQrCGpqmREHRVWxGM3bgnym53aX1RHgvZ
 2v27GzJVQob/hPiDZvAd8O4/waLI/hxNHNh2I0rNaafzKkT31NqvZzlhzSgY87Rn4ZVDdbteTkb
 yxw2znEUXrADgelBOrVTYq0OOQtQLiUOTuJP4reZe/rmyFTwaEPHo/XL+ZNcz5TrMVgGhDY62P+
 ZuoAmwlTsqkKV8U7cvejJJ34nBIst9qwatJkZLyCupE8yKCwcOkhDI0LLTquBiS4JLVbVw6wrL5
 pnw6ZOqBIquhkoT5K3qHZzgAPyRnRJrm9sFe2NPhSs3hq6oyPXmQhw0fmCNTYQSgkTreOms9Dw/
 w9KYjuqhIjUYP3bhDrQ==
X-Proofpoint-ORIG-GUID: oNJ8-pGwv1B5IkBVOGVfea95sVTjkZMq
X-Authority-Analysis: v=2.4 cv=e6qT2qp/ c=1 sm=1 tr=0 ts=6b2815be cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=Y2IxJ9c9Rs8Kov3niI8_:22 a=VwQbUJbxAAAA:8 a=VnNF1IyMAAAA:8
 a=sTRqKsj3IENJW_XSvx0A:9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIwMDA0OSBTYWx0ZWRfXx1CWYWV2XN2J
 dacUcuU8FZul4iqMnS80n31+XJhmtTbtaamsKXmPjQon6ikqEhsUUroivZXjCOVWVhs9kOddZ+x
 4FrpGtqocT5RgYu/hvQhxRr53ckaKro=
X-Proofpoint-GUID: aZYvAgjMW7Prm6Bt8q5FV9EaruxFEzbY
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-20_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 malwarescore=0 clxscore=1015 priorityscore=1501 adultscore=0
 suspectscore=0 bulkscore=0 impostorscore=0 lowpriorityscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612200049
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
 .../platforms/pseries/plpks-wrapkey-sysfs.c   | 409 ++++++++++++
 arch/powerpc/platforms/pseries/plpks.c        | 614 ++++++++++++++++--
 include/keys/trusted_pkwm.h                   |   3 +
 security/keys/trusted-keys/trusted_pkwm.c     |  52 +-
 12 files changed, 1228 insertions(+), 59 deletions(-)
 create mode 100644 arch/powerpc/platforms/pseries/plpks-wrapkey-sysfs.c

-- 
2.52.1


