Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B642606A31A
	for <linuxppc-dev@archiver.kernel.org>; Sun, 27 Dec 2026 15:22:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xdDf5eZ8
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jy39q63Fqz30DK;
	Mon, 28 Dec 2026 02:22:23 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2a00:1450:4864:20::32a"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798384943;
	cv=none; b=f3f78TTMLHyKgUYeYamOWkmxwv2O3OLwjovSWSvtMLkItzKzQ2Xgdx/CJ+ur4tq3lhX75yuTm3MLtxZj5q1WgndB+NVL2cx190pnAz3zqf75uxpjQSNug+Xctsaeh8cjJtE6xER9AMyMNRzgZGiqvjNRUEQ4Rm0RzpC4RFcfYSBPyLVVsQmGgTlMBx4bm5odVbwim+fsWTt2QpTAZUxILyqKn7ew5BQKbQ4YQ/sAkFCDhV2KNG/7k+MyqQBMwBvgqVICjrChl1jIvGh0d9bsKk6iS0byyxQmJrv7RAt5kTlhCQaPHHA3dgeIa8xk2FxrTu0J95qpm2I+ApO+rYnOkg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798384943; c=relaxed/relaxed;
	bh=/qfSFvlX+/6354ZUcxjiMMD8/lyGWItF+yvcyIpxGHE=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=k8jb1kXfVzwrNJieEgQsHxmB488DhKDoqmHKDH9bslivIBMFYUiQnOBpT0GuZe6nm/vQzLivxfGLowVu4i0AdUAH8iZaYKLqrD2f3Gp3qV7voF6AWmPuWwcCcQ6VXoTiMTO6vsDQTOQ2Isj6gt9JvCRPNKEHeMvXvRqImgeEqikpsRDIJ2JBnVSZKkS6s93Fm2SYxCUxQHso4WcWAgT0QEd2aKU8y9rZvX2ZtNGovqt+lo0tOsLtlAsG0QVCM4SOog+WqkwXu803AYFuDDfK0yuNiBk6mLxziL1Um/xb1Ff6CG6FCNJX0mtoGgeBygZxEWWed3xWdY8lalRof1XUYA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xdDf5eZ8; dkim-atps=neutral; spf=pass (client-ip=2a00:1450:4864:20::32a; helo=mail-wm1-x32a.google.com; envelope-from=pepe.schlehofer@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xdDf5eZ8;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2a00:1450:4864:20::32a; helo=mail-wm1-x32a.google.com; envelope-from=pepe.schlehofer@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-wm1-x32a.google.com (mail-wm1-x32a.google.com [IPv6:2a00:1450:4864:20::32a])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jy39p4B19z2yS4
	for <linuxppc-dev@lists.ozlabs.org>; Mon, 28 Dec 2026 02:22:22 +1100 (AEDT)
Received: by mail-wm1-x32a.google.com with SMTP id 5b1f17b1804b1-4bdc22dc8efso45032565e9.1
        for <linuxppc-dev@lists.ozlabs.org>; Sun, 27 Dec 2026 07:22:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798384934; x=1798989734; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/qfSFvlX+/6354ZUcxjiMMD8/lyGWItF+yvcyIpxGHE=;
        b=xdDf5eZ8yDi+L/8UceXx9iXsmQeATiYc72YaJuyxBDjiT+Yd6M0grsLBU2OQuBJ+u1
         v3CZBMMT3TzuLnnRVncGk8Fe4I0okgMvJRrAJGRmnMDLwxzMgTCcAwj/gudBKnpOhTMF
         VB4sELNjUXp+DGqlW2dYHJpZD7o6qhO5wwbEGRGqUU151gxyC9/jXC39rpn3oUqDA6cV
         BWl69hPPQp4EgQkfqd5YeG/rAfMyknVlvkFWDknMQp0Je9d5CYuOUQUW643K9DGhYg5i
         FiuFTrUpdCVtJwVJkJDv3j3I8pwUcZqXc3L2JRkLe4NgswETWOxfcpaswBwdQK330nv4
         zK7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798384934; x=1798989734;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/qfSFvlX+/6354ZUcxjiMMD8/lyGWItF+yvcyIpxGHE=;
        b=MGFvgTh1iWNaS3dkS2jWmK1MGWyB8EeJONIV4ika9/qwuju4vhsmaGyR2gSCVUcJu6
         0hnLZfdbzX2eVOZ59amN0QtCcOBTd0GIByDte/rkz6FukV85emekzZofr1LxFXe3cog9
         2dDBcGJaL4F9QU3yfsAeLJld736qB+B1RQ048QqdrIqDGuLMofgn8lHnn6FCRA38iIFn
         /wV+ATZxScM0pJ2HIwx+yPMwqXOsqVuMHWyf0eigOp+5S2LOvkLowheotJ/NLfH2vbop
         FGn2WeN86lFtKEL6sKEPfpvjSXC6uTeyGVOeLrq2pj6x93ZYztp4xwXgRP51aya4/gh5
         GkGA==
X-Forwarded-Encrypted: i=1; AL+hErHBoWOMxGNSjII/zJHPpCg3CCMDvRkSzjCMY1zhVKos8MM6jFBXTZKUjjIKvDp2cMa+gdoJkPLmmDDPrEk=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uHfD5vVSo4zlO78YSQLqlauxWN1iHuiB4585cRBoWeRwp1nV7eH
	qLiccWp8it2wgVHKm3eMxvHJsiBHrqBN1PtF6aEcTfV2c+iyQZhNV+Sl
X-Gm-Gg: AZFdTZdIFECwToU3XxIkhbQpyjitlcsxj9i1XIdPtSwaWByZltQwOpqyR49jEhLcuKw
	JsFB3YyCgxEwnYgd1stSx+WkwVSTzE0bQ/ij/AV0IG3bmOthjbKv9OFfWYSVcq4Zhd0yHrie8/q
	bSSiaYckyQSSGoisJFi8BUX5YTwv9FM8dPDlsPrIY/x5XpweXpSrnLB6XsMHRo+UuivddqzuWtX
	wP7dbmxBpWD+GyZsUKYTURPpjWPCHycLvzl2IfGAkkmeV9HsR/oH2HhnC2BxwXs4wwZOo+mZyCw
	n85AkncnuBocC4wyER12OSZDDO1ddmeH6w9yPX+uygoYN9etgUpb15TLblRZxsFBZuSWk5O2yfT
	XUW1NQMcyaRASIGpqx0U84rzpECBubdqkidKZijFgRWfZFVEH80Q0fQlKU4BlSSXzshe/Jt/dLX
	6dtOqzyCq9OXvtuCuzWok3xr3QNLPXySe9bicItOzLkn62OCD/sMSbxi4jhPk0Cy9K2bmASxZPC
	ekBSEKH6IM6cv9Um7rauh3z6E/oj6fqLAydgra9EA9Fd+AbBvv4TIu3ZKo+6Atd7IFfvwGv7IPM
	lWxF2P6DhtRjk9jRiumLcBErDBYaUWvZjqpoj/FEYYCfewnh5wDppkcG5Jx2YjVXswVRxQcZiF1
	QHIhmeltK0wgVRy04ROSblaFHAAMHPWUavAYFiQoloCUoW+q4LOV0XA0BcSnGtx78jbRmkf52Dw
	KD6LOF8UDcoz9iMNqJcd+855JPaHzntQV4XlpiaQqIT6bnr7f15kSXOG32CCxq9aw83hNQKqHiO
	w==
X-Received: by 2002:a05:600c:e547:10b0:4bd:d033:5ba5 with SMTP id 5b1f17b1804b1-4bdd0335e38mr174777855e9.29.1798384933995;
        Sun, 27 Dec 2026 07:22:13 -0800 (PST)
Received: from localhost.localdomain (dynamic-2a00-1028-8388-a84e-a031-d5f9-01fd-ca52.ipv6.o2.cz. [2a00:1028:8388:a84e:a031:d5f9:1fd:ca52])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5598671sm621942025e9.9.2026.12.27.07.22.13
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 27 Dec 2026 07:22:13 -0800 (PST)
From: Josef Schlehofer <pepe.schlehofer@gmail.com>
To: Madhavan Srinivasan <maddy@linux.ibm.com>
Cc: Michael Ellerman <mpe@ellerman.id.au>,
	Nicholas Piggin <npiggin@gmail.com>,
	Christophe Leroy <chleroy@kernel.org>,
	Ritesh Harjani <ritesh.list@gmail.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	linuxppc-dev@lists.ozlabs.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 1/2] powerpc/64e: Check for KUAP faults on e6500
Date: Sun, 27 Dec 2026 16:22:11 +0100
Message-ID: <20261227152212.24084-2-pepe.schlehofer@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261227152212.24084-1-pepe.schlehofer@gmail.com>
References: <20261227152212.24084-1-pepe.schlehofer@gmail.com>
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

With KUAP, the kernel runs with PID 0 on 64-bit Book3E and the TLB miss
handlers refuse user addresses when MAS1[TID] is 0. The handler for the
e6500 has no such check. It writes an indirect entry with TID 0 instead,
and that entry is valid for every process.

Add the check there as well. Also correct the comment for cr2.eq, which
is set for user addresses.

Fixes: 57bc963837f5 ("powerpc/kuap: Wire-up KUAP on book3e/64")
Cc: stable@vger.kernel.org
Signed-off-by: Josef Schlehofer <pepe.schlehofer@gmail.com>
---
 arch/powerpc/mm/nohash/tlb_low_64e.S | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/arch/powerpc/mm/nohash/tlb_low_64e.S b/arch/powerpc/mm/nohash/tlb_low_64e.S
index de568297d..a981a8220 100644
--- a/arch/powerpc/mm/nohash/tlb_low_64e.S
+++ b/arch/powerpc/mm/nohash/tlb_low_64e.S
@@ -289,7 +289,7 @@ itlb_miss_fault_bolted:
  * r7  = esel_next
  */
 tlb_miss_common_e6500:
-	crmove	cr2*4+2,cr0*4+2		/* cr2.eq != 0 if kernel address */
+	crmove	cr2*4+2,cr0*4+2		/* cr2.eq != 0 if user address */
 
 BEGIN_FTR_SECTION		/* CPU_FTR_SMT */
 	/*
@@ -374,7 +374,16 @@ ALT_FTR_SECTION_END_IFSET(CPU_FTR_SMT)
 	oris	r10,r10,MAS1_VALID@h
 	beq	cr2,4f
 	rlwinm	r10,r10,0,16,1		/* Clear TID */
-4:	mtspr	SPRN_MAS1,r10
+#ifdef CONFIG_PPC_KUAP
+	b	6f
+4:
+	rlwinm.	r15,r10,0,0x3fff0000
+	beq-	tlb_miss_fault_e6500	/* KUAP fault */
+6:
+#else
+4:
+#endif
+	mtspr	SPRN_MAS1,r10
 
 	/* Now, we need to walk the page tables. First check if we are in
 	 * range.
-- 
2.54.0 (Apple Git-157)


