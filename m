Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E74D9606A31A
	for <linuxppc-dev@archiver.kernel.org>; Wed,  2 Dec 2026 07:42:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=lCGQvx82
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jfV8W4mFgz2xmV;
	Wed, 02 Dec 2026 18:42:19 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796197339;
	cv=none; b=mS6UPM6FV+GDVT3ZeMTFKfFGlibTfjl4ZTngoZtYBqoQzFEy9S45yYs3cJmzKBGmuZM/4CC4+DOfTcg9+1M+kAnnLoe/ovGtujYlrXcSMFXQ0AEu9p7nG0i6l3Q/BXeIpmqUKI9OljmArAWuSxW20cKewnzfX5smTX7ReeGfYX8MOBbfrqVvuPwk9DsrfvtADn5k6zWZdXq1Yrs+e6ehzTDOiFjoeQv62ymWL4fNC8zKkTu9sJ+n7D/wFcym/QxleKTmzrI+KNFWR8Z8DCLAG+4nNvN4N2yfclZ39uJ0l2ag33aywQ+BCo455itbzYao/khhqsp6GX09XvcV49f2Wg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796197339; c=relaxed/relaxed;
	bh=DJlWoGK7XDWKLfBP1XzskXwSYCHTXU1IaG68+ez9AR4=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=f0Qf3VSubtE/gZe2AOvpeYZ2UM08eWfOnp0L1HjSltNH7JMVHVV+LiD26I2hIQ6kKfuYo1ESWXG8EFiT36Ylr/gQrB02Ncs945zzDbJftYWBNIkfrdwSrLT8GQkThp6YS6MtbU7Go68CxkXwsBiBM6LbCBDmqdBC5GDLlHPkdqKhe2+mnRZA4EC1CnflTpEnjmzKv4Q+kwH3sefDRFVFgOTPeCP7ELTsZv393wu2mu2f3i1B0x5j0p+oVhdfCk2npFlNiUKoAVM41YJIn/yquwFMszPxoj6vdUa/O2puXR0dR5UjN1AlkV2ckRfkVyma7PmKeYZixraXrBXKvukEQw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com; dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=lCGQvx82; dkim-atps=neutral; spf=pass (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=shivangu@linux.ibm.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.ibm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=lCGQvx82;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.ibm.com (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=shivangu@linux.ibm.com; receiver=lists.ozlabs.org)
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jfV8V5qr3z2xLf
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 02 Dec 2026 18:42:18 +1100 (AEDT)
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B274dI02760098;
	Wed, 2 Dec 2026 07:42:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=DJlWoGK7XDWKLfBP1
	XzskXwSYCHTXU1IaG68+ez9AR4=; b=lCGQvx821drfKhA5LRBahXSY2POjXJMbJ
	viPGZlNGjmCBgJ8iyWJ8Vdcxtwd2p49FjyVG49D7Q9L731zf+V6xd7rzSdVNmuZg
	brDw7I+DfMtbhG1MyvP00Sm6Az880xE/K5jzdpxq9FFVn8GgMmBgtkJLY53ZUt3D
	kH/jNrVsorcWGhZdqHImLYyQFQ5hD7Ylc8qvID6VC5fh/0B7gQ+C9XBaQwDe5Vef
	2KW4gr2PFZmcMeBa18/TYsOMHoDV2N/+0Hj5VUathQqzS0HAeSzaXnkog+pkX8gn
	YJDk4NNeTOPd0VFB0ps6ZrvKLBqDjTd2W816hSi+AcMfXD2kMK4iQ==
Received: from ppma13.dal12v.mail.ibm.com (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4j7nchrhe1-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 02 Dec 2026 07:42:02 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
	by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26nIC01626953;
	Wed, 2 Dec 2026 07:42:01 GMT
Received: from smtprelay02.fra02v.mail.ibm.com ([9.218.2.226])
	by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4ja0pq3201-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Wed, 02 Dec 2026 07:42:01 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (smtpav02.fra02v.mail.ibm.com [10.20.54.101])
	by smtprelay02.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B27ftsf55509290
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 2 Dec 2026 07:41:55 GMT
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 63CD920043;
	Wed,  2 Dec 2026 07:41:55 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 00D442004E;
	Wed,  2 Dec 2026 07:41:48 +0000 (GMT)
Received: from shivang.com (unknown [9.67.68.246])
	by smtpav02.fra02v.mail.ibm.com (Postfix) with ESMTP;
	Wed,  2 Dec 2026 07:41:47 +0000 (GMT)
From: Shivang Upadhyay <shivangu@linux.ibm.com>
To: linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org
Cc: maddy@linux.ibm.com, mpe@ellerman.id.au, npiggin@gmail.com,
        chleroy@kernel.org, ritesh.list@gmail.com, sshegde@linux.ibm.com,
        jpoimboe@kernel.org, peterz@infradead.org, shivangu@linux.ibm.com,
        ardb@kernel.org, will@kernel.org, sv@linux.ibm.com,
        joe.lawrence@redhat.com, song@kernel.org, mingo@kernel.org,
        mbenes@suse.cz
Subject: [PATCH v3 05/11] objtool: Add --alt-fixup
Date: Wed,  2 Dec 2026 13:10:52 +0530
Message-ID: <20261202074059.899491-6-shivangu@linux.ibm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAzMCBTYWx0ZWRfXzOdamp34m6fB
 06wUZ89tGnYvv/sOt826vTeMaHpPaHAFWgEZt+Y6x914m0mNwcGfIMDeMPDiBVfFZl8lf3s9AMb
 JWUPendOc4tgpvxSrLO6YTxEIS3OOeFGW3sITj+CoFdUm2clu0gwS1coRpUEgTAyXZTm9re+QU/
 ihtyj25b/tRKnrcA4tpbhDJkUpqZQxse29tDX2muFtsiW61uWfQ8TuM87Yri9ra1t6TGXoc5GNI
 Y60HhJ/oPRnlbIhSjLpom657NbuPCeQYscWB+OJHirEZhZSn26ysN92nq5zqkbDFuSY6tuIxuln
 B1Q8e7XcpJj9HPZqy9SUirxGjVYUkxeNjL4UqJ3ssHzOg0YBxwqYyvW+X9Gv9AnhOsin4MqaYJf
 t4yy4DiR9Muu/CL/zvzT+XooaHKx3iBmtxj3Eqk8iEFJKTVF2Kitrm++cc9k7vl0jRCcF2bQR5q
 rv9HizI+y+oWaRnWdjA==
X-Authority-Analysis: v=2.4 cv=Tt5zFzXh c=1 sm=1 tr=0 ts=6b0fcbca cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=V8glGbnc2Ofi9Qvn3v5h:22 a=VnNF1IyMAAAA:8 a=3HPvPTZVDh30bg1Zzn8A:9
X-Proofpoint-ORIG-GUID: rWePCuoy4BihY5YqMv39ix2J6OJLWZiD
X-Proofpoint-GUID: q-HgeQ0BtBQyChJob16AEChWK3tARSgV
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAzMCBTYWx0ZWRfX4K5RrDlo3r14
 tmrt7Ii/kS8ZSz3M0HxfwHKWveN1U19nkG9VYYMgP80IG5MibqPup08Z7i8OzJpBJ5UxB5By7RK
 kiqs2WL7Q59SQ2c/Xo9KMuj/oTnwFMA=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 suspectscore=0 spamscore=0 bulkscore=0 clxscore=1011
 adultscore=0 malwarescore=0 impostorscore=0 lowpriorityscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020030
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add --alt-fixup, an action that reads the alternatives of a linked object
and lets the arch rewrite the replacement code through
arch_support_alt_relocation(), which handle_group_alt() already calls
for each pc-relative relocation in it.  Nothing else is validated, so
return from decode_file() once the alternatives have been processed.

Signed-off-by: Shivang Upadhyay <shivangu@linux.ibm.com>
---
 tools/objtool/builtin-check.c           | 4 +++-
 tools/objtool/check.c                   | 5 +++++
 tools/objtool/include/objtool/builtin.h | 1 +
 3 files changed, 9 insertions(+), 1 deletion(-)

diff --git a/tools/objtool/builtin-check.c b/tools/objtool/builtin-check.c
index 75b11dc85010..916ce58bc8b5 100644
--- a/tools/objtool/builtin-check.c
+++ b/tools/objtool/builtin-check.c
@@ -73,6 +73,7 @@ static int parse_hacks(const struct option *opt, const char *str, int unset)
 
 static const struct option check_options[] = {
 	OPT_GROUP("Actions:"),
+	OPT_BOOLEAN(0,		 "alt-fixup", &opts.alt_fixup, "fix up relocations in alternative replacement code"),
 	OPT_STRING_OPTARG('d',	 "disas", &opts.disas, "function-pattern", "disassemble functions", "*"),
 	OPT_CALLBACK_OPTARG('h', "hacks", NULL, NULL, "jump_label,noinstr,skylake", "patch toolchain bugs/limitations", parse_hacks),
 	OPT_BOOLEAN('i',	 "ibt", &opts.ibt, "validate and annotate IBT"),
@@ -180,7 +181,8 @@ static bool opts_valid(void)
 		return false;
 	}
 
-	if (opts.disas			||
+	if (opts.alt_fixup		||
+	    opts.disas			||
 	    opts.hack_jump_label	||
 	    opts.hack_noinstr		||
 	    opts.ibt			||
diff --git a/tools/objtool/check.c b/tools/objtool/check.c
index 357676135680..6c1bf0aeb3b1 100644
--- a/tools/objtool/check.c
+++ b/tools/objtool/check.c
@@ -2603,6 +2603,7 @@ static bool validate_branch_enabled(void)
 static bool alts_needed(void)
 {
 	return validate_branch_enabled()	||
+	       opts.alt_fixup			||
 	       opts.noinstr			||
 	       opts.hack_jump_label		||
 	       opts.disas			||
@@ -2657,6 +2658,10 @@ int decode_file(struct objtool_file *file)
 			return -1;
 	}
 
+	/* Fixing up the alternatives is all there is to do */
+	if (opts.alt_fixup)
+		return 0;
+
 	if (add_jump_destinations(file))
 		return -1;
 
diff --git a/tools/objtool/include/objtool/builtin.h b/tools/objtool/include/objtool/builtin.h
index 349690bb1c50..35f94151732e 100644
--- a/tools/objtool/include/objtool/builtin.h
+++ b/tools/objtool/include/objtool/builtin.h
@@ -9,6 +9,7 @@
 
 struct opts {
 	/* actions: */
+	bool alt_fixup;
 	bool checksum;
 	const char *disas;
 	bool dump_orc;
-- 
2.56.1


