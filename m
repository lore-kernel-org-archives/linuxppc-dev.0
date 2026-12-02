Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55355606A31A
	for <linuxppc-dev@archiver.kernel.org>; Wed,  2 Dec 2026 07:41:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=kKXJvJ+0
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jfV7p0Jjnz2xqL;
	Wed, 02 Dec 2026 18:41:42 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796197301;
	cv=none; b=LFfBnZZtthbTrrO1zevBMHA8GOtNntTOuL+Q7jOdr27FXsNb+f8NTMzMRkGTuq1lw86zJWSkvjbp18xcJUkg9XXAfJF+VlnstUIxsu3GfYy91mGX/QMF7KioNhdm31uO7D+rh1+mWZiMyC8xt2ECGuN+slYXIPc9sBBXyWKDUVj3F1wAMNJ918ZskN2V6Ykk8zxZyO6XBwXYBz462uw4QybyQSyGuQHVg/BMN0sPbL1LouymTCbSMDnJdfEA81BPDz2a8qojqNMsVE1fQCkBm8v8QnAXxDswjNeXgxYGdn1MXnNyiU8SUpSNqMKQekfPEZKnqIwEFhKv/EGHYE3GSg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796197301; c=relaxed/relaxed;
	bh=4e74GHYuGBhcL9/p5rF/Ydw01J34WLmmoq1J+BXaUuE=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=bnkFXOiYbzFPSmi969N40uHxWL1xsXF3bQfD5qQjmlWoqg7wDTXj46ElgZqSARtLwAGY+UcDflwBxtSDxgq+0K1QJ8AQ3JVwXMup2QZt7yt7InUT4PW+5RuSmSWjGbrvTDlMNiSXzhsQY8CrsazoCAabmHC0ouyOktr9PeAalXx4f1xax6TNmOdMOLVBy880CW8m/9RHxOP5xZAMImi2f4GPHwRWsAgl6j2ld+lvY3EAfYpjhRnpEQZ1M7xORolg17jFAz944+3YVqUJoSN6kPSZWVDSAI7j4zJbGc9F9sUf0kASGYyDcWX+aedx6dVm+ZxjE/yKqIFobB5qkdZHeQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com; dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=kKXJvJ+0; dkim-atps=neutral; spf=pass (client-ip=148.163.156.1; helo=mx0a-001b2d01.pphosted.com; envelope-from=shivangu@linux.ibm.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.ibm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=kKXJvJ+0;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.ibm.com (client-ip=148.163.156.1; helo=mx0a-001b2d01.pphosted.com; envelope-from=shivangu@linux.ibm.com; receiver=lists.ozlabs.org)
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jfV7n125pz2xSN
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 02 Dec 2026 18:41:40 +1100 (AEDT)
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B274eDf4176986;
	Wed, 2 Dec 2026 07:41:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=4e74GHYuGBhcL9/p5
	rF/Ydw01J34WLmmoq1J+BXaUuE=; b=kKXJvJ+0rODShhY/OEjuUZEwXPIJ6FTcy
	73dS72EySp1lT1mmUWqDZVaeaBBFD09GGiv7NUIzuhjTzVGOMkT3XSfwI2GU1oN7
	q/RIUUPhyXDwc4Vk4bPppUY3tGUbqmuurkI/1TzkVWxbNMZZE7VDnZiP4l/nEMPw
	VmQIZUMVu9lhWZfOabjH/DrXTa4+U807TCUQizb3MdoqX7fGqKZm8tqV/ChN5PhE
	gS7um3lB94eNzhWlSpY2wpyz89BlSgxWQTUY61QTN9K7TCl4AdcWDKkqzvRatNfg
	69WNgqUCUkn51N86jlTCSC4l0Qrm9aoVtL8YVoeLeuxMDCe7x5LQA==
Received: from ppma13.dal12v.mail.ibm.com (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4j7pf40pdh-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 02 Dec 2026 07:41:28 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
	by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26nT5i1627082;
	Wed, 2 Dec 2026 07:41:27 GMT
Received: from smtprelay06.fra02v.mail.ibm.com ([9.218.2.230])
	by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4ja0pq31xd-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Wed, 02 Dec 2026 07:41:27 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (smtpav02.fra02v.mail.ibm.com [10.20.54.101])
	by smtprelay06.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B27fMRR39453030
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 2 Dec 2026 07:41:22 GMT
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 185A22004F;
	Wed,  2 Dec 2026 07:41:22 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 7E48820043;
	Wed,  2 Dec 2026 07:41:14 +0000 (GMT)
Received: from shivang.com (unknown [9.67.68.246])
	by smtpav02.fra02v.mail.ibm.com (Postfix) with ESMTP;
	Wed,  2 Dec 2026 07:41:14 +0000 (GMT)
From: Shivang Upadhyay <shivangu@linux.ibm.com>
To: linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org
Cc: maddy@linux.ibm.com, mpe@ellerman.id.au, npiggin@gmail.com,
        chleroy@kernel.org, ritesh.list@gmail.com, sshegde@linux.ibm.com,
        jpoimboe@kernel.org, peterz@infradead.org, shivangu@linux.ibm.com,
        ardb@kernel.org, will@kernel.org, sv@linux.ibm.com,
        joe.lawrence@redhat.com, song@kernel.org, mingo@kernel.org,
        mbenes@suse.cz
Subject: [PATCH v3 01/11] objtool: Make symbol offsets section relative in linked objects
Date: Wed,  2 Dec 2026 13:10:48 +0530
Message-ID: <20261202074059.899491-2-shivangu@linux.ibm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202074059.899491-1-shivangu@linux.ibm.com>
References: <20261202074059.899491-1-shivangu@linux.ibm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAzMCBTYWx0ZWRfXwnUXnOg831Dx
 tB0FrQXLGLCSx69pkBXM/HfYmR09OD37UPNmIWIwtI0NOewaNOxWsYOT/NyBchKAGZlGD14LT5v
 9mFhQFsaODutBJfqOJdYTHKKogQvmkg=
X-Proofpoint-ORIG-GUID: 3jkzqexTM3Z9JJUux6T9cvWviLM4rZV9
X-Proofpoint-GUID: YEYU2qdEfK4sUk3_0WiCTeyoxsOV-IOe
X-Authority-Analysis: v=2.4 cv=R6eWitRX c=1 sm=1 tr=0 ts=6b0fcba9 cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=iQ6ETzBq9ecOQQE5vZCe:22 a=VnNF1IyMAAAA:8 a=CXId2ynP7Skk0cepb4sA:9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAzMCBTYWx0ZWRfXz0iuEzEsdSq/
 J/K/CTKRx7Wc9B/kVO8HGM99wsAVYyZSO7fnd+X4NIDnm8Zu2dcOWYeN74uGEcWrKB2sC8M7+nO
 T+5zZaVSMjm/u0DhA8i7XkCGuqCDY7wTFHzJ3udUBhC/uLSMLCKqUoyEJ7lr3e+04edEVEd9r1x
 5JBx0+kwrEYamVk99X+MdUzBkgh9IEyALOQBySpS+IE6pES/uYf7SSnevv5YAVJvQnAU7pfBoyH
 VDQ+2ByUwwtn7D5VrXzwDb6shxn806bYpUhk/sshbaPV1M9+rQGeRUoPkjcVs9iQvRIHVDpyqQI
 N58jVHERHJjoxQ9gVPZB/G1FNXy22VPhNjzOVaUxo0QX3NWf1pipeYFvjeX+FtBKkLTDZVbfrrQ
 E+1AyldnKW0RwLyq5LsgCdafD3d4wWpR7iQ7iN6CIqdF5jd5xpNM7x42j+x3EeqPRtvmg/dQToM
 dL4nkgJd2zRM3eMOzHA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 adultscore=0 spamscore=0 bulkscore=0
 phishscore=0 suspectscore=0 malwarescore=0 clxscore=1011 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020030
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

objtool expects symbol addresses to be offsets from the start of their
section, but in linked object files they are absolute. Subtract the
section's address when it is non-zero to get the section-relative
offset.

Signed-off-by: Shivang Upadhyay <shivangu@linux.ibm.com>
---
 tools/objtool/elf.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/tools/objtool/elf.c b/tools/objtool/elf.c
index a791f4ea6ec1..493cb9f21dde 100644
--- a/tools/objtool/elf.c
+++ b/tools/objtool/elf.c
@@ -522,6 +522,12 @@ static int elf_add_symbol(struct elf *elf, struct symbol *sym)
 		elf->num_files++;
 
 	sym->offset = sym->sym.st_value;
+
+	// If section address is given (ex. linked objects), Remove it from
+	// symbol address.
+	if (sym->sec->sh.sh_addr)
+		sym->offset -= sym->sec->sh.sh_addr;
+
 	sym->len = sym->sym.st_size;
 
 	__sym_for_each(iter, &sym->sec->symbol_tree, sym->offset, sym->offset) {
-- 
2.56.1


