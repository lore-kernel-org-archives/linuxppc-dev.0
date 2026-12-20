Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A6CF606A32F
	for <linuxppc-dev@archiver.kernel.org>; Sun, 20 Dec 2026 17:52:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=h2ZtyO63
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jsprb2nq2z30hp;
	Mon, 21 Dec 2026 04:52:47 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797789167;
	cv=none; b=fBAVL+AoOg+PtDoddfT4LC4zmqjKcxZvEQEVmwaR9JeaIrsztMj7HxifMUK3kJOYzTwW5E566LHKiVS48Yu5fHVkInbFVbCcv3bGKt1wjVYN0Amga7J9ZSuCwm4hMh+LVVcDcJoERR6wRx0iypHxKj+Jw8a/Yd6WptH5wwWM99obVwUaUd7+wir1d8OsyS3mTsWanWGk0boasGB8HTFVl6An2JpxTNgCeY20q0Z8mTh1U7zOGaivCaQwj2H0vlSoC/c/4Blid5Gn+dW9B8fEWAoH0QEU2mpQd53BG4lfCvmnqgZyEh60kBgQgSO2B5eTY9cSliKb7GWqryPgpDQdIA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797789167; c=relaxed/relaxed;
	bh=nibf6lMW5foqcIvua0TTGHc/40RUQjU7GyjyuASWm00=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=E6CPtRho1GAKzUTJS47qgE1Zs/Qkm5uiIYU2hI55VF82WUF4HrlNgVz66zpUMPZy3qfbGgeVOtVH/faphGnX4tbrJa0ZI9Udks9S5xE0Xac/LyneZHlKWNoeUWi0RTQWBgiCjAI7njat5+OgM0bxRt89v/uOcsk8bhj691EqXSF/a5XlYdLw5FsBVLfkqe+SrG24pMNh89tper1Lw7Peo+P8g/2EYRokyOfuPdBQkl8y6r9PFp7MzpPglFxJyRhr3ml8MgawIdsHRsK1+Fi1YK5HYJxMSTSDPMl/YgmO7UL1huvzyJ8D1le0n3CHLRF+Qx71cTp0J1zMJECuTGegcw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com; dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=h2ZtyO63; dkim-atps=neutral; spf=pass (client-ip=148.163.156.1; helo=mx0a-001b2d01.pphosted.com; envelope-from=ssrish@linux.ibm.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.ibm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=h2ZtyO63;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.ibm.com (client-ip=148.163.156.1; helo=mx0a-001b2d01.pphosted.com; envelope-from=ssrish@linux.ibm.com; receiver=lists.ozlabs.org)
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jsprZ5NxHz30WS
	for <linuxppc-dev@lists.ozlabs.org>; Mon, 21 Dec 2026 04:52:46 +1100 (AEDT)
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BKEU59d1335585;
	Sun, 20 Dec 2026 17:52:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=nibf6lMW5foqcIvua
	0TTGHc/40RUQjU7GyjyuASWm00=; b=h2ZtyO63XFig8FqcaBQSsfY/kQ1AV+XvI
	1pi3ZT9WALb4jSdzOTuO0mCMbgZlyBcyAvT4Enrb/16gr/ESjwO1RAcRfzuh5m82
	hIOtnTzYTA8Voc4lVXaOCaQfmDSaTjMWD7xFh+/aOv+hIXxYnixgxmXpA0QzISiJ
	HGgV1DCCo0YMku0bXbLYrB9kpxUb3eXWhafiHQA9XyZx9fYx71jhEPVAXINXQ03b
	y3RmkKcxfryruZZG90TCJS1LRtd2ZDlwry0LLLqkt35BoOE6ibjph6COx5vU8e1u
	Ey4O4048uZBduXUUuXXR73hyffJQP9Sye7mFK/ET8/ynqxKRWrkJw==
Received: from ppma13.dal12v.mail.ibm.com (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jnkpkw065-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Sun, 20 Dec 2026 17:52:34 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
	by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BKHnL9k1108561;
	Sun, 20 Dec 2026 17:52:33 GMT
Received: from smtprelay01.wdc07v.mail.ibm.com ([172.16.1.68])
	by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jp6ffsv6c-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Sun, 20 Dec 2026 17:52:33 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (smtpav01.dal12v.mail.ibm.com [10.241.53.100])
	by smtprelay01.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BKHqVks56492496
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Sun, 20 Dec 2026 17:52:32 GMT
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id C6FA358059;
	Sun, 20 Dec 2026 17:52:31 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 315D858058;
	Sun, 20 Dec 2026 17:52:25 +0000 (GMT)
Received: from li-fc74f8cc-3279-11b2-a85c-ef5828687581.ibm.com (unknown [9.67.84.154])
	by smtpav01.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Sun, 20 Dec 2026 17:52:24 +0000 (GMT)
From: Srish Srinivasan <ssrish@linux.ibm.com>
To: linux-integrity@vger.kernel.org, keyrings@vger.kernel.org,
        linuxppc-dev@lists.ozlabs.org
Cc: maddy@linux.ibm.com, ritesh.list@gmail.com, sshegde@linux.ibm.com,
        mpe@ellerman.id.au, npiggin@gmail.com, christophe.leroy@csgroup.eu,
        James.Bottomley@HansenPartnership.com, jarkko@kernel.org,
        zohar@linux.ibm.com, linux-kernel@vger.kernel.org,
        linux-security-module@vger.kernel.org, nayna@linux.ibm.com,
        rnsastry@linux.ibm.com, ssrish@linux.ibm.com, stable@vger.kernel.org
Subject: [PATCH v9 5/9] pseries/plpks: fix double conversion of wrapping key flush errors
Date: Sun, 20 Dec 2026 23:21:35 +0530
Message-ID: <20261220175139.503636-6-ssrish@linux.ibm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIwMDA0OSBTYWx0ZWRfXw8QiYvFJLavL
 T7jjCIWXi0ZHPHtzVXAntQ+V+EJU2/hWUwN5K48OWCbBMjyBojw9RPblep8ratAE8Vnp63O7T/J
 IwmEMzLhRJoe0axCM/pW93YBK0vFbb0/OE7K+T4aYQR/niVPrzuDzfEegjsyS5gCgolPSHpePbF
 2zQYClR/bzB52Am0jFYxHPFaRJCAYbHm1kGkZNYVZdsYmK+Pkh2hbQKmCZgA6bQ8j7q/Lhcot7U
 jYzTNaqBdBxiSpmISnw7yKifJYrL2NzeRaN8YRCFLFaRHjepI+Ab/33RcthgdWzJ3kq3sImTZ5M
 KXqj+20vy1dEIAGvE8eQtVO5TPPKXcyUks8AyoP5R/3kVmsqQyicqYArIDu2JADMqJvA5giaPEE
 lKOaAXweOJLroXJfCJHGMRfCakGoS5jseLeFkPrr7r7CwdHmqkO+liD/7WLbJN5gRdxiJH06NGu
 bzlzKR1gxk23Jlb7hMg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIwMDA0OSBTYWx0ZWRfX8/+80Aenmw26
 Jmvj/S7vgvgeQ8tywWXuoAbbTD/iEeC7laMjIKJaABLNcl+pTAJDVT6GXRW0AgQGLBDQR+FgZzR
 aifXNMT61la2S6pZ9xH2T/jGzagvfkI=
X-Proofpoint-GUID: L9YpWy9SRBgNszr87I6VnD3oetK1vpLT
X-Authority-Analysis: v=2.4 cv=fphJ914f c=1 sm=1 tr=0 ts=6b2815e3 cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=uAbxVGIbfxUO_5tXvNgY:22 a=VwQbUJbxAAAA:8 a=VnNF1IyMAAAA:8
 a=vpVMPqmk0RDRli2XWrYA:9
X-Proofpoint-ORIG-GUID: 0jWydfu9B9F89MowxkzpZ9zaFUvMobPn
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-20_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 priorityscore=1501 lowpriorityscore=0
 clxscore=1015 malwarescore=0 adultscore=0 impostorscore=0 bulkscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612200049
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

plpks_confirm_object_flushed() returns zero or a negative Linux errno.
However, plpks_gen_wrapping_key() passes this return value through
pseries_status_to_err(), which treats it as a raw hypervisor status and
converts it again.

Convert only errors returned by H_PKS_GEN_KEY, and propagate errors from
plpks_confirm_object_flushed() unchanged.

Fixes: 133aa79e211d ("pseries/plpks: add HCALLs for PowerVM Key Wrapping Module")
Cc: stable@vger.kernel.org # 7.0: a2df535d9dd9: pseries/plpks: rename the default wrapping key macro
Cc: stable@vger.kernel.org # 7.0
Signed-off-by: Srish Srinivasan <ssrish@linux.ibm.com>
---
 arch/powerpc/platforms/pseries/plpks.c | 21 +++++++++++----------
 1 file changed, 11 insertions(+), 10 deletions(-)

diff --git a/arch/powerpc/platforms/pseries/plpks.c b/arch/powerpc/platforms/pseries/plpks.c
index 110251914b51..376c50d459fc 100644
--- a/arch/powerpc/platforms/pseries/plpks.c
+++ b/arch/powerpc/platforms/pseries/plpks.c
@@ -932,6 +932,7 @@ EXPORT_SYMBOL_GPL(plpks_wrapping_is_supported);
  * -ENOMEM	if there is inadequate memory to perform this operation
  * -EBUSY	if unable to handle the request
  * -EEXIST	if the object label already exists
+ * -ETIMEDOUT	if the object was not flushed to storage in time
  *
  * Returns: On success 0 is returned, a negative errno if not.
  */
@@ -940,7 +941,7 @@ int plpks_gen_wrapping_key(void)
 	unsigned long retbuf[PLPAR_HCALL_BUFSIZE] = { 0 };
 	struct plpks_auth *auth;
 	struct label *label;
-	int rc = 0, pseries_status = 0;
+	int rc, pseries_status;
 	struct plpks_var var = {
 		.name = PLPKS_DEFAULT_WRAPKEY_LABEL,
 		.namelen = sizeof(PLPKS_DEFAULT_WRAPKEY_LABEL) - 1,
@@ -964,17 +965,17 @@ int plpks_gen_wrapping_key(void)
 			 label->size, var.policy,
 			 NULL, PLPKS_WRAPPING_KEY_LENGTH);
 
-	if (!rc)
+	if (!rc) {
 		rc = plpks_confirm_object_flushed(label, auth);
-
-	pseries_status = rc;
-	rc = pseries_status_to_err(rc);
-
-	if (rc && rc != -EEXIST) {
-		pr_err("H_PKS_GEN_KEY failed. pseries_status=%d, rc=%d",
-		       pseries_status, rc);
 	} else {
-		rc = 0;
+		pseries_status = rc;
+		rc = pseries_status_to_err(rc);
+
+		if (rc != -EEXIST)
+			pr_err("H_PKS_GEN_KEY failed. pseries_status=%d, rc=%d",
+			       pseries_status, rc);
+		else
+			rc = 0;
 	}
 
 	kfree(label);
-- 
2.52.1


