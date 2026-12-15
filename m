Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88C1B606A327
	for <linuxppc-dev@archiver.kernel.org>; Tue, 15 Dec 2026 08:46:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=GCKaNSFF
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jpVz21RNLz3c97;
	Tue, 15 Dec 2026 19:46:54 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797324414;
	cv=none; b=ZsgCbvW7rLAD1wcAZxX1qH2d5kh4yKwLwLsKaGkG/7GOqHH3oD8Ni3W/gEsTwpNfFM0N5KEeHTxSU/QLtqpJshyufmeDDnym5iVM3cellNjcyCJD2Dvd5oW8aAL7708QFKVIHQidaETQe2HgksIEidVSJo0PCJarY3jn71Qhzj+rsNI2mBuwak/rgCIJEe4z3vNupCMF5iaDr2oGMDDNWy4Sv8YM+JfWOCnVFCKa3d/VWLPYsv7vY36dJcGV1ddmA0U3LIVv0ypQ8JGd6ZOeRNo7wEfSOBB3W7ZDPsDRGnDTraGYoN/A6nCvLX9pG38Gv6Vfxintz8aEvFmpkBrdQg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797324414; c=relaxed/relaxed;
	bh=bm9iAitz+yYwaYjO/dmtBJyNAYlyUpIcxcRrQCitZHk=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=PvZdRpGe8FI3IysPSTSLe5W5p2YqmrzcxlGPXXnAHQT0EMa2IbQHS/TkEpusHGThSMBHV+3s2LK7f9CRIuG+V4POglhKYFdLuWyl7WThpnQbnY6fPRITFqZ0hHArfTorF8thtzIX4X0Wb96YnS24ZcBqKVUL1C073ZUWS/k+wrgYjOdQ0S9fTMoh3sj8BWLbzyHJ7R4vOXj4z7SUpIglrvnD2PmDtdpCiEwku1WlJNo/Wo4RnccxlMj0ZjR9Ammi0UpQHOiBJUmEktcBlqzToX/wvR4YOJrY1Q7J7RC/ufUeRl1kwwU3c6upKRN+7WcXsk2BsAe2JiGkbl4EE/7+dQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com; dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=GCKaNSFF; dkim-atps=neutral; spf=pass (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=ssrish@linux.ibm.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.ibm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=GCKaNSFF;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.ibm.com (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=ssrish@linux.ibm.com; receiver=lists.ozlabs.org)
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jpVz06xScz3c8n
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 15 Dec 2026 19:46:52 +1100 (AEDT)
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF3UJWc2245046;
	Tue, 15 Dec 2026 08:46:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=bm9iAitz+yYwaYjO/
	dmtBJyNAYlyUpIcxcRrQCitZHk=; b=GCKaNSFFnhWUb9zb6HSd2UePwCBO2ODvc
	hqLT1u3Oix5c7XqH6b0rzSeBFE2QZD5tTtNP4bsJY/zcDAujkv/AYo/XqgK0swP/
	K0mLvZ/rwuI8G6m4qcjvAbWk9pSfXo5hJ/AypJCXwy3VEAQfwyFOH8o5csvHU8RA
	J2FBrJyriRFYsE6oDQE2CHtR+7qEMbMJy1HhlbbW/wygx8R9Iqep2LfVfrv1AshF
	aN7DWXRjl+ERfTUViwu1LEVqInfGuXPa991c2AxBEjTLA0+1eeidwvXoW19fQwoK
	ud6YNQePth1vC/HtelvQoZTEu/Nv0ewmvr04GtVbJ8tESGm5RHIeg==
Received: from ppma13.dal12v.mail.ibm.com (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgygfnpus-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 15 Dec 2026 08:46:35 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
	by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF8aXwc740327;
	Tue, 15 Dec 2026 08:46:34 GMT
Received: from smtprelay06.wdc07v.mail.ibm.com ([172.16.1.73])
	by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jhjtggemj-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 15 Dec 2026 08:46:34 +0000 (GMT)
Received: from smtpav02.dal12v.mail.ibm.com (smtpav02.dal12v.mail.ibm.com [10.241.53.101])
	by smtprelay06.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BF8kWNo32178926
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 15 Dec 2026 08:46:33 GMT
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 9442F5805F;
	Tue, 15 Dec 2026 08:46:32 +0000 (GMT)
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id A475F58051;
	Tue, 15 Dec 2026 08:46:25 +0000 (GMT)
Received: from li-fc74f8cc-3279-11b2-a85c-ef5828687581.ibm.com (unknown [9.67.122.238])
	by smtpav02.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Tue, 15 Dec 2026 08:46:25 +0000 (GMT)
From: Srish Srinivasan <ssrish@linux.ibm.com>
To: linux-integrity@vger.kernel.org, keyrings@vger.kernel.org,
        linuxppc-dev@lists.ozlabs.org
Cc: maddy@linux.ibm.com, ritesh.list@gmail.com, sshegde@linux.ibm.com,
        mpe@ellerman.id.au, npiggin@gmail.com, christophe.leroy@csgroup.eu,
        James.Bottomley@HansenPartnership.com, jarkko@kernel.org,
        zohar@linux.ibm.com, linux-kernel@vger.kernel.org,
        linux-security-module@vger.kernel.org, nayna@linux.ibm.com,
        rnsastry@linux.ibm.com, ssrish@linux.ibm.com
Subject: [PATCH v7 9/9] pseries/plpks: expose PKWM wrapping key management to userspace via sysfs
Date: Tue, 15 Dec 2026 14:15:16 +0530
Message-ID: <20261215084516.445037-10-ssrish@linux.ibm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215084516.445037-1-ssrish@linux.ibm.com>
References: <20261215084516.445037-1-ssrish@linux.ibm.com>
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
X-Proofpoint-ORIG-GUID: QfIf8rELe2z3kI6QthBhenlnlXMHY61y
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzMyBTYWx0ZWRfX2RM+qm4htmA0
 vKh4jxLpB/G8CDS3n0VWWb6yQOL5YN2fCTATGKjLm4tjCeK5PCMP1sHyOSkAzFnWKHw4GnK7WCo
 8uJ7y27H5PamlfwHhmeTxQINzao9pTo=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzMyBTYWx0ZWRfX0+FDGB0+wBjV
 toxIwqmVVnMSk+IaGZaaVKbeg/+nqEAxd69HZUTW4b1OkJMfh+Hs5s2GGIa6R6f3z+cGzFa0+nj
 gmfZa95ta5yhHLtXHmWLmW7/SsF17TNlVeRbWGE9VoskY7drDAAHELv7Hxb0nOcXigeMUHee9zA
 uLWeG9Blk+ai2A8LyeGdWhL3rguEXbNXxiM1XTg0GmagIhEm/xsNJ5xf8OrPK35N628U1aG5n8n
 u+3IUddqI993Z9xjJhIi/p8loKXjNsxOmLIWRWSn9HTLMJRJTTn4rtigfkCyVuLR0wjNkm7ZLxm
 5TMU/NRsHp4AfdhMLZUJ8Dr6RBDWYVvGiTX9G081nPQnAdYUbTxAJqXZXYbHitqK6xx70nGwRcc
 zDncl+IyVhgjLGys0iAhG4U9b4wEM2urBsgqYskqdV6wxLuy1e1hGwYO7ze2EKLFGL9y939aKf8
 bIqTAFjsSS4nzk6+tEQ==
X-Authority-Analysis: v=2.4 cv=PdVqFShd c=1 sm=1 tr=0 ts=6b20fe6c cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=V8glGbnc2Ofi9Qvn3v5h:22 a=VnNF1IyMAAAA:8 a=WJGtXZCqwsjrjzYZ0Y4A:9
X-Proofpoint-GUID: dzGBb0kJIq_e7mYKAzlmJ3EH4ZVW0IYZ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 malwarescore=0 priorityscore=1501 spamscore=0
 lowpriorityscore=0 suspectscore=0 clxscore=1015 bulkscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150033
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The PKWM trusted source currently uses a single default wrapping key
created during initialization. However, PKWM also supports user-created
wrapping keys for better isolation between trusted keys.

Expose wrapping key lifecycle operations through sysfs to allow users to
create and manage their own wrapping keys.

Create a sysfs interface at /sys/firmware/plpks/wrapkey with the following
attributes:

  create              - Create a new wrapping key with a user-provided
			label
  delete              - Delete a revoked wrapping key by label
  keys/<label>/state  - Read the state ("active" or "revoked") of a
                        wrapping key. Write "revoked" to revoke it or
                        "active" to unrevoke it

Represent each user-created wrapping key as a directory under keys/, named
after the key label, with a state attribute for querying and changing its
state. Enumerate the wrapping keys by listing the keys/ directory. Key
labels may contain only alphanumeric characters.

Wrapping key lifecycle constraints:
- A wrapping key must be revoked before it can be deleted
- Revoked wrapping keys cannot be used for wrap operations until unrevoked
- The label "default-wrapping-key" is reserved for the default wrapping
  key and cannot be used when creating a wrapping key through this
  interface
- The default wrapping key cannot be deleted, revoked, or unrevoked through
  this interface and is not listed under keys/

Wrapping keys are stored as confidential objects in PLPKS and are not
exposed to userspace. Only the labels of user-created wrapping keys are
exposed for identification and management.

User-created wrapping keys can be selected for seal operations using the
wrapping_key=<label> option.

Signed-off-by: Srish Srinivasan <ssrish@linux.ibm.com>
---
 .../ABI/testing/sysfs-firmware-plpks          |  97 +++++
 arch/powerpc/include/asm/plpks.h              |   9 +
 arch/powerpc/platforms/pseries/Kconfig        |  15 +
 arch/powerpc/platforms/pseries/Makefile       |   1 +
 arch/powerpc/platforms/pseries/plpks-sysfs.c  |  14 +
 .../platforms/pseries/plpks-wrapkey-sysfs.c   | 363 ++++++++++++++++++
 arch/powerpc/platforms/pseries/plpks.c        |   1 -
 7 files changed, 499 insertions(+), 1 deletion(-)
 create mode 100644 arch/powerpc/platforms/pseries/plpks-wrapkey-sysfs.c

diff --git a/Documentation/ABI/testing/sysfs-firmware-plpks b/Documentation/ABI/testing/sysfs-firmware-plpks
index cba061e4eee2..b457009121cc 100644
--- a/Documentation/ABI/testing/sysfs-firmware-plpks
+++ b/Documentation/ABI/testing/sysfs-firmware-plpks
@@ -56,3 +56,100 @@ Description:	Bitmask of the wrapping features indicating the wrapping
 		algorithms that are supported for the H_PKS_WRAP_OBJECT requests
 		, represented as a 8 byte hexadecimal ASCII string. Consult the
 		hypervisor documentation for what these flags mean.
+
+What:		/sys/firmware/plpks/wrapkey
+Date:		November 2026
+Contact:	Srish Srinivasan <ssrish@linux.ibm.com>
+Description:	This directory provides an interface for creating and managing
+		user-created PKWM wrapping keys.
+
+		The directory is present only when CONFIG_PLPKS_WRAPKEY_SYSFS is
+		enabled and the system supports the H_PKS_{UN}REVOKE_OBJECT
+		interfaces.
+
+		Wrapping key labels may contain only alphanumeric characters.
+		The wrapping keys themselves are stored as confidential PLPKS
+		objects and are not exposed to userspace. Only the labels and
+		states of user-created wrapping keys are exposed for
+		identification and management.
+
+		Each user-created wrapping key is represented by a directory
+		under keys/, named after the key label. User-created wrapping
+		keys can be enumerated by listing the keys/ directory.
+
+		The label "default-wrapping-key" is reserved for the default
+		wrapping key and cannot be used for a user-created wrapping key.
+		The default wrapping key cannot be deleted, revoked, or
+		unrevoked through this interface and is not listed under keys/.
+
+What:		/sys/firmware/plpks/wrapkey/create
+Date:		November 2026
+Contact:	Srish Srinivasan <ssrish@linux.ibm.com>
+Description:	(WO) Create a wrapping key with the specified label, except
+		"default-wrapping-key", which is reserved for the default
+		wrapping key.
+
+		On success, the keys/<label> directory is created and the
+		initial state of the wrapping key is "active".
+
+		For example, to create a wrapping key labelled "wk1":
+
+			echo -n wk1 > /sys/firmware/plpks/wrapkey/create
+
+		or:
+
+			printf '%s' 'wk1' > /sys/firmware/plpks/wrapkey/create
+
+What:		/sys/firmware/plpks/wrapkey/delete
+Date:		November 2026
+Contact:	Srish Srinivasan <ssrish@linux.ibm.com>
+Description:	(WO) Delete a revoked wrapping key identified by the specified
+		label. A wrapping key must be revoked before it can be deleted.
+		The default wrapping key, named "default-wrapping-key", cannot
+		be deleted.
+
+		On success, the directory keys/<label> is removed.
+
+		For example, to delete a revoked wrapping key labelled "wk1":
+
+			echo -n wk1 > /sys/firmware/plpks/wrapkey/delete
+
+		or:
+
+			printf '%s' 'wk1' > /sys/firmware/plpks/wrapkey/delete
+
+What:		/sys/firmware/plpks/wrapkey/keys
+Date:		November 2026
+Contact:	Srish Srinivasan <ssrish@linux.ibm.com>
+Description:	This directory contains one subdirectory for each user-created
+		wrapping key, named after the label of the wrapping key. The
+		wrapping keys can be enumerated by listing this directory. The
+		default wrapping key, named "default-wrapping-key", is not
+		listed.
+
+		For example:
+
+			ls /sys/firmware/plpks/wrapkey/keys
+
+What:		/sys/firmware/plpks/wrapkey/keys/<label>/state
+Date:		November 2026
+Contact:	Srish Srinivasan <ssrish@linux.ibm.com>
+Description:	(RW) Read or change the state of the wrapping key identified by
+		<label>.
+
+		Reading the attribute returns one of the following values:
+
+			active
+			revoked
+
+		A revoked wrapping key cannot be used for seal or unseal
+		operations until it is unrevoked.
+
+		Write "revoked" to revoke the wrapping key. Write "active" to
+		unrevoke a revoked wrapping key.
+
+		For example, to revoke and then unrevoke a wrapping key
+		labelled "wk1":
+
+			echo revoked > /sys/firmware/plpks/wrapkey/keys/wk1/state
+			echo active > /sys/firmware/plpks/wrapkey/keys/wk1/state
diff --git a/arch/powerpc/include/asm/plpks.h b/arch/powerpc/include/asm/plpks.h
index abf8a71cf3f2..fa0380560f12 100644
--- a/arch/powerpc/include/asm/plpks.h
+++ b/arch/powerpc/include/asm/plpks.h
@@ -56,6 +56,8 @@
 // Component for a PKWM wrapping key
 #define PLPKS_WRAPKEY_COMPONENT	"PLPKSWR"
 
+#define PLPKS_OBJLABEL_LEN_FIELD_SIZE	2
+
 struct plpks_var {
 	char *component;
 	u8 *name;
@@ -144,6 +146,9 @@ int plpks_get_object_labels(u8 **output_buf, u64 *output_len,
 
 bool plpks_revoke_is_supported(void);
 
+int plpks_init_child_kobj(struct kobject *kobj, const struct kobj_type *ktype,
+			  const char *name);
+
 #else // CONFIG_PSERIES_PLPKS
 static inline bool plpks_is_available(void) { return false; }
 static inline u16 plpks_get_passwordlen(void) { BUILD_BUG(); }
@@ -151,6 +156,10 @@ static inline void plpks_early_init_devtree(void) { }
 static inline int plpks_populate_fdt(void *fdt) { BUILD_BUG(); }
 static inline int plpks_config_create_softlink(struct kobject *from)
 						{ return 0; }
+static inline int plpks_init_child_kobj(struct kobject *kobj,
+					const struct kobj_type *ktype,
+					const char *name)
+						{ return 0; }
 #endif // CONFIG_PSERIES_PLPKS
 
 #endif // _ASM_POWERPC_PLPKS_H
diff --git a/arch/powerpc/platforms/pseries/Kconfig b/arch/powerpc/platforms/pseries/Kconfig
index 7d125e288f6e..a2279da80387 100644
--- a/arch/powerpc/platforms/pseries/Kconfig
+++ b/arch/powerpc/platforms/pseries/Kconfig
@@ -215,3 +215,18 @@ config PPC_SVM
 	 those guests.
 
 	 If unsure, say "N".
+
+config PLPKS_WRAPKEY_SYSFS
+	bool "Enable sysfs interface to manage user-created PKWM wrapping keys"
+	default n
+	depends on PSERIES_PLPKS
+	depends on SYSFS
+	depends on TRUSTED_KEYS_PKWM
+	help
+	  The PKWM trusted source supports user-created wrapping keys that are
+	  managed by the OS. These wrapping keys can be created, revoked,
+	  unrevoked, and deleted through sysfs. Their labels can also be viewed
+	  through sysfs.
+
+	  Say Y if PLPKS and PKWM are enabled and you want to isolate trusted
+	  keys using user-created wrapping keys.
diff --git a/arch/powerpc/platforms/pseries/Makefile b/arch/powerpc/platforms/pseries/Makefile
index d5f9beec33cc..cad969818b0c 100644
--- a/arch/powerpc/platforms/pseries/Makefile
+++ b/arch/powerpc/platforms/pseries/Makefile
@@ -36,6 +36,7 @@ obj-$(CONFIG_FA_DUMP)		+= rtas-fadump.o
 obj-$(CONFIG_PSERIES_PLPKS)	+= plpks.o plpks-sysfs.o
 obj-$(CONFIG_PPC_SECURE_BOOT)	+= plpks-secvar.o
 obj-$(CONFIG_PSERIES_PLPKS_SED)	+= plpks_sed_ops.o
+obj-$(CONFIG_PLPKS_WRAPKEY_SYSFS) += plpks-wrapkey-sysfs.o
 obj-$(CONFIG_SUSPEND)		+= suspend.o
 obj-$(CONFIG_PPC_VAS)		+= vas.o vas-sysfs.o
 
diff --git a/arch/powerpc/platforms/pseries/plpks-sysfs.c b/arch/powerpc/platforms/pseries/plpks-sysfs.c
index f2436229f323..f462dc50a341 100644
--- a/arch/powerpc/platforms/pseries/plpks-sysfs.c
+++ b/arch/powerpc/platforms/pseries/plpks-sysfs.c
@@ -55,6 +55,17 @@ static umode_t plpks_config_attr_is_visible(struct kobject *kobj,
 	return attr->mode;
 }
 
+int plpks_init_child_kobj(struct kobject *kobj, const struct kobj_type *ktype,
+			  const char *name)
+{
+	kobject_init(kobj, ktype);
+
+	if (!plpks_kobj)
+		return -ENODEV;
+
+	return kobject_add(kobj, plpks_kobj, "%s", name);
+}
+
 int plpks_config_create_softlink(struct kobject *from)
 {
 	if (!plpks_config_kobj)
@@ -89,6 +100,7 @@ static __init int plpks_sysfs_init(void)
 	if (!plpks_config_kobj) {
 		pr_err("Failed to create plpks config kobj\n");
 		kobject_put(plpks_kobj);
+		plpks_kobj = NULL;
 		return -ENOMEM;
 	}
 
@@ -96,7 +108,9 @@ static __init int plpks_sysfs_init(void)
 	if (rc) {
 		pr_err("Failed to create attribute group for plpks config\n");
 		kobject_put(plpks_config_kobj);
+		plpks_config_kobj = NULL;
 		kobject_put(plpks_kobj);
+		plpks_kobj = NULL;
 		return rc;
 	}
 
diff --git a/arch/powerpc/platforms/pseries/plpks-wrapkey-sysfs.c b/arch/powerpc/platforms/pseries/plpks-wrapkey-sysfs.c
new file mode 100644
index 000000000000..b437f0d37ffb
--- /dev/null
+++ b/arch/powerpc/platforms/pseries/plpks-wrapkey-sysfs.c
@@ -0,0 +1,363 @@
+// SPDX-License-Identifier: GPL-2.0+
+/*
+ * Copyright (C) 2026 IBM Corporation <ssrish@linux.ibm.com>
+ *
+ * This code exposes wrapping key management options to the user via the
+ * sysfs
+ */
+
+#define pr_fmt(fmt) "wrapkey-sysfs: " fmt
+
+#include <linux/capability.h>
+#include <linux/slab.h>
+#include <linux/string.h>
+#include <linux/ctype.h>
+#include <linux/kobject.h>
+#include <linux/mutex.h>
+#include <linux/sysfs.h>
+#include <linux/unaligned.h>
+#include <asm/machdep.h>
+#include <asm/plpks.h>
+
+/* Serialize wrapping key create/delete with their sysfs directories */
+static DEFINE_MUTEX(wrapkey_lock);
+
+static struct kobject *wrapkey_kobj;
+static struct kset *wrapkey_keys_kset;
+
+static bool is_wrapkey_label_alnum(const char *key_label, size_t len)
+{
+	size_t i;
+
+	for (i = 0; i < len; i++) {
+		if (!isascii(key_label[i]) || !isalnum(key_label[i])) {
+			pr_err("key label <%*pE> is not alphanumeric\n",
+			       (int)len, key_label);
+			return false;
+		}
+	}
+
+	return true;
+}
+
+static ssize_t state_show(struct kobject *kobj, struct kobj_attribute *attr,
+			  char *buf)
+{
+	struct plpks_var var = { 0 };
+	int rc;
+
+	var.name = (u8 *)kobject_name(kobj);
+	var.namelen = strlen(kobject_name(kobj));
+	var.os = PLPKS_VAR_LINUX;
+	var.component = PLPKS_WRAPKEY_COMPONENT;
+
+	rc = plpks_is_wrapping_key_revoked(&var);
+	if (rc < 0)
+		return rc;
+
+	return sysfs_emit(buf, "%s\n", rc ? "revoked" : "active");
+}
+
+static ssize_t state_store(struct kobject *kobj, struct kobj_attribute *attr,
+			   const char *buf, size_t count)
+{
+	struct plpks_var var = { 0 };
+	bool revoke;
+	int rc;
+
+	if (!capable(CAP_SYS_ADMIN))
+		return -EPERM;
+
+	if (sysfs_streq(buf, "revoked"))
+		revoke = true;
+	else if (sysfs_streq(buf, "active"))
+		revoke = false;
+	else
+		return -EINVAL;
+
+	var.name = (u8 *)kobject_name(kobj);
+	var.namelen = strlen(kobject_name(kobj));
+	var.os = PLPKS_VAR_LINUX;
+	var.component = PLPKS_WRAPKEY_COMPONENT;
+
+	if (revoke)
+		rc = plpks_revoke_wrapping_key(&var);
+	else
+		rc = plpks_unrevoke_wrapping_key(&var);
+
+	return rc ? rc : count;
+}
+
+static struct kobj_attribute state_attr = __ATTR_RW(state);
+
+static struct attribute *wrapkey_state_attrs[] = {
+	&state_attr.attr,
+	NULL,
+};
+
+static const struct attribute_group wrapkey_state_group = {
+	.attrs = wrapkey_state_attrs,
+};
+__ATTRIBUTE_GROUPS(wrapkey_state);
+
+static void wrapkey_key_kobj_release(struct kobject *kobj)
+{
+	kfree(kobj);
+}
+
+static const struct kobj_type wrapkey_key_ktype = {
+	.release	= wrapkey_key_kobj_release,
+	.sysfs_ops	= &kobj_sysfs_ops,
+	.default_groups = wrapkey_state_groups,
+};
+
+static int wrapkey_key_add(const char *label, int len)
+{
+	struct kobject *kobj;
+	int rc;
+
+	kobj = kzalloc_obj(*kobj);
+	if (!kobj)
+		return -ENOMEM;
+
+	kobj->kset = wrapkey_keys_kset;
+	rc = kobject_init_and_add(kobj, &wrapkey_key_ktype, NULL, "%.*s", len,
+				  label);
+	if (rc)
+		kobject_put(kobj);
+
+	return rc;
+}
+
+/*
+ * Add a directory for each user-created wrapping key that already exists in
+ * the PLPKS. The default wrapping key is not managed through this interface.
+ */
+static void wrapkey_populate_keys(void)
+{
+	u8 *obj_labels_buf = NULL, *entry;
+	u64 obj_labels_count = 0, i;
+	u16 obj_label_len, namelen;
+	const char *label;
+	int rc;
+
+	rc = plpks_get_object_labels(&obj_labels_buf, &obj_labels_count,
+				     PLPKS_WRAPKEY_COMPONENT);
+	if (rc) {
+		pr_err("Retrieving object labels failed. rc=%d\n", rc);
+		return;
+	}
+
+	entry = obj_labels_buf;
+	for (i = 0; i < obj_labels_count; i++) {
+		obj_label_len = get_unaligned_be16(entry);
+		namelen = obj_label_len - PLPKS_MAX_LABEL_ATTR_SIZE;
+		label = (const char *)entry + PLPKS_OBJLABEL_LEN_FIELD_SIZE +
+			PLPKS_MAX_LABEL_ATTR_SIZE;
+		entry += PLPKS_OBJLABEL_LEN_FIELD_SIZE + obj_label_len;
+
+		if (!namelen)
+			continue;
+
+		if (namelen == strlen(PLPKS_DEFAULT_WRAPKEY_LABEL) &&
+		    !memcmp(label, PLPKS_DEFAULT_WRAPKEY_LABEL, namelen))
+			continue;
+
+		rc = wrapkey_key_add(label, namelen);
+		if (rc)
+			pr_err("Failed to add <%.*s>. rc=%d\n", namelen, label,
+			       rc);
+	}
+
+	kfree(obj_labels_buf);
+}
+
+/*
+ * Validate a label written to create or delete and set up @var. On success
+ * var->name is allocated and must be freed by the caller.
+ */
+static int wrapkey_prepare_var(const char *buf, size_t count,
+			       struct plpks_var *var)
+{
+	if (!capable(CAP_SYS_ADMIN))
+		return -EPERM;
+
+	if (!count)
+		return -EINVAL;
+
+	if (count > PLPKS_MAX_NAME_SIZE)
+		return -ENAMETOOLONG;
+
+	if (!strcmp(buf, PLPKS_DEFAULT_WRAPKEY_LABEL))
+		return -EPERM;
+
+	if (!is_wrapkey_label_alnum(buf, count))
+		return -EINVAL;
+
+	var->name = kstrndup(buf, count, GFP_KERNEL);
+	if (!var->name)
+		return -ENOMEM;
+
+	var->namelen = count;
+	var->os = PLPKS_VAR_LINUX;
+	var->component = PLPKS_WRAPKEY_COMPONENT;
+
+	return 0;
+}
+
+static ssize_t create_store(struct kobject *kobj, struct kobj_attribute *attr,
+			    const char *buf, size_t count)
+{
+	struct plpks_var var = { 0 };
+	struct kobject *exists;
+	int rc;
+
+	rc = wrapkey_prepare_var(buf, count, &var);
+	if (rc)
+		goto out;
+
+	var.policy = PLPKS_WRAPPINGKEY;
+
+	mutex_lock(&wrapkey_lock);
+
+	exists = kset_find_obj(wrapkey_keys_kset, (char *)var.name);
+	if (exists) {
+		kobject_put(exists);
+		rc = -EEXIST;
+		goto out_unlock;
+	}
+
+	rc = plpks_gen_wrapping_key(&var);
+	if (rc) {
+		pr_err("creation of wrapping key <%s> failed. rc = %d\n",
+		       (char *)var.name, rc);
+		goto out_unlock;
+	}
+
+	rc = wrapkey_key_add((char *)var.name, var.namelen);
+	if (rc) {
+		pr_err("adding sysfs entry for wrapping key <%s> failed. rc = %d\n",
+		       (char *)var.name, rc);
+
+		/* Do not leave a key that cannot be managed behind. */
+		if (plpks_revoke_wrapping_key(&var) ||
+		    plpks_del_wrapping_key(&var))
+			pr_err("rollback of wrapping key <%s> failed\n",
+			       (char *)var.name);
+		goto out_unlock;
+	}
+
+	rc = count;
+out_unlock:
+	mutex_unlock(&wrapkey_lock);
+out:
+	kfree(var.name);
+	return rc;
+}
+
+static ssize_t delete_store(struct kobject *kobj, struct kobj_attribute *attr,
+			    const char *buf, size_t count)
+{
+	struct plpks_var var = { 0 };
+	struct kobject *key_kobj = NULL;
+	int rc;
+
+	rc = wrapkey_prepare_var(buf, count, &var);
+	if (rc)
+		goto out;
+
+	mutex_lock(&wrapkey_lock);
+
+	rc = plpks_del_wrapping_key(&var);
+	if (rc) {
+		pr_err("deletion of wrapping key <%s> failed. rc = %d\n",
+		       (char *)var.name, rc);
+	} else {
+		key_kobj = kset_find_obj(wrapkey_keys_kset, (char *)var.name);
+
+		/*
+		 * kobject_del() is safe under wrapkey_lock:
+		 * no keys/<label> attribute takes it.
+		 */
+		if (key_kobj) {
+			kobject_del(key_kobj);
+
+			/* reference from kset_find_obj() */
+			kobject_put(key_kobj);
+
+			/* reference from kobject_init() */
+			kobject_put(key_kobj);
+		}
+	}
+
+	mutex_unlock(&wrapkey_lock);
+
+	if (rc)
+		goto out;
+
+	rc = count;
+out:
+	kfree(var.name);
+	return rc;
+}
+
+static void wrapkey_kobj_release(struct kobject *kobj)
+{
+	kfree(kobj);
+}
+
+static struct kobj_attribute create_attr = __ATTR_WO(create);
+
+static struct kobj_attribute delete_attr = __ATTR_WO(delete);
+
+static struct attribute *wrapkey_attrs[] = {
+	&create_attr.attr,
+	&delete_attr.attr,
+	NULL,
+};
+
+static const struct attribute_group wrapkey_attr_group = {
+	.attrs = wrapkey_attrs,
+};
+__ATTRIBUTE_GROUPS(wrapkey_attr);
+
+static const struct kobj_type wrapkey_ktype = {
+	.release	= wrapkey_kobj_release,
+	.sysfs_ops	= &kobj_sysfs_ops,
+	.default_groups = wrapkey_attr_groups,
+};
+
+static __init int wrapkey_sysfs_init(void)
+{
+	int rc;
+
+	if (!plpks_revoke_is_supported()) {
+		pr_err("H_PKS_{UN}REVOKE_OBJECT interface not supported\n");
+		return -ENODEV;
+	}
+
+	wrapkey_kobj = kzalloc_obj(*wrapkey_kobj);
+	if (!wrapkey_kobj)
+		return -ENOMEM;
+
+	rc = plpks_init_child_kobj(wrapkey_kobj, &wrapkey_ktype, "wrapkey");
+	if (rc)
+		goto out_put;
+
+	wrapkey_keys_kset = kset_create_and_add("keys", NULL, wrapkey_kobj);
+	if (!wrapkey_keys_kset) {
+		rc = -ENOMEM;
+		goto out_put;
+	}
+
+	wrapkey_populate_keys();
+
+	return 0;
+
+out_put:
+	kobject_put(wrapkey_kobj);
+	wrapkey_kobj = NULL;
+	return rc;
+}
+
+machine_late_initcall(pseries, wrapkey_sysfs_init);
diff --git a/arch/powerpc/platforms/pseries/plpks.c b/arch/powerpc/platforms/pseries/plpks.c
index 37a21a4657c9..534290ced0cc 100644
--- a/arch/powerpc/platforms/pseries/plpks.c
+++ b/arch/powerpc/platforms/pseries/plpks.c
@@ -31,7 +31,6 @@
 #define PLPKS_OBJLABEL_BUF_SIZE	\
 	roundup_pow_of_two(PLPKS_OBJLABEL_BUF_BASE_SIZE)
 
-#define PLPKS_OBJLABEL_LEN_FIELD_SIZE	2
 #define PLPKS_OBJLABEL_PREFIX_LEN	8
 
 #define PLPKS_WRAP_INTERFACE_BIT	3
-- 
2.52.1


