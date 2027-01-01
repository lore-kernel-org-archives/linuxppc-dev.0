Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2656F606A69C
	for <linuxppc-dev@archiver.kernel.org>; Fri,  1 Jan 2027 13:16:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=K8IDArhM
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4k147n3Szyz30gY;
	Sat, 02 Jan 2027 00:16:05 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798809365;
	cv=none; b=P/fpcdY2V7WFKXb6atQVU5y9jO3nPUOOJlNabWCf0tZQ6DqBAVs8PYNCXp+Fgz9bXLq3m3cBW/iSqcqgXkzZsWXW0P3bi6ZrrBdGcRjo6ouBpUCv5jG6i72G3SYB37NSMjHSk/OzC44ht2TuXkG0JCJOuNlS+NWgtUccEOA7/P/PbV0uwmP2HpCx/B71VW9rnMgXyLszR2CXFupo7ULdZO7TReXbzUfuRwziq399Btsof9L/QOov7qwIdJmTj+pi8S038i2UDV9BbqUoQ4QgvU6PaVYYK4AotXFRaljcoLoBVBhvpHEjtYQsPSpAZ8uuIpmNNqvJKme+BNfFwZL62A==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798809365; c=relaxed/relaxed;
	bh=VjOBbHWkSlJhBU9Cwmi1qI0FP9JzbK47uoJHfWMc7nE=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=h0HnRu9sgYI/c5+OhadMZ7RONxuVe46xqEsUtUK0K3v5VPIu6/9Vg8dkdRAGwsn51WOkVHDObhzmFJ6IylqQuqOfxcp9CDDSd5lkraR+SBwlKAvofPz36AhFkdNTWUJ56Yz5KPqVmodp8rtbDHJ/iFZSlhJ+j2jc5wD6cQDzWiTPWKeS7WfHecfP+dqGhLV/HDnHRFGqW7PUtX4wNLybuo32h/h13MyPhCzIcXS+m7nR5Wp8tKhqGfT1ezxW6BaEUPcmAM8hqXGo7ntDDrKqKIxjEoQE9ovnV06xQg2MxqpTEnwLmdS0DFTtWMJdnlH/Vr5CUF3fDENG7GEPJ8DhmA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com; dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=K8IDArhM; dkim-atps=neutral; spf=pass (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=gautam@linux.ibm.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.ibm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=K8IDArhM;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.ibm.com (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=gautam@linux.ibm.com; receiver=lists.ozlabs.org)
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4k147m58Mjz30g6
	for <linuxppc-dev@lists.ozlabs.org>; Sat, 02 Jan 2027 00:16:04 +1100 (AEDT)
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 701B0wvw2377192;
	Fri, 1 Jan 2027 13:15:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=VjOBbHWkSlJhBU9Cw
	mi1qI0FP9JzbK47uoJHfWMc7nE=; b=K8IDArhMBgtbxp4699NwyUymeB1kZ7/m9
	fZvjwTT7MetmXnB4bY0aZBvz4aQo7NRX+N5PrAb1HV/bG7Jbqjxaz794/dFiF5mP
	+BeYEQ3aT9g1q+rOVhrEpWiTTR5H9A1zfZBgNUrM+Rc6NBAF8ooe8ipT+lafAAiK
	ynLPvdWhw7yVzRNeJuZoaK7xlfj48ScE/XCczzmiEzNp4XdHNzQjR49yso+L2RZ5
	kKq7/jz2TVjN3+Iwbuy7JQZV/ZiGi6zfe1bkNQhEx6neESyyZl8rMX2u4JZXB8oe
	rxXrp8ioV/yEMpg+RJnFFm/WqJabhW1sz1Rxx4EbNWd62aYMGZuJg==
Received: from ppma11.dal12v.mail.ibm.com (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jt40ed06f-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 01 Jan 2027 13:15:53 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
	by ppma11.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 701AnHt53175629;
	Fri, 1 Jan 2027 13:15:52 GMT
Received: from smtprelay03.dal12v.mail.ibm.com ([172.16.1.5])
	by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jx7g9ruwm-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Fri, 01 Jan 2027 13:15:52 +0000 (GMT)
Received: from smtpav01.wdc07v.mail.ibm.com (smtpav01.wdc07v.mail.ibm.com [10.39.53.228])
	by smtprelay03.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 701DFpS552298174
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Fri, 1 Jan 2027 13:15:52 GMT
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 9ACB85808F;
	Fri,  1 Jan 2027 13:15:51 +0000 (GMT)
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id AA48958086;
	Fri,  1 Jan 2027 13:15:46 +0000 (GMT)
Received: from li-fbf77acc-29ba-11b2-a85c-e8e934f50a46.damusercontent.com (unknown [9.39.27.61])
	by smtpav01.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Fri,  1 Jan 2027 13:15:46 +0000 (GMT)
From: Gautam Menghani <gautam@linux.ibm.com>
To: maddy@linux.ibm.com, mpe@ellerman.id.au, npiggin@gmail.com,
        chleroy@kernel.org, ritesh.list@gmail.com, atrajeev@linux.ibm.com,
        amachhiw@linux.ibm.com, sshegde@linux.ibm.com
Cc: linuxppc-dev@lists.ozlabs.org, kvm@vger.kernel.org,
        linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: [PATCH v4 4/4] KVM: PPC: Book3S HV: Refcount VPA L2 latency counter enablement
Date: Fri,  1 Jan 2027 18:45:02 +0530
Message-ID: <20270101131508.215467-5-gautam@linux.ibm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20270101131508.215467-1-gautam@linux.ibm.com>
References: <20270101131508.215467-1-gautam@linux.ibm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjcwMTAxMDA1MSBTYWx0ZWRfX59TzN2Sa2qEb
 r4EZwYkeY7mKx/6vwQyBw6g2WbXiTx2oW2YtZAxIH2MgaeADHX2R0VIvoCcKV6WF/t/5rfdz01s
 B5eQ1tL3XjJNr8GdWPWZfaM4FGz7PQc=
X-Proofpoint-ORIG-GUID: u8tdW5XWK6J0auLE8QfsJs0n58f5ERVp
X-Proofpoint-GUID: mbERhidv_jMxRaiwqsS81oH75JdF5ykH
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjcwMTAxMDA1MSBTYWx0ZWRfXw9nWj1TOhm+W
 gH9NqPQxYDO1gRcfqCXv8wzsPlHWFL/YgNLox2WLpFsQQjPhxN7aWQW/jICR5pU0pjF8VUqVV9P
 DOaPBtE0xgIc1IOMDq515gbZhPBIJApTUtQeX2cJHIoc7PyK/NoW/TcJK8GDAhjcXqfZYbeSDLP
 0h/D7pykZrzMdxBPSYJikWbOb5IotrQZD8ucoNqSBJF4DZmWCarDVqWi7b3lcu/OAfvEZdW5V+7
 xZR68CsvwE8bp5nfhkAmNGQ8/rEbFF2gy3g8YGAU+SjWlr3DZRx3cU46Tzw7wdD9iQCHGvnTkRI
 IU7my+/FYYYe17cKCjgE193dqO1he/jiPDnbYytdCZdqnr+mNZ1hXmDhmhSQgobSlcnB86CZZTC
 FVQG4A6pcDJyMTOIvrkQ7NyZz3hkEN9ZgEU0rRiJQnOhEzvrHX3rSoQt0hly8LfieUEAwbcvjn0
 N8QTocmxUu6vyHq4cIg==
X-Authority-Analysis: v=2.4 cv=bufZl0ai c=1 sm=1 tr=0 ts=6b37a70a cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=YY_-XKmoFe4A:10 a=6gVrcd9FczAA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=V8glGbnc2Ofi9Qvn3v5h:22 a=VwQbUJbxAAAA:8
 a=VnNF1IyMAAAA:8 a=f4v6RthTjv56RzkSuCIA:9 a=NWVoK91CQySWRX1oVYDe:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2027-01-01_03,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 clxscore=1015 suspectscore=0 lowpriorityscore=0 adultscore=0
 bulkscore=0 malwarescore=0 impostorscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2701010051
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The kvmppc_vcpu_stats tracepoint and the vpa-pmu driver can independently
enable and disable the VPA L2 latency counters via
kvmhv_set_l2_counters_status(). Currently, any caller disabling the
counters unconditionally clears lppaca->l2_counters_enable, prematurely
stopping counter accumulation for other active users.

Maintain a per-CPU reference count protected by a per-CPU raw spinlock,
and only toggle lppaca_of(cpu).l2_counters_enable between 0 and 1 on
0 <-> 1 transitions. Using a per-CPU lock avoids cross-CPU contention on
task context switches, and keeping the refcount in kernel memory avoids
u8 overflow when more than 255 users enable the counters concurrently.

Fixes: 176cda0619b6 ("powerpc/perf: Add perf interface to expose vpa counters")
Cc: stable@vger.kernel.org
Signed-off-by: Gautam Menghani <gautam@linux.ibm.com>
---
 arch/powerpc/kvm/book3s_hv.c | 29 ++++++++++++++++++++++++-----
 1 file changed, 24 insertions(+), 5 deletions(-)

diff --git a/arch/powerpc/kvm/book3s_hv.c b/arch/powerpc/kvm/book3s_hv.c
index 42848ddefb56..fbda3434b3cd 100644
--- a/arch/powerpc/kvm/book3s_hv.c
+++ b/arch/powerpc/kvm/book3s_hv.c
@@ -4143,20 +4143,39 @@ static DEFINE_PER_CPU(u64, l1_to_l2_cs);
 static DEFINE_PER_CPU(u64, l2_to_l1_cs);
 static DEFINE_PER_CPU(u64, l2_runtime_agg);
 
+struct l2_counters_ctrl {
+	raw_spinlock_t lock;
+	unsigned int refcnt;
+};
+
+static DEFINE_PER_CPU(struct l2_counters_ctrl, l2_counters_ctrl) = {
+	.lock = __RAW_SPIN_LOCK_UNLOCKED(l2_counters_ctrl.lock),
+};
+
 int kvmhv_get_l2_counters_status(void)
 {
 	return firmware_has_feature(FW_FEATURE_LPAR) &&
-		get_lppaca()->l2_counters_enable;
+		READ_ONCE(get_lppaca()->l2_counters_enable);
 }
 
 void kvmhv_set_l2_counters_status(int cpu, bool status)
 {
+	struct l2_counters_ctrl *ctrl;
+	unsigned long flags;
+
 	if (!firmware_has_feature(FW_FEATURE_LPAR))
 		return;
-	if (status)
-		lppaca_of(cpu).l2_counters_enable = 1;
-	else
-		lppaca_of(cpu).l2_counters_enable = 0;
+
+	ctrl = per_cpu_ptr(&l2_counters_ctrl, cpu);
+	raw_spin_lock_irqsave(&ctrl->lock, flags);
+	if (status) {
+		if (ctrl->refcnt++ == 0)
+			WRITE_ONCE(lppaca_of(cpu).l2_counters_enable, 1);
+	} else {
+		if (ctrl->refcnt > 0 && --ctrl->refcnt == 0)
+			WRITE_ONCE(lppaca_of(cpu).l2_counters_enable, 0);
+	}
+	raw_spin_unlock_irqrestore(&ctrl->lock, flags);
 }
 EXPORT_SYMBOL(kvmhv_set_l2_counters_status);
 
-- 
2.56.0


