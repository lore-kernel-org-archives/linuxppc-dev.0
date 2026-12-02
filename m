Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2EC0606A32D
	for <linuxppc-dev@archiver.kernel.org>; Wed,  2 Dec 2026 18:17:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=OX/PayAf
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jfmF83j2Yz3cZr;
	Thu, 03 Dec 2026 05:17:16 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796235436;
	cv=none; b=J/oBtWl17Ywu2mmKE9DddHAcgqtPeQzb7wCElrgKYvoWlj5q9vbdKb+X7GBFXbmY3ppjptoAIpR+todUwYv6fob3MmaZAahoVJrgnDsMgZmTC2E7TorIlWf+l+H3NVyMmiq/a6L6RhPnzsrQLnFiFjljnmsUguF1kPNSD3phLxSorscGWv+2dobPcUdXqkcL8HDC5HGntbjoLQ2sqBEuAKdifY4mN+C79W/72Hx3Ozo1Mf1Fo1j68V7Tw3Tf/U3YHnUBbkf9mW2LtOE6zIJH02f7787tAZ43sMQxmelL2xkXgEF3+NSGAhPM4D66o2RRDrxhD9Fo8KVf8/R0YP4j1w==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796235436; c=relaxed/relaxed;
	bh=VrBUKuZmK/tOIuBvV991Aiy8/h4mrG67sG0lxWEIZ7c=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=Wo7hAX6vCrAzg5pzo0ZaIb04wvu5SIC45wtlyC5MrypJ0SphmqJaPgiwlPgkll0bjBkw2wwYZLobcBEA1X2G2px9u7MSzO8K8sLL3ERjB+utsK3gfl9al33iwTsEbqeYGPHAnu1kfcNYVf/McSxSP6WVE4Ylxtab1nl/vFHlh+VrOeDBjIVPuSSg6GFBe5kKi18TyD8esncdgipXgiAf8kV9unASONLAXuKZopCbWNzjIEPRX8dN7HsaizPSFPTq12Bh52HsTSQL5um3ElbhBCYT/3NygDthyPg4waJMbqCe/uP/whIFVC6+ljPvLB6aqnq9O66G5SE/uC0hEtn8+Q==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com; dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=OX/PayAf; dkim-atps=neutral; spf=pass (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=amachhiw@linux.ibm.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.ibm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=OX/PayAf;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.ibm.com (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=amachhiw@linux.ibm.com; receiver=lists.ozlabs.org)
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jfmF757S6z3cZq
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 03 Dec 2026 05:17:15 +1100 (AEDT)
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2I57Cd1191130;
	Wed, 2 Dec 2026 18:16:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=VrBUKuZmK/tOIuBvV
	991Aiy8/h4mrG67sG0lxWEIZ7c=; b=OX/PayAfr1DhXM+Y5NOxgUhxtLSN6oJyP
	Sk3+5GyupU/bRoteDKPETB0G5uDn4Ks/kaUOc8Go5g0FJAmfKZ6ALjKpcavsYBog
	FUeceQOkAQVDT1iup5EGYN+/hQrQ4UIV2V16c+ax2riIJjhjLzjrqTxAYJ2dMu7/
	rXHCU+h36iHP09hGf6aLKtjq2AlRXwVYETFSVshYzIxayq+zsY8VIeTwAxh7Zt7v
	5Ic1fzqY7DRndytnixB4ipvI566fMP5aggVzbDNEvunK8gaItZ8rWE6PxMMTcUfw
	htgVGbQwIu1ifmKNmUvJsIyt/uNwKihwMFVZCOD++hR+W0Bo4vWPA==
Received: from ppma13.dal12v.mail.ibm.com (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4j7pkub37j-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 02 Dec 2026 18:16:49 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
	by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2I7UFt2383318;
	Wed, 2 Dec 2026 18:16:49 GMT
Received: from smtprelay02.wdc07v.mail.ibm.com ([172.16.1.69])
	by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4ja0pq57f5-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Wed, 02 Dec 2026 18:16:49 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (smtpav04.dal12v.mail.ibm.com [10.241.53.103])
	by smtprelay02.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B2IGluw31589054
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 2 Dec 2026 18:16:47 GMT
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 58C1858056;
	Wed,  2 Dec 2026 18:16:47 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 4E01958052;
	Wed,  2 Dec 2026 18:16:42 +0000 (GMT)
Received: from localhost.localdomain (unknown [9.124.213.56])
	by smtpav04.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Wed,  2 Dec 2026 18:16:41 +0000 (GMT)
From: Amit Machhiwal <amachhiw@linux.ibm.com>
To: Madhavan Srinivasan <maddy@linux.ibm.com>, linuxppc-dev@lists.ozlabs.org
Cc: Amit Machhiwal <amachhiw@linux.ibm.com>,
        Gautam Menghani <gautam@linux.ibm.com>,
        Harsh Prateek Bora <harshpb@linux.ibm.com>,
        Nicholas Piggin <npiggin@gmail.com>,
        Michael Ellerman <mpe@ellerman.id.au>,
        "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
        "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
        Shrikanth Hegde <sshegde@linux.ibm.com>,
        Jordan Niethe <jniethe5@gmail.com>, kvm@vger.kernel.org,
        stable@vger.kernel.org
Subject: [PATCH 1/2] KVM: PPC: Reject unknown guest state IDs in kvmppc_gse_parse()
Date: Wed,  2 Dec 2026 23:46:29 +0530
Message-ID: <20261202181630.21203-2-amachhiw@linux.ibm.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261202181630.21203-1-amachhiw@linux.ibm.com>
References: <20261202181630.21203-1-amachhiw@linux.ibm.com>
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
X-Authority-Analysis: v=2.4 cv=KZZHIgYD c=1 sm=1 tr=0 ts=6b106092 cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=RzCfie-kr_QcCd8fBx8p:22 a=VwQbUJbxAAAA:8 a=VnNF1IyMAAAA:8
 a=rCvnQU2udxX7b_S2omEA:9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA3MiBTYWx0ZWRfX2sNkadBTauzd
 aou4o2TNEtvMY0w1S8kvdDccJ9XODo5KB2KBoiv9qci5KVobOhi6G2EowUdAKstE2QlOfhA5kh1
 GjSQtD2pq4+tbVkIg8WnsA68lmxnb2lX6fHLbRdkE6BAbkEZ7zvIsLUnCDNn3odCHeARFZ2UVH4
 ISHW5gGTNfZ7wn9OSZuXNT3aCBJBGExv693e80vMrjMGpzcoVWLxoiFv0163WePqJI6kNtUpVua
 5Ab0d8l+HSS+iKhXdfudh4+Wb6hjbnXaiijivBCmQOP4s+kLmS3VyfZTrhGxuEBoD+WbIUB30ox
 oQIzD4nKH/rKgvjCC318JbwmSeLLbb6pl0OWs2m85XpI5rww/yzxjwWuYrSoQWuDdUl3yo1LeLL
 EoXVG7h2UGHMGl5J76okUmfHSJ892CdSHG3eRSmvQrr3fKiRdWDvMn/j/HnU65M8k0kjDDso8a7
 it9KZTRTBzjqb4Q+dJA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA3MiBTYWx0ZWRfX3StcPeLD4rf9
 13VZqRH4ivA0EliDE6O6iQjT5wEti2ZtITTYZyBEt5JiRg6HK8EPONz6rNwfz/BmtFLwh/LTU4T
 O/vu8eV4mNsy8X5AbOB7NfJK1ClgfJ0=
X-Proofpoint-ORIG-GUID: v2xda6-g8CxZPExOLb74FIruxWM7i837
X-Proofpoint-GUID: ccVYqykEmaKCSfumN2THEGn3mpDD7CaX
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_04,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 malwarescore=0 adultscore=0 spamscore=0
 suspectscore=0 lowpriorityscore=0 priorityscore=1501 clxscore=1015
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020072
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

kvmppc_gse_parse() validates each element by comparing its length
against kvmppc_gsid_size() for its ID.  For an ID that does not belong
to any guest state class, kvmppc_gsid_size() returns 0, so an element
with such an ID and a length of 0 passes the check.

kvmppc_gsp_insert() then calls kvmppc_gse_flatten_iden(), which returns
0 for an unclassified ID.  That is the bitmap position of
KVMPPC_GSID_BLANK, so the element is stored in gses[0] and bit 0 is set
in the parser's iterator bitmap.

kvmppc_gsp_for_each() uses ID 0 as its terminator, and bit 0 maps back
to ID 0 in kvmppc_gse_unflatten_iden().  Because bit 0 is the lowest
position, the iteration ends on its first step and none of the other
parsed elements are visited.  Callers such as
gs_msg_ops_vcpu_refresh_info() still return 0, so the vCPU state is left
stale without any error.

The buffer contents come from the L0 hypervisor, so L1 should reject an
element it cannot interpret instead of folding it onto an unrelated bit.
Every type in kvmppc_gse_iden_len[] has a non-zero size, so a size of 0
can only mean the ID has no defined type.  Treat that as invalid and
return -EINVAL, the same as a length mismatch.

Fixes: 6ccbbc33f06a ("KVM: PPC: Add helper library for Guest State Buffers")
Cc: stable@vger.kernel.org
Signed-off-by: Amit Machhiwal <amachhiw@linux.ibm.com>
---
 arch/powerpc/kvm/guest-state-buffer.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/arch/powerpc/kvm/guest-state-buffer.c b/arch/powerpc/kvm/guest-state-buffer.c
index aeb586ba4523..21466bc4741e 100644
--- a/arch/powerpc/kvm/guest-state-buffer.c
+++ b/arch/powerpc/kvm/guest-state-buffer.c
@@ -304,10 +304,17 @@ int kvmppc_gse_parse(struct kvmppc_gs_parser *gsp, struct kvmppc_gs_buff *gsb)
 {
 	struct kvmppc_gs_elem *curr;
 	int rem, i;
+	u16 size;
 
 	kvmppc_gsb_for_each_elem(i, curr, gsb, rem) {
-		if (kvmppc_gse_len(curr) !=
-		    kvmppc_gsid_size(kvmppc_gse_iden(curr)))
+		size = kvmppc_gsid_size(kvmppc_gse_iden(curr));
+
+		/*
+		 * A size of 0 means the ID is unknown (or has no defined
+		 * type). Don't let a zero length element with such an ID
+		 * slip through the length check below.
+		 */
+		if (!size || kvmppc_gse_len(curr) != size)
 			return -EINVAL;
 		kvmppc_gsp_insert(gsp, kvmppc_gse_iden(curr), curr);
 	}
-- 
2.54.0 (Apple Git-157)


