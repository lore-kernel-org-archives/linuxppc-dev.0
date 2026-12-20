Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9004606A681
	for <linuxppc-dev@archiver.kernel.org>; Sun, 20 Dec 2026 17:52:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=CE7+ZUEs
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jsprV1NQJz30WX;
	Mon, 21 Dec 2026 04:52:42 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797789162;
	cv=none; b=Aa7J+mrKzrTlLKKb5D4FuMDMPtX12bKeUKt4icGz0ka6rLCVDC9ey/Prwt3Y1zD5AuT3yFK+keEacbRmFOIhrxyH61iasca7IJe4rsAbPXwQuP2+ups1CEOPvgrxyDO6tIzytRBEBeor9AvVK2Aj8KluU9XfstuvQQsZQLF6yG15uPbk1TZUNiTsf65bhsiQNKQMsV53LeJ3tIyExlLOHdSQrMHaX32Lg/uy53qxKp0J4CCMSF84lF5/bKnfmNv7CHvZnSYVEpz1o50VtmNadtUGTkcNHX9cr0UkIUbzbiwbEvyAqZOHMovrX9pd/KgunpbCIcjPTJDKoAlb1asylA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797789162; c=relaxed/relaxed;
	bh=/hnks2Ets6LQrlNreJOXD9x3/OVja4lbCdGHJYgR2hY=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=ahdXo/wvqm7EqSOf6mnPP7GzI8r5wkWbT6XyT6v3UsZ+T1fG4x9dAwuurmceEjoY7ZjjEItDtG+kkx/DWdTr4c1pt9sTCsWHs+bS7oq1CGe/Vj6v5T4hB0W8rLA7Llx3pCGKHhY3LQH3ohaqHVYvhcWOHJ9M0NGV3Vu93VEt/RpATYgZnYwXxQCfPhGN9GRYC8Mig7LqAzXyKKDQ7Nj7Zz64546b5qjBdMo5uJ1Cg73jzLVIHuw/Ac9J0XZTuJVA0ubWTu+BYQm0rFBjtRZIatHMKeI702kcHbpaaufzIDbi/JHUsSUPbWoOn/VMXIm+ulQHDRy050fnHZlWoKh4mQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com; dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=CE7+ZUEs; dkim-atps=neutral; spf=pass (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=ssrish@linux.ibm.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.ibm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=CE7+ZUEs;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.ibm.com (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=ssrish@linux.ibm.com; receiver=lists.ozlabs.org)
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jsprS5j1vz30WS
	for <linuxppc-dev@lists.ozlabs.org>; Mon, 21 Dec 2026 04:52:40 +1100 (AEDT)
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BKE2BQJ1656366;
	Sun, 20 Dec 2026 17:52:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=/hnks2Ets6LQrlNre
	JOXD9x3/OVja4lbCdGHJYgR2hY=; b=CE7+ZUEs9B9DbF8LbRUdr9wR+VkIBzuOF
	MyNBs/6Kd5DT8ULcPtY8FgNCSHjMpQtS9fQIhAeKald7d9aWQyEKVlW/drPBqYgB
	QCmSEbLbCPH++C5yB5UWiyI9cLD3YHF6QRkFkHc9hxblZC7wdxOUDnZglAPcorQ9
	Dj37G2BnnBdcowP/nIKYrRwk9Y47wfvPUXOmh3dy/ynuvt0DVh+kBHDW3U3Xbfnc
	Xx7gF+Rj4fPBW3mqEWD8kFpC+kzQF8q310wgp/juPQiSXFE+D0X4HchKPbyDm3iB
	3agD4yyB5iFZcrPdoIll9WetUwwzJt9nIT2hxLI1pFSMTAd5Cdabw==
Received: from ppma23.wdc07v.mail.ibm.com (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jp2sfj9by-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Sun, 20 Dec 2026 17:52:26 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BKHnn8j3343484;
	Sun, 20 Dec 2026 17:52:25 GMT
Received: from smtprelay03.wdc07v.mail.ibm.com ([172.16.1.70])
	by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jp5rgsyqh-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Sun, 20 Dec 2026 17:52:25 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (smtpav01.dal12v.mail.ibm.com [10.241.53.100])
	by smtprelay03.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BKHpTYd31785712
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Sun, 20 Dec 2026 17:51:29 GMT
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id BC65F58061;
	Sun, 20 Dec 2026 17:52:23 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 401C858057;
	Sun, 20 Dec 2026 17:52:18 +0000 (GMT)
Received: from li-fc74f8cc-3279-11b2-a85c-ef5828687581.ibm.com (unknown [9.67.84.154])
	by smtpav01.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Sun, 20 Dec 2026 17:52:17 +0000 (GMT)
From: Srish Srinivasan <ssrish@linux.ibm.com>
To: linux-integrity@vger.kernel.org, keyrings@vger.kernel.org,
        linuxppc-dev@lists.ozlabs.org
Cc: maddy@linux.ibm.com, ritesh.list@gmail.com, sshegde@linux.ibm.com,
        mpe@ellerman.id.au, npiggin@gmail.com, christophe.leroy@csgroup.eu,
        James.Bottomley@HansenPartnership.com, jarkko@kernel.org,
        zohar@linux.ibm.com, linux-kernel@vger.kernel.org,
        linux-security-module@vger.kernel.org, nayna@linux.ibm.com,
        rnsastry@linux.ibm.com, ssrish@linux.ibm.com, stable@vger.kernel.org
Subject: [PATCH v9 4/9] pseries/plpks: fix double conversion of write and remove flush errors
Date: Sun, 20 Dec 2026 23:21:34 +0530
Message-ID: <20261220175139.503636-5-ssrish@linux.ibm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261220175139.503636-1-ssrish@linux.ibm.com>
References: <20261220175139.503636-1-ssrish@linux.ibm.com>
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
X-Proofpoint-ORIG-GUID: FfMtVW-zveOd6jZ56be7DVIi_z-FmU30
X-Proofpoint-GUID: wNbTwCHgHSEnEtgThPY2zRNGeumrbhDn
X-Authority-Analysis: v=2.4 cv=frBJ914f c=1 sm=1 tr=0 ts=6b2815da cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=V8glGbnc2Ofi9Qvn3v5h:22 a=VwQbUJbxAAAA:8 a=VnNF1IyMAAAA:8
 a=sSQUMTUHIeIGjBFKCPwA:9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIwMDA0OSBTYWx0ZWRfX6UI15TzPgnS/
 /CRknXsTbh1p6mq2U1cjcwowZ3uWA+qRM0hTjMT4kVe4oHwY7O9mDxUpHpq8bFcynB5HJ0HWc8D
 gkbwWXzPE9DBr2s+rDfsvNpmrLKLCOc=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIwMDA0OSBTYWx0ZWRfX+VxckTFKjcMW
 MUNewqqe4i08Az0nsl/OnLyZRgvFZ5ixd3WA0q7sJkkSBPuoMP7yu4pJv2Jw0PlqTu7mdTVuB72
 Hi2hDr8qiJHQnxZxNlMUsym6XaIs+9SSX2e9LL2fBO2kIumrfHbMWIxu4XRihgaUqPIu03YR6Ci
 JwI+NYvmwpvoFvrf0skAdctnSpCt6W68WdgJ6yrY85ZZtXsBCeQMQVNtdKza4QYl9c5HoVAtY5F
 RHp6BPcGZNtQzObDzEPrfCfP+jgTO3HseCpYfXvyb8HTiY5OyGM4QePPsklyLlQbuaz67hlKmql
 cinekvO+DPOTxz9yg5GiDuIobbQQfnu+YhIXq5+0BWdjZS3clHQnz2Nf8cL4aINji/wJ5ClW4F7
 zkW/H+TaUOszn1cSJFrnZJibc8aasYTKXZVP+H1dCmjEcT1TK3wruejjwrgJLccbozPCVsw5YPs
 9KakTI6DR4Maqo8wCfw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-20_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 adultscore=0 malwarescore=0 bulkscore=0
 impostorscore=0 lowpriorityscore=0 phishscore=0 clxscore=1015
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612200049
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

plpks_confirm_object_flushed() returns zero or a negative Linux errno.
However, plpks_write_var() and plpks_remove_var() pass this return value
through pseries_status_to_err(), which treats it as a raw hypervisor status
and converts it again.

Convert only errors returned by the write and remove HCALLs, and propagate
errors from plpks_confirm_object_flushed() unchanged.

Fixes: 2454a7af0f2a ("powerpc/pseries: define driver for Platform KeyStore")
Cc: stable@vger.kernel.org # 6.0
Signed-off-by: Srish Srinivasan <ssrish@linux.ibm.com>
---
 arch/powerpc/platforms/pseries/plpks.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/arch/powerpc/platforms/pseries/plpks.c b/arch/powerpc/platforms/pseries/plpks.c
index 240cd5632446..110251914b51 100644
--- a/arch/powerpc/platforms/pseries/plpks.c
+++ b/arch/powerpc/platforms/pseries/plpks.c
@@ -714,6 +714,7 @@ int plpks_signed_update_var(struct plpks_var *var, u64 flags)
  * -ENOMEM	if unable to store the requested object in the space available
  * -EBUSY	if unable to handle the request
  * -EEXIST	if the object label already exists
+ * -ETIMEDOUT	if the object was not flushed to storage in time
  *
  * Returns: On success 0 is returned, a negative errno if not.
  */
@@ -750,8 +751,9 @@ int plpks_write_var(struct plpks_var var)
 
 	if (!rc)
 		rc = plpks_confirm_object_flushed(label, auth);
+	else
+		rc = pseries_status_to_err(rc);
 
-	rc = pseries_status_to_err(rc);
 	kfree(label);
 out:
 	kfree_sensitive(auth);
@@ -780,6 +782,7 @@ int plpks_write_var(struct plpks_var var)
  * -EPERM	if access is denied
  * -ENOENT	if the requested object was not found
  * -EBUSY	if unable to handle the request
+ * -ETIMEDOUT	if the object was not flushed to storage in time
  *
  * Returns: On success 0 is returned, a negative errno if not.
  */
@@ -808,8 +811,9 @@ int plpks_remove_var(char *component, u8 varos, struct plpks_var_name vname)
 
 	if (!rc)
 		rc = plpks_confirm_object_flushed(label, auth);
+	else
+		rc = pseries_status_to_err(rc);
 
-	rc = pseries_status_to_err(rc);
 	kfree(label);
 out:
 	kfree_sensitive(auth);
-- 
2.52.1


