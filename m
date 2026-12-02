Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C133C606A334
	for <linuxppc-dev@archiver.kernel.org>; Wed,  2 Dec 2026 18:17:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=MmhkdYDI
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jfmFD5Twgz3cbl;
	Thu, 03 Dec 2026 05:17:20 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796235440;
	cv=none; b=Sh0m1KMdaRJ0WiZJJWgy2Bz4rZJXxDiFgd4nSYVvJTY9is8+5vBUys1qpdjo4nlAz6S7J/j6Wb2RUpjEkBOrZAZFYo4M/oIhk8HcJeKJAmCJZW1ntg2OqTAKVTt47TtdtXZY4vCG6RyG7WAHQrDpf9xS5DextxTq1dddfCcNe1zq+QvfZJRSai15AfDlSZf3vlxKhTj4fGD89mmIHRMFoDlRVHsjiU3SL6EAJE2lxr4ulvGmn0xhrmfSr12FgKL1bVwzx6HidjemHs8d0elkAhIUfKaxXWq4V5cJNonHXwI5x8mU11UP+hQT+D1O+nQu68U/vKIPEE+KaVHFfaW+Ww==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796235440; c=relaxed/relaxed;
	bh=D/I38RtMFAZE/23rLZSgHWkjXIZbiaNmZI11atF29Zk=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=ooVB7W3DmafXatSIxTqhjqenTXf8iP2UoT5ITFTVnLCOMbzGkUfuT3P3jpWqF+yGZK+oOUtN0FA2kwux7WpBtfjx9ldHUX4OO0FcaINgjPa4wame52WSSMC/OTKBH/XzPpRzgWc9YkJyvYuo3zNfatuscHQ0prGIFnfnkXohw2+rDIGsZsX5+c9jDsMLMBQ1ZghnSTvd4BUzE0wpN2KFSoDiGO1m/399+45s6Kpxnc2yaVGe9tqIYaadS7MqXtwZiJsluRiOfjhQqhr47yAIdPNDsXl0m1bqSpS5MCvqn+nO4TfK6UyRNv/Rn8tfwBlTFuFZjU8z3wkbKu7NG0tNWw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com; dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=MmhkdYDI; dkim-atps=neutral; spf=pass (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=amachhiw@linux.ibm.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.ibm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=MmhkdYDI;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.ibm.com (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=amachhiw@linux.ibm.com; receiver=lists.ozlabs.org)
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jfmFC53m2z3cbg
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 03 Dec 2026 05:17:19 +1100 (AEDT)
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2I5E9w4114800;
	Wed, 2 Dec 2026 18:16:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=D/I38RtMFAZE/23rL
	ZSgHWkjXIZbiaNmZI11atF29Zk=; b=MmhkdYDI0RKmD+qIHanIod6QS1oAZ4RoQ
	EksPCzEGkFE6kEaKpK1MgExf/Qr0SM/qELxJNlCG2AtcmUZ2HfG8C8RGwMrv1wex
	9JQJQvwXtUj2e1kXagMDKAEjSrd/SGuYpv7e75z4CaX/sWuCep0lqUiDVYMnOmb0
	A56sgN0c/37OBieNFbCf1m4yubTSHVImEYVJiaMmJrBzn50c0ACBELhruOiimFn+
	yQhSo0cxM+DR3ar3dswvTLXotyI3iTekUgIJvC5+lRNLzgbklLHHHzO1pZALSHIx
	X+8EjgdIQ0dWgZJn2qA69j3ZpZEZwTMe+RZQaJeDGDkOxginkV/wg==
Received: from ppma21.wdc07v.mail.ibm.com (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4j7nchu55v-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 02 Dec 2026 18:16:56 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma21.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2I7WCd737208;
	Wed, 2 Dec 2026 18:16:56 GMT
Received: from smtprelay04.dal12v.mail.ibm.com ([172.16.1.6])
	by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4j9u5fxemp-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Wed, 02 Dec 2026 18:16:56 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (smtpav04.dal12v.mail.ibm.com [10.241.53.103])
	by smtprelay04.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B2IGtnX26084072
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 2 Dec 2026 18:16:55 GMT
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 1EDFA5805A;
	Wed,  2 Dec 2026 18:16:55 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id E664858052;
	Wed,  2 Dec 2026 18:16:49 +0000 (GMT)
Received: from localhost.localdomain (unknown [9.124.213.56])
	by smtpav04.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Wed,  2 Dec 2026 18:16:49 +0000 (GMT)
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
Subject: [PATCH 2/2] KVM: PPC: Don't map unclassified guest state IDs onto bit 0
Date: Wed,  2 Dec 2026 23:46:30 +0530
Message-ID: <20261202181630.21203-3-amachhiw@linux.ibm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA3MiBTYWx0ZWRfXwCry9M+hC8PL
 N43NNPIG7Swgv5IDeB0dJWb1GLaRemIkwBILcxRnFKkpboN8qSlJoKjwXztOs5PJ959jeQj8xM5
 BNn1lsVlCLGdBnvNySUYjTgjwM4CzJ/jA9eLGcwWvkOD3wzLfH//bJnoJcvub5LWFd3fc9unoXH
 adY3/WLIGtG8t3bcgDrWU+e1KSQAafVZhS9lfldgeldsKDNYJ2a23BtD63cDBMi2OvvOl/MqUWQ
 2MIU6JfqvKBW21140nTJ4oXuB5DAgFcuZdHIhVmzEHlexYBPLnU/D5+40WEkKh1MEHW8z6idZrG
 gFjOnoe73XXGpiaF2zqqRYnv1RMSeNI5j1zqjsDubhINEG9fziuj2CUdy38YCD9DlwT5G7ouITN
 Q0U1BKB3wyBCApK3h8m4Tt2fDACYut2/6V2hBctwzqe3Gkr69TUMNblohnDRP+RlA3Y32pS0D//
 Bva33f81DY+TSuwvoOw==
X-Authority-Analysis: v=2.4 cv=Tt5zFzXh c=1 sm=1 tr=0 ts=6b106099 cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=V8glGbnc2Ofi9Qvn3v5h:22 a=VwQbUJbxAAAA:8 a=VnNF1IyMAAAA:8
 a=2mjZkt_RJI9fp3Iq1pkA:9
X-Proofpoint-ORIG-GUID: qmLK0Sy0Q3emegRW7FB25_rh_qEWSwI9
X-Proofpoint-GUID: rUCuwB2NyhDiApDu1C66YAvdp_enUKGI
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA3MiBTYWx0ZWRfX0od+pNkcHR3S
 lHJOJK8fduQ+JwkNfkz7JTqzuGEZ8J4nHN3E13wtEoii4TiUlir04yrefNV+3kSQjGgokXeBvdS
 mJyj1jPC36dG283tdibm7iUqHlKZyns=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_04,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 suspectscore=0 spamscore=0 bulkscore=0 clxscore=1015
 adultscore=0 malwarescore=0 impostorscore=0 lowpriorityscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020072
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

kvmppc_gse_flatten_iden() converts a guest state ID into a bitmap
position.  For an ID that does not belong to any guest state class it
returns 0, which is also the valid position of KVMPPC_GSID_BLANK.  A
caller passing such an ID therefore silently reads or modifies the
state of an unrelated element, and because ID 0 terminates the
kvmppc_gsbm_for_each() style iterators, a stray bit 0 also hides every
other element from them.

Return -1 for an unclassified ID instead and make the users of
kvmppc_gse_flatten_iden() cope with it:

 - kvmppc_gsp_insert(), kvmppc_gsbm_set() and kvmppc_gsbm_clear() warn
   once and do nothing.
 - kvmppc_gsbm_test() warns once and returns false.
 - kvmppc_gsbm_next() warns once and ends the iteration if the previous
   ID is unclassified.  The old "flatten(prev) + 1" form would have
   turned -1 back into position 0, so check the result first.
 - kvmppc_gsp_lookup() returns NULL, as for an element that is absent.

The guest state buffer is produced by the L0 hypervisor.  PowerVM is not
expected to send an element that L1 cannot interpret, but other L0
implementations exist, for example the QEMU TCG nestedv2 model, and L1
should not depend on that.  Elements received from L0 are already
rejected by kvmppc_gse_parse() if their ID is unclassified, so they
never reach these helpers.  The warnings can therefore only be triggered
by a kernel bug, such as adding a new guest state ID without a class,
and not by the contents of a guest state buffer.

Cc: stable@vger.kernel.org
Signed-off-by: Amit Machhiwal <amachhiw@linux.ibm.com>
---
 arch/powerpc/kvm/guest-state-buffer.c | 40 +++++++++++++++++++++++----
 1 file changed, 34 insertions(+), 6 deletions(-)

diff --git a/arch/powerpc/kvm/guest-state-buffer.c b/arch/powerpc/kvm/guest-state-buffer.c
index 21466bc4741e..40966a8b5989 100644
--- a/arch/powerpc/kvm/guest-state-buffer.c
+++ b/arch/powerpc/kvm/guest-state-buffer.c
@@ -325,12 +325,19 @@ int kvmppc_gse_parse(struct kvmppc_gs_parser *gsp, struct kvmppc_gs_buff *gsb)
 }
 EXPORT_SYMBOL_GPL(kvmppc_gse_parse);
 
+/*
+ * Returns the bitmap position of @iden, or -1 if @iden does not belong to any
+ * guest state class. Bit 0 is a valid position (KVMPPC_GSID_BLANK) so an
+ * unclassified ID must not be mapped onto it.
+ */
 static inline int kvmppc_gse_flatten_iden(u16 iden)
 {
 	int bit = 0;
 	int class;
 
 	class = kvmppc_gsid_class(iden);
+	if (class < 0)
+		return -1;
 
 	if (class == KVMPPC_GS_CLASS_GUESTWIDE) {
 		bit += iden - KVMPPC_GSE_GUESTWIDE_START;
@@ -379,7 +386,7 @@ static inline int kvmppc_gse_flatten_iden(u16 iden)
 		return bit;
 	}
 
-	return 0;
+	return -1;
 }
 
 static inline u16 kvmppc_gse_unflatten_iden(int bit)
@@ -442,6 +449,8 @@ void kvmppc_gsp_insert(struct kvmppc_gs_parser *gsp, u16 iden,
 	int i;
 
 	i = kvmppc_gse_flatten_iden(iden);
+	if (WARN_ON_ONCE(i < 0))
+		return;
 	kvmppc_gsbm_set(&gsp->iterator, iden);
 	gsp->gses[i] = gse;
 }
@@ -459,6 +468,8 @@ struct kvmppc_gs_elem *kvmppc_gsp_lookup(struct kvmppc_gs_parser *gsp, u16 iden)
 	int i;
 
 	i = kvmppc_gse_flatten_iden(iden);
+	if (i < 0)
+		return NULL;
 	return gsp->gses[i];
 }
 EXPORT_SYMBOL_GPL(kvmppc_gsp_lookup);
@@ -470,7 +481,11 @@ EXPORT_SYMBOL_GPL(kvmppc_gsp_lookup);
  */
 void kvmppc_gsbm_set(struct kvmppc_gs_bitmap *gsbm, u16 iden)
 {
-	set_bit(kvmppc_gse_flatten_iden(iden), gsbm->bitmap);
+	int bit = kvmppc_gse_flatten_iden(iden);
+
+	if (WARN_ON_ONCE(bit < 0))
+		return;
+	set_bit(bit, gsbm->bitmap);
 }
 EXPORT_SYMBOL_GPL(kvmppc_gsbm_set);
 
@@ -481,7 +496,11 @@ EXPORT_SYMBOL_GPL(kvmppc_gsbm_set);
  */
 void kvmppc_gsbm_clear(struct kvmppc_gs_bitmap *gsbm, u16 iden)
 {
-	clear_bit(kvmppc_gse_flatten_iden(iden), gsbm->bitmap);
+	int bit = kvmppc_gse_flatten_iden(iden);
+
+	if (WARN_ON_ONCE(bit < 0))
+		return;
+	clear_bit(bit, gsbm->bitmap);
 }
 EXPORT_SYMBOL_GPL(kvmppc_gsbm_clear);
 
@@ -492,7 +511,11 @@ EXPORT_SYMBOL_GPL(kvmppc_gsbm_clear);
  */
 bool kvmppc_gsbm_test(struct kvmppc_gs_bitmap *gsbm, u16 iden)
 {
-	return test_bit(kvmppc_gse_flatten_iden(iden), gsbm->bitmap);
+	int bit = kvmppc_gse_flatten_iden(iden);
+
+	if (WARN_ON_ONCE(bit < 0))
+		return false;
+	return test_bit(bit, gsbm->bitmap);
 }
 EXPORT_SYMBOL_GPL(kvmppc_gsbm_test);
 
@@ -503,9 +526,14 @@ EXPORT_SYMBOL_GPL(kvmppc_gsbm_test);
  */
 u16 kvmppc_gsbm_next(struct kvmppc_gs_bitmap *gsbm, u16 prev)
 {
-	int bit, pbit;
+	int bit, pbit = 0;
 
-	pbit = prev ? kvmppc_gse_flatten_iden(prev) + 1 : 0;
+	if (prev) {
+		pbit = kvmppc_gse_flatten_iden(prev);
+		if (WARN_ON_ONCE(pbit < 0))
+			return 0;
+		pbit++;
+	}
 	bit = find_next_bit(gsbm->bitmap, KVMPPC_GSE_IDEN_COUNT, pbit);
 
 	if (bit < KVMPPC_GSE_IDEN_COUNT)
-- 
2.54.0 (Apple Git-157)


