Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EAF0606A339
	for <linuxppc-dev@archiver.kernel.org>; Wed,  2 Dec 2026 07:41:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=fW51iy6R
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jfV803CJXz2xSN;
	Wed, 02 Dec 2026 18:41:52 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796197312;
	cv=none; b=eE/bYi0yce6odb0k1RET0d4hCH0cgR/GYloKPmS+obzY7AHWFeheAjD7jctcHlv2e6b68xPK0pZkGeup+xjuaA//HEGubMzgZn68JV4ets37XDpI0tNtB+r1ooDjEwsK7ioFX6tKny/5S1gI7xW8qhJVqIqUds+MoKpxDR4S69albGm1lsgqEz9k/tEwr6bulWwsI8lAX3OaT7ywF2eur1oWHJS+Ssfw32Pi8LAlUQ8p8GRDpxTw+r5hbEPp6Md/p2qOrC9Wg53fP4DVBnC0AqOVUdRkoHoPwzXlwzWFxpt8KJrfHn96EwE9CBFzuTtokvI146RJ28W77aCbO7ls7A==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796197312; c=relaxed/relaxed;
	bh=HEJFH/7kARNH5oGf+zybidoZKYaRXr6iM5U7MOM96w0=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=U6T3o3vHwSOQkjTDNzvtdToHwUNYNdjMM/bYoVoFT4rMYfYHOZlCCHNlMqZCBPGigCLWk4MsSDF/wqWuzXqiqbHG0hqcOLoqN5MPkCTXkSWwqOxvUYhghtOscXknQnRf+336VxUs5kyNK62LybJ/Ybz4OcGQY/AWpS1WbuN1qWtf6bk/ZlH0x+lCxRxQHB9Ux2yUmToFdyM461kKM49yFvBgqIEftkwKsOX0hhfRFdU5vTSs6wm5jSLB57nwaB7gyO3/J2We3X6sTofLruEAdWOFG3rjjrLAQ9DuylqKJX1I58XyBi885puq2ex9TC/Rn3k7yWXeA+Ld+mVP/TDomg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com; dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=fW51iy6R; dkim-atps=neutral; spf=pass (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=shivangu@linux.ibm.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.ibm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=fW51iy6R;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.ibm.com (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=shivangu@linux.ibm.com; receiver=lists.ozlabs.org)
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jfV7z3ZfWz2xLf
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 02 Dec 2026 18:41:51 +1100 (AEDT)
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B274cPO3987599;
	Wed, 2 Dec 2026 07:41:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=HEJFH/7kARNH5oGf+
	zybidoZKYaRXr6iM5U7MOM96w0=; b=fW51iy6RlXbX6RvFUVb1F1MJF5n5nooGS
	cPfmtg22Uhcd3+z2AseBYRJ0q6uGd1MRCIS21VYrrc4LEg1Cj3qX7Zo/W2wD+vqW
	KC0/kIx8Iy+wZ9Idrm5IArFnQHmIYnXeX99kdg4iLx09SURWTTc4sTnKcnJqWPgi
	jMhiJzBdsIHjAYlSMY3Nsq5TQaVkz1rEl6Klc2hItJvNjjMQMzP/ZiWBuuWkfhiQ
	r17545PSEB+SJqP2rv7vJv7BOdr7XXOSqqlGNprVnwjn+tisqg3u7iUnhEw5QeXC
	i7y+rbc9yhPMro8G0FTM0U29CZk+JZ56ZURPU/O6Lk2WKxCCPuFtw==
Received: from ppma12.dal12v.mail.ibm.com (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4j7mckgtja-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 02 Dec 2026 07:41:36 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
	by ppma12.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26nHuo2682952;
	Wed, 2 Dec 2026 07:41:35 GMT
Received: from smtprelay07.fra02v.mail.ibm.com ([9.218.2.229])
	by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 4j9ujnm636-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Wed, 02 Dec 2026 07:41:35 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (smtpav02.fra02v.mail.ibm.com [10.20.54.101])
	by smtprelay07.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B27fUAV49152326
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 2 Dec 2026 07:41:30 GMT
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 375F22004B;
	Wed,  2 Dec 2026 07:41:30 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id DFF4420040;
	Wed,  2 Dec 2026 07:41:22 +0000 (GMT)
Received: from shivang.com (unknown [9.67.68.246])
	by smtpav02.fra02v.mail.ibm.com (Postfix) with ESMTP;
	Wed,  2 Dec 2026 07:41:22 +0000 (GMT)
From: Shivang Upadhyay <shivangu@linux.ibm.com>
To: linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org
Cc: maddy@linux.ibm.com, mpe@ellerman.id.au, npiggin@gmail.com,
        chleroy@kernel.org, ritesh.list@gmail.com, sshegde@linux.ibm.com,
        jpoimboe@kernel.org, peterz@infradead.org, shivangu@linux.ibm.com,
        ardb@kernel.org, will@kernel.org, sv@linux.ibm.com,
        joe.lawrence@redhat.com, song@kernel.org, mingo@kernel.org,
        mbenes@suse.cz
Subject: [PATCH v3 02/11] objtool: Make relocation offsets section relative in linked objects
Date: Wed,  2 Dec 2026 13:10:49 +0530
Message-ID: <20261202074059.899491-3-shivangu@linux.ibm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAzMCBTYWx0ZWRfXyUV6JRj1hh6A
 iTvFBMNneK1+KucmTmWSQWqYnDjT2IWzIMHtyGp9PitaD/cI30LYePcDHxseYfVocjq5R8LT+J+
 5QGGl+it9OU6X2Y45V7UZa64kd7U4Po=
X-Authority-Analysis: v=2.4 cv=MtfHeGae c=1 sm=1 tr=0 ts=6b0fcbb0 cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=Y2IxJ9c9Rs8Kov3niI8_:22 a=VnNF1IyMAAAA:8 a=YnKHftOJfvFp65D7uckA:9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAzMCBTYWx0ZWRfX5rfZTQjkbG7g
 qK6Nvq+LXMzLuMI9M6vbXE6J48HiuczF+rcugbCbVd/1iBwLqvDuyO1c/Tsf5PpsfWZo0bFIaSY
 N+hWaZPPa+bhvFjB92XYxES9NbDL1euYkl/pEiZCjoE7FWf8TM6eHA4N5LV4ZD/10sL/an7K9FX
 we12Ljba7jE36gVn6mUUg+T2YcdSW5PwKNBWCksFOKirDQroQ1KZcrWSjEWUA0caBFVMwHgv5pC
 8AaWymPW61BQqAv/4Q8pir7IQAM9mkRrh01XCRme9byM4mIa4bBCD5d2B2vWuvaK3Rph2eAPVBD
 PbJGBf2fuV5eezMUxmF5M05p5iV+rBaevGcPe8ZEHHv/c8DAIhq2Lsdkf62UYjsjlPLeN8hjUwd
 RAL7dJpfUtHZeAx1m3euafCfwSwvhC2cIjkPG2WA73UUnhpXZveoyFXppIQX1q8NWm3mdigIyu8
 wna3Cr8wIbfjdVsEf/Q==
X-Proofpoint-GUID: oam9gRw6Pt96wh71CkHQYw5cPnFRmxR4
X-Proofpoint-ORIG-GUID: 4R8mI5scHNoParQQ3E5RfsioYY3oLa65
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 bulkscore=0 malwarescore=0 spamscore=0 phishscore=0
 clxscore=1015 priorityscore=1501 lowpriorityscore=0 suspectscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020030
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In a relocatable object, a relocation's r_offset is an offset into
the section being relocated. In a linked object whose relocations
were preserved by the linker (--emit-relocs), it is a virtual address
instead.

Make reloc_offset() and set_reloc_offset() convert between the two,
using the base section's sh_addr. For a relocatable object sh_addr is 0,
so their behavior doesn't change.

Signed-off-by: Shivang Upadhyay <shivangu@linux.ibm.com>
---
 tools/objtool/include/objtool/elf.h | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/tools/objtool/include/objtool/elf.h b/tools/objtool/include/objtool/elf.h
index a82517a76a0f..e12fca2cc33b 100644
--- a/tools/objtool/include/objtool/elf.h
+++ b/tools/objtool/include/objtool/elf.h
@@ -396,14 +396,24 @@ static inline unsigned long sec_size(struct section *sec)
 		((Elf64_Rela *)reloc_rel(reloc))->field = val;		\
 })
 
+/*
+ * Relocation offsets in linked objects are absolute addresses; present them
+ * as offsets into the relocated section like in relocatable objects (where
+ * sh_addr is 0).
+ */
+static inline u64 reloc_base_addr(struct reloc *reloc)
+{
+	return reloc->sec->base ? reloc->sec->base->sh.sh_addr : 0;
+}
+
 static inline u64 reloc_offset(struct reloc *reloc)
 {
-	return __get_reloc_field(reloc, r_offset);
+	return __get_reloc_field(reloc, r_offset) - reloc_base_addr(reloc);
 }
 
 static inline void set_reloc_offset(struct elf *elf, struct reloc *reloc, u64 offset)
 {
-	__set_reloc_field(reloc, r_offset, offset);
+	__set_reloc_field(reloc, r_offset, offset + reloc_base_addr(reloc));
 	mark_sec_changed(elf, reloc->sec, true);
 }
 
-- 
2.56.1


