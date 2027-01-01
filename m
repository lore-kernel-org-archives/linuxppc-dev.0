Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9984E606A691
	for <linuxppc-dev@archiver.kernel.org>; Fri,  1 Jan 2027 13:16:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=JVXmdIoe
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4k147g64xBz30Wh;
	Sat, 02 Jan 2027 00:15:59 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798809359;
	cv=none; b=Prlio6HSWecjIN7B9Fd/d6sxq1jhYxEw6kvMrdEs4Vku7tbUzi/bEa6FvRSuNyQJ8u7qfuB0WbXZYebY74iFJE3lecvFpXw9D4//1+ZIlthJyku7xl3oXbeTuhXjSDxjCbsODOWsFGMkpBrra4rBdxp5MPAoz9QRaKbCOe8IIe7eZowLvOfn/2u+EqqjurJupNWA7lL5/9K5iVi/kYsSzh509veGegMz5xJWnbDNQK3fvrUnt9ibPWrlLYLSoh7c0eZVG9nncqhAMiSlLu6AiC/K6+vTKUCX7if/rbFVRZ0fP4ahuXqlpoSEXNKljf5qx1HJuOHHmKW1nkCexUzw8w==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798809359; c=relaxed/relaxed;
	bh=CmO+CGLLEN9+mogf8m/JyCrdaO6wVEgwBKU9BC5laaA=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=WsG3/2szazqa82FB4RF5Y31ofRZ8qmMFkmOxl7h3NqQcxN9rUd/OZtdtz6UhMyo3zmv4otDRqejntnthWzmtY8XocUlMC0zKMGE0HA/W07lu2zeuHlRHJxxczTQro+1u3eRegK8XWIZzRUF62z8iFoWz02U4/2dxcHGYCdH7fXaG9dBGPe0R/ocv/AsG+iIsjiHwG+sB5mcQ95OcyBQ9qVpir1ildeNwu4g8iCwGTYZtGS3bQ9XxxhTkA18qvzNO1tdiFyzC7kXdn7Uf9FfI6UcormQC7UGELV2n/f82DK/aDPY4yzjW9PICynrRmMdcLwL3Gy30h/vFmBssvRlQ/A==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com; dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=JVXmdIoe; dkim-atps=neutral; spf=pass (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=gautam@linux.ibm.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.ibm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=JVXmdIoe;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.ibm.com (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=gautam@linux.ibm.com; receiver=lists.ozlabs.org)
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4k147f6C2rz2yl0
	for <linuxppc-dev@lists.ozlabs.org>; Sat, 02 Jan 2027 00:15:58 +1100 (AEDT)
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 701B0T952376288;
	Fri, 1 Jan 2027 13:15:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=CmO+CGLLEN9+mogf8
	m/JyCrdaO6wVEgwBKU9BC5laaA=; b=JVXmdIoeE6L6i9Z+dVKWJK9XMUf7M6uMY
	rJOHX0cFlI5uN5Uk8b187SLOFQCZSHX1MdyBEBR1e0CtEaB2qbdhPgf007su2MBb
	aQi66t6ulcs0cw2tIP8zzd/S9N5JMZIvH8y0MuqtYfeN21ac2pJ6rgMYXOLus6Kf
	2oJmirEJmOl6h7EM2VwibkXMaDAgFQY82I9S+WMxcO0EmajllNWJOhlS1P/bN29Y
	FojoZ7PMj27cHSRqf4JNteBZTIsVIGKBUF3RuGypSVC72ZyaXBnVro6sdgbjXBOC
	jKiF/XJDElHbILq6k1MQCHw2KbpI3h0joZMPuMTd5omeS4M1UmNNg==
Received: from ppma22.wdc07v.mail.ibm.com (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jt40ed063-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 01 Jan 2027 13:15:47 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma22.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 701AvO462491516;
	Fri, 1 Jan 2027 13:15:46 GMT
Received: from smtprelay03.wdc07v.mail.ibm.com ([172.16.1.70])
	by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jw595evrw-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Fri, 01 Jan 2027 13:15:46 +0000 (GMT)
Received: from smtpav01.wdc07v.mail.ibm.com (smtpav01.wdc07v.mail.ibm.com [10.39.53.228])
	by smtprelay03.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 701DEnjg15663652
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Fri, 1 Jan 2027 13:14:49 GMT
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 37A045808B;
	Fri,  1 Jan 2027 13:15:45 +0000 (GMT)
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 0D3E35808A;
	Fri,  1 Jan 2027 13:15:40 +0000 (GMT)
Received: from li-fbf77acc-29ba-11b2-a85c-e8e934f50a46.damusercontent.com (unknown [9.39.27.61])
	by smtpav01.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Fri,  1 Jan 2027 13:15:39 +0000 (GMT)
From: Gautam Menghani <gautam@linux.ibm.com>
To: maddy@linux.ibm.com, mpe@ellerman.id.au, npiggin@gmail.com,
        chleroy@kernel.org, ritesh.list@gmail.com, atrajeev@linux.ibm.com,
        amachhiw@linux.ibm.com, sshegde@linux.ibm.com
Cc: linuxppc-dev@lists.ozlabs.org, kvm@vger.kernel.org,
        linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: [PATCH v4 3/4] powerpc/perf: Update prev_count of event to get accurate values
Date: Fri,  1 Jan 2027 18:45:01 +0530
Message-ID: <20270101131508.215467-4-gautam@linux.ibm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjcwMTAxMDA1MSBTYWx0ZWRfX55tfzZt2S4Yg
 Higqv1JftVS0VRzqq/0BJ/YGYTCUo6qR8hIfp1YjU2sw606QhF164Z7UbTgy2SSY1Rd/wtga2ru
 fzWEuEmJEayHyquH5jpqb9P7oBcGjdE=
X-Proofpoint-ORIG-GUID: dFtVGCLueA723EKAs1OQcR6CZhovClEB
X-Proofpoint-GUID: bvAS_WrWT5ViKEPpSLg4gL0P7snJuFcc
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjcwMTAxMDA1MSBTYWx0ZWRfX93TAb+p0iRkd
 vBIpSpAEo8f0JT5LfKi/5ohsLuMn4uHAaYbknr0w9DzXJUQcxGYjavY/4Na5eoLpJ++YZ5YhTro
 3EFPkkxz/hVXTIMte3pNtjhSxNd/fAjqCEgcqX1C5Qpi0OPBDkEwp+GYeFJzo8ny9dkKh++6O32
 o2QB1pOJ87NU8f/HNghb9sK9JL7q35tWxUfPEgneD3ouFEgIWswIkDyUQgb//aReKo8aJoJOAGH
 M8189hevPrt4rt4EaSHnbIOoWJTUwBojhhCjGtH+tL2dqjM4hF/iEAMSxolGTGj5/afDlGcNd6H
 cH+GC1mBSfzpJkCWLjn90T6HugSdIsU77CuuskZNdkMrac56pZJSu25o0s8XkfQVtU3j59yEloB
 u4HyDs+sZuP6anEI6Rq9a8xiVT5yYklot4Uyxtc6JzN02Ql7ZEOpv79rEVZZ2SPtsWVYyjnt1NH
 vkHj7qadXzYrzZdmPlg==
X-Authority-Analysis: v=2.4 cv=bufZl0ai c=1 sm=1 tr=0 ts=6b37a703 cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=YY_-XKmoFe4A:10 a=6gVrcd9FczAA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=V8glGbnc2Ofi9Qvn3v5h:22 a=VwQbUJbxAAAA:8
 a=VnNF1IyMAAAA:8 a=sLosXVA8qExDGVDZZrgA:9 a=NWVoK91CQySWRX1oVYDe:22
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

When vpa_pmu_read() is called twice while a vCPU is running on the same
host cpu, the "event->hw.prev_count" variable returns the same old value on
the 2nd read which results in a larger value getting added to
event->count.

Fix this by updating the event->hw.prev_count every time vpa_pmu_read()
is called.

Fixes: 176cda0619b6 ("powerpc/perf: Add perf interface to expose vpa counters")
Cc: <stable@vger.kernel.org>
Signed-off-by: Gautam Menghani <gautam@linux.ibm.com>
---
 arch/powerpc/perf/vpa-pmu.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/powerpc/perf/vpa-pmu.c b/arch/powerpc/perf/vpa-pmu.c
index 01d9196fcb0f..6e5ab2fa41bc 100644
--- a/arch/powerpc/perf/vpa-pmu.c
+++ b/arch/powerpc/perf/vpa-pmu.c
@@ -130,8 +130,8 @@ static void vpa_pmu_read(struct perf_event *event)
 {
 	u64 prev_data, new_data, final_data;
 
-	prev_data = local64_read(&event->hw.prev_count);
 	new_data = get_counter_data(event);
+	prev_data = local64_xchg(&event->hw.prev_count, new_data);
 	final_data = new_data - prev_data;
 
 	local64_add(final_data, &event->count);
-- 
2.56.0


